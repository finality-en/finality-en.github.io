package com.finality.boosters;

import github.scarsz.discordsrv.DiscordSRV;
import github.scarsz.discordsrv.api.Subscribe;
import github.scarsz.discordsrv.api.events.AccountLinkedEvent;
import github.scarsz.discordsrv.api.events.AccountUnlinkedEvent;
import java.util.UUID;
import java.util.function.Consumer;

/** Only loaded when DiscordSRV is installed. DiscordSRV calls these from its own threads, after its list has changed. */
public final class LinkEvents {
    private final Consumer<UUID> linked, unlinked;

    private LinkEvents(Consumer<UUID> linked, Consumer<UUID> unlinked) { this.linked = linked; this.unlinked = unlinked; }

    /** @return how to stop listening */
    static Runnable start(Consumer<UUID> linked, Consumer<UUID> unlinked) {
        LinkEvents l = new LinkEvents(linked, unlinked);
        DiscordSRV.api.subscribe(l);
        return () -> DiscordSRV.api.unsubscribe(l);
    }

    @Subscribe public void onLink(AccountLinkedEvent e) { if (e.getPlayer() != null) linked.accept(e.getPlayer().getUniqueId()); }

    @Subscribe public void onUnlink(AccountUnlinkedEvent e) { if (e.getPlayer() != null) unlinked.accept(e.getPlayer().getUniqueId()); }
}
