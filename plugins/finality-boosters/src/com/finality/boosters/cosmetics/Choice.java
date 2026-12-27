package com.finality.boosters.cosmetics;

import java.util.Locale;

/** What one booster has switched on. One body effect at a time; trail and arrival are separate. */
record Choice(Body body, boolean trail, boolean arrival) {
    enum Body { NONE, HALO, WINGS, AURA }

    static final Choice DEFAULT = new Choice(Body.HALO, false, true), OFF = new Choice(Body.NONE, false, false);

    Choice toggle(Body b) { return new Choice(body == b ? Body.NONE : b, trail, arrival); }
    Choice toggleTrail() { return new Choice(body, !trail, arrival); }
    Choice toggleArrival() { return new Choice(body, trail, !arrival); }

    String save() { return body.name().toLowerCase(Locale.ROOT) + (trail ? ",trail" : "") + (arrival ? ",arrival" : ""); }

    static Choice parse(String s) {
        if (s == null || s.isBlank()) return DEFAULT;
        Body b = Body.NONE; boolean t = false, a = false;
        for (String w : s.toUpperCase(Locale.ROOT).split(",")) switch (w.trim()) {
            case "HALO" -> b = Body.HALO; case "WINGS" -> b = Body.WINGS; case "AURA" -> b = Body.AURA;
            case "TRAIL" -> t = true; case "ARRIVAL" -> a = true; default -> { }
        }
        return new Choice(b, t, a);
    }
}
