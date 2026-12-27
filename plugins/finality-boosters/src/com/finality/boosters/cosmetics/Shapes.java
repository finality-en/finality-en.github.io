package com.finality.boosters.cosmetics;

import java.util.ArrayList;
import java.util.List;

/** Particle positions, relative to the player's feet. Pure maths, no Bukkit. Tick = server ticks. */
final class Shapes {
    /** Colours 0-4 run from ice blue to booster pink. */
    static final int ICE = 0, PINK = 4, WHITE = 5, SNOW = 6;
    static final int[] RGB = {0x7FD8FF, 0x9FC0FF, 0xBFA6FF, 0xDF8CFF, 0xFF73FA, 0xFFFFFF, 0xFFFFFF};
    static final float[] SIZES = {0.5f, 0.65f, 0.85f};

    /** size = index into SIZES. */
    record P(double x, double y, double z, int colour, int size) {}

    private Shapes() {}

    static int mix(double t) { return (int) Math.round(Math.max(0, Math.min(1, t)) * 4); }

    /** Keeps an even share of the points when detail drops, never fewer than min. */
    static int scale(int full, double detail, int min) { return Math.max(min, (int) Math.round(full * detail)); }

    /** A tilted ring over the head with four small diamonds riding on it. */
    static List<P> halo(long tick, double detail) {
        List<P> out = new ArrayList<>();
        double spin = tick * 0.07, r = 0.44, y0 = 2.14 + 0.035 * Math.sin(tick * 0.09);
        int n = scale(10, detail, 5);
        for (int i = 0; i < n; i++) {
            double a = spin * 0.6 + (tick / 2 % 3) * (2 * Math.PI / n / 3) + i * 2 * Math.PI / n;
            out.add(ring(a, r, y0, tick, mix(0.5 + 0.5 * Math.sin(a - spin * 0.6)), 0));
        }
        if (tick / 2 % 2 == 0) {                       // gems every other draw: they live long enough
            int g = detail >= 0.6 ? 4 : 2;
            for (int i = 0; i < g; i++) {
                double a = spin + i * 2 * Math.PI / g; P c = ring(a, r, y0, tick, WHITE, 0); int col = i % 2 == 0 ? ICE : PINK;
                out.add(new P(c.x, c.y + 0.12, c.z, WHITE, 0));
                double tx = -Math.sin(a) * 0.06, tz = Math.cos(a) * 0.06;
                if (detail >= 0.6) { out.add(new P(c.x + tx, c.y + 0.06, c.z + tz, col, 0)); out.add(new P(c.x - tx, c.y + 0.06, c.z - tz, col, 0)); }
            }
        }
        return out;
    }

    private static P ring(double a, double r, double y0, long tick, int col, int size) {
        double wob = tick * 0.025;
        return new P(Math.cos(a) * r, y0 + 0.055 * Math.cos(a - wob), Math.sin(a) * r, col, size);
    }

    /** Two strands climbing round the body, half a turn apart, ice on one and pink on the other. */
    static List<P> aura(long tick, double detail, double maxY) {
        List<P> out = new ArrayList<>();
        int per = scale(5, detail, 2);
        for (int s = 0; s < 2; s++) for (int i = 0; i < per; i++) {
            double h = (tick / 90.0 + i / (double) per) % 1.0, y = 0.08 + h * 1.95;
            if (y > maxY) continue;
            double a = h * 2.6 * Math.PI + tick * 0.035 + s * Math.PI, r = 0.62 + 0.14 * Math.sin(h * Math.PI);
            int col = h > 0.93 ? WHITE : s == 0 ? (i % 2 == 0 ? ICE : 1) : (i % 2 == 0 ? PINK : 3);
            out.add(new P(Math.cos(a) * r, y, Math.sin(a) * r, col, 1));
        }
        return out;
    }

    // One wing, drawn flat: u = out from the spine, v = up from the shoulder blades. Six curves: the leading edge, then five feathers.
    private static final double[][] CURVES = {
        {0.06, 0.02, 0.30, 0.78, 0.78, 0.86, 1.22, 0.66},   // leading edge
        {1.22, 0.66, 1.26, 0.40, 1.16, 0.14, 1.02, -0.02},  // tip feather
        {0.96, 0.64, 1.02, 0.30, 0.94, 0.00, 0.78, -0.20},
        {0.70, 0.60, 0.76, 0.22, 0.70, -0.14, 0.55, -0.38},
        {0.44, 0.44, 0.50, 0.08, 0.44, -0.26, 0.33, -0.52},
        {0.20, 0.22, 0.24, -0.06, 0.22, -0.32, 0.15, -0.58}};
    private static final int[] COUNT = {13, 6, 7, 7, 6, 5};

    /** Wings on the back. small = the version the wearer sees. */
    static List<P> wings(long tick, double yawDeg, double detail, boolean small, boolean sneaking) {
        List<P> out = new ArrayList<>();
        double yaw = Math.toRadians(yawDeg), fx = -Math.sin(yaw), fz = Math.cos(yaw), rx = -Math.cos(yaw), rz = -Math.sin(yaw);
        double flap = Math.sin(tick * 0.11), sweep = Math.toRadians(24 + 15 * flap), size = small ? 0.72 : 1.0, lift = 0.05 * flap;
        double base = sneaking ? 0.86 : 1.14, back = small ? 0.42 : 0.30, d = small ? Math.min(detail, 0.6) : detail;
        for (int c = 0; c < CURVES.length; c++) {
            int n = scale(COUNT[c], d, 2);
            for (int i = 0; i < n; i++) {
                double t = n == 1 ? 0.5 : i / (double) (n - 1);
                if (c > 0 && i == 0) t = 0.5 / n;      // don't double up on the leading edge
                double u = bez(CURVES[c], 0, t) * size, v = (bez(CURVES[c], 1, t) + lift * bez(CURVES[c], 0, t) * 2) * size;
                int col = c == 0 ? (i == n - 1 ? WHITE : mix(t * 0.8)) : (i == n - 1 ? WHITE : mix(0.15 + t * 0.95));
                double side = u * Math.cos(sweep), behind = back + u * Math.sin(sweep);
                for (int s = -1; s <= 1; s += 2)
                    out.add(new P(rx * side * s - fx * behind, base + v, rz * side * s - fz * behind, col, c == 0 ? 1 : 0));
            }
        }
        return out;
    }

    private static double bez(double[] c, int o, double t) {
        double m = 1 - t; return m * m * m * c[o] + 3 * m * m * t * c[o + 2] + 3 * m * t * t * c[o + 4] + t * t * t * c[o + 6];
    }

    /** Laid down where the player just was. mx/mz = last movement. */
    static List<P> trail(long tick, double mx, double mz, double detail) {
        List<P> out = new ArrayList<>();
        double len = Math.max(1e-6, Math.sqrt(mx * mx + mz * mz)), ux = mx / len, uz = mz / len, w = 0.20 * Math.sin(tick * 0.35);
        out.add(new P(-ux * 0.25 - uz * w, 0.10, -uz * 0.25 + ux * w, ICE, 2));
        out.add(new P(-ux * 0.25 + uz * w, 0.10, -uz * 0.25 - ux * w, PINK, 2));
        if (detail >= 0.6) out.add(new P(-ux * 0.35, 0.22 + 0.1 * Math.sin(tick * 0.9), -uz * 0.35, SNOW, 0));
        if (detail >= 0.9 && tick / 2 % 2 == 0) out.add(new P(-ux * 0.45 - uz * w * 1.6, 0.05, -uz * 0.45 + ux * w * 1.6, WHITE, 0));
        return out;
    }

    static final int BURST_STEPS = 9;

    /** Arrival: a ring that opens at the feet while a spiral shoots up. step 0..BURST_STEPS-1. */
    static List<P> burst(int step, double detail) {
        List<P> out = new ArrayList<>();
        double k = step / (double) (BURST_STEPS - 1), r = 0.3 + 1.5 * (1 - (1 - k) * (1 - k));
        int n = scale(14, detail, 7);
        for (int i = 0; i < n; i++) { double a = i * 2 * Math.PI / n + step * 0.12; out.add(new P(Math.cos(a) * r, 0.1 + 0.25 * k, Math.sin(a) * r, i % 2 == 0 ? ICE : PINK, 2)); }
        for (int s = 0; s < 3; s++) { double a = k * 3 * Math.PI + s * 2 * Math.PI / 3, q = 0.75 * (1 - 0.7 * k); out.add(new P(Math.cos(a) * q, 0.2 + 2.4 * k, Math.sin(a) * q, WHITE, 1)); }
        if (step == BURST_STEPS - 1) for (int i = 0; i < 6; i++) { double a = i * Math.PI / 3; out.add(new P(Math.cos(a) * 0.35, 2.65, Math.sin(a) * 0.35, SNOW, 0)); }
        return out;
    }

    /** The server only knows where the head looks. The body turns with it past 50 degrees, and lines up while moving. */
    static double bodyYaw(double body, double head, boolean moving) {
        double d = wrap(head - body);
        if (moving) return wrap(body + d * 0.45);
        if (d > 50) return wrap(head - 50);
        if (d < -50) return wrap(head + 50);
        return body;
    }

    static double wrap(double a) { a %= 360; if (a >= 180) a -= 360; if (a < -180) a += 360; return a; }
}
