package com.finality.boosters;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/** Every boost we've seen (from Discord's "just boosted the server" messages) and how many have been paid in keys. */
public final class Boosts {
    record Boost(String message, String user, long at, int n) {}
    private static final class Member { int base, paid, set = -1; long setAt; final List<long[]> seen = new ArrayList<>(); }
    private static final long SLACK = 300_000, SETTLE = 600_000;
    private final Map<String, Member> members = new TreeMap<>();
    private String last = "";                                   // newest message already counted

    public static Boosts parse(String text) {
        Boosts b = new Boosts();
        for (String raw : text.split("\n")) {
            String l = raw.trim();
            if (l.isEmpty() || l.startsWith("#")) continue;
            String[] a = l.split("\\s+");
            if (a[0].equals("last") && a.length == 2) { b.last = a[1]; continue; }
            if (a.length < 3 || !a[1].matches("\\d{15,21}")) throw new IllegalArgumentException("bad line: " + l);
            Member m = b.of(a[1]);
            switch (a[0] + a.length) {
                case "boost4" -> m.seen.add(new long[]{Long.parseLong(a[2]), Integer.parseInt(a[3])});
                case "base3" -> m.base = Integer.parseInt(a[2]);
                case "paid3" -> m.paid = Integer.parseInt(a[2]);
                case "set4" -> { m.set = Integer.parseInt(a[2]); m.setAt = Long.parseLong(a[3]); }
                default -> throw new IllegalArgumentException("bad line: " + l);
            }
        }
        return b;
    }

    public synchronized String format() {
        StringBuilder b = new StringBuilder("# Boosts per Discord account. Don't edit while the server is running.\n");
        if (!last.isEmpty()) b.append("last ").append(last).append('\n');
        members.forEach((id, m) -> {
            for (long[] s : m.seen) b.append("boost ").append(id).append(' ').append(s[0]).append(' ').append(s[1]).append('\n');
            if (m.base != 0) b.append("base ").append(id).append(' ').append(m.base).append('\n');
            if (m.set >= 0) b.append("set ").append(id).append(' ').append(m.set).append(' ').append(m.setAt).append('\n');
            if (m.paid != 0) b.append("paid ").append(id).append(' ').append(m.paid).append('\n');
        });
        return b.toString();
    }

    private Member of(String id) { return members.computeIfAbsent(id, k -> new Member()); }
    public synchronized String last() { return last; }
    public synchronized void last(String id) { last = id; }
    public synchronized void add(Boost x) { of(x.user()).seen.add(new long[]{x.at(), x.n()}); last = x.message(); }

    /** From the old monthly version: this booster already got keys for the boost they have now. */
    public synchronized void alreadyPaid(String id) { Member m = of(id); if (m.base == 0 && m.seen.isEmpty()) { m.base = 1; m.paid = 1; } }

    /** Boosting, but no message was seen (boosted before this version, or messages were off): counts as one. @return true if that's new */
    public synchronized boolean settle(String id, long since, long now) {
        Member m = members.get(id);
        if (now - since < SETTLE || m != null && (m.base > 0 || !m.seen.isEmpty())) return false;
        of(id).base = 1; return true;
    }

    /** Boosts since they started boosting (stopping completely starts again from 0). An admin's number replaces everything before it. */
    public synchronized int count(String id, long since) {
        Member m = members.get(id);
        if (m == null) return 1;
        boolean set = m.set >= 0 && m.setAt >= since - SLACK; int n = set ? m.set : 0;
        for (long[] s : m.seen) if (s[0] >= since - SLACK && (!set || s[0] > m.setAt)) n += (int) s[1];
        return Math.max(1, n);
    }

    public synchronized void set(String id, int n, long now) { Member m = of(id); m.set = n; m.setAt = now; }

    /** Boosts that haven't been paid in keys yet. */
    public synchronized int owed(String id) {
        Member m = members.get(id);
        if (m == null) return 0;
        int n = m.base - m.paid;
        for (long[] s : m.seen) n += (int) s[1];
        return Math.max(0, n);
    }

    public synchronized void pay(String id, int n) { of(id).paid += n; }
}
