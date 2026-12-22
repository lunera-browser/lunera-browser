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

  let state = null;                 // { signedIn, count, theme }
  const tracked = new Map();        // Eingabefeld → { kind: 'login' | 'new', pw, icon }
  let ui = null;
  let T = {};                       // Texte in der Sprache der Oberfläche, kommen vom Hintergrund
  const learn = r => { if (r && r.texts) T = r.texts; return r; };
  let panelFor = null;              // Feld, zu dem die offene Auswahl gehört
  let filling = false;

  // ------------------------------------------------------------ Oberfläche (Shadow-DOM)
  const LOGO = '<svg viewBox="8 9 84 84" aria-hidden="true"><defs><mask id="llk" maskUnits="userSpaceOnUse" x="0" y="0" width="100" height="100"><rect width="100" height="100" fill="#fff"/><circle cx="50" cy="59" r="6.5" fill="#000"/><path d="M47.075,59 H52.925 L54.55,73 H45.45 Z" fill="#000" stroke="#000" stroke-width="2" stroke-linejoin="round"/></mask></defs><g fill="none" stroke="#fff" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"><path d="M34,46 V34 A15,15 0 0 1 47.5,19"/><path d="M66,46 V34 A15,15 0 0 0 52.5,19"/></g><path mask="url(#llk)" fill="#fff" d="M33,42 H67 A16,16 0 0 1 83,58 V72 A16,16 0 0 1 67,88 H33 A16,16 0 0 1 17,72 V58 A16,16 0 0 1 33,42 Z"/></svg>';

  const CSS = `
    :host { all: initial; }
    * { box-sizing: border-box; }
    .layer {
      --bg: #1c2229; --bg2: #262d35; --fg: #e8ecef; --mut: #a9b4bd;
      --bd: #343d46; --hov: #2b333c; --sh: 0 12px 32px rgba(0, 0, 0, .4);
      --tile: #3f4a52; --pri: #e8ecef; --on-pri: #1c2229;
      position: fixed; left: 0; top: 0; width: 0; height: 0;
      font: 13px/1.4 "Segoe UI Variable Text", "Segoe UI", system-ui, -apple-system, sans-serif; color: var(--fg);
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
      font-family: Consolas, ui-monospace, monospace; font-size: 12.5px; letter-spacing: .3px; word-break: break-all;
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

  function ensureUi(theme) {
    if (!ui) {
      const hostEl = document.createElement('lunera-vault-ui');
      hostEl.style.cssText = 'all:initial;position:fixed;left:0;top:0;width:0;height:0;z-index:2147483647;';
      const root = hostEl.attachShadow({ mode: 'closed' });
      try {
        const sheet = new CSSStyleSheet();
        sheet.replaceSync(CSS);
        root.adoptedStyleSheets = [sheet];
      } catch {
        root.appendChild(el('style', null, CSS));
      }
      const layer = el('div', 'layer');
      // Klicks in die Oberfläche nehmen dem Eingabefeld der Seite nicht den Fokus
      layer.addEventListener('mousedown', e => e.preventDefault());
      root.appendChild(layer);
      ui = { hostEl, root, layer, panel: null, prompt: null };
    }
    if (!ui.hostEl.isConnected) (document.documentElement || document.body).appendChild(ui.hostEl);
    if (theme) ui.layer.classList.toggle('light', isLight(theme));
    return ui;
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

  function track(input, kind, pw) {
    if (tracked.has(input)) return;
    tracked.set(input, { kind, pw: pw || null, icon: null });
    watchLayout();
    input.addEventListener('focus', () => {
      if (filling || !state || !state.signedIn) return;
      if (!input.value) openPanel(input);
    });
    input.addEventListener('keydown', e => { if (e.key === 'Tab' || e.key === 'Escape') closePanel(); });
    schedule();
  }

  function scan() {
    if (!state || !state.signedIn) return;
    for (const pw of document.querySelectorAll('input[type=password]')) {
      if (tracked.has(pw) || pw.disabled || pw.readOnly || !isVisible(pw)) continue;
      const kind = isNewPassword(pw) ? 'new' : 'login';
      if (kind === 'login' && !state.count) continue;
      track(pw, kind);
      if (kind === 'login') { const u = userFieldFor(pw); if (u) track(u, 'login', pw); }
    }
    // Mehrstufige Anmeldung (erst Benutzername, dann Passwort)
    if (state.count) {
      for (const u of document.querySelectorAll('input[autocomplete~="username"]')) {
        if (!tracked.has(u) && !u.disabled && !u.readOnly && isVisible(u)) track(u, 'login', null);
      }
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
      const r = input.getBoundingClientRect();
      const show = isVisible(input) && r.width >= 80 && r.bottom > 0 && r.top < innerHeight && r.right > 0 && r.left < innerWidth;
      if (!show) { if (t.icon) t.icon.style.display = 'none'; continue; }
      if (!t.icon) {
        const b = el('button', 'icon');
        b.type = 'button';
        b.title = t.kind === 'new' ? T.suggestTitle : T.fillTitle;
        b.innerHTML = LOGO;
        b.addEventListener('click', e => {
          e.preventDefault(); e.stopPropagation();
          if (panelFor === input) closePanel(); else openPanel(input);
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
      const r = panelFor.getBoundingClientRect();
      const p = ui.panel;
      const w = p.offsetWidth || 300, hgt = p.offsetHeight || 120;
      const left = Math.max(8, Math.min(r.left, innerWidth - w - 8));
      const below = r.bottom + 6;
      const top = below + hgt > innerHeight - 8 && r.top - hgt - 6 > 8 ? r.top - hgt - 6 : below;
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
    layoutTimer = setInterval(() => { if (tracked.size) schedule(); else unwatchLayout(); }, 800);
  }
  function unwatchLayout() {
    clearInterval(layoutTimer);
    layoutTimer = 0;
    removeEventListener('scroll', schedule, true);
    removeEventListener('resize', schedule);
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

  document.addEventListener('mousedown', e => {
    if (!panelFor) return;
    if (ui && e.composedPath && e.composedPath().includes(ui.hostEl)) return;
    if (e.target === panelFor) return;
    closePanel();
  }, true);
  document.addEventListener('keydown', e => { if (e.key === 'Escape') closePanel(); }, true);

  function newPanel(input) {
    closePanel();
    const u = ensureUi();
    const p = el('div', 'sheet panel');
    p.style.left = '-9999px';
    p.style.top = '-9999px';
    u.layer.appendChild(p);
    u.panel = p;
    panelFor = input;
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
    if (t.kind === 'new') return openGenerator(input);
    const r = learn(await send({ lumen: 'list' }));
    if (!r.signedIn) { signedOut(); return; }
    const p = newPanel(input);
    head(p, 'Lunera Vault', r.entries.length === 1 ? T.one : T.many.replace('{0}', r.entries.length));
    if (!r.entries.length) p.append(el('div', 'empty', T.none));
    for (const e of r.entries) {
      const b = el('button', 'item');
      b.type = 'button';
      const txt = el('span', 'txt');
      txt.append(el('b', null, e.name || T.entry), el('span', null, e.username || T.noUserShort));
      b.append(el('span', 'av', (e.name || '?').trim().charAt(0).toUpperCase() || '?'), txt);
      b.addEventListener('click', () => fill(input, e.id));
      p.append(b);
    }
    place();
  }

  async function openGenerator(input) {
    const r = await send({ lumen: 'generate' });
    if (!r.password) { if (r.error) signedOut(); return; }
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

  async function fill(input, id) {
    const r = await send({ lumen: 'fill', id });
    closePanel();
    if (r.error || r.password === undefined) { toast(r.error || T.fillFailed); return; }
    const pw = input.type === 'password' ? input : passwordFor(input);
    const user = input.type === 'password' ? (userFieldFor(input) || [...tracked].find(([, t]) => t.pw === input)?.[0] || null) : input;
    filling = true;
    try {
      if (user && r.username) setValue(user, r.username);
      if (pw && r.password) setValue(pw, r.password);
    } finally { filling = false; }
  }

  function signedOut() {
    state = { signedIn: false };
    closePanel();
    for (const [, t] of tracked) if (t.icon) t.icon.remove();
    tracked.clear();
  }

  // ------------------------------------------------------------ Speichern nach dem Anmelden
  let lastSent = '';
  function capture(sc) {
    if (!state || !state.signedIn) return;
    const pws = passwordsIn(sc).filter(p => p.value);
    if (!pws.length) return;
    const news = pws.filter(isNewPassword);
    const pw = news.length ? news[news.length - 1] : pws[0];
    const u = userFieldFor(pws[0]);
    const username = u ? u.value.trim() : '';
    const key = username + '\n' + pw.value;
    if (key === lastSent) return;
    lastSent = key;
    send({ lumen: 'submitted', username, password: pw.value });
    // Seiten ohne Neuladen (Single-Page-Apps): nach kurzer Zeit selbst nachfragen
    setTimeout(checkPending, 2500);
  }

  // Nur echte Eingaben des Nutzers: eine Seite soll keine Speichern-Abfrage mit eigenen Werten auslösen können
  document.addEventListener('submit', e => { if (e.isTrusted) capture(e.target && e.target.querySelectorAll ? e.target : document); }, true);
  document.addEventListener('click', e => {
    if (!e.isTrusted || !state || !state.signedIn || !e.target || !e.target.closest) return;
    const b = e.target.closest('button, input[type=submit], input[type=button], [role=button], a');
    if (!b) return;
    const sc = b.form || b.closest('form') || document;
    if (!passwordsIn(sc).some(p => p.value)) return;
    const label = (b.textContent || b.value || '') + ' ' + (b.getAttribute('aria-label') || '');
    if (b.type === 'submit' || /anmeld|einlogg|login|log in|sign in|signin|weiter|continue|next|registrier|sign up|konto erstellen|create|speicher|save|ändern|submit|absenden/i.test(label)) capture(sc);
  }, true);
  document.addEventListener('keydown', e => {
    if (e.isTrusted && e.key === 'Enter' && e.target && e.target.type === 'password') capture(scopeOf(e.target));
  }, true);

  let promptShown = false;
  async function checkPending() {
    if (promptShown) return;
    const r = learn(await send({ lumen: 'pending' }));
    if (!r || !r.offer) return;
    promptShown = true;
    showPrompt(r.offer, r.theme);
  }

  function showPrompt(o, theme) {
    const u = ensureUi(theme || (state && state.theme) || 'dark');
    if (u.prompt) u.prompt.remove();
    const box = el('div', 'sheet prompt');
    const hd = el('div', 'head');
    hd.append(logo(), el('span', null, 'Lunera Vault'));
    const update = o.kind === 'update';
    box.append(hd, el('h4', null, update ? T.askUpdate : T.askSave),
      el('p', null, (o.username || T.noUser) + ' · ' + o.host + (update && o.name ? T.replaces.replace('{0}', () => o.name) : '')));
    const btns = el('div', 'btns');
    const later = el('button', 'btn', T.later);
    later.type = 'button';
    later.addEventListener('click', () => { send({ lumen: 'dismiss' }); box.remove(); u.prompt = null; promptShown = false; });
    const save = el('button', 'btn primary', update ? T.update : T.save);
    save.type = 'button';
    save.addEventListener('click', async () => {
      save.disabled = true; later.disabled = true;
      const r = await send({ lumen: 'save' });
      box.remove(); u.prompt = null; promptShown = false;
      toast(r.ok ? (r.updated ? T.updated : T.saved) : (r.error || T.saveFailed));
      if (r.ok && state && state.signedIn) {
        const s = learn(await send({ lumen: 'state' }));
        if (s.signedIn) { state = s; scan(); }
      }
    });
    btns.append(later, save);
    box.append(btns);
    u.layer.appendChild(box);
    u.prompt = box;
  }

  // ------------------------------------------------------------ Start
  let started = false;
  async function init() {
    if (started || !document.querySelector('input[type=password], input[autocomplete~="username"]')) return;
    started = true;
    const s = learn(await send({ lumen: 'state' }));
    state = s && s.signedIn ? s : { signedIn: false };
    if (!state.signedIn) return;
    ensureUi(state.theme);
    scan();
  }

  // Tresor war beim Laden der Seite gesperrt oder kurz nicht lesbar: beim nächsten Klick in ein Feld erneut fragen
  let lastRetry = 0;
  async function retry() {
    if (!started || (state && state.signedIn) || Date.now() - lastRetry < 5000) return;
    lastRetry = Date.now();
    const s = learn(await send({ lumen: 'state' }));
    if (s && s.signedIn) { state = s; ensureUi(state.theme); scan(); }
  }
  document.addEventListener('focusin', e => { if (e.target && e.target.tagName === 'INPUT') retry(); }, true);

  let moTimer = null;
  const mo = new MutationObserver(() => {
    if (moTimer) return;
    moTimer = setTimeout(() => { moTimer = null; if (!started) init(); else if (state && state.signedIn) scan(); }, 400);
  });
  mo.observe(document.documentElement, { childList: true, subtree: true });

  init();
  setTimeout(checkPending, 700);
})();
