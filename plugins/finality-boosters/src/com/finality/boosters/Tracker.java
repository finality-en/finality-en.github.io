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
    public boolean success(Map<UUID, String> seen, int linked, int missLimit, int emptyLimit) { return success(seen, linked, missLimit, emptyLimit, true); }

    /** @param count false for the extra checks right after someone links: they can add boosters but never count as a miss for others */
    public synchronized boolean success(Map<UUID, String> seen, int linked, int missLimit, int emptyLimit, boolean count) {
        if (linked == 0 && !active.isEmpty() && (!count || ++emptyRuns < emptyLimit)) { confirmed.clear(); return false; }
        if (linked > 0) emptyRuns = 0;
        // the same Discord account linked to a different player: the old player stops straight away
        active.entrySet().removeIf(e -> !seen.containsKey(e.getKey()) && seen.containsValue(e.getValue()));
        for (UUID u : new HashSet<>(active.keySet())) {
            if (!count || seen.containsKey(u)) continue;
            if (linked == 0 || misses.merge(u, 1, Integer::sum) >= missLimit) active.remove(u);
        }
        active.putAll(seen);
        misses.keySet().removeIf(u -> seen.containsKey(u) || !active.containsKey(u));
        confirmed.clear();
        confirmed.addAll(seen.keySet());
        return true;
    }

    /** The player unlinked their account: no waiting. */
    public synchronized void drop(UUID u) { active.remove(u); misses.remove(u); confirmed.remove(u); }

    public synchronized void failure() { confirmed.clear(); }

    public synchronized Map<UUID, String> active() { return Map.copyOf(active); }

    /** Seen boosting in the newest check (not just being kept on through a miss or a restart). Needed for keys. */
    public synchronized boolean confirmed(UUID u) { return confirmed.contains(u); }
}
