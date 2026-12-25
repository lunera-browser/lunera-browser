// Lunera – Sprache. Die App ist auf Deutsch geschrieben. Ist eine andere Sprache gewählt (oder das System
// in einer anderen Sprache), wird alles, was auf dem Bildschirm erscheint, automatisch übersetzt.
// Eigene Daten (Eintragsnamen, Notizen, Benutzernamen) werden nie übersetzt.

import { LANGS, ROWS, PATTERN_ROWS } from './lang.js';
import * as RU from './lang-ru.js';
import * as ZH from './lang-zh.js';
import * as NL from './lang-nl.js';
import * as JA from './lang-ja.js';
import { DIALECTS } from './lang-dialects.js';

// Weitere Sprachen: je eine Datei, Reihenfolge wie ROWS (T) bzw. PATTERN_ROWS (P)
const EXTRA = { ru: RU, zh: ZH, nl: NL, ja: JA };
const RTL = [];

export const SUPPORTED = ['de', ...LANGS, ...Object.keys(EXTRA), ...Object.keys(DIALECTS)];

// Wörterbücher je Sprache aus der Tabelle aufbauen
const DICTS = {};
LANGS.forEach((lang, i) => {
  const d = {};
  for (const row of ROWS) if (row[i + 1]) d[row[0]] = row[i + 1];
  DICTS[lang] = d;
});
for (const [lang, mod] of Object.entries(EXTRA)) {
  if (mod.T.length !== ROWS.length) { console.warn('Sprachdatei unvollständig:', lang, mod.T.length, ROWS.length); continue; }
  const d = {};
  ROWS.forEach((row, i) => { if (mod.T[i]) d[row[0]] = mod.T[i]; });
  DICTS[lang] = d;
}
for (const [code, d] of Object.entries(DIALECTS)) DICTS[code] = d;

// Texte mit eingesetzten Werten. Reihenfolge = PATTERN_ROWS in lang.js.
// tr: Nummern der Werte, die selbst übersetzt werden sollen
const PATTERNS = [
  { re: /^Gib die Adresse ein, unter der (.+) auf deinem Homeserver läuft\.$/ },
  { re: /^Unter dieser Adresse läuft kein (.+)-Server\.$/ },
  { re: /^Willkommen bei (.+)!$/ },
  { re: /^Dann zeigt (.+) die 6-stelligen Codes an – wie eine Authenticator-App\.$/ },
  { re: /^2\. Name: (.+), Schlüssel: der Code unten, Typ: zeitbasiert\.$/ },
  { re: /^Das ist kein (.+)-Export\.$/ },
  { re: /^(.+) – wird in 30 s aus der Zwischenablage gelöscht$/, tr: [1] },
  { re: /^Code für (.+) kopiert$/ },
  { re: /^Für (.+)$/ },
  { re: /^Geändert: (.+)$/ },
  { re: /^✓ „(.+)“ ist verfügbar$/ },
  { re: /^✗ „(.+)“ ist schon vergeben$/ },
  { re: /^Benutzername ist jetzt „(.+)“$/ },
  { re: /^Konten \((\d+)\)$/ },
  { re: /^(\d+) verschlüsselte Einträge$/ },
  { re: /^zuletzt angemeldet: (.+)$/ },
  { re: /^gültig bis (.+)$/ },
  { re: /^Einladungscode für (.+) – wird nur jetzt angezeigt, gültig bis (.+)$/ },
  { re: /^Offline-Kopie vom (.+) – nur lesen\. Änderungen sind im Heimnetz möglich\.$/ },
  { re: /^(\d+) Einträge aus „(.+)“ werden verschlüsselt in deinen Tresor übernommen\.$/ },
  { re: /^(\d+) Einträge importiert$/ },
  { re: /^„(.+)“ wird endgültig gelöscht\.$/ },
  { re: /^(.+) und alle (\d+) Einträge werden endgültig gelöscht\.$/ },
  { re: /^(.+) kann sich danach nur mit dem Master-Passwort anmelden und sollte 2FA neu einrichten\.$/ },
  { re: /^Der Eintrag „(.+)“ gehört zu (.+), die geöffnete Seite ist aber (.+)\. Trotzdem ausfüllen\?$/ },
  { re: /^2FA für (.+) hinzugefügt$/ },
  { re: /^Zu viele Fehlversuche\. Bitte (\d+) Sekunden warten\.$/ },
  { re: /^Fehler (\d+)$/ },
  { re: /^(\d+) Min\.$/ },
  { re: /^Ungültiges Feld: (.+)$/ },
  { re: /^Version (.+)$/ }
];

let lang = 'de';
let dict = null;

export function resolveLanguage(pref) {
  if (pref && pref !== 'auto' && SUPPORTED.includes(pref)) return pref;
  const list = (navigator.languages && navigator.languages.length ? navigator.languages : [navigator.language || 'de']);
  for (const l of list) {
    const code = String(l).toLowerCase().split('-')[0];
    if (SUPPORTED.includes(code) && !DIALECTS[code]) return code;
  }
  return 'en';
}

export function currentLanguage() { return lang; }

export function locale() {
  return { en: 'en-GB', es: 'es-ES', fr: 'fr-FR', it: 'it-IT', pt: 'pt-PT', tr: 'tr-TR', pl: 'pl-PL', ru: 'ru-RU', zh: 'zh-CN', nl: 'nl-NL', ja: 'ja-JP' }[lang] || 'de-DE';
}

// Die App hieß früher „Lunera“ und heißt jetzt „Lunera Vault“. Die Wörterbücher verwenden noch den alten Namen:
// beim Nachschlagen „Lunera Vault“ → „Lunera“, in der Übersetzung „Lunera“ → „Lunera Vault“.
const BRAND_NEW = /\bLunera[ -]Vault\b/g;
const BRAND_OLD = /\bLunera\b(?! Vault)/g;
// Meldungen aus älteren Programmen und Servern tragen noch den alten Namen
const BRAND_PREV = /\bLunera([ -])Lock\b/g;

// Keine Binde- und Gedankenstriche in sichtbaren Texten (Wunsch des Nutzers), in jeder Sprache.
// Eigene Daten (Einträge, Werte, Notizen) laufen hier nie durch (USER_CONTENT unten).
const RANGE = { de: ' bis ', en: ' to ', nl: ' tot ', fr: ' à ', es: ' a ', it: ' a ', pt: ' a ', tr: ' ile ', pl: ' do ', ru: ' до ', zh: '至', ja: '〜' };
function nodash(s) {
  if (typeof s !== 'string' || (s.indexOf('-') < 0 && s.indexOf('–') < 0 && s.indexOf('—') < 0)) return s;
  // Adressen und Hostnamen (mit @ oder Punkt zwischen Zeichen) bleiben unverändert: my-bank.de ist nicht „my bank.de“
  const kept = [];
  s = s.replace(/\S*(?:@|[\p{L}\d]\.[\p{L}\d])\S*/gu, m => (m.indexOf('-') < 0 ? m : '\u0001' + (kept.push(m) - 1) + '\u0001'));
  return s
    .replace(/(\d)\s*[–—]\s*(\d)/g, (_, a, b) => a + (RANGE[lang] || ' / ') + b)
    .replace(/\s+[–—]\s+/g, ', ')
    .replace(/^\s*[–—]\s*/, '').replace(/\s*[–—]\s*$/, '')
    .replace(/(?<![\p{L}\d])(\p{L})\s*[–—]\s*(\p{L})(?![\p{L}\d])/gu, (_, a, b) => a + (RANGE[lang] || ' / ') + b)
    .replace(/[–—]/g, ', ')
    .replace(/\bE-Mail/g, 'Email').replace(/\be-mail/g, 'email')
    .replace(/(\p{L})-(?=\p{L})/gu, '$1 ')
    .replace(/(\p{L})-(?=\s)/gu, '$1')
    .replace(/,\s*,/g, ',').replace(/,\s*([.!?:])/g, '$1')
    .replace(/\u0001(\d+)\u0001/g, (_, i) => kept[+i]);
}
function tr(text) { return nodash(trLang(typeof text === 'string' ? text.replace(BRAND_PREV, 'Lunera$1Vault') : text)); }
function trLang(text) {
  if (!dict) return text;
  const t = text.trim();
  if (!t) return text;
  if (BRAND_NEW.test(t)) {
    BRAND_NEW.lastIndex = 0;
    const old = t.replace(BRAND_NEW, 'Lunera');
    const o = trLang(old);
    if (o === old) return text;
    return text.replace(t, () => o.replace(BRAND_OLD, 'Lunera Vault'));
  }
  let out = dict[t];
  if (out === undefined) {
    // Zusammengesetzte Zeilen wie „Tresor · lokal“ teilweise übersetzen
    for (const sep of [' · ', ' – ']) {
      if (out === undefined && t.includes(sep)) {
        const joined = t.split(sep).map(p => trLang(p)).join(sep);
        if (joined !== t) out = joined;
      }
    }
  }
  if (out === undefined) {
    const li = LANGS.indexOf(lang);
    for (let i = 0; i < PATTERNS.length; i++) {
      const m = PATTERNS[i].re.exec(t);
      if (!m) continue;
      const rep = EXTRA[lang] ? EXTRA[lang].P[i] : (PATTERN_ROWS[i] && PATTERN_ROWS[i][li]);
      if (!rep) break;
      const groups = m.slice(1).map((g, gi) => (PATTERNS[i].tr && PATTERNS[i].tr.includes(gi + 1) ? trLang(g) : g));
      out = rep.replace(/\$(\d)/g, (_, d) => groups[d - 1] || '');
      break;
    }
  }
  if (out === undefined) return text;
  return text.replace(t, () => out);
}

const ATTRS = ['placeholder', 'title', 'aria-label'];

// Eigene Daten nie übersetzen: Eintragsnamen, Werte, Notizen, Benutzernamen
const USER_CONTENT = '[translate="no"], script, style, textarea, input, .val, .item .meta, .detail .detail-head h2, .card b, .me .who b, .account-row b, .acct span:not(.acct-label), .secret, .invite-code, .gen-out, .group-name, kbd, code, pre, a[href^="http"]';

function skip(el) {
  return el.closest && el.closest(USER_CONTENT);
}

let done = new WeakMap();
function walk(node) {
  if (!node) return;
  if (node.nodeType === 3) {
    if (node.parentElement && skip(node.parentElement)) return;
    // schon uebersetzten Text nicht noch einmal uebersetzen (Polnisch: Nein -> Nie -> Nigdy)
    if (done.get(node) === node.nodeValue) return;
    const v = tr(node.nodeValue);
    done.set(node, v);
    if (v !== node.nodeValue) node.nodeValue = v;
    return;
  }
  if (node.nodeType !== 1) return;
  if (node.getAttribute('translate') === 'no') return;
  for (const a of ATTRS) {
    if (node.hasAttribute(a)) {
      const v = node.getAttribute(a), n = tr(v);
      if (n !== v) node.setAttribute(a, n);
    }
  }
  if (node.tagName === 'SCRIPT' || node.tagName === 'STYLE') return;
  node.childNodes.forEach(walk);
}

let observer = null;

export function setLanguage(next) {
  lang = SUPPORTED.includes(next) ? next : 'de';
  done = new WeakMap();
  dict = lang === 'de' ? null : DICTS[lang];
  document.documentElement.lang = lang.split('-')[0];
  document.documentElement.dir = RTL.includes(lang) ? 'rtl' : 'ltr';
  if (!observer) {   // auch auf Deutsch: die Strich-Bereinigung gilt in jeder Sprache
    observer = new MutationObserver(list => {
      for (const m of list) {
        if (m.type === 'childList') m.addedNodes.forEach(walk);
        else walk(m.target);
      }
    });
    observer.observe(document.body, { childList: true, subtree: true, characterData: true, attributes: true, attributeFilter: ATTRS });
  }
  walk(document.body);
}

export function translate(text) { return tr(text); }
