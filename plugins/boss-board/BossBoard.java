package com.finality.bosses.util;

import com.finality.bosses.FinalityBosses;
import com.finality.bosses.boss.Boss;
import com.finality.bosses.boss.BossScheduler;
import github.scarsz.discordsrv.DiscordSRV;
import github.scarsz.discordsrv.dependencies.jda.api.EmbedBuilder;
import github.scarsz.discordsrv.dependencies.jda.api.entities.TextChannel;
import github.scarsz.discordsrv.dependencies.jda.api.exceptions.ErrorResponseException;
import java.io.File;
import java.nio.file.Files;
import java.time.LocalDateTime;
import java.time.ZonedDateTime;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import org.bukkit.Bukkit;
import org.bukkit.plugin.Plugin;

/** The boss channel holds ONE message: which boss is live, or when the next one is. It edits itself, nothing else is posted there. */
public final class BossBoard {
    record Next(String name, long at) {}

    private static boolean started, busy, cleaned;
    private static String shown = "";
    private static long retryAt;

    private BossBoard() {}

    /** true = this post was meant for the boss channel, so it's dropped. */
    public static boolean blocks(Plugin p, String channel) {
        return channel != null && !channel.isBlank() && channel.equals(p.getConfig().getString("discord.boss-channel", ""))
            && !channel.equals(p.getConfig().getString("discord.chat-channel", "")) && p.getConfig().getBoolean("discord.board", true);
    }

    public static void touch(FinalityBosses p) {
        if (!started) { started = true; Bukkit.getScheduler().runTaskTimer(p, () -> refresh(p), 100L, 200L); }
        refresh(p);
    }

    static String text(List<String> live, List<Next> next) {
        StringBuilder b = new StringBuilder();
        if (live.isEmpty()) b.append("### ⚫ No boss is live right now\n");
        else b.append("## 🔴 LIVE NOW: ").append(String.join(" + ", live)).append("\nJoin **Diamond SMP** and fight!\n");
        if (next.isEmpty()) return b.append("\n**Next boss:** not scheduled yet").toString();
        Next n = next.stream().min(java.util.Comparator.comparingLong(Next::at)).get();
        return b.append("\n⏰ **Next boss: ").append(n.name()).append("**\n<t:").append(n.at()).append(":F>\n<t:").append(n.at()).append(":R>").toString();
    }

    private static void refresh(FinalityBosses p) {
        try {
            BossScheduler main = p.scheduler();
            if (busy || System.currentTimeMillis() < retryAt || main == null || !main.discordOn() || !p.getConfig().getBoolean("discord.board", true)) return;
            Set<String> live = new LinkedHashSet<>();
            for (Boss b : p.manager().active()) if (!p.manager().isTest(b)) live.add(Text.strip(b.displayName()));
            List<BossScheduler> all = new ArrayList<>(p.extraSchedulers()); all.add(main);
            List<Next> next = new ArrayList<>();
            for (BossScheduler s : all) {
                ZonedDateTime from = LocalDateTime.parse(p.getConfig().getString("discord.board-start", "2027-01-01T18:00")).atZone(s.zone()), t = s.nextTarget();
                if (t != null && t.isBefore(from)) t = s.nextScheduled(from);
                if (t != null) next.add(new Next(Text.strip(s.bossName()), t.toEpochSecond()));
            }
            String text = text(new ArrayList<>(live), next);
            if (!text.equals(shown)) Discord.post(p, main.bossChannel(), text, !live.isEmpty());
        } catch (Throwable e) { later(p, e); }
    }

    private static void later(Plugin p, Throwable e) { retryAt = System.currentTimeMillis() + 60_000; busy = false; p.getLogger().warning("Boss status message not updated, trying again in a minute: " + e); }

    /** Separate so DiscordSRV's classes only load when it's installed. */
    private static final class Discord {
        static void post(Plugin p, String channel, String text, boolean live) throws Exception {
            TextChannel c = DiscordSRV.getPlugin().getJda().getTextChannelById(channel);
            if (c == null) throw new IllegalStateException("the bot can't see the boss channel");
            busy = true;
            if (!cleaned) { cleaned = true; clean(p, c); }
            File f = new File(p.getDataFolder(), "board-" + channel + ".txt");
            String id = f.isFile() ? Files.readString(f.toPath()).trim() : "";
            var embed = new EmbedBuilder().setColor(live ? 0xFF4F5E : 0x7FD8FF).setTitle("💀 Boss Status").setDescription(text).setFooter("Updates by itself. Times are in your timezone.").build();
            Runnable fresh = () -> c.sendMessageEmbeds(embed).queue(m -> {
                try { Files.writeString(f.toPath(), m.getId()); } catch (Exception e) { p.getLogger().warning("Couldn't save the boss message ID: " + e); }
                shown = text; busy = false;
            }, e -> later(p, e));
            if (id.isEmpty()) { fresh.run(); return; }
            // only a deleted message (10008) gets a new one, any other error just tries again later
            c.editMessageEmbedsById(id, embed).queue(m -> { shown = text; busy = false; },
                e -> { if (e instanceof ErrorResponseException x && x.getErrorCode() == 10008) fresh.run(); else later(p, e); });
        }

        /** Removes the old one-per-boss timer messages. */
        private static void clean(Plugin p, TextChannel c) {
            File[] fs = p.getDataFolder().listFiles((d, n) -> n.startsWith("data") && n.endsWith(".yml"));
            if (fs == null) return;
            for (File f : fs) {
                String id = org.bukkit.configuration.file.YamlConfiguration.loadConfiguration(f).getString("timer-message-id", "");
                if (id != null && id.matches("\\d{17,20}")) c.deleteMessageById(id).queue(x -> {}, x -> {});
            }
        }
    }
}
