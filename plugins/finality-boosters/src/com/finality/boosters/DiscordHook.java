package com.finality.boosters;

import github.scarsz.discordsrv.DiscordSRV;
import github.scarsz.discordsrv.dependencies.jda.api.JDA;
import github.scarsz.discordsrv.dependencies.jda.api.entities.Guild;
import github.scarsz.discordsrv.dependencies.jda.api.entities.Member;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/** Only loaded when DiscordSRV is installed. */
final class DiscordHook {
    record Snapshot(Map<UUID, String> boosting, int linked, String guild, int boosts) {}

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
