package com.finality.fairplay;

import java.time.LocalTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.function.Function;

/** Pure rules, no server code, so they can be tested on their own. */
public final class Rules {
    private Rules() {}

    /** Players in damage order -> prize winners, best player of each team only. */
    public static List<String> prizeWinners(List<String> order, Function<String, String> team, int places) {
        List<String> out = new ArrayList<>();
        Set<String> used = new HashSet<>();
        for (String p : order) {
            if (out.size() >= places) break;
            if (out.contains(p)) continue;
            String t = team.apply(p);
            if (t != null && !t.isEmpty() && !used.add(t)) continue;
            out.add(p);
        }
        return out;
    }

    /** When a block given at "now" ends: the next KOTH start + its length. */
    public static long blockEnds(long now, Collection<String> times, String zone, int lengthMinutes) {
        ZonedDateTime t = java.time.Instant.ofEpochMilli(now).atZone(ZoneId.of(zone));
        ZonedDateTime best = null;
        for (int d = 0; d < 2; d++)
            for (String s : times) {
                ZonedDateTime x = t.toLocalDate().plusDays(d).atTime(LocalTime.parse(s)).atZone(t.getZone());
                if (x.isAfter(t) && (best == null || x.isBefore(best))) best = x;
            }
        if (best == null) best = t.plusHours(12);
        return best.plusMinutes(lengthMinutes).toInstant().toEpochMilli();
    }

    /** Box check using whole blocks. {x1,y1,z1,x2,y2,z2} */
    public static boolean inside(double[] b, double x, double y, double z) {
        return b != null
            && x >= Math.min(b[0], b[3]) && x < Math.max(b[0], b[3]) + 1
            && y >= Math.min(b[1], b[4]) - 1 && y < Math.max(b[1], b[4]) + 1
            && z >= Math.min(b[2], b[5]) && z < Math.max(b[2], b[5]) + 1;
    }

    /** &#RRGGBB and & codes -> section codes */
    public static String color(String s) {
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("&#([0-9a-fA-F]{6})").matcher(s);
        StringBuilder r = new StringBuilder();
        while (m.find()) {
            StringBuilder h = new StringBuilder("\u00a7x");
            for (char c : m.group(1).toCharArray()) h.append('\u00a7').append(c);
            m.appendReplacement(r, h.toString());
        }
        m.appendTail(r);
        return r.toString().replaceAll("&([0-9a-fk-orA-FK-OR])", "\u00a7$1");
    }
}
