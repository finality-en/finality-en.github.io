package com.finality.boosters.cosmetics;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/** Hard limits on what goes out in one draw (every 2 ticks). A shape is sent whole or not at all, so nothing looks torn. */
final class Budget {
    static final int PER_VIEWER = 160, TOTAL = 2400;
    private final Map<UUID, Integer> used = new HashMap<>();
    private int total;

    void reset() { used.clear(); total = 0; }
    int total() { return total; }

    boolean take(UUID viewer, int n) {
        int u = used.getOrDefault(viewer, 0);
        if (n <= 0 || u + n > PER_VIEWER || total + n > TOTAL) return false;
        used.put(viewer, u + n); total += n; return true;
    }

    /** Detail for a booster with this many boosters (itself included) close by. */
    static double detail(int near) { return near <= 4 ? 1 : near <= 9 ? 0.6 : 0.35; }
}
