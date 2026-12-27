/* Launch switch. data/site.json decides which version of the site shows:
     "auto" = coming soon until the launch time, then the full site by itself
     "soon" = coming soon, even after the launch time
     "live" = full site now
   Preview for admins: add ?view=live or ?view=soon to any address, ?view=off to stop. */
(function () {
  var S = null, V = "";
  try { S = JSON.parse(localStorage.getItem("fn-site") || "null"); } catch (e) {}
  try {
    var q = new URLSearchParams(location.search).get("view");
    if (q) { if (q === "live" || q === "soon") sessionStorage.setItem("fn-view", q); else sessionStorage.removeItem("fn-view"); }
    V = sessionStorage.getItem("fn-view") || "";
  } catch (e) {}
  if (!S || !S.launch) S = { mode: "auto", launch: "2027-01-01T18:00:00Z" };
  function soon(s) { var m = V || s.mode; return m === "live" ? false : m === "soon" ? true : Date.now() < Date.parse(s.launch); }
  var now = soon(S), d = document.documentElement;
  d.classList.toggle("soon", now);
  window.FSITE = { soon: now, view: V, mode: S.mode, launch: Date.parse(S.launch) };
  if (now && d.hasAttribute("data-live-only")) location.replace("/");
  fetch("/data/site.json?v=" + Math.floor(Date.now() / 6e4)).then(function (r) { return r.json(); }).then(function (n) {
    if (!n || !/^(auto|soon|live)$/.test(n.mode) || isNaN(Date.parse(n.launch))) return;
    var changed = n.mode !== S.mode || n.launch !== S.launch;
    if (!changed) return;
    try { localStorage.setItem("fn-site", JSON.stringify({ mode: n.mode, launch: n.launch })); if (!localStorage.getItem("fn-site")) return; } catch (e) { return; }
    if (soon(n) !== now || n.launch !== S.launch) location.reload();
  }).catch(function () {});
})();
