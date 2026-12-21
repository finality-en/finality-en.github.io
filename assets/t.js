/* Finality site stats: no cookies, no storage, no IPs kept. Add ?notrack=1 to any page to stop counting this browser (?notrack=0 undoes it). */
(function () {
  try {
    var q = new URLSearchParams(location.search);
    if (q.has("notrack")) { q.get("notrack") === "0" ? localStorage.removeItem("fn-notrack") : localStorage.setItem("fn-notrack", "1"); }
    if (localStorage.getItem("fn-notrack")) return;
  } catch (e) {}
  if (navigator.webdriver || location.hostname.indexOf("finalitymc.org") < 0) return;
  var URL_ = "https://store.finalitymc.org/_t/e";
  var pid = Array.from(crypto.getRandomValues(new Uint8Array(9)), function (b) { return "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"[b % 62]; }).join("");
  var acc = 0, since = document.visibilityState === "visible" ? Date.now() : 0;
  function send(o) {
    o.pid = pid;
    var b = JSON.stringify(o);
    try { if (navigator.sendBeacon && navigator.sendBeacon(URL_, new Blob([b], { type: "text/plain" }))) return; } catch (e) {}
    try { fetch(URL_, { method: "POST", body: b, keepalive: true, mode: "no-cors", headers: { "Content-Type": "text/plain" } }); } catch (e) {}
  }
  function take() { if (since) { acc += Date.now() - since; since = Date.now(); } var a = acc; acc = 0; return a; }
  send({ t: "pv", p: location.pathname, r: document.referrer, w: screen.width | 0 });
  setInterval(function () { if (document.visibilityState === "visible") send({ t: "hb", a: take() }); }, 15000);
  document.addEventListener("visibilitychange", function () {
    if (document.visibilityState === "hidden") { send({ t: "leave", a: take() }); since = 0; }
    else { since = Date.now(); send({ t: "hb", a: 0 }); }
  });
  addEventListener("pagehide", function () { if (since) send({ t: "leave", a: take() }); since = 0; });
  document.addEventListener("click", function (e) {
    var el = e.target.closest && e.target.closest("a,button,[data-copy],[role=tab],summary,[data-track]");
    if (!el) return;
    var label = el.getAttribute("data-track") || el.getAttribute("aria-label") || (el.innerText || el.textContent || "").trim() || (el.querySelector("img") && el.querySelector("img").alt) || el.tagName.toLowerCase();
    var href = "";
    if (el.tagName === "A" && el.href) { try { var u = new URL(el.href); href = u.host === location.host ? u.pathname + u.hash : u.host + u.pathname; } catch (x) {} }
    send({ t: "click", x: label.replace(/\s+/g, " ").slice(0, 60), h: href.slice(0, 120) });
  }, true);
})();
