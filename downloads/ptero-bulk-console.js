/* Finality: "Bulk" button next to the console input - send many commands at once.
   Uses the panel's own API (/api/client/servers/<id>/command) with your logged-in session, so the normal
   "send command" permission applies. Installed by install-ptero-bulk.sh; remove that <script> line to undo. */
(function () {
  if (window.__finalityBulk) return; window.__finalityBulk = true;
  const css = `
  .fbulk-btn{margin-left:8px;padding:0 14px;height:100%;min-height:38px;border:0;border-radius:4px;background:#3b82f6;color:#fff;font:600 13px/1 inherit;cursor:pointer;white-space:nowrap}
  .fbulk-btn:hover{background:#2563eb}
  .fbulk-bg{position:fixed;inset:0;background:rgba(0,0,0,.6);z-index:9999;display:flex;align-items:center;justify-content:center}
  .fbulk{width:min(720px,94vw);background:#1f2933;color:#e4e7eb;border-radius:8px;box-shadow:0 20px 50px rgba(0,0,0,.5);padding:20px;font:14px system-ui,sans-serif}
  .fbulk h3{margin:0 0 4px;font-size:18px}.fbulk p{margin:0 0 12px;color:#9aa5b1;font-size:12.5px}
  .fbulk textarea{width:100%;height:320px;box-sizing:border-box;background:#121820;color:#e4e7eb;border:1px solid #3e4c59;border-radius:4px;padding:10px;font:13px/1.45 ui-monospace,Consolas,monospace;resize:vertical;white-space:pre;overflow:auto}
  .fbulk-row{display:flex;align-items:center;gap:10px;margin-top:12px}
  .fbulk-row label{color:#9aa5b1;font-size:12.5px}.fbulk-row input{width:70px;background:#121820;color:#e4e7eb;border:1px solid #3e4c59;border-radius:4px;padding:6px}
  .fbulk-row .sp{flex:1}.fbulk-row button{padding:8px 16px;border:0;border-radius:4px;font-weight:600;cursor:pointer}
  .fbulk-go{background:#3b82f6;color:#fff}.fbulk-go:disabled{opacity:.5;cursor:default}.fbulk-no{background:#3e4c59;color:#e4e7eb}
  .fbulk-st{margin-top:10px;font:12.5px ui-monospace,Consolas,monospace;color:#9aa5b1;max-height:90px;overflow:auto;white-space:pre-wrap}`;
  const st = document.createElement('style'); st.textContent = css; document.head.appendChild(st);

  const serverId = () => (location.pathname.match(/^\/server\/([0-9a-f-]+)/i) || [])[1];
  const xsrf = () => decodeURIComponent((document.cookie.match(/(?:^|;\s*)XSRF-TOKEN=([^;]+)/) || [])[1] || '');
  const sleep = ms => new Promise(r => setTimeout(r, ms));
  const parse = t => t.split(/\r?\n/).map(l => l.trim()).filter(l => l && !l.startsWith('#')).map(l => l.replace(/^\/+/, ''));
  let last = '';
  try { last = localStorage.getItem('fbulk-last') || ''; } catch (e) {}

  async function send(id, command) {
    const r = await fetch(`/api/client/servers/${id}/command`, {
      method: 'POST', credentials: 'same-origin',
      headers: { 'Accept': 'application/json', 'Content-Type': 'application/json', 'X-Requested-With': 'XMLHttpRequest', 'X-XSRF-TOKEN': xsrf() },
      body: JSON.stringify({ command }),
    });
    if (r.status === 204 || r.ok) return null;
    let msg = 'HTTP ' + r.status;
    try { const j = await r.json(); msg = (j.errors && j.errors[0] && (j.errors[0].detail || j.errors[0].code)) || msg; } catch (e) {}
    return msg;
  }

  function open() {
    const id = serverId(); if (!id) return;
    const bg = document.createElement('div'); bg.className = 'fbulk-bg';
    bg.innerHTML = `<div class="fbulk"><h3>Bulk commands</h3>
      <p>One command per line. A leading / is fine, lines starting with # are skipped. Each line is sent to this server's console in order.</p>
      <textarea spellcheck="false" placeholder="rg flag __global__ -w world leaf-decay deny&#10;rg flag __global__ -w world fire-spread deny"></textarea>
      <div class="fbulk-row"><label>Delay between commands (ms)</label><input type="number" min="0" max="5000" step="50" value="250">
      <span class="fbulk-n" style="color:#9aa5b1;font-size:12.5px"></span><span class="sp"></span>
      <button class="fbulk-no" type="button">Close</button><button class="fbulk-go" type="button">Send</button></div>
      <div class="fbulk-st"></div></div>`;
    document.body.appendChild(bg);
    const ta = bg.querySelector('textarea'), go = bg.querySelector('.fbulk-go'), no = bg.querySelector('.fbulk-no'),
          dl = bg.querySelector('input'), n = bg.querySelector('.fbulk-n'), status = bg.querySelector('.fbulk-st');
    let running = false, stop = false;
    const count = () => { n.textContent = parse(ta.value).length + ' command(s)'; };
    ta.value = last; count(); ta.addEventListener('input', count); setTimeout(() => ta.focus(), 30);
    const close = () => { if (running) { stop = true; return; } bg.remove(); };
    no.onclick = close; bg.addEventListener('mousedown', e => { if (e.target === bg) close(); });
    document.addEventListener('keydown', function esc(e) { if (e.key === 'Escape' && document.body.contains(bg)) { close(); } if (!document.body.contains(bg)) document.removeEventListener('keydown', esc); });
    go.onclick = async () => {
      const cmds = parse(ta.value); if (!cmds.length) return;
      last = ta.value; try { localStorage.setItem('fbulk-last', last); } catch (e) {}
      running = true; stop = false; go.disabled = true; no.textContent = 'Stop'; status.textContent = '';
      let ok = 0, bad = 0; const wait = Math.max(0, +dl.value || 0);
      for (let i = 0; i < cmds.length && !stop; i++) {
        go.textContent = `Sending ${i + 1}/${cmds.length}`;
        const err = await send(id, cmds[i]);
        if (err) { bad++; status.textContent += `✘ ${cmds[i]}  -  ${err}\n`; if (/offline|not running|409|502/i.test(err)) { status.textContent += 'Server is offline - stopped.\n'; break; } }
        else ok++;
        if (wait) await sleep(wait);
      }
      status.textContent += `${stop ? 'Stopped. ' : ''}Sent ${ok} of ${cmds.length}${bad ? `, ${bad} failed` : ''}.`;
      running = false; go.disabled = false; go.textContent = 'Send'; no.textContent = 'Close';
    };
  }

  function inject() {
    if (!serverId()) return;
    const inp = document.querySelector('input[placeholder^="Type a command"]');
    if (!inp || inp.dataset.fbulk) return;
    inp.dataset.fbulk = '1';
    const b = document.createElement('button'); b.type = 'button'; b.className = 'fbulk-btn'; b.textContent = 'Bulk'; b.title = 'Send many commands at once';
    b.onclick = open;
    const holder = inp.parentElement;
    if (getComputedStyle(holder).display !== 'flex') { holder.style.display = 'flex'; holder.style.alignItems = 'stretch'; }
    inp.style.flex = '1';
    holder.appendChild(b);
  }
  new MutationObserver(inject).observe(document.documentElement, { childList: true, subtree: true });
  inject();
})();
