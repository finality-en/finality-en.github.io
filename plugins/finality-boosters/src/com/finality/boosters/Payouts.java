package com.finality.boosters;

import java.util.Map;
import java.util.TreeMap;
import java.util.UUID;

/** When each Discord account and each Minecraft account last got keys. Both must be due, so swapping accounts doesn't help. */
public final class Payouts {
    private final Map<String, Long> discord = new TreeMap<>(), uuid = new TreeMap<>();

    /** @throws IllegalArgumentException on anything unexpected, so a damaged file never looks like "nobody was paid" */
    public static Payouts parse(String text) {
        Payouts p = new Payouts();
        Map<String, Long> cur = null;
        for (String raw : text.split("\n")) {
            String l = raw.stripTrailing();
            if (l.isBlank() || l.startsWith("#")) continue;
            if (l.equals("discord:")) { cur = p.discord; continue; }
            if (l.equals("uuid:")) { cur = p.uuid; continue; }
            int c = l.lastIndexOf(':');
            if (cur == null || !l.startsWith("  ") || c < 0) throw new IllegalArgumentException("bad line: " + l);
            cur.put(l.substring(0, c).trim().replace("'", ""), Long.parseLong(l.substring(c + 1).trim()));
        }
        return p;
    }

    public synchronized String format() {
        StringBuilder b = new StringBuilder("# Last booster key payout, in epoch milliseconds. Don't edit while the server is running.\ndiscord:\n");
        discord.forEach((k, v) -> b.append("  '").append(k).append("': ").append(v).append('\n'));
        b.append("uuid:\n");
        uuid.forEach((k, v) -> b.append("  '").append(k).append("': ").append(v).append('\n'));
        return b.toString();
    }

    /** When they can next be paid (0 = never paid). */
    public synchronized long nextAt(String d, UUID u, long period) {
        long last = Math.max(discord.getOrDefault(d, 0L), uuid.getOrDefault(u.toString(), 0L));
        return last == 0 ? 0 : last + period;
    }

    public synchronized boolean due(String d, UUID u, long now, long period) { return now >= nextAt(d, u, period); }

    /** Records a payout and returns the undo for it. */
    public synchronized Runnable record(String d, UUID u, long now) {
        Long a = discord.put(d, now), b = uuid.put(u.toString(), now);
        return () -> {
            synchronized (this) {
                if (a == null) discord.remove(d); else discord.put(d, a);
                if (b == null) uuid.remove(u.toString()); else uuid.put(u.toString(), b);
            }
        };
    }
}
