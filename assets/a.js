/* Finality Network – shared script (Concept A): top bar, phone menu, footer, IP copy, helpers. */
(function () {
  const body = document.body;
  const R = body.dataset.root || "/";           // "/" while previewing, "/" when live
  const PAGE = body.dataset.page || "";
  const IP = "finalitymc.org", DISCORD = "https://discord.gg/finalitymc", STORE = "https://store.finalitymc.org/", SOON = !!(window.FSITE && FSITE.soon);
  const links = [["events", "Events", R + "events/"], ["updates", "Updates", R + "updates/"], ["players", "Players", R + "players/"],
    ["bans", "Bans", R + "bans/"], ["staff", "Staff", R + "staff/"], ["guide", "Guide", R + "guide/"]].filter((l) => !SOON || l[0] !== "players");   // stats + store open at launch
  const FN = window.FN = { R, IP, DISCORD, STORE };

  const nav = document.createElement("header");
  nav.className = "nav";
  nav.innerHTML = '<div class="w"><a class="logo" href="' + R + '"><img src="/img/finality-logo.png" alt="Finality SMP logo">FINALITY</a>' +
    '<nav class="links" aria-label="Main">' + links.map(([id, t, h]) => '<a href="' + h + '"' + (id === PAGE ? ' class="on"' : "") + '>' + t + '</a>').join("") + '</nav>' +
    '<div class="r"><a class="mc sm" href="' + DISCORD + '" target="_blank" rel="noopener">Discord</a>' + (SOON ? '' : '<a class="mc sm gold" href="' + STORE + '" target="_blank" rel="noopener">Store</a>') +
    '<button class="mc burger" aria-label="Menu"><span></span></button></div></div>';
  if (body.dataset.nav === "solid") nav.classList.add("solid");
  body.prepend(nav);
  const dr = document.createElement("div");
  dr.className = "drawer";
  dr.innerHTML = '<button class="mc sm x" aria-label="Close">✕</button>' + links.map(([, t, h]) => '<a class="mc" href="' + h + '">' + t + '</a>').join("") +
    '<a class="mc blurple" href="' + DISCORD + '" target="_blank" rel="noopener">Discord</a>' + (SOON ? '' : '<a class="mc gold" href="' + STORE + '" target="_blank" rel="noopener">Store</a>');
  body.append(dr);
  nav.querySelector(".burger").onclick = () => dr.classList.add("open");
  dr.addEventListener("click", (e) => { if (e.target.closest("a,.x")) dr.classList.remove("open"); });

  const ft = document.createElement("footer");
  ft.innerHTML = '<div class="w"><span>© ' + new Date().getFullYear() + ' Finality Network. Not affiliated with Mojang or Microsoft.</span><div class="links">' +
    links.map(([, t, h]) => '<a href="' + h + '">' + t + '</a>').join("") + '<a href="/classes/">Classes</a>' + (SOON ? '' : '<a href="' + STORE + '" target="_blank" rel="noopener">Store</a>') + '</div></div>';
  body.append(ft);

  if (window.FSITE && FSITE.view) { const v = document.createElement("a"); v.className = "mc sm gold pvw"; v.href = "?view=off"; v.textContent = "Previewing: " + (FSITE.view === "live" ? "live site" : "coming soon") + " · exit"; body.append(v); }

  FN.esc = (s) => String(s == null ? "" : s).replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
  FN.head = (u, s) => "https://mc-heads.net/avatar/" + encodeURIComponent(u) + "/" + (s || 32);
  FN.body = (u) => "https://mc-heads.net/body/" + encodeURIComponent(u) + "/240";
  FN.json = (p) => fetch(p + (p.includes("?") ? "&" : "?") + "v=" + Math.floor(Date.now() / 6e4)).then((r) => r.json());
  FN.date = (ms, long) => new Date(ms).toLocaleDateString("en-GB", { day: "numeric", month: long ? "long" : "short", year: long ? "numeric" : undefined });
  FN.ago = (ms) => { const s = (Date.now() - ms) / 1000; if (s < 60) return "just now"; const m = s / 60; if (m < 60) return Math.floor(m) + "m ago";
    const h = m / 60; if (h < 24) return Math.floor(h) + "h ago"; const d = h / 24; return d < 30 ? Math.floor(d) + "d ago" : FN.date(ms); };

  document.querySelectorAll("[data-copy]").forEach((b) => b.addEventListener("click", () => {
    (navigator.clipboard ? navigator.clipboard.writeText(IP) : Promise.resolve()).finally(() => { const t = b.textContent; b.textContent = "Copied!"; setTimeout(() => (b.textContent = t), 1500); });
  }));
  const on = document.querySelectorAll("[data-online]");
  if (on.length) fetch("https://api.mcsrvstat.us/3/" + IP).then((r) => r.json()).then((d) => on.forEach((e) => {
    if (d.online) e.textContent = "● " + d.players.online + " players online"; else { e.textContent = "● offline"; e.classList.add("off"); }
  })).catch(() => on.forEach((e) => (e.textContent = "● Java 1.21.11")));

  const ro = "IntersectionObserver" in window ? new IntersectionObserver((es) => es.forEach((e) => { if (e.isIntersecting) { e.target.classList.add("in"); ro.unobserve(e.target); } }), { threshold: 0.12 }) : null;
  FN.reveal = (root) => (root || document).querySelectorAll(".rv:not(.in)").forEach((e) => (ro ? ro.observe(e) : e.classList.add("in")));
  FN.reveal();
})();

// site stats (no cookies; see assets/t.js)
(function(){var s=document.createElement("script");s.src="/assets/t.js";s.defer=true;document.head.appendChild(s)})();
