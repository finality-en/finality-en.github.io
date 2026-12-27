package com.finality.boosters;

import java.lang.reflect.Method;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.bukkit.entity.Player;

/** Chat lines with clickable parts. Uses the MiniMessage built into Paper; if that ever fails, the same line is sent as plain text. */
final class Chat {
    private static final Pattern CODES = Pattern.compile("&#([0-9A-Fa-f]{6})|&([0-9a-fk-orA-FK-OR])");
    private static final Pattern INVITE = Pattern.compile("discord\\.gg/[A-Za-z0-9-]+");
    private static final Map<Character, String> NAMES = Map.ofEntries(Map.entry('0', "black"), Map.entry('1', "dark_blue"), Map.entry('2', "dark_green"), Map.entry('3', "dark_aqua"),
        Map.entry('4', "dark_red"), Map.entry('5', "dark_purple"), Map.entry('6', "gold"), Map.entry('7', "gray"), Map.entry('8', "dark_gray"), Map.entry('9', "blue"), Map.entry('a', "green"),
        Map.entry('b', "aqua"), Map.entry('c', "red"), Map.entry('d', "light_purple"), Map.entry('e', "yellow"), Map.entry('f', "white"), Map.entry('r', "white"),
        Map.entry('l', "b"), Map.entry('o', "i"), Map.entry('n', "u"), Map.entry('m', "st"), Map.entry('k', "obf"));

    /** @param bot may be null when the line has no {bot} */
    static void send(Player p, String line, String code, DiscordHook.Bot bot) {
        if (line == null || line.isEmpty()) return;
        try { rich(p, mini(line, code, bot)); } catch (Throwable e) { p.sendMessage(plain(line, code, bot)); }
    }

    static String plain(String line, String code, DiscordHook.Bot bot) {
        if (bot != null) line = line.replace("{bot}", bot.name() + " (" + bot.url() + ")");
        if (code != null) line = line.replace("{code}", code);
        return Text.color(line);
    }

    static String mini(String line, String code, DiscordHook.Bot bot) {
        line = line.replace("\\", "").replace("<", "").replace(">", "").replace("§", "");
        StringBuilder b = new StringBuilder(), open = new StringBuilder();
        Matcher m = CODES.matcher(line);
        while (m.find()) {
            String t = m.group(1) != null ? "#" + m.group(1) : NAMES.get(Character.toLowerCase(m.group(2).charAt(0)));
            boolean style = m.group(2) != null && "klmnoKLMNO".indexOf(m.group(2).charAt(0)) >= 0;
            String out = style ? "" : open.toString();               // a colour ends bold and the rest, as in normal colour codes
            if (style) open.insert(0, "</" + t + ">"); else open.setLength(0);
            m.appendReplacement(b, Matcher.quoteReplacement(out + "<" + t + ">"));
        }
        line = m.appendTail(b).toString();
        line = INVITE.matcher(line).replaceAll(r -> Matcher.quoteReplacement(click("open_url", "https://" + r.group(), "Click to open", r.group())));
        if (bot != null) line = line.replace("{bot}", click("open_url", bot.url(), "Click to message the bot", bot.name()));
        if (code != null) line = line.replace("{code}", click("copy_to_clipboard", code, "Click to copy", code));
        return line;
    }

    private static String click(String what, String value, String hover, String text) {
        return "<click:" + what + ":'" + value + "'><hover:show_text:'" + hover + "'>" + text + "</hover></click>";
    }

    private static Object mm;
    private static Method parse, send;

    private static synchronized void load() throws Exception {
        if (send != null) return;
        Class<?> c = Class.forName("net.kyori.adventure.text.minimessage.MiniMessage"), comp = Class.forName("net.kyori.adventure.text.Component");
        mm = c.getMethod("miniMessage").invoke(null);
        for (Method m : c.getMethods()) if (m.getName().equals("deserialize") && m.getParameterCount() == 1 && !m.getReturnType().equals(Void.TYPE)) parse = m;
        if (parse == null) throw new NoSuchMethodException("deserialize");
        send = Player.class.getMethod("sendMessage", comp);
    }

    private static void rich(Player p, String mini) throws Exception {
        load();
        send.invoke(p, parse.invoke(mm, mini));
    }
}
