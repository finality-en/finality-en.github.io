package com.finality.boosters;

import github.scarsz.discordsrv.DiscordSRV;
import github.scarsz.discordsrv.dependencies.jda.api.JDA;
import github.scarsz.discordsrv.dependencies.jda.api.entities.Guild;
import github.scarsz.discordsrv.dependencies.jda.api.entities.Member;
import github.scarsz.discordsrv.dependencies.jda.api.entities.Message;
import github.scarsz.discordsrv.dependencies.jda.api.entities.TextChannel;
import github.scarsz.discordsrv.objects.managers.AccountLinkManager;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/** Only loaded when DiscordSRV is installed. */
final class DiscordHook {
    record Snapshot(Map<UUID, String> boosting, Map<String, Long> since, int linked, String guild, int boosts) {}

    record Bot(String name, String url) {}
    /** code and bot are set when the player isn't linked yet */
    record Status(boolean linked, boolean inDiscord, boolean boosting, String code, Bot bot) {}

    private static Guild guild() {
        DiscordSRV srv = DiscordSRV.getPlugin();
        if (srv == null || !DiscordSRV.isReady || srv.getAccountLinkManager() == null || srv.getJda() == null || srv.getJda().getStatus() != JDA.Status.CONNECTED || srv.getMainGuild() == null)
            throw new IllegalStateException("DiscordSRV isn't ready");
        return srv.getMainGuild();
    }

    /** Never on the main thread: linked accounts can live in a database. */
    static boolean linked(UUID u) {
        guild();
        return DiscordSRV.getPlugin().getAccountLinkManager().getDiscordId(u) != null;
    }

    /** Never on the main thread. A player keeps the same code until it's used, so typing /link twice can't break the first code. */
    static synchronized Status status(UUID u) {
        Guild g = guild();
        AccountLinkManager links = DiscordSRV.getPlugin().getAccountLinkManager();
        String id = links.getDiscordId(u);
        if (id != null) {
            Member m = g.getMemberById(id);
            return new Status(true, m != null, m != null && m.getTimeBoosted() != null, null, null);
        }
        String code = null;
        for (Map.Entry<String, UUID> e : new HashMap<>(links.getLinkingCodes()).entrySet()) if (u.equals(e.getValue())) code = e.getKey();
        if (code == null) code = links.generateCode(u);
        String name = g.getSelfMember().getEffectiveName().replaceAll("[<>&§\\\\{}]", "");
        return new Status(false, false, false, code, new Bot(name, "https://discord.com/users/" + DiscordSRV.getPlugin().getJda().getSelfUser().getId()));
    }

    /** @throws IllegalStateException with a readable reason if DiscordSRV can't be trusted right now */
    static Snapshot read() {
        DiscordSRV srv = DiscordSRV.getPlugin();
        if (srv == null || !DiscordSRV.isReady) throw new IllegalStateException("DiscordSRV is still starting");
        JDA jda = srv.getJda();
        if (jda == null || jda.getStatus() != JDA.Status.CONNECTED) throw new IllegalStateException("the bot isn't connected to Discord");
        Guild g = srv.getMainGuild();
        if (g == null) throw new IllegalStateException("the bot isn't in the Discord of DiscordSRV's main channel");
        if (!g.isLoaded()) throw new IllegalStateException("members aren't loaded (turn on Server Members Intent for the bot)");
        if (srv.getAccountLinkManager() == null) throw new IllegalStateException("linked accounts aren't loaded");
        Map<String, UUID> linked = new HashMap<>(srv.getAccountLinkManager().getLinkedAccounts());
        Map<UUID, String> out = new HashMap<>();
        Map<String, Long> since = new HashMap<>();
        linked.forEach((id, u) -> {
            if (id == null || u == null) return;
            Member m = g.getMemberById(id);
            if (m != null && m.getTimeBoosted() != null) { out.put(u, id); since.put(id, m.getTimeBoosted().toInstant().toEpochMilli()); }
        });
        return new Snapshot(out, since, linked.size(), g.getName(), g.getBoostCount());
    }

    /** Adds the boosts announced since the last look. Discord's announcements are the only place that shows how often someone boosted. @return true if anything is new */
    static boolean news(Boosts b) {
        TextChannel c = guild().getSystemChannel();
        if (c == null) throw new IllegalStateException("no System Messages Channel is set in Discord");
        if (!c.hasLatestMessage()) { if (!b.last().isEmpty()) return false; b.last(Long.toUnsignedString((System.currentTimeMillis() - 1420070400000L) << 22)); return true; }
        String newest = c.getLatestMessageId();
        if (b.last().isEmpty()) { b.last(newest); return true; }                    // first start: count from now on
        boolean any = false;
        for (int page = 0; page < 50 && Long.parseUnsignedLong(newest) > Long.parseUnsignedLong(b.last()); page++) {
            List<Message> l = new ArrayList<>(c.getHistoryAfter(b.last(), 100).complete().getRetrievedHistory());
            if (l.isEmpty()) { b.last(newest); return true; }
            l.sort(Comparator.comparingLong(m -> Long.parseLong(m.getId())));
            for (Message m : l) {
                switch (m.getType()) {
                    case GUILD_MEMBER_BOOST, GUILD_BOOST_TIER_1, GUILD_BOOST_TIER_2, GUILD_BOOST_TIER_3 -> {
                        String n = m.getContentRaw().trim();                        // empty, or the number when they boosted several times at once
                        b.add(new Boosts.Boost(m.getId(), m.getAuthor().getId(), (Long.parseLong(m.getId()) >> 22) + 1420070400000L, n.matches("[1-9]\\d?") ? Integer.parseInt(n) : 1));
                    }
                    default -> b.last(m.getId());
                }
            }
            any = true;
        }
        return any;
    }
}
