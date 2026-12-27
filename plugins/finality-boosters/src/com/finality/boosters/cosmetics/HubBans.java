package com.finality.boosters.cosmetics;

import java.io.File;
import java.nio.file.Files;
import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashSet;
import java.util.Set;
import java.util.UUID;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Reads the ban lists FinalityHub already gets (plugins/FinalityHub/bans/*.json, copied from each server). Call off the main thread. */
final class HubBans {
    private static final Pattern ID = Pattern.compile("\"uuid\"\\s*:\\s*\"([0-9a-fA-F-]{36})\""), EXP = Pattern.compile("\"expires\"\\s*:\\s*\"([^\"]*)\"");
    private static final DateTimeFormatter F = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss Z");
    private volatile Set<UUID> banned = Set.of();

    boolean has(UUID id) { return banned.contains(id); }

    void load(File dir) {
        File[] fs = dir.listFiles((d, n) -> n.endsWith(".json"));
        if (fs == null) { banned = Set.of(); return; }
        Set<UUID> out = new HashSet<>();
        try { for (File f : fs) parse(Files.readString(f.toPath()), OffsetDateTime.now(), out); } catch (Exception e) { return; }   // half-written file: keep the last list
        banned = Set.copyOf(out);
    }

    static void parse(String json, OffsetDateTime now, Set<UUID> out) {
        for (String o : json.split("}")) {
            Matcher m = ID.matcher(o); if (!m.find()) continue;
            Matcher e = EXP.matcher(o);
            if (e.find()) try { if (!OffsetDateTime.parse(e.group(1), F).isAfter(now)) continue; } catch (Exception forever) { /* "forever" */ }
            try { out.add(UUID.fromString(m.group(1))); } catch (IllegalArgumentException bad) { /* skip */ }
        }
    }
}
