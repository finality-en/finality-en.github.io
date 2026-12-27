package com.finality.boosters;

import com.finality.boosters.cosmetics.HubCosmetics;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.atomic.AtomicBoolean;
import org.bukkit.Bukkit;
import org.bukkit.OfflinePlayer;
import org.bukkit.command.Command;
import org.bukkit.command.CommandSender;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.player.AsyncPlayerPreLoginEvent;
import org.bukkit.event.player.PlayerJoinEvent;
import org.bukkit.plugin.Plugin;
import org.bukkit.plugin.java.JavaPlugin;

public final class Boosters extends JavaPlugin implements Listener {
    private enum Role { MAIN, FOLLOWER, GATE }

    private Role role;
    private volatile Map<UUID, String> list = Map.of();
    private Tracker tracker;
    private volatile Map<UUID, Integer> counts = Map.of();
    private volatile Boosts boosts;                       // null = file unreadable, keys stay off
    private String boostNews = "ok";
    private final Map<String, Integer> told = new TreeMap<>();     // player -> the tier they've been told about
    private final Map<UUID, Long> fullTold = new HashMap<>();
    private final AtomicBoolean checking = new AtomicBoolean();
    private final AtomicBoolean again = new AtomicBoolean();                  // someone linked while a check was running
    private final ConcurrentLinkedQueue<UUID> unlinked = new ConcurrentLinkedQueue<>();
    private final Map<UUID, Long> linkUsed = new HashMap<>();
    private final Map<UUID, Long> reminded = new ConcurrentHashMap<>();       // player -> day of their last link reminder
    private Runnable stopEvents;
    private LuckHook luck;
    private HubCosmetics cosmetics;
    private volatile String state = "no check yet", guild = "?", lastSynced;
    private volatile long lastOk;
    private volatile int linked;
    private volatile boolean stopping;

    // ------------------------------------------------------------ start and stop
    @Override
    public void onEnable() {
        saveDefaultConfig();
        stopping = false;
        role = switch (String.valueOf(getConfig().getString("role", "main")).trim().toLowerCase()) {
            case "follower" -> Role.FOLLOWER;
            case "gate" -> Role.GATE;
            default -> Role.MAIN;
        };
        if (Bukkit.getPluginManager().getPlugin("LuckPerms") != null) {
            try { luck = new LuckHook(); } catch (Throwable e) { getLogger().warning("LuckPerms can't be used, so no booster rank: " + cause(e)); }
        }
        if (role == Role.MAIN) {
            BoosterList saved = BoosterList.parse(read("boosters.txt"));
            tracker = new Tracker(saved == null ? Map.of() : saved.boosters);
            list = tracker.active();
            if (saved != null) counts = saved.counts;
            loadBoosts();
            String t = read("told.txt");
            if (t != null) for (String l : t.split("\n")) if (!l.isBlank()) { String[] a = l.trim().split(" "); told.put(a[0], a.length > 1 ? Integer.parseInt(a[1]) : 1); }
            loadReminded();
            if (Bukkit.getPluginManager().getPlugin("DiscordSRV") != null) {
                try { stopEvents = LinkEvents.start(this::onLinked, this::onUnlinked); }
                catch (Throwable e) { getLogger().warning("Can't hear DiscordSRV links, so rewards come with the next normal check: " + cause(e)); }
            }
            long every = Math.max(20, getConfig().getInt("check-seconds", 60)) * 20L;
            Bukkit.getScheduler().runTaskTimerAsynchronously(this, this::check, 200L, every);
        } else {
            pull();
            Bukkit.getScheduler().runTaskTimerAsynchronously(this, this::pull, 100L, 100L);
        }
        Bukkit.getPluginManager().registerEvents(this, this);
        if (role == Role.FOLLOWER && getConfig().getBoolean("hub-cosmetics", false)) {
            try { cosmetics = new HubCosmetics(this, this::hasEffects); cosmetics.enable(); }
            catch (Throwable e) { cosmetics = null; getLogger().warning("Hub cosmetics are off: " + e); }
        }
        for (Player p : Bukkit.getOnlinePlayers()) update(p);
        getLogger().info("Ready. Role: " + role.name().toLowerCase() + ", boosters: " + list.size() + ", LuckPerms: " + (luck != null) + ", cosmetics: " + (cosmetics != null));
    }

    @Override
    public void onDisable() {
        stopping = true;
        if (stopEvents != null) try { stopEvents.run(); } catch (Throwable e) { getLogger().warning("DiscordSRV listener didn't stop cleanly: " + e); }
        stopEvents = null;
        if (cosmetics != null) try { cosmetics.disable(); } catch (Throwable e) { getLogger().warning("Cosmetics didn't stop cleanly: " + e); }
        for (Player p : Bukkit.getOnlinePlayers()) rank(p, 0);
        cosmetics = null;
    }

    public boolean isBooster(UUID u) { return list.containsKey(u); }
    private int count(UUID u) { return isBooster(u) ? counts.getOrDefault(u, 1) : 0; }
    private int need(String k, int def) { return Math.max(1, getConfig().getInt("tiers." + k, def)); }
    public boolean hasEffects(UUID u) { return count(u) >= need("effects", 3); }
    /** 0 = not boosting, 1 = booster, 2 = effects and cosmetics, 3 = rank */
    private int tier(int n) { return n < 1 ? 0 : n >= need("rank", 5) ? 3 : n >= need("effects", 3) ? 2 : 1; }

    // ------------------------------------------------------------ main: ask DiscordSRV (off the main thread)
    private void check() { check(true); }

    /** @param normal false = extra check right after a link or unlink */
    private void check(boolean normal) {
        if (stopping) return;
        if (!normal) again.set(true);
        if (!checking.compareAndSet(false, true)) return;         // the running check sees "again" and goes round once more
        try {
            if (!normal) again.set(false);
            once(normal);
        } finally { checking.set(false); }
        if (again.get()) check(false);
    }

    private void once(boolean normal) {
        for (UUID u; (u = unlinked.poll()) != null; ) tracker.drop(u);
        try {
            Plugin srv = Bukkit.getPluginManager().getPlugin("DiscordSRV");
            if (srv == null || !srv.isEnabled()) throw new IllegalStateException("DiscordSRV isn't running");
            DiscordHook.Snapshot s = DiscordHook.read();
            guild = s.guild() + " (" + s.boosts() + " boosts)";
            linked = s.linked();
            if (!tracker.success(s.boosting(), s.linked(), Math.max(1, getConfig().getInt("misses-to-remove", 3)), Math.max(1, getConfig().getInt("empty-misses", 15)), normal)) {
                state = "DiscordSRV shows no linked accounts, keeping the last list";
                return;
            }
            Map<UUID, String> now = tracker.active();
            lastOk = System.currentTimeMillis();
            state = "ok";
            Map<UUID, Integer> n = count(s, now);
            write("boosters.txt", new BoosterList(lastOk, now, n).format());
            changed(now, n);
        } catch (Throwable e) {
            tracker.failure();
            String was = state;
            state = cause(e);
            if (!state.equals(was)) getLogger().warning("Booster check skipped, keeping the last list: " + state);
        }
    }

    /** How many boosts each booster has. A problem here never stops the normal check. */
    private Map<UUID, Integer> count(DiscordHook.Snapshot s, Map<UUID, String> now) {
        Map<UUID, Integer> n = new HashMap<>();
        Boosts b = boosts;
        if (b != null) {
            boolean save = false;
            String was = boostNews;
            try { save = DiscordHook.news(b); boostNews = "ok"; }
            catch (Throwable e) { boostNews = cause(e); if (!boostNews.equals(was)) getLogger().warning("New boosts can't be counted right now: " + boostNews); }
            for (var e : s.since().entrySet()) save |= b.settle(e.getKey(), e.getValue(), System.currentTimeMillis());
            if (save) write("boosts.txt", b.format());
        }
        now.forEach((u, d) -> { Long since = s.since().get(d); n.put(u, b == null || since == null ? counts.getOrDefault(u, 1) : b.count(d, since)); });
        return n;
    }

    // ------------------------------------------------------------ linking
    private void async(Runnable r) { if (!stopping && isEnabled()) Bukkit.getScheduler().runTaskAsynchronously(this, r); }
    private void main(Runnable r) { if (!stopping && isEnabled()) Bukkit.getScheduler().runTask(this, r); }
    private void lines(Player p, String key) { for (String l : getConfig().getStringList("link." + key)) say(p, l, null, null); }
    private void say(Player p, String l, String code, DiscordHook.Bot bot) { if (p.isOnline()) Chat.send(p, l.replace("{prefix}", getConfig().getString("messages.prefix", "")), code, bot); }

    private void onLinked(UUID u) {
        main(() -> {
            Player p = Bukkit.getPlayer(u);
            if (p != null) lines(p, "done");
            async(() -> {
                check(false);
                main(() -> { if (p != null && !isBooster(u)) lines(p, "boost"); });
            });
        });
    }

    private void onUnlinked(UUID u) {
        unlinked.add(u);
        main(() -> {
            if (told.remove(u.toString()) != null) saveTold();             // so they aren't told that their boost ended
            Player p = Bukkit.getPlayer(u);
            if (p != null) lines(p, "unlinked");
            async(() -> check(false));
        });
    }

    private void link(Player p) {
        long now = System.currentTimeMillis();
        Long last = linkUsed.get(p.getUniqueId());
        if (last != null && now - last < getConfig().getInt("link.cooldown-seconds") * 1000L) return;
        linkUsed.values().removeIf(t -> now - t > 600_000);
        linkUsed.put(p.getUniqueId(), now);
        if (role != Role.MAIN) { lines(p, "elsewhere"); return; }
        if (Bukkit.getPluginManager().getPlugin("DiscordSRV") == null) { lines(p, "not-ready"); return; }
        UUID u = p.getUniqueId();
        async(() -> {
            DiscordHook.Status s;
            try { s = DiscordHook.status(u); }
            catch (Throwable e) { main(() -> lines(p, "not-ready")); return; }
            if (s.boosting() && !isBooster(u)) check(false);
            main(() -> {
                if (!s.linked()) for (String l : getConfig().getStringList("link.steps")) say(p, l, s.code(), s.bot());
                else if (isBooster(u)) for (String l : getConfig().getStringList("link.linked-booster")) say(p, fill(l, count(u)), null, null);
                else lines(p, s.inDiscord() ? "linked" : "linked-not-in-discord");
            });
        });
    }

    private void remind(Player p) {
        if (role != Role.MAIN || !getConfig().getBoolean("link.reminder") || Bukkit.getPluginManager().getPlugin("DiscordSRV") == null) return;
        UUID u = p.getUniqueId();
        long day = System.currentTimeMillis() / 86_400_000L;
        if (reminded.getOrDefault(u, 0L) == day) return;
        Bukkit.getScheduler().runTaskLaterAsynchronously(this, () -> {
            try { if (stopping || !p.isOnline() || DiscordHook.linked(u)) return; } catch (Throwable e) { return; }
            if (Long.valueOf(day).equals(reminded.put(u, day))) return;
            reminded.values().removeIf(d -> d != day);
            StringBuilder b = new StringBuilder();
            reminded.forEach((k, d) -> b.append(k).append(' ').append(d).append('\n'));
            write("reminded.txt", b.toString());
            main(() -> say(p, String.valueOf(getConfig().getString("link.reminder-text")), null, null));
        }, 200L);
    }

    private void loadReminded() {
        String t = read("reminded.txt");
        if (t != null) for (String l : t.split("\n")) try { String[] a = l.split(" "); reminded.put(UUID.fromString(a[0]), Long.parseLong(a[1])); } catch (RuntimeException e) { /* a damaged line only means one extra reminder */ }
    }

    // ------------------------------------------------------------ hub + test server: read the copied list
    private void pull() {
        String t = read("synced.txt");
        if (t == null) { state = "synced.txt isn't here yet"; return; }
        if (t.equals(lastSynced)) return;
        BoosterList l = BoosterList.parse(t);
        if (l == null) { state = "synced.txt can't be read, keeping the last list"; return; }
        lastSynced = t;
        lastOk = l.updated;
        state = "ok";
        changed(l.boosters, l.counts);
    }

    private void changed(Map<UUID, String> now, Map<UUID, Integer> n) {
        boolean diff = !now.equals(list) || !n.equals(counts);
        counts = n;
        list = now;
        if (stopping || !isEnabled()) return;
        if (!diff && role != Role.MAIN) return;
        Bukkit.getScheduler().runTask(this, () -> {
            for (Player p : List.copyOf(Bukkit.getOnlinePlayers())) {
                update(p);
                if (role == Role.GATE && !allowed(p.getUniqueId())) p.kickPlayer(msg("gate", null));
            }
            if (diff && cosmetics != null) try { cosmetics.refresh(); } catch (Throwable e) { getLogger().warning("Cosmetics refresh failed: " + e); }
        });
    }

    // ------------------------------------------------------------ rewards (main thread)
    private void update(Player p) {
        int n = count(p.getUniqueId()), tier = tier(n);
        rank(p, n);
        if (role != Role.MAIN) return;
        String id = p.getUniqueId().toString();
        int was = told.getOrDefault(id, 0);
        if (tier != was) {
            if (tier == 0) told.remove(id); else told.put(id, tier);
            saveTold();
            if (tier == 0) send(p, getConfig().getString("messages.ended", ""));
            if (was == 0) for (String l : getConfig().getStringList("messages.active")) send(p, l);
            if (was < 2 && tier >= 2) send(p, getConfig().getString("messages.effects", ""));
            if (was < 3 && tier >= 3) send(p, getConfig().getString("messages.rank", ""));
        }
        if (n > 0) keys(p);
    }

    private void rank(Player p, int n) {
        if (luck == null) return;
        try {
            int t = getConfig().getBoolean("grant-rank", true) ? tier(n) : 0;
            if (luck.apply(p.getUniqueId(), t >= 3, t >= 2, getConfig().getString("rank", "vip"), getConfig().getStringList("permissions"))) p.updateCommands();
        } catch (Throwable e) { getLogger().warning("Couldn't update the booster rank for " + p.getName() + ": " + cause(e)); }
    }

    /** The key commands run once for every boost that hasn't been paid yet. */
    private void keys(Player p) {
        String d = list.get(p.getUniqueId());
        Boosts b = boosts;
        if (b == null || d == null || !getConfig().getBoolean("keys.enabled", true) || !tracker.confirmed(p.getUniqueId())) return;
        int owed = b.owed(d);
        if (owed == 0) return;
        long now = System.currentTimeMillis();
        if (p.getInventory().firstEmpty() < 0) {
            if (now - fullTold.getOrDefault(p.getUniqueId(), 0L) > 600_000) { fullTold.put(p.getUniqueId(), now); send(p, getConfig().getString("messages.full", "")); }
            return;
        }
        b.pay(d, owed);                                               // saved first: a crash can lose a payout, never repeat one
        if (!write("boosts.txt", b.format())) { b.pay(d, -owed); return; }
        int done = 0;
        for (int i = 0; i < owed; i++) {
            boolean ok = false;
            for (String c : getConfig().getStringList("keys.commands")) {
                try { if (Bukkit.dispatchCommand(Bukkit.getConsoleSender(), c.replace("{player}", p.getName()))) ok = true; else getLogger().warning("Unknown key command: " + c); }
                catch (Throwable e) { getLogger().warning("Key command failed: " + c + ": " + cause(e)); }
            }
            if (!ok) break;
            done++;
        }
        if (done < owed) { b.pay(d, done - owed); write("boosts.txt", b.format()); }
        if (done == 0) return;
        fullTold.remove(p.getUniqueId());
        getLogger().info("Booster keys given to " + p.getName() + " for " + done + " boost(s)");
        send(p, getConfig().getString("messages.keys", "").replace("{keys}", String.valueOf(done * getConfig().getInt("keys.per-boost", 2))));
    }

    @EventHandler(priority = EventPriority.MONITOR)
    public void onJoin(PlayerJoinEvent e) {
        Player p = e.getPlayer();
        rank(p, count(p.getUniqueId()));
        Bukkit.getScheduler().runTaskLater(this, () -> { if (p.isOnline()) update(p); }, 60L);
        remind(p);
    }

    // ------------------------------------------------------------ test server
    @EventHandler(priority = EventPriority.HIGH)
    public void onPreLogin(AsyncPlayerPreLoginEvent e) {
        if (role != Role.GATE || e.getLoginResult() != AsyncPlayerPreLoginEvent.Result.ALLOWED || allowed(e.getUniqueId())) return;
        e.disallow(AsyncPlayerPreLoginEvent.Result.KICK_OTHER, msg("gate", null));
    }

    private boolean allowed(UUID u) {
        if (isBooster(u)) return true;
        OfflinePlayer o = Bukkit.getOfflinePlayer(u);
        if (o.isOp() || o.isWhitelisted()) return true;
        try { return luck != null && luck.has(u, "finalityboosters.gate.bypass"); } catch (Throwable e) { return false; }
    }

    // ------------------------------------------------------------ commands
    @Override
    public boolean onCommand(CommandSender s, Command c, String label, String[] a) {
        if (c.getName().equalsIgnoreCase("link")) {
            if (s instanceof Player p) link(p); else s.sendMessage("Players only.");
            return true;
        }
        if (c.getName().equalsIgnoreCase("booster")) {
            if (!(s instanceof Player p)) { s.sendMessage("Players only. Use /boosters status"); return true; }
            if (cosmetics != null) { cosmetics.openMenu(p); return true; }
            String d = list.get(p.getUniqueId());
            if (d == null) for (String l : getConfig().getStringList("messages.status-off")) send(p, l);
            else send(p, fill(getConfig().getString("messages.status-on", ""), count(p.getUniqueId())));
            return true;
        }
        if (!s.hasPermission("finalityboosters.admin")) return true;
        switch (a.length == 0 ? "status" : a[0].toLowerCase()) {
            case "reload" -> {
                reloadConfig();
                if (role == Role.MAIN && boosts == null) loadBoosts();
                for (Player p : Bukkit.getOnlinePlayers()) { rank(p, 0); update(p); }
                s.sendMessage("FinalityBoosters reloaded. Changing the role or hub-cosmetics needs a restart.");
            }
            case "set" -> {
                int n;
                try { n = Integer.parseInt(a[2]); } catch (RuntimeException e) { s.sendMessage("Use: /boosters set <player> <boosts>"); return true; }
                if (role != Role.MAIN || boosts == null || n < 1 || n > 100) { s.sendMessage("That only works on Diamond, with 1 to 100 boosts."); return true; }
                OfflinePlayer o = Bukkit.getOfflinePlayerIfCached(a[1]);
                String d = o == null ? null : list.get(o.getUniqueId());
                if (d == null) { s.sendMessage(a[1] + " isn't a linked booster."); return true; }
                boosts.set(d, n, System.currentTimeMillis());
                write("boosts.txt", boosts.format());
                async(() -> check(false));
                s.sendMessage(a[1] + " now counts as " + n + " boosts. This changes the tier, not the keys.");
            }
            case "check" -> {
                Bukkit.getScheduler().runTaskAsynchronously(this, role == Role.MAIN ? this::check : this::pull);
                s.sendMessage("Checking now. Use /boosters status in a few seconds.");
            }
            default -> {
                s.sendMessage("FinalityBoosters: role " + role.name().toLowerCase() + ", boosters " + list.size() + ", LuckPerms " + (luck != null) + ", cosmetics " + (cosmetics != null));
                if (role == Role.MAIN) s.sendMessage("Discord: " + guild + ", linked accounts " + linked + ", keys " + (boosts == null ? "OFF (boosts.txt can't be read)" : "on") + ", counting " + boostNews);
                s.sendMessage("Last good check: " + (lastOk == 0 ? "never" : (System.currentTimeMillis() - lastOk) / 1000 + "s ago") + ", state: " + state);
                for (Player p : Bukkit.getOnlinePlayers()) {
                    String d = list.get(p.getUniqueId());
                    if (d != null) s.sendMessage(" - " + p.getName() + ": " + count(p.getUniqueId()) + " boosts");
                }
            }
        }
        return true;
    }

    @Override
    public List<String> onTabComplete(CommandSender s, Command c, String label, String[] a) {
        return c.getName().equalsIgnoreCase("boosters") && a.length == 1 && s.hasPermission("finalityboosters.admin")
            ? List.of("status", "check", "set", "reload").stream().filter(x -> x.startsWith(a[0].toLowerCase())).toList() : List.of();
    }

    private String fill(String l, int n) {
        int e = need("effects", 3), r = need("rank", 5);
        String next = n < e ? getConfig().getString("messages.next-effects", "") : n < r ? getConfig().getString("messages.next-rank", "") : getConfig().getString("messages.next-none", "");
        return l.replace("{next}", next.replace("{more}", String.valueOf(n < e ? e - n : r - n))).replace("{boosts}", String.valueOf(n));
    }

    // ------------------------------------------------------------ text and files
    private String msg(String k, String def) { return Text.color(String.valueOf(getConfig().getString("messages." + k, def)).replace("{prefix}", getConfig().getString("messages.prefix", ""))); }

    private void send(Player p, String l) {
        if (l == null || l.isEmpty()) return;
        p.sendMessage(Text.color(l.replace("{prefix}", getConfig().getString("messages.prefix", ""))));
    }

    private void loadBoosts() {
        File f = new File(getDataFolder(), "boosts.txt");
        try {
            if (f.exists()) { boosts = Boosts.parse(Files.readString(f.toPath())); return; }
            Boosts b = new Boosts();
            String old = read("payouts.yml");                         // from the monthly version
            if (old != null) for (String id : Payouts.discordIds(old)) b.alreadyPaid(id);
            boosts = b;
        } catch (Exception e) { boosts = null; getLogger().severe("boosts.txt can't be read, so booster keys are off until it's fixed: " + e); }
    }

    private void saveTold() { StringBuilder b = new StringBuilder(); told.forEach((u, n) -> b.append(u).append(' ').append(n).append('\n')); write("told.txt", b.toString()); }

    private String read(String n) {
        Path f = getDataFolder().toPath().resolve(n);
        try { return Files.exists(f) ? Files.readString(f) : null; } catch (IOException e) { return null; }
    }

    private synchronized boolean write(String n, String text) {
        try {
            Path d = getDataFolder().toPath(), t = d.resolve(n + ".tmp");
            Files.createDirectories(d);
            Files.write(t, text.getBytes(StandardCharsets.UTF_8));
            try { Files.move(t, d.resolve(n), StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING); }
            catch (AtomicMoveNotSupportedException e) { Files.move(t, d.resolve(n), StandardCopyOption.REPLACE_EXISTING); }
            return true;
        } catch (IOException e) { getLogger().severe("Couldn't save " + n + ": " + e); return false; }
    }

    private static String cause(Throwable e) {
        while (e.getCause() != null) e = e.getCause();
        return e instanceof IllegalStateException && e.getMessage() != null ? e.getMessage() : e.toString();
    }
}
