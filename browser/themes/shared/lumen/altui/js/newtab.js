// Lunera – Neuer Tab. Verknüpfungen (getrennt von den Favoriten) unter der Suche: hinzufügen (Plus), umbenennen, löschen, verschieben.
// Design, Name und Favoriten kommen von der Browser-Oberfläche; Änderungen gehen dorthin zurück.
import { icon } from './icons.js';
import { setLanguage, translate, searchHint } from './nt-i18n.js';

const host = window.chrome && window.chrome.webview;
const $ = s => document.querySelector(s);
const post = m => { if (host) host.postMessage(m); };

// Sprache: kommt von der Browser-Oberfläche (Einstellung bzw. Windows-Sprache); die Android-App schickt „en“
let lang = (window.__ntBoot && window.__ntBoot.lang) || 'en';
setLanguage(lang);
const tr = s => translate(s);

function el(tag, cls, text) {
  const e = document.createElement(tag);
  if (cls) e.className = cls;
  if (text != null) e.textContent = text;
  return e;
}
const hostOf = url => { try { return new URL(url).hostname.replace(/^www\./, ''); } catch { return ''; } };
const looksLikeUrl = s => !/\s/.test(s) && (/^[a-z][a-z0-9+.-]*:\/\//i.test(s) || /^localhost(:\d+)?(\/|$)/i.test(s) || /^\d{1,3}(\.\d{1,3}){3}/.test(s) || /^[^\s/:]+\.[a-z]{2,24}(:\d+)?([/?#].*)?$/i.test(s));

const IS_MAC = /Mac/.test(navigator.platform);
let state = { tiles: [] };
let dragUrl = null;

function tileIcon(t) {
  const ic = el('div', 'ic');
  const letter = () => { ic.replaceChildren(); ic.textContent = ((t.title || hostOf(t.url) || '?').trim()[0] || '?').toUpperCase(); };
  const src = t.fav || (state.siteIcons && hostOf(t.url) ? `https://${hostOf(t.url)}/favicon.ico` : null);
  if (src) {
    const img = document.createElement('img');
    img.alt = '';
    img.decoding = 'async';
    img.onerror = letter;
    // grosses, deckendes Symbol (z. B. Apple Touch Icon): fuellt die Kachel, ohne Rahmen.
    // Durchsichtige Logos bleiben im ruhigen Rahmen (sonst waere z. B. ein schwarzes Logo im Dunkeln unsichtbar).
    img.onload = () => {
      let big = false, dark = false;
      try {
        const c = document.createElement('canvas'); c.width = c.height = 8;
        const g = c.getContext('2d'); g.drawImage(img, 0, 0, 8, 8);
        const d = g.getImageData(0, 0, 8, 8).data;
        big = img.naturalWidth >= 96 && !/^data:image\/svg/.test(src) && [0, 7, 56, 63].every(i => d[i * 4 + 3] > 240);
        // fast schwarzes Logo auf durchsichtigem Grund: im dunklen Design auf hellem Feld zeigen
        let n = 0, lum = 0;
        for (let i = 0; i < 64; i++) if (d[i * 4 + 3] > 128) { n++; lum += 0.3 * d[i * 4] + 0.59 * d[i * 4 + 1] + 0.11 * d[i * 4 + 2]; }
        dark = !big && n > 0 && n < 60 && lum / n < 50;
      } catch { /* Symbol ohne Pixelzugriff */ }
      ic.classList.toggle('big', big);
      ic.classList.toggle('ink-dark', dark);
    };
    img.src = src;
    ic.append(img);
  } else letter();
  return ic;
}

// Offene Tabs der anderen Geräte (Server-Konto): je Gerät die neuesten, ein Klick öffnet
function renderRemote(devs) {
  let box = document.querySelector('.remote-tabs');
  const list = (Array.isArray(devs) ? devs : []).filter(d => d && Array.isArray(d.tabs) && d.tabs.length).slice(0, 3);
  if (!list.length) { if (box) box.remove(); return; }
  if (!box) { box = el('section', 'remote-tabs'); $('#tiles').after(box); }
  box.replaceChildren(el('h2', null, tr('Von deinen anderen Geräten')),
    ...list.map(d => {
      const g = el('div', 'rt-dev');
      g.append(el('div', 'rt-name', d.name || ''));
      for (const t of d.tabs.slice(-4).reverse()) {
        const a = el('a', 'rt-tab');
        a.href = t.url; a.title = t.url;
        a.append(el('span', 'rt-t', t.title || hostOf(t.url)), el('span', 'rt-h', hostOf(t.url)));
        a.addEventListener('click', e => { e.preventDefault(); post({ type: 'go', q: t.url, newTab: IS_MAC ? e.metaKey : e.ctrlKey }); });
        g.append(a);
      }
      return g;
    }));
}

function renderTiles() {
  const box = $('#tiles');
  const tiles = (state.tiles || []).map((t, i) => {
    const a = el('a', 'tile');
    a.href = t.url;
    a.title = (t.title ? t.title + '\n' : '') + t.url;
    a.draggable = !state.private;
    a.append(tileIcon(t), el('span', null, t.title || hostOf(t.url)));
    a.addEventListener('click', e => { e.preventDefault(); post({ type: 'go', q: t.url, newTab: IS_MAC ? e.metaKey : e.ctrlKey }); });
    a.addEventListener('auxclick', e => { if (e.button === 1) { e.preventDefault(); post({ type: 'go', q: t.url, newTab: true }); } });
    if (state.private) return a;
    const more = el('button', 'more');
    more.type = 'button';
    more.title = tr('Umbenennen oder entfernen');
    more.append(icon('dots'));
    more.addEventListener('click', e => { e.preventDefault(); e.stopPropagation(); tileMenu(t, more); });
    a.append(more);
    a.addEventListener('contextmenu', e => { e.preventDefault(); tileMenu(t, a); });
    // Ziehen: innerhalb der Startseite umsortieren oder in die Tab-Leiste von Lunera ziehen (öffnet die Seite als Tab)
    a.addEventListener('dragstart', e => { dragUrl = t.url; e.dataTransfer.setData('text/uri-list', t.url); e.dataTransfer.setData('text/plain', t.url); e.dataTransfer.effectAllowed = 'copyMove'; });
    a.addEventListener('dragend', e => {
      // außerhalb der Startseite losgelassen (z. B. über der Tab-Leiste) → Lunera entscheidet anhand der Bildschirmposition
      if (e.dataTransfer && e.dataTransfer.dropEffect === 'none') post({ type: 'tile-dragend', url: t.url, sx: e.screenX, sy: e.screenY });
      dragUrl = null; box.querySelectorAll('.over').forEach(x => x.classList.remove('over'));
    });
    a.addEventListener('dragover', e => { if (dragUrl && dragUrl !== t.url) { e.preventDefault(); a.classList.add('over'); } });
    a.addEventListener('dragleave', () => a.classList.remove('over'));
    a.addEventListener('drop', e => { e.preventDefault(); a.classList.remove('over'); if (dragUrl && dragUrl !== t.url) post({ type: 'fav-move', url: dragUrl, to: i }); });
    return a;
  });
  // Plus: ohne Verknüpfungen mittig, sonst rechts hinter der letzten
  const plus = el('button', 'tile add');
  plus.type = 'button';
  plus.title = tr('Verknüpfung hinzufügen');
  const pic = el('div', 'ic');
  pic.append(icon('plus'));
  plus.append(pic, el('span', null, tr(tiles.length ? 'Hinzufügen' : 'Verknüpfung hinzufügen')));
  plus.addEventListener('click', () => openDialog(null));
  const extra = [];
  if (!tiles.length && (state.spaces || []).length) {
    const imp = el('button', 'tile add');
    imp.type = 'button';
    imp.title = tr('Verknüpfungen aus einem anderen Space übernehmen');
    const ip = el('div', 'ic');
    ip.append(icon('layers'));
    imp.append(ip, el('span', null, tr('Übernehmen')));
    imp.addEventListener('click', () => spaceMenu(imp));
    extra.push(imp);
  }
  box.classList.toggle('no-favs', !tiles.length && !state.private);
  box.replaceChildren(...tiles, ...(state.private ? [] : [plus, ...extra]));
}

// ---------------------------------------------------------------- kleines Menü an einer Kachel
let menu = null;
function closeMenu() { if (menu) { menu.remove(); menu = null; } }
function tileMenu(t, anchor) {
  closeMenu();
  menu = el('div', 'nt-menu');
  const item = (ic, label, fn, cls = '') => {
    const b = el('button', 'mi ' + cls);
    b.type = 'button';
    b.append(icon(ic), el('span', null, label));
    b.addEventListener('click', () => { closeMenu(); fn(); });
    return b;
  };
  menu.append(
    item('edit', tr('Umbenennen …'), () => openDialog(t)),
    item('external', tr('In neuem Tab öffnen'), () => post({ type: 'go', q: t.url, newTab: true })),
    item('trash', tr('Entfernen'), () => removeTile(t), 'danger'));
  document.body.append(menu);
  const r = anchor.getBoundingClientRect();
  const w = menu.offsetWidth, h = menu.offsetHeight;
  menu.style.left = Math.max(8, Math.min(r.left, innerWidth - w - 8)) + 'px';
  menu.style.top = (r.bottom + h + 8 > innerHeight ? r.top - h - 6 : r.bottom + 6) + 'px';
}
document.addEventListener('mousedown', e => { if (menu && !menu.contains(e.target)) closeMenu(); });

// ---------------------------------------------------------------- Entfernen mit Rückweg
let undoNote = null, undoTimer = 0, canUndo = false;
function closeUndo() { clearTimeout(undoTimer); if (undoNote) { undoNote.remove(); undoNote = null; } }
function undoRemove() { if (!canUndo) return; canUndo = false; closeUndo(); post({ type: 'fav-undo' }); }
function removeTile(t) {
  post({ type: 'fav-del', url: t.url });
  canUndo = true;
  closeUndo();
  undoNote = el('div', 'nt-undo');
  undoNote.setAttribute('role', 'status');
  const back = el('button', 'nt-undo-btn', tr('Rückgängig'));
  back.type = 'button';
  back.addEventListener('click', undoRemove);
  undoNote.append(el('span', 'nt-undo-t', tr('Verknüpfung entfernt')), back);
  document.body.append(undoNote);
  undoTimer = setTimeout(closeUndo, 8000);
}
document.addEventListener('keydown', e => {
  if (!canUndo || e.key.toLowerCase() !== 'z' || !(IS_MAC ? e.metaKey : e.ctrlKey) || e.shiftKey || e.altKey) return;
  const f = e.target;
  if (f && f.matches && f.matches('input, textarea') && f.value) return;
  e.preventDefault();
  undoRemove();
});
function spaceMenu(anchor) {
  closeMenu();
  menu = el('div', 'nt-menu');
  for (const sp of state.spaces || []) {
    const b = el('button', 'mi');
    b.type = 'button';
    const n = el('span', 'mi-n');
    n.textContent = String(sp.count);
    b.append(icon('layers'), el('span', null, sp.name || tr('Space')), n);
    b.addEventListener('click', () => { closeMenu(); post({ type: 'fav-import', id: sp.id }); });
    menu.append(b);
  }
  document.body.append(menu);
  const r = anchor.getBoundingClientRect();
  const w = menu.offsetWidth, h = menu.offsetHeight;
  menu.style.left = Math.max(8, Math.min(r.left, innerWidth - w - 8)) + 'px';
  menu.style.top = (r.bottom + h + 8 > innerHeight ? r.top - h - 6 : r.bottom + 6) + 'px';
}

// ---------------------------------------------------------------- Dialog: hinzufügen / umbenennen
function openDialog(t) {
  closeMenu();
  const wrap = el('div', 'nt-modal');
  const card = el('form', 'nt-dialog glass glass-strong');
  card.autocomplete = 'off';
  const head = el('h2', null, tr(t ? 'Verknüpfung ändern' : 'Verknüpfung hinzufügen'));
  head.id = 'nt-dialog-title';
  card.setAttribute('role', 'dialog');
  card.setAttribute('aria-labelledby', 'nt-dialog-title');
  const field = (label, id) => {
    const input = el('input', 'input');
    input.id = id;
    const lab = el('label', 'nt-label', label);
    lab.htmlFor = id;
    const box = el('div', 'nt-field');
    box.append(lab, input);
    return [input, box];
  };
  const [name, nameBox] = field(tr('Name'), 'nt-f-name');
  name.value = t ? t.title : '';
  const [url, urlBox] = field(tr('Adresse'), 'nt-f-url');
  url.value = t ? t.url : '';
  url.spellcheck = false;
  const err = el('div', 'error');
  const cancel = el('button', 'btn', tr('Abbrechen'));
  cancel.type = 'button';
  const save = el('button', 'btn btn-primary', tr(t ? 'Speichern' : 'Hinzufügen'));
  save.type = 'submit';
  const row = el('div', 'row');
  row.append(t ? (() => { const d = el('button', 'btn btn-danger', tr('Entfernen')); d.type = 'button'; d.onclick = () => { removeTile(t); close(); }; return d; })() : el('span'), el('span', 'spacer'), cancel, save);
  card.append(head, nameBox, urlBox, err, row);
  wrap.append(card);
  document.body.append(wrap);
  const close = () => { wrap.remove(); document.removeEventListener('keydown', onKey); };
  const onKey = e => { if (e.key === 'Escape') close(); };
  document.addEventListener('keydown', onKey);
  wrap.addEventListener('mousedown', e => { if (e.target === wrap) close(); });
  cancel.onclick = close;
  card.onsubmit = e => {
    e.preventDefault();
    const u = url.value.trim();
    if (!looksLikeUrl(u)) { err.textContent = tr('Bitte eine gültige Adresse eingeben.'); url.focus(); return; }
    post({ type: t ? 'fav-edit' : 'fav-add', old: t ? t.url : null, title: name.value.trim(), url: u });
    close();
  };
  setTimeout(() => (t ? name : url).focus(), 30);
}

// ---------------------------------------------------------------- Daten von der Oberfläche
let lastJson = null;
function apply(m, fromCache = false) {
  // gleicher Stand wie beim letzten Zeichnen: nichts neu aufbauen
  const json = fromCache ? window.__ntRaw : JSON.stringify(m);
  if (json && json === lastJson) return;
  lastJson = json;
  state = m;
  lang = m.lang || 'en';
  setLanguage(lang);
  // Startseite zeigt: full (alles), empty (leer), shortcuts (nur Verknüpfungen), search (nur Suche)
  const lay = ['empty', 'shortcuts', 'search'].indexOf(m.ntLayout) >= 0 ? m.ntLayout : 'full';
  const ntEl = document.querySelector('.nt');
  ntEl.classList.toggle('l-empty', lay === 'empty');
  ntEl.classList.toggle('l-shortcuts', lay === 'shortcuts');
  ntEl.classList.toggle('l-search', lay === 'search');
  document.documentElement.classList.toggle('simple', m.simple === true);
  document.documentElement.classList.toggle('reduce-motion', !!m.reduceMotion);
  document.documentElement.classList.toggle('minimal', m.minimal !== false);
  // für das nächste Öffnen merken – dann steht alles sofort richtig da (private Seiten nicht, sonst erscheint der Hinweis auch in normalen Tabs)
  if (!fromCache && !m.private) { try { localStorage.setItem('lumen.nt', lastJson); window.__ntRaw = lastJson; } catch { /* egal */ } }
  if (m.vars) document.documentElement.setAttribute('style', m.vars);
  // Stil „Flach“ (wie Helium): einfarbig mit gewähltem Farbton – nach m.vars setzen (das ersetzt das style-Attribut)
  document.documentElement.classList.toggle('flat', !!m.flat);
  if (m.flat) { document.documentElement.style.setProperty('--th', String(m.th || 0)); document.documentElement.style.setProperty('--ts', String(m.ts || 0)); }
  document.documentElement.dataset.theme = m.mode || 'dark';
  document.documentElement.dataset.tone = m.tone || '';
  document.documentElement.dataset.glass = m.glass || 'normal';
  document.documentElement.lang = lang;
  // feste Grundfarbe aus dem Zwischenspeicher nur fürs allererste Bild: danach gilt die Farbe des gewählten Designs
  document.documentElement.style.removeProperty('background-color');
  if (window.__ntShow) window.__ntShow(); else document.documentElement.classList.add('themed');
  document.title = tr('Neuer Tab');
  $('#q').placeholder = searchHint(m.engine || 'DuckDuckGo');
  $('#q').setAttribute('aria-label', tr('Suchen'));
  renderTiles();
  renderRemote(m.private ? null : m.remoteTabs);
  const old = document.querySelector('.private-note');
  if (old) old.remove();
  if (m.private) $('.nt-bottom').append(el('div', 'private-note', m.privateText || tr('Privates Surfen: Verlauf, Cookies und Eingaben werden nach dem Schließen des Fensters gelöscht. Downloads und Lesezeichen bleiben.')));
}

// ---------------------------------------------------------------- Vorschläge unter dem Suchfeld
const sug = { id: 0, rows: [], sel: -1, box: null, typed: '' };
function closeSuggest() {
  sug.rows = []; sug.sel = -1;
  if (sug.box) { sug.box.remove(); sug.box = null; }
  $('#q').setAttribute('aria-expanded', 'false');
  $('#q').removeAttribute('aria-activedescendant');
}
function pickSuggest(r, newTab) {
  closeSuggest();
  post({ type: 'pick', kind: r.kind, value: r.value, newTab: !!newTab });
}
function markSuggest() {
  [...sug.box.children].forEach((b, i) => b.setAttribute('aria-selected', i === sug.sel ? 'true' : 'false'));
  if (sug.sel >= 0) $('#q').setAttribute('aria-activedescendant', 'nt-sug-' + sug.sel); else $('#q').removeAttribute('aria-activedescendant');
}
const SUG_ICON = { search: 'search', tab: 'tabs', command: 'command' };
function renderSuggest(rows) {
  if (!rows.length || document.activeElement !== $('#q')) { closeSuggest(); return; }
  sug.rows = rows; sug.sel = -1;
  if (!sug.box) { sug.box = el('div', 'nt-suggest'); sug.box.id = 'nt-suggest'; sug.box.setAttribute('role', 'listbox'); $('#search').append(sug.box); }
  sug.box.replaceChildren(...rows.map((r, i) => {
    const b = el('div', 'sg');
    b.id = 'nt-sug-' + i;
    b.setAttribute('role', 'option');
    const ic = el('span', 'sg-ic');
    if (r.icon) { const img = document.createElement('img'); img.alt = ''; img.src = r.icon; img.onerror = () => ic.replaceChildren(icon('globe')); ic.append(img); }
    else ic.append(icon(SUG_ICON[r.kind] || 'globe'));
    if (r.kind === 'command') ic.classList.add('mono');
    b.append(ic, el('span', 'sg-t', r.title));
    const sub = r.kind === 'tab' ? tr('Zum Tab wechseln') : r.kind === 'command' ? r.sub : r.sub ? hostOf(r.sub) || r.sub : '';
    if (sub) b.append(el('span', 'sg-s', sub));
    b.addEventListener('mousedown', e => e.preventDefault());
    b.addEventListener('click', e => pickSuggest(r, IS_MAC ? e.metaKey : e.ctrlKey));
    return b;
  }));
  $('#q').setAttribute('aria-expanded', 'true');
}
$('#q').setAttribute('role', 'combobox');
$('#q').setAttribute('aria-controls', 'nt-suggest');
$('#q').setAttribute('aria-expanded', 'false');
$('#q').addEventListener('input', () => {
  sug.typed = $('#q').value;
  if (!sug.typed.trim()) { closeSuggest(); post({ type: 'suggest-stop' }); return; }
  post({ type: 'suggest', id: ++sug.id, q: sug.typed });
});
$('#q').addEventListener('blur', () => { closeSuggest(); post({ type: 'suggest-stop' }); });
$('#q').addEventListener('keydown', e => {
  if (!sug.box || e.isComposing) return;
  if (e.key === 'ArrowDown' || e.key === 'ArrowUp') {
    e.preventDefault();
    const n = sug.rows.length;
    sug.sel = e.key === 'ArrowDown' ? (sug.sel + 2) % (n + 1) - 1 : (sug.sel + n + 1) % (n + 1) - 1;
    $('#q').value = sug.sel < 0 ? sug.typed : sug.rows[sug.sel].kind === 'search' || sug.rows[sug.sel].kind === 'command' ? sug.rows[sug.sel].value : sug.rows[sug.sel].sub;
    markSuggest();
  } else if (e.key === 'Escape') { e.preventDefault(); $('#q').value = sug.typed; closeSuggest(); }
  else if (e.key === 'Enter' && sug.sel >= 0) { e.preventDefault(); pickSuggest(sug.rows[sug.sel], IS_MAC ? e.metaKey : e.ctrlKey); }
});
function onHost(d) {
  if (!d) return;
  if (d.type === 'init') apply(d);
  else if (d.type === 'suggest' && d.id === sug.id) renderSuggest(d.rows || []);
}

if (host) host.addEventListener('message', e => onHost(e.data));
// Vorschau ohne Programm (z. B. eingebettet in die Browser-Vorschau): Daten per postMessage
else window.addEventListener('message', e => { if (e.data && e.data.type === 'init') apply(e.data); });
// Android: das Suchfeld der Startseite öffnet die Such-Ansicht der App (Eingabe über der Tastatur, kein Ruckeln)
if (window.LumenAndroid) $('#q').addEventListener('focus', e => { e.target.blur(); post({ type: 'focus-omni' }); });

$('#search').addEventListener('submit', e => {
  e.preventDefault();
  const q = $('#q').value.trim();
  if (q) post({ type: 'go', q });
});
if (window.__ntBoot) apply(window.__ntBoot, true);   // sofort mit dem Stand vom letzten Mal zeichnen
// Strg+Q auf der Startseite: springt in die Adressleiste oben (auch aus dem Suchfeld der Startseite heraus)
document.addEventListener('keydown', e => {
  if (IS_MAC || e.code !== 'KeyQ' || !e.ctrlKey || e.shiftKey || e.altKey || e.metaKey || e.repeat || e.isComposing) return;
  if (document.querySelector('.nt-modal, .nt-dialog')) return;   // offener Dialog (z. B. Verknüpfung bearbeiten)
  e.preventDefault();
  post({ type: 'focus-omni' });
});

post({ type: 'ready' });
if (!host) { apply({ name: 'Vorschau', engine: 'DuckDuckGo', tiles: [] }); window.__ntPreview = apply; }
