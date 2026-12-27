package com.finality.boosters.cosmetics;

import com.finality.boosters.cosmetics.Choice.Body;
import com.finality.boosters.cosmetics.Shapes.P;
import org.bukkit.Bukkit;
import org.bukkit.Color;
import org.bukkit.GameMode;
import org.bukkit.Location;
import org.bukkit.Material;
import org.bukkit.Particle;
import org.bukkit.configuration.ConfigurationSection;
import org.bukkit.configuration.file.YamlConfiguration;
import org.bukkit.entity.HumanEntity;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.HandlerList;
import org.bukkit.event.Listener;
import org.bukkit.event.inventory.ClickType;
import org.bukkit.event.inventory.InventoryClickEvent;
import org.bukkit.event.inventory.InventoryCloseEvent;
import org.bukkit.event.inventory.InventoryDragEvent;
import org.bukkit.event.player.PlayerJoinEvent;
import org.bukkit.event.player.PlayerQuitEvent;
import org.bukkit.inventory.Inventory;
import org.bukkit.inventory.InventoryHolder;
import org.bukkit.inventory.ItemFlag;
import org.bukkit.inventory.ItemStack;
import org.bukkit.inventory.meta.ItemMeta;
import org.bukkit.metadata.MetadataValue;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scheduler.BukkitTask;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.function.Predicate;

/** Booster-only hub cosmetics: halo, wings, aura, frost trail and an arrival effect, picked from a menu. */
public final class HubCosmetics implements Listener {
    static final String ICE = hex("7FD8FF"), PINK = hex("FF73FA"), GREY = "§7", WHITE = "§f";
    static final double RANGE_SQ = 32 * 32;
    static final long ARRIVAL_COOLDOWN_MS = 10 * 60_000L;
    static final int S_INFO = 4, S_HALO = 11, S_WINGS = 13, S_AURA = 15, S_TRAIL = 29, S_OFF = 31, S_ARRIVAL = 33, MENU_SIZE = 45;

    private final JavaPlugin plugin;
    private final Predicate<UUID> isBooster;
    private final Map<UUID, Choice> choices = new HashMap<>();
    private final Map<UUID, State> states = new HashMap<>();
    private final Map<UUID, Menu> menus = new HashMap<>();
    private final Map<UUID, Long> arrived = new HashMap<>(), clicked = new HashMap<>();
    private final Budget budget = new Budget();
    private final HubBans bans = new HubBans();
    private final Particle.DustOptions[][] dust = new Particle.DustOptions[Shapes.RGB.length][Shapes.SIZES.length];
    private final Object saveLock = new Object();
    private long tick, version, written = -1;
    private boolean dirty, warned;
    private volatile boolean on;
    private BukkitTask draw, slow;

    /** Per-player motion, only while online. */
    private static final class State { double x, y, z, mx, mz, body; int still = 99, burst = -1; boolean seen; }

    static final class Menu implements InventoryHolder {
        final UUID owner; Inventory inv; boolean unlocked;
        Menu(UUID owner) { this.owner = owner; }
        @Override public Inventory getInventory() { return inv; }
    }

    public HubCosmetics(JavaPlugin plugin, Predicate<UUID> isBooster) {
        this.plugin = plugin; this.isBooster = isBooster;
        for (int c = 0; c < dust.length; c++) for (int s = 0; s < Shapes.SIZES.length; s++) dust[c][s] = new Particle.DustOptions(Color.fromRGB(Shapes.RGB[c]), Shapes.SIZES[s]);
    }

    public void enable() {
        if (on) return;
        on = true; load();
        Bukkit.getPluginManager().registerEvents(this, plugin);
        draw = Bukkit.getScheduler().runTaskTimer(plugin, this::drawAll, 20L, 2L);
        File banDir = new File(plugin.getDataFolder().getAbsoluteFile().getParentFile(), "FinalityHub/bans");
        slow = Bukkit.getScheduler().runTaskTimerAsynchronously(plugin, () -> bans.load(banDir), 1L, 200L);
    }

    public void disable() {
        if (!on) return;
        on = false;
        if (draw != null) draw.cancel();
        if (slow != null) slow.cancel();
        HandlerList.unregisterAll(this);
        for (UUID id : new ArrayList<>(menus.keySet())) { Player p = Bukkit.getPlayer(id); if (p != null) p.closeInventory(); }
        menus.clear(); states.clear();
        if (dirty) { dirty = false; write(snapshot(), ++version); }
    }

    /** Booster list changed: redraw open menus. Particles already stop by themselves, isBooster is asked on every draw. */
    public void refresh() {
        for (Menu m : new ArrayList<>(menus.values())) fill(m);
    }

    // ------------------------------------------------------------------ drawing

    private void drawAll() {
        tick += 2; budget.reset();
        if (dirty && tick % 100 == 0) { dirty = false; String s = snapshot(); long v = ++version; Bukkit.getScheduler().runTaskAsynchronously(plugin, () -> write(s, v)); }
        List<Player> show = new ArrayList<>();
        for (Player p : Bukkit.getOnlinePlayers()) if (isBooster.test(p.getUniqueId())) { move(p); if (visible(p)) show.add(p); }
        int n = show.size();
        for (int i = 0; i < n; i++) {                       // start somewhere else each draw, so a full budget is shared fairly
            Player p = show.get((int) ((i + tick / 2) % n));
            try { drawOne(p, show); }
            catch (RuntimeException e) { if (!warned) { warned = true; plugin.getLogger().warning("Booster cosmetics: " + e); } }
        }
    }

    private void move(Player p) {
        State s = states.computeIfAbsent(p.getUniqueId(), k -> new State());
        Location l = p.getLocation(); double dx = l.getX() - s.x, dz = l.getZ() - s.z, d = dx * dx + dz * dz;
        boolean moving = s.seen && d > 0.0025 && d < 9;
        if (!s.seen) s.body = l.getYaw();
        s.body = Shapes.bodyYaw(s.body, l.getYaw(), moving);
        if (moving) { s.mx = dx; s.mz = dz; s.still = 0; } else s.still++;
        s.x = l.getX(); s.y = l.getY(); s.z = l.getZ(); s.seen = true;
    }

    private boolean visible(Player p) {
        if (p.isDead() || p.getGameMode() == GameMode.SPECTATOR || p.isInvisible() || bans.has(p.getUniqueId())) return false;
        for (MetadataValue v : p.getMetadata("vanished")) if (v.asBoolean()) return false;
        return true;
    }

    private void drawOne(Player p, List<Player> boosters) {
        State s = states.get(p.getUniqueId()); Choice c = choice(p.getUniqueId());
        int near = 0;
        for (Player o : boosters) if (o.getWorld() == p.getWorld() && dist(states.get(o.getUniqueId()), s) < 144) near++;
        double detail = Budget.detail(near); boolean flat = p.isGliding() || p.isSwimming(), sneak = p.isSneaking();
        List<P> body = List.of(), self = null;
        if (!flat) switch (c.body()) {
            case HALO -> { body = Shapes.halo(tick, detail); if (sneak) body = down(body, 0.3); }
            case WINGS -> { if (tick % 4 == 0) { body = Shapes.wings(tick, s.body, detail, false, sneak); self = Shapes.wings(tick, s.body, detail, true, sneak); } }
            case AURA -> { body = Shapes.aura(tick, detail, 9); self = Shapes.aura(tick, detail, 1.0); }   // nothing in front of their own eyes
            default -> { }
        }
        List<P> trail = c.trail() && s.still == 0 && !p.isFlying() ? Shapes.trail(tick, s.mx, s.mz, detail) : List.of();
        List<P> burst = List.of();
        if (s.burst >= 0) { burst = Shapes.burst(s.burst, detail); if (++s.burst >= Shapes.BURST_STEPS) s.burst = -1; }
        if (body.isEmpty() && trail.isEmpty() && burst.isEmpty()) return;
        for (Player v : p.getWorld().getPlayers()) {
            boolean me = v.getUniqueId().equals(p.getUniqueId());
            if (!me) { Location l = v.getLocation(); double dx = l.getX() - s.x, dy = l.getY() - s.y, dz = l.getZ() - s.z; if (dx * dx + dy * dy + dz * dz > RANGE_SQ || !v.canSee(p)) continue; }
            send(v, s, me && self != null ? self : body); send(v, s, trail); send(v, s, burst);
        }
    }

    private static double dist(State a, State b) { double dx = a.x - b.x, dz = a.z - b.z; return dx * dx + dz * dz; }
    private static List<P> down(List<P> in, double by) { List<P> o = new ArrayList<>(in.size()); for (P q : in) o.add(new P(q.x(), q.y() - by, q.z(), q.colour(), q.size())); return o; }

    private void send(Player v, State s, List<P> pts) {
        if (pts.isEmpty() || !budget.take(v.getUniqueId(), pts.size())) return;
        for (P q : pts) {
            double x = s.x + q.x(), y = s.y + q.y(), z = s.z + q.z();
            if (q.colour() == Shapes.SNOW) v.spawnParticle(Particle.SNOWFLAKE, x, y, z, 1, 0.05, 0.05, 0.05, 0.01);
            else v.spawnParticle(Particle.DUST, x, y, z, 1, 0, 0, 0, 0, dust[q.colour()][q.size()]);
        }
    }

    // ------------------------------------------------------------------ joining and leaving

    @EventHandler(priority = EventPriority.MONITOR)
    public void onJoin(PlayerJoinEvent e) {
        UUID id = e.getPlayer().getUniqueId();
        Bukkit.getScheduler().runTaskLater(plugin, () -> {      // after the hub has moved them to spawn
            Player p = Bukkit.getPlayer(id);
            if (on && p != null) arrive(p, System.currentTimeMillis());
        }, 30L);
    }

    void arrive(Player p, long now) {
        UUID id = p.getUniqueId();
        if (!isBooster.test(id) || !choice(id).arrival() || !visible(p)) return;
        Long last = arrived.get(id);
        if (last != null && now - last < ARRIVAL_COOLDOWN_MS) return;
        arrived.put(id, now); arrived.values().removeIf(t -> now - t > ARRIVAL_COOLDOWN_MS);
        states.computeIfAbsent(id, k -> new State()).burst = 0;
        String line = PINK + "✦ " + ICE + p.getName() + WHITE + " has landed. Thanks for boosting! " + PINK + "✦";
        for (Player v : p.getWorld().getPlayers()) v.sendMessage(line);
    }

    @EventHandler
    public void onQuit(PlayerQuitEvent e) { UUID id = e.getPlayer().getUniqueId(); states.remove(id); menus.remove(id); clicked.remove(id); }

    // ------------------------------------------------------------------ menu

    public void openMenu(Player p) {
        Menu m = new Menu(p.getUniqueId());
        m.inv = Bukkit.createInventory(m, MENU_SIZE, "§8Booster Cosmetics");
        fill(m); p.openInventory(m.inv); menus.put(p.getUniqueId(), m);
    }

    private void fill(Menu m) {
        boolean ok = m.unlocked = isBooster.test(m.owner); Choice c = ok ? choice(m.owner) : Choice.OFF;
        for (int i = 0; i < MENU_SIZE; i++) {
            boolean edge = i < 9 || i >= MENU_SIZE - 9 || i % 9 == 0 || i % 9 == 8;
            m.inv.setItem(i, edge ? item((i / 9 + i % 9) % 2 == 0 ? Material.LIGHT_BLUE_STAINED_GLASS_PANE : Material.PINK_STAINED_GLASS_PANE, " ", List.of(), false) : null);
        }
        m.inv.setItem(S_INFO, ok
            ? item(Material.NETHER_STAR, PINK + "§lBOOSTER COSMETICS", List.of(GREY + "Thanks for boosting Finality!", "", GREY + "Pick one body effect.", GREY + "The trail can be on as well."), true)
            : item(Material.NETHER_STAR, PINK + "§lBOOSTERS ONLY", howTo(), true));
        m.inv.setItem(S_HALO, effect(Material.DIAMOND, "Diamond Halo", "A ring of gems above your head", ok, c.body() == Body.HALO));
        m.inv.setItem(S_WINGS, effect(Material.FEATHER, "Booster Wings", "Ice and pink wings on your back", ok, c.body() == Body.WINGS));
        m.inv.setItem(S_AURA, effect(Material.AMETHYST_SHARD, "Pink Aura", "Two lights spiral around you", ok, c.body() == Body.AURA));
        m.inv.setItem(S_TRAIL, effect(Material.SNOWBALL, "Frost Trail", "Leave ice behind as you walk", ok, c.trail()));
        m.inv.setItem(S_ARRIVAL, effect(Material.FIREWORK_ROCKET, "Booster Arrival", "A burst and a chat line when you join", ok, c.arrival()));
        m.inv.setItem(S_OFF, ok ? item(Material.BARRIER, "§c§lALL OFF", List.of(GREY + "Turn everything off"), false) : item(Material.PINK_DYE, PINK + "§lHOW TO UNLOCK", howTo(), false));
    }

    private static List<String> howTo() {
        return List.of(GREY + "1. Boost " + ICE + "discord.gg/finalitymc" + GREY + " 3 times", GREY + "2. Join Diamond SMP", GREY + "3. Type " + ICE + "/link", "", GREY + "They unlock by themselves.");
    }

    private static ItemStack effect(Material mat, String name, String about, boolean ok, boolean lit) {
        String state = !ok ? "§c✖ Boosters only" : lit ? "§a✔ On " + GREY + "(click to turn off)" : GREY + "Off " + PINK + "(click to turn on)";
        return item(mat, (lit ? PINK : ICE) + "§l" + name, List.of(GREY + about, "", state), lit);
    }

    private static ItemStack item(Material mat, String name, List<String> lore, boolean glow) {
        ItemStack i = new ItemStack(mat); ItemMeta m = i.getItemMeta();
        if (m != null) { m.setDisplayName(name); m.setLore(lore); m.addItemFlags(ItemFlag.HIDE_ATTRIBUTES, ItemFlag.HIDE_ADDITIONAL_TOOLTIP); if (glow) m.setEnchantmentGlintOverride(true); i.setItemMeta(m); }
        return i;
    }

    @EventHandler(priority = EventPriority.HIGHEST)
    public void onClick(InventoryClickEvent e) {
        if (!(e.getInventory().getHolder() instanceof Menu m)) return;
        e.setCancelled(true);                                   // every click type, in both halves of the screen
        HumanEntity w = e.getWhoClicked(); ClickType t = e.getClick();
        if (!(w instanceof Player p) || !p.getUniqueId().equals(m.owner) || (t != ClickType.LEFT && t != ClickType.RIGHT)) return;
        press(p, m, e.getRawSlot(), System.currentTimeMillis());
    }

    void press(Player p, Menu m, int slot, long now) {
        if (slot != S_HALO && slot != S_WINGS && slot != S_AURA && slot != S_TRAIL && slot != S_ARRIVAL && slot != S_OFF) return;
        Long last = clicked.put(p.getUniqueId(), now);
        if (last != null && Math.abs(now - last) < 120) return;
        if (!isBooster.test(m.owner)) {
            if (m.unlocked) fill(m);
            p.sendMessage(PINK + "§lBOOSTER §8» " + WHITE + "Boost " + ICE + "discord.gg/finalitymc" + WHITE + " 3 times, then type " + ICE + "/link" + WHITE + " on Diamond SMP.");
            sound(p, "minecraft:block.note_block.bass", 0.8f); return;
        }
        Choice c = choice(m.owner);
        c = switch (slot) {
            case S_HALO -> c.toggle(Body.HALO); case S_WINGS -> c.toggle(Body.WINGS); case S_AURA -> c.toggle(Body.AURA);
            case S_TRAIL -> c.toggleTrail(); case S_ARRIVAL -> c.toggleArrival(); default -> Choice.OFF;
        };
        choices.put(m.owner, c); dirty = true; fill(m); sound(p, "minecraft:ui.button.click", 1.4f);
    }

    private static void sound(Player p, String s, float pitch) { p.playSound(p.getLocation(), s, 0.5f, pitch); }

    @EventHandler(priority = EventPriority.HIGHEST)
    public void onDrag(InventoryDragEvent e) { if (e.getInventory().getHolder() instanceof Menu) e.setCancelled(true); }

    @EventHandler
    public void onClose(InventoryCloseEvent e) { if (e.getInventory().getHolder() instanceof Menu m) menus.remove(m.owner, m); }

    // ------------------------------------------------------------------ saved choices

    Choice choice(UUID id) { return choices.getOrDefault(id, Choice.DEFAULT); }

    private File file() { return new File(plugin.getDataFolder(), "cosmetics.yml"); }

    private void load() {
        choices.clear(); File f = file();
        if (!f.exists()) return;
        YamlConfiguration y = new YamlConfiguration();
        try { y.load(f); }
        catch (Exception e) {
            plugin.getLogger().warning("cosmetics.yml couldn't be read, so everyone starts on the default. The old file is kept as cosmetics.yml.broken");
            try { Files.move(f.toPath(), Path.of(f.getPath() + ".broken"), StandardCopyOption.REPLACE_EXISTING); } catch (Exception ignored) { }
            return;
        }
        ConfigurationSection s = y.getConfigurationSection("players");
        if (s != null) for (String k : s.getKeys(false)) try { choices.put(UUID.fromString(k), Choice.parse(s.getString(k))); } catch (IllegalArgumentException bad) { /* skip */ }
    }

    private String snapshot() {
        YamlConfiguration y = new YamlConfiguration();
        choices.forEach((k, c) -> y.set("players." + k, c.save()));
        return y.saveToString();
    }

    /** Safe from any thread: an older save can never land on top of a newer one. */
    private void write(String text, long v) {
        synchronized (saveLock) {
            if (v <= written) return;
            try {
                Path f = file().toPath(), t = Path.of(f + ".tmp"); Files.createDirectories(f.getParent());
                Files.writeString(t, text); Files.move(t, f, StandardCopyOption.REPLACE_EXISTING); written = v;
            } catch (Exception e) { plugin.getLogger().warning("Couldn't save cosmetics.yml: " + e); }
        }
    }

    static String hex(String h) { StringBuilder b = new StringBuilder("§x"); for (char c : h.toCharArray()) b.append('§').append(c); return b.toString(); }
}
