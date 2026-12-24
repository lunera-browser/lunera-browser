// Lunera Vault – Hintergrund der Erweiterung. Läuft in Firefox (Gecko) und Chromium; `api` ist der gemeinsame Zugang.
//  • Nach dem Anmelden auf einer Webseite: „Passwort in Lunera Vault speichern?“ (bzw. aktualisieren)
//  • Registrierung / neues Passwort: starkes Passwort vorschlagen und in beide Felder eintragen
//  • Anmeldefelder: kleines Lunera-Symbol mit den passenden gespeicherten Anmeldungen – Auswahl füllt aus
// Alles nur, solange die Erweiterung angemeldet ist (Konto aus dem Lunera-Browser). Die Oberfläche liegt in einem
// geschlossenen Shadow-DOM, damit die Seite sie weder lesen noch verändern kann. Passwörter aus dem Tresor
// gelangen nur beim ausdrücklichen Ausfüllen in die Seite.

(() => {
  if (window.__luneraVaultContent) return;
  window.__luneraVaultContent = true;

  // ------------------------------------------------------------ Verbindung zum Hintergrund
  const send = msg => new Promise(resolve => {
    try {
      const api = globalThis.browser || chrome; const p = api.runtime.sendMessage(msg); if (p && p.then) p.then(r => resolve(r || {}), () => resolve({})); else api.runtime.sendMessage(msg, r => { void api.runtime.lastError; resolve(r || {}); });
    } catch { resolve({}); }   // Erweiterung neu geladen – Seite neu laden
  });

  let state = null;                 // { signedIn, locked, count, codes, theme }
  const TOP = window === window.top;
  const DOC = Math.random().toString(36).slice(2);
  const tracked = new Map();        // Eingabefeld → { kind: 'login' | 'new' | 'code', pw, icon }
  let ui = null;
  let T = {};                       // Texte in der Sprache der Oberfläche, kommen vom Hintergrund
  const learn = r => { if (r && r.texts) T = r.texts; return r; };
  let panelFor = null;              // Feld, zu dem die offene Auswahl gehört
  let filling = false;

  // Eingebettete Bereiche: Die Oberfläche steht immer im obersten Dokument, sonst könnte die äußere Seite sie verdecken.
  // Das geht nur, wenn alle Seiten darüber dieselbe Herkunft haben.
  let uiWin = window, uiDoc = document, foreign = false;
  const outer = () => { const l = []; for (let w = window; w !== uiWin; w = w.parent) { const f = w.frameElement; if (!f) throw new Error('Rahmen'); l.push(f); } return l; };
  try { if (!TOP) { uiDoc = window.top.document; uiWin = window.top; if (outer().some(f => f.ownerDocument.location.origin !== location.origin)) throw new Error('Rahmen'); } } catch { uiWin = window; uiDoc = document; foreign = true; }
  // Ecke des Rahmeninhalts in der Seite darüber
  function inner(f) {
    const r = f.getBoundingClientRect(), cs = getComputedStyle(f);
    return [r.left + f.clientLeft + parseFloat(cs.paddingLeft), r.top + f.clientTop + parseFloat(cs.paddingTop)];
  }
  function offset() {
    return outer().map(inner).reduce(([x, y], [a, b]) => [x + a, y + b], [0, 0]);
  }
  function rectOf(input) {
    const r = input.getBoundingClientRect(), [x, y] = TOP ? [0, 0] : offset();
    return { left: r.left + x, right: r.right + x, top: r.top + y, bottom: r.bottom + y, width: r.width, height: r.height };
  }
  // Liegt das Feld im Bild, auch in jedem Rahmen darüber
  function inView(input) {
    const r = input.getBoundingClientRect();
    let w = window, x = 0, y = 0;
    const on = () => r.bottom + y > 0 && r.top + y < w.innerHeight && r.right + x > 0 && r.left + x < w.innerWidth;
    if (!on()) return false;
    if (TOP) return true;
    for (const f of outer()) {
      const [fx, fy] = inner(f);
      x += fx; y += fy; w = w.parent;
      if (!on()) return false;
    }
    return true;
  }
  // Der Rahmen selbst ist sichtbar, deckend und unverzerrt, am Feld liegt nichts von außen darüber
  function frameSeen(input) {
    if (TOP) return true;
    try {
      const q = input && input.getBoundingClientRect();
      let x = q && q.left + q.width / 2, y = q && q.top + q.height / 2;
      return outer().every(f => {
        if (q) {
          const [fx, fy] = inner(f);
          x += fx; y += fy;
          if (f.getRootNode().elementsFromPoint(x, y).find(n => !ui || n !== ui.hostEl) !== f) return false;
        }
        const r = f.getBoundingClientRect();
        if (Math.abs(r.width - f.offsetWidth) > 1 || Math.abs(r.height - f.offsetHeight) > 1) return false;
        for (let n = f; n && n.nodeType !== 9; n = n.parentNode || n.host) {
          if (n.nodeType !== 1) continue;
          const cs = getComputedStyle(n);
          if (cs.opacity !== '1' || cs.visibility !== 'visible' || cs.filter !== 'none' || cs.clipPath !== 'none' || cs.maskImage !== 'none' || cs.mixBlendMode !== 'normal') return false;
        }
        return true;
      });
    } catch { return false; }
  }

  // ------------------------------------------------------------ Oberfläche (Shadow-DOM)
  const LOGO = '<svg viewBox="8 9 84 84" aria-hidden="true"><defs><mask id="llk" maskUnits="userSpaceOnUse" x="0" y="0" width="100" height="100"><rect width="100" height="100" fill="#fff"/><circle cx="50" cy="59" r="6.5" fill="#000"/><path d="M47.075,59 H52.925 L54.55,73 H45.45 Z" fill="#000" stroke="#000" stroke-width="2" stroke-linejoin="round"/></mask></defs><g fill="none" stroke="#fff" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"><path d="M34,46 V34 A15,15 0 0 1 47.5,19"/><path d="M66,46 V34 A15,15 0 0 0 52.5,19"/></g><path mask="url(#llk)" fill="#fff" d="M33,42 H67 A16,16 0 0 1 83,58 V72 A16,16 0 0 1 67,88 H33 A16,16 0 0 1 17,72 V58 A16,16 0 0 1 33,42 Z"/></svg>';

  const CSS = `
    :host {
      all: initial !important; display: block !important; position: fixed !important; left: 0 !important; top: 0 !important;
      width: 0 !important; height: 0 !important; z-index: 2147483647 !important;
    }
    :host::before, :host::after { content: none !important; display: none !important; }
    * { box-sizing: border-box; }
    .layer.off * { pointer-events: none !important; }
    .layer {
      all: initial; direction: ltr;
      --bg: #1c2229; --bg2: #262d35; --fg: #e8ecef; --mut: #a9b4bd;
      --bd: #343d46; --hov: #2b333c; --sh: 0 12px 32px rgba(0, 0, 0, .4);
      --tile: #3f4a52; --pri: #e8ecef; --on-pri: #1c2229;
      position: fixed; left: 0; top: 0; width: 0; height: 0;
      font: 13px/1.4 system-ui, sans-serif; color: var(--fg);
    }
    .layer.light {
      --bg: #ffffff; --bg2: #f2f4f5; --fg: #121a22; --mut: #55626d;
      --bd: #dbe0e4; --hov: #eaedef; --sh: 0 12px 32px rgba(18, 26, 34, .16);
      --pri: #121a22; --on-pri: #ffffff;
    }
    .icon {
      position: fixed; width: 22px; height: 22px; border-radius: 8px; border: 0; padding: 0; margin: 0; cursor: pointer;
      background: var(--tile); display: grid; place-items: center; transition: transform .12s;
    }
    .icon:hover { transform: scale(1.08); }
    .icon svg { width: 16px; height: 16px; display: block; }
    .sheet {
      position: fixed; background: var(--bg); color: var(--fg); border: 1px solid var(--bd); border-radius: 14px;
      box-shadow: var(--sh);
      animation: pop .14s ease-out;
    }
    .panel { width: 300px; max-width: calc(100vw - 16px); padding: 8px; max-height: 340px; overflow: auto; }
    .head { display: flex; align-items: center; gap: 8px; padding: 6px 8px 8px; font-weight: 600; font-size: 12.5px; }
    .logo { width: 20px; height: 20px; flex: none; border-radius: 8px; background: var(--tile); display: grid; place-items: center; }
    .logo svg { width: 15px; height: 15px; display: block; }
    .head .sub { margin-left: auto; color: var(--mut); font-weight: 400; font-size: 11.5px; }
    .item {
      display: flex; align-items: center; gap: 10px; width: 100%; border: 0; background: transparent; color: inherit;
      text-align: left; padding: 8px 10px; border-radius: 10px; cursor: pointer; font: inherit; margin: 0;
    }
    .item:hover, .item:focus-visible { background: var(--hov); outline: none; }
    .av {
      width: 28px; height: 28px; flex: none; border-radius: 10px; background: var(--bg2);
      display: grid; place-items: center; font-weight: 700; font-size: 12px;
    }
    .txt { min-width: 0; display: flex; flex-direction: column; }
    .txt b { font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .txt span { color: var(--mut); font-size: 12px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .hint { color: var(--mut); font-size: 12px; padding: 0 8px 6px; }
    .pw {
      font-family: ui-monospace, monospace; font-size: 12.5px; letter-spacing: .3px; word-break: break-all;
      padding: 8px 10px; margin: 0 4px 8px; border-radius: 10px; background: var(--bg2); border: 1px solid var(--bd);
    }
    .btns { display: flex; gap: 8px; justify-content: flex-end; padding: 2px 4px 4px; }
    .btn {
      border: 1px solid var(--bd); background: var(--bg2); color: inherit; font: inherit; font-weight: 600;
      padding: 7px 14px; border-radius: 10px; cursor: pointer; margin: 0;
    }
    .btn:hover { background: var(--hov); }
    .btn.primary { background: var(--pri); color: var(--on-pri); border-color: transparent; }
    .btn.primary:hover { opacity: .88; }
    .btn:focus-visible, .icon:focus-visible { outline: 2px solid var(--fg); outline-offset: 2px; }
    .empty { color: var(--mut); padding: 4px 10px 10px; }
    .field {
      display: block; width: 100%; font: inherit; color: var(--fg); background: var(--bg2); border: 1px solid var(--bd);
      border-radius: 10px; padding: 8px 10px; margin: 0;
    }
    .field:focus { outline: 2px solid var(--fg); outline-offset: 1px; }
    .prompt label { display: block; color: var(--mut); font-size: 12px; margin: 0 0 12px; }
    .prompt label .field { margin-top: 4px; font-size: 13px; }
    .never { display: block; border: 0; background: none; color: var(--mut); font: inherit; font-size: 12px; padding: 6px 0 0; margin: 6px 0 0; cursor: pointer; text-align: left; }
    .never:hover, .never:focus-visible { color: var(--fg); text-decoration: underline; outline: none; }
    .err { color: var(--fg); font-weight: 600; font-size: 12.5px; margin: 0 0 10px; }
    .prompt { top: 16px; right: 16px; width: 340px; max-width: calc(100vw - 32px); padding: 12px 14px 12px; }
    .prompt .head { padding: 0 0 8px; }
    .prompt h4 { margin: 0; font-size: 14.5px; font-weight: 650; }
    .prompt p { margin: 4px 0 12px; color: var(--mut); font-size: 12.5px; word-break: break-word; }
    .prompt .btns { padding: 0; }
    .toast { right: 16px; bottom: 16px; padding: 10px 14px; max-width: 340px; font-size: 12.5px; display: flex; gap: 10px; align-items: center; }
    @keyframes pop { from { opacity: 0; transform: translateY(-4px) scale(.98); } to { opacity: 1; transform: none; } }
  `;

  function el(tag, cls, text) {
    const e = document.createElement(tag);
    if (cls) e.className = cls;
    if (text !== undefined) e.textContent = text;
    return e;
  }
  function logo() { const l = el('span', 'logo'); l.innerHTML = LOGO; return l; }

  function isLight(theme) {
    if (theme === 'light') return true;
    if (theme === 'system') return matchMedia('(prefers-color-scheme: light)').matches;
    return false;
  }

  let dialogs = [];   // offene Dialoge der Seite, der zuletzt geöffnete am Ende
  const slotOf = n => {
    const root = n.nodeType === 1 && n.parentElement && shadowOf(n.parentElement);
    return n.assignedSlot || (root && [...root.querySelectorAll('slot')].find(s => s.assignedNodes().includes(n))) || null;
  };

  function ensureUi(theme) {
    if (!ui) {
      const hostEl = uiDoc.createElement('lunera-vault-ui');
      hostEl.style.cssText = 'all:initial!important;display:block!important;position:fixed!important;left:0!important;top:0!important;width:0!important;height:0!important;z-index:2147483647!important;';
      try { hostEl.popover = 'manual'; } catch { /* dann ohne oberste Ebene */ }
      const root = hostEl.attachShadow({ mode: 'closed' });
      try {
        const sheet = new uiWin.CSSStyleSheet();
        sheet.replaceSync(CSS);
        root.adoptedStyleSheets = [sheet];
      } catch {
        root.adoptedStyleSheets = [];
        root.appendChild(el('style', null, CSS));
      }
      const layer = el('div', 'layer');
      // Klicks in die Oberfläche nehmen dem Eingabefeld der Seite nicht den Fokus
      layer.addEventListener('mousedown', e => { if (!(e.target instanceof HTMLInputElement)) e.preventDefault(); });
      for (const t of ['keydown', 'keyup', 'keypress', 'input', 'change']) layer.addEventListener(t, e => e.stopPropagation());
      root.appendChild(layer);
      ui = { hostEl, root, layer, panel: null, prompt: null };
    }
    // Neben einem offenen Dialog der Seite wäre die Oberfläche nicht anklickbar
    let home = null;
    const open = [...uiDoc.querySelectorAll('dialog:modal')];
    dialogs = [...dialogs.filter(d => open.includes(d)), ...open.filter(d => !dialogs.includes(d))];
    const from = panelFor || [...tracked.keys()].find(i => i.isConnected);
    for (let n = uiDoc === document ? from : outer().at(-1); n && !home; n = slotOf(n) || n.parentNode || n.host) if (n.nodeType === 1 && n.matches('dialog:modal')) home = n;
    home ||= dialogs.at(-1) || uiDoc.documentElement;
    if (ui.hostEl.parentNode !== home) home.appendChild(ui.hostEl);
    raise(false);
    if (theme) ui.layer.classList.toggle('light', isLight(theme));
    return ui;
  }

  uiDoc.addEventListener('close', () => { if (ui && ui.hostEl.isConnected) ensureUi(); }, true);
  if (!TOP) addEventListener('pagehide', () => { closePanel(); if (ui) ui.hostEl.remove(); });

  // Oberste Ebene des Browsers: nichts auf der Seite liegt darüber, außer es kam danach dazu
  function raise(again) {
    try {
      if (again && ui.hostEl.matches(':popover-open')) ui.hostEl.hidePopover();
      if (!ui.hostEl.matches(':popover-open')) ui.hostEl.showPopover();
    } catch { /* ohne oberste Ebene */ }
  }

  // ------------------------------------------------------------ Schutz vor untergeschobenen Klicks
  // Die Seite darf die Auswahl weder verdecken, unsichtbar machen noch im letzten Moment unter den Zeiger schieben.
  const SEEN_MS = 450;
  const PLAIN = { opacity: '1', visibility: 'visible', filter: 'none', transform: 'none', scale: 'none', rotate: 'none', translate: 'none', zoom: '1',
    perspective: 'none', clipPath: 'none', maskImage: 'none', mixBlendMode: 'normal', contain: 'none', position: 'fixed', display: 'block' };
  const FULL = { transition: 'none', display: 'block', visibility: 'visible', position: 'fixed', inset: '0', margin: '0', width: '100vw', height: '100vh',
    'max-width': 'none', 'max-height': 'none', 'min-width': '0', 'min-height': '0', transform: 'none', scale: 'none', rotate: 'none', translate: 'none', zoom: '1',
    'clip-path': 'none', clip: 'auto', 'mask-image': 'none', 'border-radius': '0', 'pointer-events': 'auto' };
  const shadowOf = e => { try { return e.openOrClosedShadowRoot || (globalThis.chrome && chrome.dom && chrome.dom.openOrClosedShadowRoot(e)) || e.shadowRoot; } catch { return e.shadowRoot; } };
  function topLayers(root = uiDoc, out = []) {
    for (const e of root.querySelectorAll('*')) {
      if (ui && e === ui.hostEl) continue;
      if (e.matches(':popover-open, :modal, :fullscreen')) out.push(e);
      const s = shadowOf(e);
      if (s) topLayers(s, out);
    }
    return out;
  }
  // Vorübergehend gesetzte Stile. Danach steht das Attribut wieder genau wie zuvor da, ohne Übergang und an derselben Rollstelle
  function withStyle(e, css, fn) {
    const old = e.getAttribute('style'), top = e.scrollTop, left = e.scrollLeft;
    const back = () => { if (old === null) e.removeAttribute('style'); else e.setAttribute('style', old); };
    for (const [k, v] of Object.entries(css)) e.style.setProperty(k, v, 'important');
    try { return fn(); } finally {
      back();
      e.style.setProperty('transition', 'none', 'important');
      e.getBoundingClientRect();
      if (e.scrollTop !== top) e.scrollTop = top;
      if (e.scrollLeft !== left) e.scrollLeft = left;
      back();
    }
  }
  // 'below', 'above' oder 'ask' (nicht messbar): Liegt x unter der Auswahl? elementFromPoint übergeht Ebenen mit pointer-events: none, deshalb wird x kurz flächig und anklickbar
  function isBelow(x, points) {
    return withStyle(x, FULL, () => {
      if (!points.every(([l, t]) => atPoint(l, t) === ui.hostEl)) return 'above';
      for (let n = ui.hostEl; n; n = n.parentNode || n.host) if (n === x) return 'below';
      // Gegenprobe: Lässt sich x gar nicht treffen (z. B. inert), ist seine Lage unbekannt
      ui.layer.classList.add('off');
      try {
        return points.every(([l, t]) => x.getRootNode().elementsFromPoint(l, t).some(e => x.contains(e))) ? 'below' : 'ask';
      } finally { ui.layer.classList.remove('off'); }
    });
  }
  const atPoint = (x, y) => ui.hostEl.getRootNode().elementFromPoint(x, y);
  function inTransition() {
    if (uiDoc.activeViewTransition) return true;
    return uiDoc.getAnimations().some(a => a.effect && String(a.effect.pseudoElement || '').startsWith('::view-transition'));
  }
  // Filter und Verformungen auf dem Wurzelelement wirken auch auf die oberste Ebene
  function rootPlain() {
    const cs = uiWin.getComputedStyle(uiDoc.documentElement);
    return ['opacity', 'filter', 'transform', 'scale', 'rotate', 'translate', 'zoom', 'perspective', 'clipPath', 'maskImage', 'mixBlendMode'].every(k => cs[k] === undefined || cs[k] === PLAIN[k]);
  }
  const boxPoints = r => [[r.left + r.width / 2, r.top + r.height / 2], [r.left + 6, r.top + r.height / 2], [r.right - 6, r.top + r.height / 2]];
  function plainNow(box) {
    if (!ui || !box.isConnected || !ui.hostEl.isConnected || uiDoc.visibilityState !== 'visible' || inTransition()) return false;
    const cs = uiWin.getComputedStyle(ui.hostEl);
    for (const [k, v] of Object.entries(PLAIN)) if (cs[k] !== undefined && cs[k] !== v) return false;
    if (ui.hostEl.popover && !ui.hostEl.matches(':popover-open')) return false;
    const r = box.getBoundingClientRect();
    if (r.width < 150 || r.height < 40 || r.width > 420 || r.left < 0 || r.top < 0 || r.right > uiWin.innerWidth || r.bottom > uiWin.innerHeight) return false;
    return boxPoints(r).every(([x, y]) => atPoint(x, y) === ui.hostEl);
  }
  // Seite und Rahmen haben je eine eigene Oberfläche. Solange hier etwas offen ist, tritt die andere zurück:
  // Am Namen erkennen darf man sie nicht, den kann auch die Seite vergeben
  let hidden = [];
  function hideOthers() {
    for (const e of uiDoc.querySelectorAll('lunera-vault-ui')) {
      if (e === ui.hostEl || !e.matches(':popover-open')) continue;
      try { e.hidePopover(); if (!hidden.includes(e)) hidden.push(e); } catch { /* dann wird es gemessen */ }
    }
  }
  function showOthers() {
    if (watches.size) return;
    for (const e of hidden.splice(0)) try { if (e.isConnected) e.showPopover(); } catch { /* schon offen */ }
  }
  // Merkt sich, seit wann das Fenster unverändert und sichtbar an derselben Stelle steht
  const watches = new Map();
  function guard(box) {
    const w = { box, born: performance.now(), since: Infinity, ticks: 0, place: '', tops: '', io: undefined, armed: null, stop() { clearInterval(w.timer); cancelAnimationFrame(w.raf); if (w.obs) w.obs.disconnect(); watches.delete(box); showOthers(); } };
    const ids = new WeakMap(); let n = 0;
    const id = e => { if (!ids.has(e)) ids.set(e, ++n); return ids.get(e); };
    w.layers = () => topLayers().map(id).join();
    const placeOf = () => { const r = box.getBoundingClientRect(); return [r.left, r.top, r.width, r.height].map(Math.round).join(); };
    const look = deep => {
      if (deep && box.isConnected) hideOthers();
      if (!box.isConnected) { w.stop(); return; }
      const place = placeOf();
      const tops = deep ? w.layers() : w.tops;
      const good = plainNow(box) && w.io !== false;
      if (!good || place !== w.place || tops !== w.tops || w.since === Infinity) { w.since = good ? uiWin.performance.now() : Infinity; w.ticks = 0; } else if (deep) w.ticks++;
      w.place = place; w.tops = tops;
    };
    const frame = () => { look(false); if (watches.has(box)) w.raf = requestAnimationFrame(frame); };
    // Wo der Browser es anbietet, meldet er selbst, ob etwas darüberliegt
    try {
      const obs = new IntersectionObserver(l => { const e = l[l.length - 1]; if (e.isVisible === undefined) return; w.io = e.isVisible; if (!w.io) w.since = Infinity; }, { threshold: [0, 1], trackVisibility: true, delay: 100 });
      obs.observe(box); w.obs = obs;
    } catch { /* ohne */ }
    // Die Zählung verhindert, dass eine Seite die Wartezeit durch Blockieren verstreichen lässt
    w.ready = e => w.ticks >= 3 && e.timeStamp - w.since >= SEEN_MS && placeOf() === w.place && w.layers() === w.tops;
    box.addEventListener('pointerdown', e => { w.armed = e.isTrusted && w.ready(e) ? e.composedPath().find(x => x.localName === 'button') || null : null; }, true);
    watches.set(box, w);
    look(true);
    w.timer = setInterval(() => look(true), 120);
    w.raf = requestAnimationFrame(frame);
    return w;
  }
  // '' = in Ordnung, 'ask' = nicht messbar, 'fake' = kein echter Klick, 'soon' = gerade erst erschienen oder verschoben, 'covered' = verdeckt oder verändert
  function refuse(e, button) {
    const w = [...watches.values()].find(x => x.box.contains(button));
    if (!e.isTrusted || !w) return 'fake';
    // Beim Einblenden meldet der Browser das Fenster noch als nicht sichtbar
    if (w.io === false && performance.now() - w.born < 1000) return 'soon';
    if (!plainNow(w.box) || w.io === false || !frameSeen(panelFor)) return 'covered';
    const points = [...boxPoints(button.getBoundingClientRect()), ...boxPoints(w.box.getBoundingClientRect())];
    if (e.detail) points.push([e.clientX, e.clientY]);
    if (!points.every(([x, y]) => atPoint(x, y) === ui.hostEl)) return 'covered';
    const how = topLayers().map(x => isBelow(x, points));
    if (!rootPlain()) how.push('ask');
    if (how.includes('above')) return 'covered';
    // Mit der Tastatur wählt man bewusst einen Eintrag aus, dort gilt keine Wartezeit
    if (e.detail && (w.armed !== button || !w.ready(e))) return 'soon';
    return how.includes('ask') ? 'ask' : '';
  }

  function toast(text) {
    const u = ensureUi();
    const t = el('div', 'sheet toast');
    t.append(logo(), el('span', null, text));
    u.layer.appendChild(t);
    setTimeout(() => t.remove(), 3600);
  }

  // ------------------------------------------------------------ Felder erkennen
  const textLike = i => ['text', 'email', 'tel'].includes(i.type);

  function isVisible(e) {
    if (!e.isConnected) return false;
    const r = e.getBoundingClientRect();
    if (r.width < 40 || r.height < 14) return false;
    const cs = getComputedStyle(e);
    return cs.visibility !== 'hidden' && cs.display !== 'none' && cs.opacity !== '0';
  }

  const scopeOf = e => e.form || (e.closest && e.closest('form')) || document;
  const passwordsIn = sc => [...sc.querySelectorAll('input[type=password]')].filter(i => !i.disabled && isVisible(i));

  function userFieldFor(pw) {
    const inputs = [...scopeOf(pw).querySelectorAll('input')].filter(i => !i.disabled && isVisible(i));
    for (let i = inputs.indexOf(pw) - 1; i >= 0; i--) if (textLike(inputs[i])) return inputs[i];
    return null;
  }

  function passwordFor(user) {
    const t = tracked.get(user);
    if (t && t.pw && t.pw.isConnected) return t.pw;
    const inputs = [...scopeOf(user).querySelectorAll('input')].filter(i => !i.disabled && isVisible(i));
    return inputs.slice(inputs.indexOf(user) + 1).find(i => i.type === 'password') || null;
  }

  function isNewPassword(pw) {
    const ac = (pw.getAttribute('autocomplete') || '').toLowerCase();
    if (ac.includes('new-password')) return true;
    if (ac.includes('current-password')) return false;
    const list = passwordsIn(scopeOf(pw));
    if (list.length >= 3) return list.indexOf(pw) >= list.length - 2;   // aktuell + neu + wiederholen
    if (list.length === 2) return true;                                   // Registrierung: Passwort + wiederholen
    const hint = (pw.name + ' ' + pw.id + ' ' + (pw.getAttribute('placeholder') || '') + ' ' + (pw.getAttribute('aria-label') || '')).toLowerCase();
    return /(new|neu|confirm|bestätig|wiederhol|repeat|regist|signup|sign-up)/.test(hint);
  }

  function newTargets(pw) {
    const list = passwordsIn(scopeOf(pw)).filter(isNewPassword);
    return list.length ? list : [pw];
  }

  const CODE_HINT = /(^|[^a-z])(otp|totp|mfa|2fa|tfa)([^a-z]|$)|one.?time|two.?factor|verification.?code|auth(entication|enticator)?.?code|einmal(code|passwort)|sicherheitscode|bestätigungscode/;
  function isCodeField(i) {
    if (!['text', 'tel', 'number', 'password'].includes(i.type) || i.disabled || i.readOnly) return false;
    if ((i.getAttribute('autocomplete') || '').toLowerCase().includes('one-time-code')) return true;
    if (i.type === 'password') return false;
    return CODE_HINT.test([i.name, i.id, i.getAttribute('placeholder'), i.getAttribute('aria-label')].join(' ').toLowerCase());
  }
  const NAME_HINT = /user|login|log-in|email|e-mail|mail|account|konto|benutzer|identifier|kennung/;
  function nameOnlyField(sc) {
    const inputs = [...sc.querySelectorAll('input')].filter(i => textLike(i) && !i.disabled && isVisible(i));
    const marked = inputs.find(i => /username|webauthn/.test((i.getAttribute('autocomplete') || '').toLowerCase()));
    if (marked) return marked;
    if (inputs.length !== 1 || isCodeField(inputs[0])) return null;
    const i = inputs[0];
    return i.type === 'email' || NAME_HINT.test([i.name, i.id, i.getAttribute('autocomplete')].join(' ').toLowerCase()) ? i : null;
  }
  // Name aus dem ersten Schritt steht oft noch unsichtbar im Formular
  const hiddenName = pw => [...scopeOf(pw).querySelectorAll('input[autocomplete~="username"]')].map(i => i.value.trim()).find(Boolean) || '';
  function formState() {
    const pws = passwordsIn(document);
    return { doc: DOC, login: pws.some(p => !isNewPassword(p)), fresh: pws.some(p => p.value && isNewPassword(p)) };
  }

  function track(input, kind, pw) {
    if (tracked.has(input)) return;
    tracked.set(input, { kind, pw: pw || null, icon: null });
    watchLayout();
    input.addEventListener('focus', () => {
      if (filling || foreign || !state || !state.signedIn || kind === 'code') return;
      if (!input.value) openPanel(input);
    });
    // Wer selbst tippt, braucht die Auswahl nicht mehr: sie läge sonst über dem Anmeldeknopf
    input.addEventListener('input', e => { if (e.isTrusted && !filling && panelFor === input) closePanel(); });
    input.addEventListener('keydown', e => { if (e.key === 'Tab' || e.key === 'Escape') closePanel(); });
    schedule();
  }

  function scan() {
    if (!state || !(state.signedIn || state.locked)) return;
    const some = state.locked || state.count;
    for (const pw of document.querySelectorAll('input[type=password]')) {
      if (tracked.has(pw) || pw.disabled || pw.readOnly || !isVisible(pw)) continue;
      const kind = isNewPassword(pw) ? 'new' : 'login';
      if (isCodeField(pw) || (kind === 'login' && !some)) continue;
      track(pw, kind);
      if (kind === 'login') { const u = userFieldFor(pw); if (u) track(u, 'login', pw); }
    }
    // Mehrstufige Anmeldung (erst Benutzername, dann Passwort)
    if (some) {
      for (const u of document.querySelectorAll('input[autocomplete~="username"]')) {
        if (!tracked.has(u) && !u.disabled && !u.readOnly && isVisible(u)) track(u, 'login', null);
      }
    }
    if (state.codes) {
      const f = [...document.querySelectorAll('input')].find(i => !tracked.has(i) && isCodeField(i) && isVisible(i));
      if (f && ![...tracked.values()].some(t => t.kind === 'code')) track(f, 'code');
    }
  }

  // ------------------------------------------------------------ Symbole und Auswahl platzieren
  let raf = 0;
  function schedule() {
    if (raf) return;
    raf = requestAnimationFrame(() => { raf = 0; place(); });
  }

  function place() {
    if (!ui) return;
    ensureUi();
    for (const [input, t] of tracked) {
      if (!input.isConnected) { if (t.icon) t.icon.remove(); tracked.delete(input); continue; }
      const r = rectOf(input);
      const show = isVisible(input) && r.width >= 80 && inView(input) && frameSeen(input);
      if (!show) { if (t.icon) t.icon.style.display = 'none'; continue; }
      if (!t.icon) {
        const b = el('button', 'icon');
        b.type = 'button';
        b.title = state && state.locked ? 'Lunera Vault: ' + T.locked : t.kind === 'new' ? T.suggestTitle : t.kind === 'code' ? T.codeTitle : T.fillTitle;
        b.innerHTML = LOGO;
        b.addEventListener('click', e => {
          e.preventDefault(); e.stopPropagation();
          if (foreign) toast(T.embedded);
          else if (panelFor === input) closePanel(); else openPanel(input);
        });
        ui.layer.appendChild(b);
        t.icon = b;
      }
      t.icon.style.display = '';
      t.icon.style.left = Math.round(r.right - 22 - Math.min(8, r.height / 4)) + 'px';
      t.icon.style.top = Math.round(r.top + (r.height - 22) / 2) + 'px';
    }
    if (ui.panel && panelFor) {
      if (!panelFor.isConnected || !isVisible(panelFor)) { closePanel(); return; }
      const r = rectOf(panelFor);
      const p = ui.panel;
      // Feld aus dem Bild gescrollt: Auswahl ausblenden, beim Zurückscrollen ist sie wieder da
      p.style.display = inView(panelFor) ? '' : 'none';
      if (p.style.display) return;
      const w = p.offsetWidth || 300, hgt = p.offsetHeight || 120;
      const left = Math.max(8, Math.min(r.left, uiWin.innerWidth - w - 8));
      const below = r.bottom + 6;
      const top = Math.max(8, Math.min(below + hgt > uiWin.innerHeight - 8 && r.top - hgt - 6 > 8 ? r.top - hgt - 6 : below, uiWin.innerHeight - hgt - 8));
      p.style.left = Math.round(left) + 'px';
      p.style.top = Math.round(top) + 'px';
    }
  }

  // Nur solange die Seite Anmeldefelder hat und sichtbar ist: sonst weckt der Takt jeden offenen Tab
  let layoutTimer = 0;
  function watchLayout() {
    if (layoutTimer || document.hidden) return;
    addEventListener('scroll', schedule, true);
    addEventListener('resize', schedule);
    if (!TOP) { uiWin.addEventListener('scroll', schedule, true); uiWin.addEventListener('resize', schedule); }
    layoutTimer = setInterval(() => { if (tracked.size) schedule(); else unwatchLayout(); }, 800);
  }
  function unwatchLayout() {
    clearInterval(layoutTimer);
    layoutTimer = 0;
    removeEventListener('scroll', schedule, true);
    removeEventListener('resize', schedule);
    if (!TOP) { uiWin.removeEventListener('scroll', schedule, true); uiWin.removeEventListener('resize', schedule); }
  }
  document.addEventListener('visibilitychange', () => {
    if (document.hidden) unwatchLayout();
    else if (tracked.size) { watchLayout(); schedule(); }
  });

  function closePanel() {
    if (ui && ui.panel) ui.panel.remove();
    if (ui) ui.panel = null;
    panelFor = null;
  }

  const outside = e => {
    if (!panelFor) return;
    if (ui && e.composedPath && e.composedPath().includes(ui.hostEl)) return;
    if (e.target === panelFor) return;
    closePanel();
  };
  document.addEventListener('mousedown', outside, true);
  if (uiDoc !== document) uiDoc.addEventListener('mousedown', outside, true);
  document.addEventListener('keydown', e => { if (e.key === 'Escape') closePanel(); }, true);

  function newPanel(input) {
    closePanel();
    panelFor = input;
    const u = ensureUi();
    raise(true);
    const p = el('div', 'sheet panel');
    p.style.left = '-9999px';
    p.style.top = '-9999px';
    u.layer.appendChild(p);
    u.panel = p;
    guard(p);
    return p;
  }

  function head(p, title, sub) {
    const hd = el('div', 'head');
    hd.append(logo(), el('span', null, title));
    if (sub) hd.append(el('span', 'sub', sub));
    p.append(hd);
  }

  async function openPanel(input) {
    const t = tracked.get(input);
    if (!t) return;
    if (state && state.locked) {
      await refresh();
      if (state.locked) return openLocked(input);
      if (!tracked.has(input)) track(input, t.kind, t.pw);
    }
    if (t.kind === 'new') return openGenerator(input);
    const r = learn(await send({ lumen: 'list', codes: t.kind === 'code' }));
    if (!r.signedIn) { lost(input, r); return; }
    const p = newPanel(input);
    head(p, 'Lunera Vault', r.entries.length === 1 ? T.one : T.many.replace('{0}', r.entries.length));
    if (!r.entries.length) p.append(el('div', 'empty', T.none));
    for (const e of r.entries) {
      const b = el('button', 'item');
      b.type = 'button';
      const txt = el('span', 'txt');
      txt.append(el('b', null, e.name || T.entry), el('span', null, e.username || T.noUserShort));
      b.append(el('span', 'av', (e.name || '?').trim().charAt(0).toUpperCase() || '?'), txt);
      b.addEventListener('click', ev => {
        const no = refuse(ev, b);
        if (no === 'covered') closePanel();
        if (no && no !== 'ask') { if (no !== 'fake') toast(no === 'soon' ? T.tooSoon : T.covered); return; }
        if (t.kind === 'code') fillCode(input, e.id, no === 'ask'); else fill(input, e.id, no === 'ask');
      });
      p.append(b);
    }
    place();
  }

  async function openGenerator(input) {
    const r = learn(await send({ lumen: 'generate' }));
    if (!r.password) { if (r.error) lost(input, r); return; }
    let pw = r.password;
    const p = newPanel(input);
    head(p, T.suggest);
    p.append(el('div', 'hint', T.generated));
    const box = el('div', 'pw', pw);
    p.append(box);
    const btns = el('div', 'btns');
    const again = el('button', 'btn', T.again);
    again.type = 'button';
    again.addEventListener('click', async () => { const n = await send({ lumen: 'generate' }); if (n.password) { pw = n.password; box.textContent = pw; } });
    const use = el('button', 'btn primary', T.use);
    use.type = 'button';
    use.addEventListener('click', () => {
      filling = true;
      try { for (const f of newTargets(input)) setValue(f, pw); } finally { filling = false; }
      send({ lumen: 'used', password: pw });
      closePanel();
      toast(T.filled);
    });
    btns.append(again, use);
    p.append(btns);
    place();
  }

  // ------------------------------------------------------------ Ausfüllen
  const valueSetter = Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'value').set;
  function setValue(f, v) {
    f.focus();
    valueSetter.call(f, v);
    f.dispatchEvent(new Event('input', { bubbles: true }));
    f.dispatchEvent(new Event('change', { bubbles: true }));
  }

  async function fill(input, id, ask) {
    closePanel();
    const r = await send({ lumen: 'fill', id, ask });
    if (r.refused) return;
    if (!frameSeen(input)) { toast(T.covered); return; }
    if (r.error || r.password === undefined) { toast(r.error || T.fillFailed); return; }
    const pw = input.type === 'password' ? input : passwordFor(input);
    const user = input.type === 'password' ? (userFieldFor(input) || [...tracked].find(([, t]) => t.pw === input)?.[0] || null) : input;
    filling = true;
    try {
      if (user && r.username) setValue(user, r.username);
      if (pw && r.password) setValue(pw, r.password);
    } finally { filling = false; }
    if (r.codeCopied) toast(T.codeCopied);
  }

  async function fillCode(input, id, ask) {
    closePanel();
    const r = await send({ lumen: 'code', id, ask });
    if (r.refused) return;
    if (!frameSeen(input)) { toast(T.covered); return; }
    if (!r.code) { toast(r.error || T.fillFailed); return; }
    filling = true;
    try {
      if (input.maxLength === 1) {
        const all = [...scopeOf(input).querySelectorAll('input')].filter(i => i.maxLength === 1 && !i.disabled);
        const from = all.indexOf(input);
        [...r.code].forEach((c, n) => { if (all[from + n]) setValue(all[from + n], c); });
      } else setValue(input, r.code);
    } finally { filling = false; }
  }

  // Gesperrt: Schloss bleibt im Feld, ein Knopf führt zum Entsperren
  let waitingField = null;
  function openLocked(input) {
    const p = newPanel(input);
    head(p, T.locked);
    const btns = el('div', 'btns');
    const b = el('button', 'btn primary', T.unlock);
    b.type = 'button';
    b.addEventListener('click', e => {
      if (!e.isTrusted) return;
      waitingField = input;
      closePanel();
      send({ lumen: 'unlock' });
    });
    btns.append(b);
    p.append(btns);
    place();
  }

  function lost(input, r) {
    if (!r.locked) { signedOut(); return; }
    state = { ...state, signedIn: false, locked: true };
    for (const [, t] of tracked) if (t.icon) t.icon.title = 'Lunera Vault: ' + T.locked;
    openLocked(input);
  }

  async function refresh() {
    const s = learn(await send({ lumen: 'state' }));
    signedOut();
    state = s && (s.signedIn || s.locked) ? s : { signedIn: false };
    if (!state.signedIn && !state.locked) return;
    ensureUi(state.theme);
    scan();
  }

  async function afterUnlock() {
    if (!started) return;
    const input = waitingField;
    waitingField = null;
    await refresh();
    if (!input || !input.isConnected || !state.signedIn) return;
    if (!tracked.has(input)) track(input, input.type === 'password' && isNewPassword(input) ? 'new' : 'login', null);
    filling = true;
    try { input.focus(); } finally { filling = false; }
    openPanel(input);
  }

  try {
    (globalThis.browser || chrome).runtime.onMessage.addListener((msg, sender, reply) => {
      if (msg && msg.lumen === 'form') reply(formState());
      else if (msg && msg.lumen === 'check') checkPending();
      else if (msg && msg.lumen === 'unlocked') afterUnlock();
      else if (msg && msg.lumen === 'drop') dropPrompt();
      return false;
    });
  } catch { /* Erweiterung neu geladen */ }

  function signedOut() {
    state = { signedIn: false };
    closePanel();
    for (const [, t] of tracked) if (t.icon) t.icon.remove();
    tracked.clear();
  }

  // ------------------------------------------------------------ Speichern nach dem Anmelden
  let lastSent = '';
  function capture(sc) {
    const pws = passwordsIn(sc).filter(p => p.value && !isCodeField(p));
    if (!pws.length) {
      const n = nameOnlyField(sc);
      if (n && n.value.trim()) send({ lumen: 'first', username: n.value.trim() });
      return;
    }
    if (!state || !state.signedIn) return;
    const news = pws.filter(isNewPassword);
    const pw = news.length ? news[news.length - 1] : pws[0];
    const u = userFieldFor(pws[0]);
    const username = u ? u.value.trim() : hiddenName(pws[0]);
    const key = username + '\n' + pw.value;
    if (key === lastSent) return;
    lastSent = key;
    send({ lumen: 'submitted', username, password: pw.value, doc: DOC, fresh: news.length > 0 });
  }

  // Nur echte Eingaben des Nutzers: eine Seite soll keine Speichern-Abfrage mit eigenen Werten auslösen können
  document.addEventListener('submit', e => { if (e.isTrusted) capture(e.target && e.target.querySelectorAll ? e.target : document); }, true);
  document.addEventListener('click', e => {
    if (!e.isTrusted || !e.target || !e.target.closest) return;
    const b = e.target.closest('button, input[type=submit], input[type=button], [role=button], a');
    if (!b) return;
    const sc = b.form || b.closest('form') || document;
    if (sc === document && !passwordsIn(sc).some(p => p.value) && !nameOnlyField(sc)) return;
    const label = (b.textContent || b.value || '') + ' ' + (b.getAttribute('aria-label') || '');
    if (b.type === 'submit' || /anmeld|einlogg|login|log in|sign in|signin|weiter|continue|next|registrier|sign up|konto erstellen|create|speicher|save|ändern|submit|absenden/i.test(label)) capture(sc);
  }, true);
  document.addEventListener('keydown', e => {
    if (e.isTrusted && e.key === 'Enter' && e.target && e.target.tagName === 'INPUT' && (e.target.type === 'password' || textLike(e.target))) capture(scopeOf(e.target));
  }, true);

  let promptShown = false;
  let dropPrompt = () => {};
  let again = 0;
  async function checkPending() {
    if (promptShown || !TOP) return;
    promptShown = true;
    const r = learn(await send({ lumen: 'pending' }));
    if (r && r.offer) { showPrompt(r.offer, r.theme); return; }
    promptShown = false;
    // Das Anmeldefeld steht noch da: warten, bis die Seite weiter ist
    clearTimeout(again);
    if (r && r.wait) again = setTimeout(checkPending, 2000);
  }

  function showPrompt(o, theme) {
    const u = ensureUi(theme || (state && state.theme) || 'dark');
    if (u.prompt) u.prompt.remove();
    raise(true);
    const born = Date.now();
    const box = el('div', 'sheet prompt');
    const hd = el('div', 'head');
    hd.append(logo(), el('span', null, 'Lunera Vault'));
    const update = o.kind === 'update';
    box.append(hd, el('h4', null, update ? T.askUpdate : T.askSave),
      el('p', null, o.host + (update && o.name ? T.replaces.replace('{0}', () => o.name) : '')));
    const lb = el('label', null, T.username);
    const name = el('input', 'field');
    name.type = 'text';
    name.value = o.username || '';
    name.maxLength = 256;
    name.autocomplete = 'off';
    name.spellcheck = false;
    lb.append(name);
    const err = el('p', 'err');
    err.setAttribute('role', 'alert');
    err.hidden = true;
    box.append(lb, err);
    const done = () => { box.remove(); if (u.prompt === box) u.prompt = null; promptShown = false; };
    dropPrompt = () => { if (box.isConnected && !save.disabled) { done(); lastSent = ''; } };
    const btns = el('div', 'btns');
    const later = el('button', 'btn', T.later);
    later.type = 'button';
    later.addEventListener('click', () => { send({ lumen: 'dismiss' }); done(); });
    const save = el('button', 'btn primary', update ? T.update : T.save);
    save.type = 'button';
    const never = el('button', 'never', T.never);
    never.type = 'button';
    never.addEventListener('click', async e => {
      const no = refuse(e, never);
      if (no) { if (no !== 'fake') toast(no === 'soon' ? T.tooSoon : T.covered); return; }
      await send({ lumen: 'never' });
      done();
      toast(T.neverDone);
    });
    name.addEventListener('keydown', e => { if (e.isTrusted && e.key === 'Enter' && !save.disabled && plainNow(box)) store(); });
    const label = save.textContent;
    save.addEventListener('click', e => {
      const no = refuse(e, save);
      if (!no) store(); else if (no !== 'fake') toast(no === 'soon' ? T.tooSoon : T.covered);
    });
    const store = async () => {
      const all = [save, later, never, name];
      for (const b of all) b.disabled = true;
      save.textContent = T.saving;
      err.hidden = true;
      const r = await send({ lumen: 'save', username: name.value });
      if (r.again) {
        for (const b of all) b.disabled = false;
        save.textContent = label;
        err.textContent = r.error;
        err.hidden = false;
        return;
      }
      done();
      toast(r.ok ? (r.updated ? T.updated : T.saved) : (r.error || T.saveFailed));
      if (r.ok && state && state.signedIn) {
        const s = learn(await send({ lumen: 'state' }));
        if (s.signedIn) { state = s; scan(); }
      }
    };
    btns.append(later, save);
    box.append(btns, never);
    // Eine neue Seite baut ihr Anmeldefeld manchmal erst nach der Frage auf: dann war die Anmeldung falsch
    u.withdraw = () => {
      if (o.fresh || Date.now() - born > 5000 || !box.isConnected || name.value !== (o.username || '') || !formState().login) return;
      send({ lumen: 'dismiss' });
      done();
    };
    u.layer.appendChild(box);
    u.prompt = box;
    guard(box);
  }

  // ------------------------------------------------------------ Start
  let started = false;
  async function init() {
    if (started || !(document.querySelector('input[type=password], input[autocomplete~="username"], input[autocomplete~="one-time-code"]') ||
        [...document.querySelectorAll('input')].some(isCodeField))) return;
    started = true;
    await refresh();
  }

  // Tresor war beim Laden der Seite gesperrt oder kurz nicht lesbar: beim nächsten Klick in ein Feld erneut fragen
  let lastRetry = 0;
  async function retry() {
    if (!started || (state && state.signedIn) || Date.now() - lastRetry < 5000) return;
    lastRetry = Date.now();
    if (state && state.locked) {
      const s = learn(await send({ lumen: 'state' }));
      if (s.locked) return;
    }
    await refresh();
  }
  document.addEventListener('focusin', e => { if (e.target && e.target.tagName === 'INPUT') retry(); }, true);

  let moTimer = null;
  const mo = new MutationObserver(() => {
    if (moTimer) return;
    moTimer = setTimeout(() => { moTimer = null; if (!started) init(); else scan(); ui?.withdraw?.(); }, 400);
  });
  mo.observe(document.documentElement, { childList: true, subtree: true });

  init();
  if (TOP) setTimeout(checkPending, 700);
})();
