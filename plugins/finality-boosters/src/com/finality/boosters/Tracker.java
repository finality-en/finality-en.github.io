package com.finality.boosters;

import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

/** Who counts as a booster. A failed check changes nothing; a booster has to be missing several checks in a row to be dropped. */
public final class Tracker {
    private final Map<UUID, String> active = new HashMap<>();
    private final Map<UUID, Integer> misses = new HashMap<>();
    private final Set<UUID> confirmed = new HashSet<>();
    private int emptyRuns;

    public Tracker(Map<UUID, String> saved) { active.putAll(saved); }

    /**
     * @param seen   uuid -> discord id of everyone boosting right now
     * @param linked how many linked accounts DiscordSRV has in total
     * @return true if the result was accepted
     */
    public synchronized boolean success(Map<UUID, String> seen, int linked, int missLimit, int emptyLimit) {
        if (linked == 0 && !active.isEmpty() && ++emptyRuns < emptyLimit) { confirmed.clear(); return false; }
        if (linked > 0) emptyRuns = 0;
        // the same Discord account linked to a different player: the old player stops straight away
        active.entrySet().removeIf(e -> !seen.containsKey(e.getKey()) && seen.containsValue(e.getValue()));
        for (UUID u : new HashSet<>(active.keySet())) {
            if (seen.containsKey(u)) continue;
            if (linked == 0 || misses.merge(u, 1, Integer::sum) >= missLimit) active.remove(u);
        }
        active.putAll(seen);
        misses.keySet().removeIf(u -> seen.containsKey(u) || !active.containsKey(u));
        confirmed.clear();
        confirmed.addAll(seen.keySet());
        return true;
    }

    public synchronized void failure() { confirmed.clear(); }

    public synchronized Map<UUID, String> active() { return Map.copyOf(active); }

    /** Seen boosting in the newest check (not just being kept on through a miss or a restart). Needed for keys. */
    public synchronized boolean confirmed(UUID u) { return confirmed.contains(u); }
}
