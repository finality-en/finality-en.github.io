/* Finality Network – shared site script: top bar, footer, IP copy, live status, helpers. */
(function () {
  const body = document.body;
  const ROOT = body.dataset.root || "/";          // "/new/" while this is a preview, "/" when live
  const PAGE = body.dataset.page || "";
  const IP = "finalitymc.org";
  const DISCORD = "https://discord.gg/tmEXFTuJkz";
  const STORE = "https://store.finalitymc.org/";

  window.FN = { ROOT, IP, DISCORD, STORE };

  // ---------- top bar ----------
  const links = [
    ["home", "Home", ROOT],
    ["updates", "Updates", ROOT + "updates/"],
    ["players", "Players", ROOT + "players/"],
    ["bans", "Bans", ROOT + "bans/"],
    ["guide", "Guide", ROOT + "guide/"],
  ];
  const nav = document.createElement("header");
  nav.className = "nav";
  nav.innerHTML =
    '<div class="wrap">' +
    '<a class="brand" href="' + ROOT + '"><img src="/img/finality-logo.png" alt="Finality logo" width="34" height="34">Finality</a>' +
    '<nav class="nav-links" aria-label="Main">' +
    links.map(([id, t, h]) => '<a href="' + h + '"' + (id === PAGE ? ' class="on" aria-current="page"' : "") + ">" + t + "</a>").join("") +
    "</nav>" +
    '<div class="nav-cta"><a class="btn btn-sm btn-discord" href="' + DISCORD + '" target="_blank" rel="noopener">Discord</a>' +
    '<a class="btn btn-sm btn-gold" href="' + STORE + '" target="_blank" rel="noopener">Store</a></div>' +
    '<button class="menu-btn" aria-label="Menu">☰</button></div>';
  body.prepend(nav);
  nav.querySelector(".menu-btn").addEventListener("click", () => nav.classList.toggle("open"));

  // ---------- footer ----------
  const foot = document.createElement("footer");
  foot.innerHTML =
    '<div class="wrap">' +
    '<div><a class="brand" href="' + ROOT + '" style="margin:0 0 10px"><img src="/img/finality-logo.png" alt="" width="34" height="34">Finality</a>' +
    '<p style="margin:0;max-width:330px">A Minecraft network with a SpearMace SMP, a Diamond SMP and 24/7 FFA. Free to play, fair anti-cheat, Java 1.21.11.</p></div>' +
    '<div><h5>Play</h5><a href="' + ROOT + '#servers">Servers</a><a href="' + ROOT + 'guide/">Guide</a><a href="/classes/">Classes</a><a href="/ffa/">FFA leaderboard</a></div>' +
    '<div><h5>Community</h5><a href="' + ROOT + 'updates/">Updates</a><a href="' + ROOT + 'players/">Player lookup</a><a href="' + ROOT + 'bans/">Ban list</a><a href="' + DISCORD + '" target="_blank" rel="noopener">Discord</a></div>' +
    '<div><h5>Store</h5><a href="' + STORE + '" target="_blank" rel="noopener">All servers</a><a href="' + STORE + 'spearmace/" target="_blank" rel="noopener">SpearMace SMP</a><a href="' + STORE + 'diamond/" target="_blank" rel="noopener">Diamond SMP</a></div>' +
    "</div>" +
    '<p class="legal">© ' + new Date().getFullYear() + " Finality Network. Not an official Minecraft product. Not approved by or associated with Mojang or Microsoft.</p>";
  body.append(foot);

  // ---------- IP copy (any .ip-box) ----------
  document.querySelectorAll("[data-copy-ip]").forEach((b) => {
    b.addEventListener("click", () => {
      const done = () => { const t = b.textContent; b.textContent = "Copied!"; b.classList.add("done"); setTimeout(() => { b.textContent = t; b.classList.remove("done"); }, 1600); };
      if (navigator.clipboard) navigator.clipboard.writeText(IP).then(done, done); else done();
    });
  });

  // ---------- live status (players online) ----------
  const statusEls = document.querySelectorAll("[data-status]");
  if (statusEls.length) {
    fetch("https://api.mcsrvstat.us/3/" + IP, { cache: "no-cache" })
      .then((r) => r.json())
      .then((d) => {
        statusEls.forEach((el) => {
          const dot = el.querySelector(".dot");
          const txt = el.querySelector("[data-status-text]");
          if (d && d.online) { if (txt) txt.textContent = (d.players ? d.players.online : 0) + " playing now"; }
          else { if (dot) dot.classList.add("off"); if (txt) txt.textContent = "Server offline"; }
        });
      })
      .catch(() => statusEls.forEach((el) => { const t = el.querySelector("[data-status-text]"); if (t) t.textContent = "Join now"; }));
  }

  // ---------- countdowns: <div class="countdown" data-to="2026-12-19T13:00:00Z"> ----------
  document.querySelectorAll(".countdown[data-to]").forEach((el) => {
    const to = Date.parse(el.dataset.to);
    const tick = () => {
      let s = Math.max(0, Math.floor((to - Date.now()) / 1000));
      if (s === 0) { el.innerHTML = '<span class="pill green">Open now</span>'; return; }
      const d = Math.floor(s / 86400), h = Math.floor(s / 3600) % 24, m = Math.floor(s / 60) % 60, sec = s % 60;
      el.innerHTML = [[d, "days"], [h, "hrs"], [m, "min"], [sec, "sec"]].map(([v, l]) => "<div><b>" + v + "</b><small>" + l + "</small></div>").join("");
      setTimeout(tick, 1000);
    };
    tick();
  });

  // ---------- reveal on scroll ----------
  const io = "IntersectionObserver" in window ? new IntersectionObserver((es) => es.forEach((e) => { if (e.isIntersecting) { e.target.classList.add("in"); io.unobserve(e.target); } }), { threshold: 0.12 }) : null;
  document.querySelectorAll(".reveal").forEach((el) => (io ? io.observe(el) : el.classList.add("in")));

  // ---------- helpers for pages ----------
  FN.head = (uuid, size) => "https://mc-heads.net/avatar/" + encodeURIComponent(uuid) + "/" + (size || 64);
  FN.body = (uuid) => "https://mc-heads.net/body/" + encodeURIComponent(uuid) + "/240";
  FN.esc = (s) => String(s == null ? "" : s).replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
  FN.ago = (ms) => {
    const s = Math.floor((Date.now() - ms) / 1000);
    if (s < 60) return "just now";
    const m = Math.floor(s / 60); if (m < 60) return m + "m ago";
    const h = Math.floor(m / 60); if (h < 24) return h + "h ago";
    const d = Math.floor(h / 24); if (d < 30) return d + "d ago";
    return new Date(ms).toLocaleDateString("en-GB", { day: "numeric", month: "short", year: "numeric" });
  };
  FN.date = (ms) => new Date(ms).toLocaleDateString("en-GB", { day: "numeric", month: "short", year: "numeric" });
  FN.json = (path) => fetch(path + (path.includes("?") ? "&" : "?") + "v=" + Math.floor(Date.now() / 60000)).then((r) => r.json());
})();
