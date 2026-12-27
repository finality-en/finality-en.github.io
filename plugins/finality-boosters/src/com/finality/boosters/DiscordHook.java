package com.finality.boosters;

import github.scarsz.discordsrv.DiscordSRV;
import github.scarsz.discordsrv.dependencies.jda.api.JDA;
import github.scarsz.discordsrv.dependencies.jda.api.entities.Guild;
import github.scarsz.discordsrv.dependencies.jda.api.entities.Member;
import github.scarsz.discordsrv.objects.managers.AccountLinkManager;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/** Only loaded when DiscordSRV is installed. */
final class DiscordHook {
    record Snapshot(Map<UUID, String> boosting, int linked, String guild, int boosts) {}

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
        linked.forEach((id, u) -> {
            if (id == null || u == null) return;
            Member m = g.getMemberById(id);
            if (m != null && m.getTimeBoosted() != null) out.put(u, id);
        });
        return new Snapshot(out, linked.size(), g.getName(), g.getBoostCount());
    }
}
