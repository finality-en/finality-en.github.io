package com.finality.fairplay;

import java.io.File;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.bukkit.Bukkit;
import org.bukkit.GameMode;
import org.bukkit.Location;
import org.bukkit.OfflinePlayer;
import org.bukkit.World;
import org.bukkit.command.Command;
import org.bukkit.command.CommandSender;
import org.bukkit.configuration.file.YamlConfiguration;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.player.PlayerJoinEvent;
import org.bukkit.event.player.PlayerMoveEvent;
import org.bukkit.event.player.PlayerTeleportEvent;
import org.bukkit.event.weather.WeatherChangeEvent;
import org.bukkit.plugin.java.JavaPlugin;

public final class FairPlay extends JavaPlugin implements Listener {
    private File dataFile;
    private YamlConfiguration data;
    private Method getTeam, getName;
    private String zoneWorld;
    private double[] zone;
    private final List<String> bossOrder = new ArrayList<>();
    private boolean bossPending;
    private final Map<UUID, Long> told = new HashMap<>();

    @Override
    public void onEnable() {
        saveDefaultConfig();
        dataFile = new File(getDataFolder(), "data.yml");
        data = YamlConfiguration.loadConfiguration(dataFile);
        try {
            Class<?> t = Class.forName("com.booksaw.betterTeams.Team");
            getTeam = t.getMethod("getTeam", OfflinePlayer.class);
            getName = t.getMethod("getName");
        } catch (Throwable e) {
            getLogger().warning("BetterTeams not found, every player counts as their own team: " + e);
        }
        loadZone();
        Bukkit.getPluginManager().registerEvents(this, this);
        Bukkit.getScheduler().runTaskTimer(this, this::pushOut, 20L, 10L);
        Bukkit.getScheduler().runTaskLater(this, this::stopRain, 100L);
        getLogger().info("Ready. Hill zone: " + (zone == null ? "NOT FOUND" : zoneWorld) + ", teams: " + (getTeam != null));
    }

    private void loadZone() {
        zone = null;
        File f = new File(getDataFolder().getParentFile(), getConfig().getString("koth.zone-file", "AxKoth/koths/koth.yml"));
        try {
            YamlConfiguration y = YamlConfiguration.loadConfiguration(f);
            String[] a = y.getString("zone.location1", "").split(";"), b = y.getString("zone.location2", "").split(";");
            zoneWorld = a[0];
            zone = new double[]{n(a[1]), n(a[2]), n(a[3]), n(b[1]), n(b[2]), n(b[3])};
        } catch (Exception e) {
            getLogger().warning("Can't read the KOTH zone from " + f + ": " + e);
        }
    }

    private static double n(String s) { return Double.parseDouble(s); }

    private void stopRain() {
        for (String w : getConfig().getStringList("no-rain-worlds")) {
            World x = Bukkit.getWorld(w);
            if (x != null) { x.setStorm(false); x.setThundering(false); }
        }
    }

    // ------------------------------------------------------------ teams
    private String team(OfflinePlayer p) {
        if (getTeam == null || p == null) return null;
        try {
            Object t = getTeam.invoke(null, p);
            return t == null ? null : String.valueOf(getName.invoke(t));
        } catch (Throwable e) { return null; }
    }

    private String teamByName(String name) {
        Player p = Bukkit.getPlayerExact(name);
        return team(p != null ? p : Bukkit.getOfflinePlayer(name));
    }

    private void run(List<String> commands, String player) {
        for (String c : commands) {
            try { Bukkit.dispatchCommand(Bukkit.getConsoleSender(), c.replace("{player}", player)); }
            catch (Exception e) { getLogger().warning("Command failed: " + c + ": " + e.getMessage()); }
        }
    }

    private void say(String key, String team, String player, int place) {
        String m = getConfig().getString(key, "");
        if (m == null || m.isEmpty()) return;
        Bukkit.broadcastMessage(Rules.color(m.replace("{team}", team).replace("{player}", player).replace("{place}", String.valueOf(place))));
    }

    private void save() {
        try { data.save(dataFile); } catch (Exception e) { getLogger().warning("Can't save data.yml: " + e); }
    }

    // ------------------------------------------------------------ KOTH
    private boolean blockActive() {
        return getConfig().getBoolean("koth.enabled", true) && data.getLong("koth.until", 0L) > System.currentTimeMillis();
    }

    private boolean blocked(Player p) {
        if (data.getStringList("koth.players").contains(p.getUniqueId().toString())) return true;
        String t = data.getString("koth.team", "");
        return t != null && !t.isEmpty() && t.equals(team(p));
    }

    private void kothWin(String name) {
        Player p = Bukkit.getPlayerExact(name);
        String t = teamByName(name);
        String shown = t == null ? name : t;
        if (p != null && blockActive() && blocked(p)) {
            run(getConfig().getStringList("koth.back-to-back-rewards"), name);
            say("koth.messages.back-to-back", shown, name, 1);
        } else {
            run(getConfig().getStringList("koth.rewards"), name);
            if (getConfig().getBoolean("koth.enabled", true)) say("koth.messages.won", shown, name, 1);
        }
        List<String> ids = new ArrayList<>();
        if (p != null) ids.add(p.getUniqueId().toString());
        if (t != null) for (Player o : Bukkit.getOnlinePlayers())
            if (t.equals(team(o)) && !ids.contains(o.getUniqueId().toString())) ids.add(o.getUniqueId().toString());
        data.set("koth.team", t == null ? "" : t);
        data.set("koth.players", ids);
        data.set("koth.winner", name);
        data.set("koth.until", Rules.blockEnds(System.currentTimeMillis(), getConfig().getStringList("koth.times"),
            getConfig().getString("koth.timezone", "Europe/London"), getConfig().getInt("koth.koth-length-minutes", 130)));
        // let the winners finish the fight on the hill, the block starts a minute later
        data.set("koth.from", System.currentTimeMillis() + 60000L);
        save();
    }

    private boolean playing(Player p) { return p.getGameMode() == GameMode.SURVIVAL || p.getGameMode() == GameMode.ADVENTURE; }

    private boolean inZone(Location l) {
        return zone != null && l != null && l.getWorld() != null && l.getWorld().getName().equals(zoneWorld)
            && Rules.inside(zone, l.getX(), l.getY(), l.getZ());
    }

    private boolean stop(Player p) {
        return blockActive() && data.getLong("koth.from", 0L) <= System.currentTimeMillis() && playing(p) && blocked(p);
    }

    private void tell(Player p) {
        long now = System.currentTimeMillis();
        Long last = told.get(p.getUniqueId());
        if (last != null && now - last < 3000L) return;
        told.put(p.getUniqueId(), now);
        p.sendMessage(Rules.color(getConfig().getString("koth.messages.blocked", "")));
    }

    @EventHandler(priority = EventPriority.HIGH, ignoreCancelled = true)
    public void onMove(PlayerMoveEvent e) {
        if (e.getTo() == null || !inZone(e.getTo()) || inZone(e.getFrom()) || !stop(e.getPlayer())) return;
        e.setCancelled(true);
        tell(e.getPlayer());
    }

    @EventHandler(priority = EventPriority.HIGH, ignoreCancelled = true)
    public void onTeleport(PlayerTeleportEvent e) {
        if (e.getTo() == null || !inZone(e.getTo()) || !stop(e.getPlayer())) return;
        e.setCancelled(true);
        tell(e.getPlayer());
    }

    /** Anyone from the blocked team who is already on the hill gets nudged off it. */
    private void pushOut() {
        if (zone == null || !blockActive()) return;
        for (Player p : Bukkit.getOnlinePlayers()) {
            Location l = p.getLocation();
            if (!inZone(l) || !stop(p)) continue;
            double cx = (zone[0] + zone[3] + 1) / 2, cz = (zone[2] + zone[5] + 1) / 2;
            double dx = l.getX() - cx, dz = l.getZ() - cz, len = Math.sqrt(dx * dx + dz * dz);
            if (len < 0.1) { dx = 1; dz = 0; len = 1; }
            p.setVelocity(new org.bukkit.util.Vector(dx / len * 1.1, 0.35, dz / len * 1.1));
            tell(p);
        }
    }

    // ------------------------------------------------------------ boss
    private void bossHit(String name) {
        bossOrder.add(name);
        if (bossPending) return;
        bossPending = true;
        Bukkit.getScheduler().runTaskLater(this, this::bossPrizes, 20L);
    }

    private void bossPrizes() {
        List<String> win = Rules.prizeWinners(new ArrayList<>(bossOrder), this::teamByName, 3);
        bossOrder.clear();
        bossPending = false;
        if (win.isEmpty()) return;
        say("boss.messages.header", "", "", 0);
        for (int i = 0; i < win.size(); i++) {
            String p = win.get(i), t = teamByName(p);
            say("boss.messages.line", t == null ? "no team" : t, p, i + 1);
            Player on = Bukkit.getPlayerExact(p);
            if (on != null) { run(getConfig().getStringList("boss.prizes." + (i + 1)), p); continue; }
            String k = "pending." + Bukkit.getOfflinePlayer(p).getUniqueId();
            List<String> l = new ArrayList<>(data.getStringList(k));
            l.add(String.valueOf(i + 1));
            data.set(k, l);
            save();
        }
    }

    @EventHandler
    public void onJoin(PlayerJoinEvent e) {
        UUID id = e.getPlayer().getUniqueId();
        if (data.getStringList("pending." + id).isEmpty()) return;
        Bukkit.getScheduler().runTaskLater(this, () -> {
            Player p = Bukkit.getPlayer(id);
            List<String> l = data.getStringList("pending." + id);
            if (p == null || l.isEmpty()) return;
            data.set("pending." + id, null);
            save();
            p.sendMessage(Rules.color(getConfig().getString("boss.messages.saved", "")));
            for (String place : l) run(getConfig().getStringList("boss.prizes." + place), p.getName());
        }, 100L);
    }

    // ------------------------------------------------------------ weather
    @EventHandler(ignoreCancelled = true)
    public void onWeather(WeatherChangeEvent e) {
        if (e.toWeatherState() && getConfig().getStringList("no-rain-worlds").contains(e.getWorld().getName())) e.setCancelled(true);
    }

    // ------------------------------------------------------------ command
    @Override
    public boolean onCommand(CommandSender s, Command c, String label, String[] a) {
        if (!s.hasPermission("fairplay.admin")) return true;
        String x = a.length == 0 ? "status" : a[0].toLowerCase();
        if (x.equals("koth") && a.length > 1 && a[1].equalsIgnoreCase("clear")) {
            data.set("koth", null);
            save();
            s.sendMessage("KOTH block cleared.");
        } else if (x.equals("koth") && a.length > 1) {
            kothWin(a[1]);
        } else if (x.equals("boss") && a.length > 1) {
            bossHit(a[1]);
        } else if (x.equals("reload")) {
            reloadConfig();
            loadZone();
            stopRain();
            s.sendMessage("Fair Play reloaded.");
        } else {
            s.sendMessage("Teams linked: " + (getTeam != null) + " | hill zone: " + (zone != null ? "ok" : "NOT FOUND")
                + " | KOTH block: " + (blockActive() ? data.getString("koth.winner") + " [" + data.getString("koth.team") + "] until "
                + new java.util.Date(data.getLong("koth.until", 0L)) : "none"));
        }
        return true;
    }
}
