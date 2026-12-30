/* Season schedule. Reads data/season.json, which the Diamond server publishes, and fills in every page that uses it.
     data-season="list"          the whole schedule, grouped by day      data-season="next"   the next unlock, with a countdown
     data-when="<id>"            date and time (UK)                      data-day="<id>"      "Day 4"
     data-status="<id>"          Upcoming / Live now / Done badge        data-winners="<id>"  results, once there are any
     data-timer="<id>"           countdown to the start, then to the end
   The text already inside data-when and data-day stays if the file can't be loaded. Needs a.js first. */
(function () {
  const UK = "Europe/London", esc = FN.esc, all = (s) => document.querySelectorAll(s);
  const fmt = (o) => new Intl.DateTimeFormat("en-GB", Object.assign({ timeZone: UK }, o));
  const D = fmt({ weekday: "short", day: "numeric", month: "short" }), T = fmt({ hour: "2-digit", minute: "2-digit", hourCycle: "h23" });
  const time = (d) => T.format(d), date = (d) => D.format(d).replace(",", "");
  const when = (e) => date(e.s) + ", " + time(e.s) + (e.e ? (date(e.e) === date(e.s) ? " to " + time(e.e) : " until " + date(e.e) + ", " + time(e.e)) : "") + " UK";
  // Start and end decide the state, so the page stays right even if the server stops publishing.
  // The file only adds "cancelled", and results for an event that ended early (the Juggernaut was killed).
  const state = (e) => { const n = Date.now(); if (e.state === "cancelled") return "cancelled"; if (n < e.s) return "upcoming"; if (e.over) return "done"; return e.e && n >= e.e ? "done" : e.e ? "live" : "open"; };
  const LABEL = { upcoming: "Upcoming", live: "Live now", open: "Unlocked", done: "Finished", cancelled: "Cancelled" };
  const badge = (e) => { const s = state(e); return '<span class="sbadge ' + s + '">' + LABEL[s] + "</span>"; };
  // The server sends block icons we have no picture for, so each entry has its own picture here.
  const PIC = { launch: "diamond_sword", nether: "flint_and_steel", koth: "bell", kits: "chest_minecart", grave_lord: "ominous_trial_key", glacier: "glacier_blade", base_comp: "map", border_2: "compass", border_3: "compass", class_berserker: "iron_axe", class_thor: "trident", class_knight: "diamond_chestplate", astral: "astral_shard", class_assassin: "astral_dagger", evil_elf: "iron_sword", the_end: "elytra" };
  const icon = (e) => { const i = PIC[e.id] || String(e.icon || "").replace(/^minecraft:/, ""); return /^[a-z0-9_]+$/.test(i) ? "/img/items/" + i + ".png" : "/img/items/clock.png"; };
  const about = (e) => (e.kind === "border" && +e.blocks ? "The Overworld and Nether borders move out to " + (+e.blocks).toLocaleString("en-GB") + " blocks from the centre each way." : e.summary || "");
  const pad = (n) => String(n).padStart(2, "0");
  const left = (ms) => { let s = Math.max(0, Math.ceil(ms / 1000)); const d = Math.floor(s / 86400), h = Math.floor(s / 3600) % 24, m = Math.floor(s / 60) % 60; return (d ? d + "d " : "") + pad(h) + "h " + pad(m) + "m " + pad(s % 60) + "s"; };
  const PLACE = ["", "1st", "2nd", "3rd"];

  function winners(r) {
    return '<div class="wins">' + r.winners.map((w) => '<div><b class="p' + (+w.place || 0) + '">' + (PLACE[w.place] || "#" + (+w.place || "?")) + "</b>" +
      (w.uuid ? '<img src="' + FN.head(w.uuid, 32) + '" alt="" loading="lazy">' : "") + "<span><strong>" + esc(w.name) + "</strong>" + (w.score ? " · " + esc(w.score) : "") +
      (w.prize ? "<small>" + esc(w.prize) + "</small>" : "") + "</span></div>").join("") + "</div>";
  }

  function draw(data) {
    const E = data.entries, by = {}; E.forEach((e) => (by[e.id] = e)); window.FSEASON = by;
    const R = data.results || {}, has = (id) => R[id] && Array.isArray(R[id].winners) && R[id].winners.length;
    all("[data-when]").forEach((x) => { const e = by[x.dataset.when]; if (e) x.textContent = when(e); });
    all("[data-day]").forEach((x) => { const e = by[x.dataset.day]; if (e && e.day) x.textContent = "Day " + e.day; });
    all("[data-status]").forEach((x) => { const e = by[x.dataset.status]; x.innerHTML = e ? badge(e) : ""; });
    all("[data-winners]").forEach((x) => { const id = x.dataset.winners; const r = R[id]; x.innerHTML = (r && r.summary ? "<h4>Result</h4><p>" + esc(r.summary) + "</p>" : "") + (has(id) ? "<h4>Winners</h4>" + winners(r) : ""); });

    all('[data-season="list"]').forEach((x) => {
      const days = []; E.forEach((e) => { const k = date(e.s); let g = days.find((d) => d.k === k); if (!g) days.push(g = { k, day: e.day, list: [] }); g.list.push(e); });
      const today = date(new Date());
      x.innerHTML = days.map((g) => '<div class="sday' + (g.k === today ? " today" : "") + '"><div class="sd"><b>' + (g.day ? "Day " + (+g.day) : esc(g.k)) + "</b><span>" + (g.day ? esc(g.k) : "") + (g.k === today ? " · today" : "") + '</span></div><div class="sl">' +
        g.list.map((e) => '<div class="se ' + state(e) + '"><img src="' + icon(e) + '" alt="" loading="lazy"><div class="tx"><b>' + esc(e.name) + "</b>" + (about(e) ? "<span>" + esc(about(e)) + "</span>" : "") +
          (has(e.id) ? "<span>Winner: " + esc(R[e.id].winners[0].name) + "</span>" : "") + '</div><div class="tm">' + time(e.s) + (e.e && date(e.e) === date(e.s) ? "–" + time(e.e) : "") + "</div>" + badge(e) + "</div>").join("") + "</div></div>").join("");
    });
    all('[data-season="list"] img').forEach((i) => (i.onerror = () => { i.onerror = null; i.src = "/img/items/clock.png"; }));

    const boxes = all('[data-season="next"]'), timers = all("[data-timer]");
    let key = E.map(state).join();
    clearInterval(draw.t);
    const tick = () => {
      const now = E.map(state).join(); if (now !== key) return draw(data);          // something opened or ended: redraw
      const live = E.filter((e) => state(e) === "live"), next = E.find((e) => state(e) === "upcoming");
      boxes.forEach((x) => {
        const k = live.map((e) => e.id).join() + "|" + (next ? next.id : "");
        if (x.dataset.k !== k) { x.dataset.k = k; x.innerHTML = live.map((e) => '<div class="nxt live"><img src="' + icon(e) + '" alt=""><div><small>On now</small><b>' + esc(e.name) + '</b></div><span class="cdn" data-to="' + (+e.e) + '" data-w="ends in "></span></div>').join("") +
          (next ? '<div class="nxt"><img src="' + icon(next) + '" alt=""><div><small>Next</small><b>' + esc(next.name) + '</b></div><span class="cdn" data-to="' + (+next.s) + '" data-w="in "></span></div>' : ""); }
        x.querySelectorAll(".cdn").forEach((c) => (c.textContent = c.dataset.w + left(c.dataset.to - Date.now())));
      });
      timers.forEach((x) => { const e = by[x.dataset.timer], s = e && state(e); x.textContent = s === "upcoming" ? "Starts in " + left(e.s - Date.now()) : s === "live" ? "Ends in " + left(e.e - Date.now()) : ""; });
    };
    tick(); draw.t = setInterval(tick, 1000);
  }

  function clean(d) {
    const entries = (d.entries || []).map((e) => Object.assign({}, e, { s: new Date(e.start), e: e.end && new Date(e.end) > new Date(e.start) ? new Date(e.end) : null })).filter((e) => e.id && e.name && !isNaN(e.s) && !(e.e && isNaN(e.e)));
    const R = d.results || {}; entries.forEach((e) => (e.over = !!(e.e && R[e.id] && R[e.id].finished)));
    return { entries: entries.sort((a, b) => a.s - b.s), results: d.results || {} };
  }
  let last = ""; const x0 = document.querySelector('[data-season="list"]') ? decodeURIComponent(location.hash.slice(1)) : "";
  const load = () => FN.json("/data/season.json").then((d) => { const t = JSON.stringify(d); if (t === last) return; const c = clean(d); if (!c.entries.length) throw 0; const first = !last; last = t; draw(c);
    if (first && x0) { const el = document.getElementById(x0); if (el) el.scrollIntoView(); } });   // the list above pushed the linked event down
  load().catch(() => all('[data-season="list"]').forEach((x) => (x.innerHTML = '<div class="se"><div class="tx"><b>The schedule could not be loaded.</b><span>Refresh the page, or type /unlocks in game.</span></div></div>')));
  setInterval(() => load().catch(() => {}), 120000);   // new winners and times appear without a refresh
})();
