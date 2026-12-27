package com.finality.boosters;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

final class Text {
    private static final Pattern HEX = Pattern.compile("&#([0-9A-Fa-f]{6})");

    static String color(String s) {
        Matcher m = HEX.matcher(s);
        StringBuilder b = new StringBuilder();
        while (m.find()) {
            StringBuilder h = new StringBuilder("§x");
            for (char c : m.group(1).toLowerCase().toCharArray()) h.append('§').append(c);
            m.appendReplacement(b, h.toString());
        }
        return m.appendTail(b).toString().replaceAll("&([0-9a-fk-orA-FK-OR])", "§$1");
    }

    static String in(long ms) {
        if (ms <= 0) return "now";
        long min = Math.max(1, ms / 60000), h = min / 60, d = h / 24;
        return d > 0 ? d + "d " + h % 24 + "h" : h > 0 ? h + "h " + min % 60 + "m" : min + "m";
    }
}
