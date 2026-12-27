package com.finality.boosters;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.TreeMap;
import java.util.UUID;

/** The shared file: "# updated <ms>" then "uuid discordId boosts" lines. */
public final class BoosterList {
    public final long updated;
    public final Map<UUID, String> boosters;
    public final Map<UUID, Integer> counts;

    public BoosterList(long updated, Map<UUID, String> boosters, Map<UUID, Integer> counts) { this.updated = updated; this.boosters = Map.copyOf(boosters); this.counts = Map.copyOf(counts); }

    /** @return null if this isn't a complete, valid file (callers then keep the list they have) */
    public static BoosterList parse(String text) {
        if (text == null || !text.endsWith("\n")) return null;
        String[] lines = text.split("\n");
        String[] h = lines[0].trim().split("\\s+");
        if (h.length != 3 || !h[0].equals("#") || !h[1].equals("updated")) return null;
        Map<UUID, String> m = new LinkedHashMap<>();
        Map<UUID, Integer> n = new LinkedHashMap<>();
        try {
            long t = Long.parseLong(h[2]);
            for (int i = 1; i < lines.length; i++) {
                String l = lines[i].trim();
                if (l.isEmpty() || l.startsWith("#")) continue;
                String[] a = l.split("\\s+");
                if (a.length < 2 || a.length > 3 || a[0].length() != 36 || !a[1].matches("\\d{15,21}")) return null;
                m.put(UUID.fromString(a[0]), a[1]);
                n.put(UUID.fromString(a[0]), a.length == 3 ? Integer.parseInt(a[2]) : 1);
            }
            return new BoosterList(t, m, n);
        } catch (IllegalArgumentException e) { return null; }
    }

    public String format() {
        StringBuilder b = new StringBuilder("# updated ").append(updated).append('\n');
        new TreeMap<>(boosters).forEach((u, d) -> b.append(u).append(' ').append(d).append(' ').append(counts.getOrDefault(u, 1)).append('\n'));
        return b.toString();
    }
}
