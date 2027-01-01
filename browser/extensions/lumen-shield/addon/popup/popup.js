// Lunera Schutz: Menue am Schild in der Symbolleiste (wie shieldMenu in Lunera fuer Windows).
'use strict';
const SVG = {
  shield: '<path d="M12 3l7.5 2.8v5.6c0 4.4-3.1 8.3-7.5 9.3-4.4-1-7.5-4.9-7.5-9.3V5.8z"/>',
  shieldCheck: '<path d="M12 3l7.5 2.8v5.6c0 4.4-3.1 8.3-7.5 9.3-4.4-1-7.5-4.9-7.5-9.3V5.8z"/><path d="M8.8 12.2l2.2 2.2 4.3-4.6"/>',
  settings: '<circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 1 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 1 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 1 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z"/>',
  chart: '<path d="M4 20V10"/><path d="M10 20V4"/><path d="M16 20v-7"/><path d="M22 20H2"/>',
  reload: '<path d="M20.5 12a8.5 8.5 0 1 1-2.5-6"/><path d="M20.5 3.5v5h-5"/>'
};
const svg = n => `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">${SVG[n]}</svg>`;
const MODES = [['', 'Same as everywhere'], ['off', 'Off'], ['mild', 'Gentle'], ['normal', 'Normal'], ['strict', 'Strict']];
const label = m => (MODES.find(x => x[0] === m) || [0, 'Normal'])[1];
const $ = id => document.getElementById(id);
for (const el of document.querySelectorAll('.ic[data-i]')) el.innerHTML = svg(el.dataset.i);

let tab = null;
const ask = m => browser.runtime.sendMessage(m);

async function render() {
  [tab] = await browser.tabs.query({ active: true, currentWindow: true });
  const s = await ask({ t: 'state', tabId: tab ? tab.id : -1 });
  const off = s.mode === 'off';
  $('icon').innerHTML = svg(off ? 'shield' : 'shieldCheck');
  $('title').textContent = 'Protection for ' + (s.host || 'this page');
  $('status').textContent = !s.web ? 'Lunera blocks nothing on this page.'
    : off ? 'Off, nothing is blocked here' : label(s.mode) + ': ' + s.blocked + ' requests blocked';
  $('site-row').hidden = !s.web;
  $('hint').hidden = !s.web;
  $('hint').textContent = s.auto ? 'Relaxed automatically because the page did not load properly otherwise. Applies until restart unless you chose to keep it.'
    : 'If a page doesn’t load properly, set a gentler strength for this site only. All other sites stay as they are.';
  if (s.web) buildSeg($('seg'), s);
  $('reload').disabled = !s.web;
}

// Umschalter wie in den Lunera Einstellungen: ein Schieber gleitet zur Auswahl und laesst sich ziehen
function buildSeg(seg, s) {
  const thumb = document.createElement('span');
  thumb.className = 'thumb';
  const btns = MODES.map(([v, t]) => {
    const b = document.createElement('button');
    b.type = 'button';
    b.setAttribute('role', 'radio');
    b.dataset.v = v;
    b.textContent = t;
    return b;
  });
  seg.replaceChildren(thumb, ...btns);
  let cur = btns.find(b => b.dataset.v === (s.own || '')) || btns[0];
  const place = b => { thumb.style.left = b.offsetLeft + 'px'; thumb.style.width = b.offsetWidth + 'px'; };
  const mark = b => { for (const x of btns) { x.setAttribute('aria-checked', String(x === b)); x.tabIndex = x === b ? 0 : -1; } };
  mark(cur);
  seg.classList.add('drag');
  place(cur);
  requestAnimationFrame(() => seg.classList.remove('drag'));
  let busy = false;
  const choose = async b => {
    place(b);
    mark(b);
    if (busy || b === cur) return;
    busy = true;
    cur = b;
    await ask({ t: 'set-site', site: s.site, mode: b.dataset.v, tabId: tab ? tab.id : -1 });
    setTimeout(() => {
      if (tab) browser.tabs.reload(tab.id).catch(() => {});
      window.close();
    }, 260);
  };
  const at = x => btns.reduce((best, b) => Math.abs(b.offsetLeft + b.offsetWidth / 2 - x) < Math.abs(best.offsetLeft + best.offsetWidth / 2 - x) ? b : best);
  let down = null;
  seg.addEventListener('pointerdown', e => {
    if (busy || e.button !== 0) return;
    down = { id: e.pointerId, x: e.clientX, moved: false };
    seg.setPointerCapture(e.pointerId);
  });
  seg.addEventListener('pointermove', e => {
    if (!down || e.pointerId !== down.id) return;
    if (!down.moved && Math.abs(e.clientX - down.x) < 4) return;
    down.moved = true;
    seg.classList.add('drag');
    const r = seg.getBoundingClientRect();
    const x = Math.max(4 + thumb.offsetWidth / 2, Math.min(r.width - 4 - thumb.offsetWidth / 2, e.clientX - r.left));
    thumb.style.left = (x - thumb.offsetWidth / 2) + 'px';
  });
  const up = e => {
    if (!down || e.pointerId !== down.id) return;
    const r = seg.getBoundingClientRect();
    const b = at(e.clientX - r.left);
    down = null;
    seg.classList.remove('drag');
    choose(b);
  };
  seg.addEventListener('pointerup', up);
  seg.addEventListener('pointercancel', e => { if (down && e.pointerId === down.id) { down = null; seg.classList.remove('drag'); place(cur); } });
  seg.addEventListener('keydown', e => {
    const i = btns.indexOf(cur);
    const n = e.key === 'ArrowRight' ? i + 1 : e.key === 'ArrowLeft' ? i - 1 : -1;
    if (n < 0 || n >= btns.length) return;
    e.preventDefault();
    btns[n].focus();
    choose(btns[n]);
  });
}

$('settings').addEventListener('click', () => { ask({ t: 'settings' }).finally(() => window.close()); });
$('export').addEventListener('click', () => { ask({ t: 'export' }).catch(() => {}); window.close(); });
$('reload').addEventListener('click', () => { if (tab) browser.tabs.reload(tab.id).catch(() => {}); window.close(); });
render().catch(e => { $('status').textContent = 'Not available'; console.error(e); });
