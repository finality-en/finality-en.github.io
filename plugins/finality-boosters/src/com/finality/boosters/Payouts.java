package com.finality.boosters;

import java.util.Set;
import java.util.TreeSet;

/** The old monthly payouts.yml, only read to see which Discord accounts already got keys. */
final class Payouts {
    static Set<String> discordIds(String text) {
        Set<String> out = new TreeSet<>();
        boolean in = false;
        for (String l : text.split("\n")) {
            if (!l.startsWith(" ")) in = l.startsWith("discord:");
            else if (in && l.contains(":")) { String id = l.substring(0, l.lastIndexOf(':')).trim().replace("'", ""); if (id.matches("\\d{15,21}")) out.add(id); }
        }
        return out;
    }
}
