// Lunera – Sprache. Die App ist auf Deutsch geschrieben. Ist eine andere Sprache gewählt (oder das System
// in einer anderen Sprache), wird alles, was auf dem Bildschirm erscheint, automatisch übersetzt.
// Eigene Daten (Eintragsnamen, Notizen, Benutzernamen) werden nie übersetzt.

import { LANGS, ROWS, PATTERN_ROWS } from './lang.js';
import * as RU from './lang-ru.js';
import * as ZH from './lang-zh.js';
import * as NL from './lang-nl.js';
import * as JA from './lang-ja.js';
import * as CS from './lang-cs.js';
import { DIALECTS } from './lang-dialects.js';
import { CODES as IMPORT_CODES, IMPORT_ROWS } from './lang-import.js';
import { CODES as VAULT_CODES, VAULT_ROWS } from './lang-vault.js';

// Weitere Sprachen: je eine Datei, Reihenfolge wie ROWS (T) bzw. PATTERN_ROWS (P)
const EXTRA = { ru: RU, zh: ZH, nl: NL, ja: JA, cs: CS };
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

// Anmeldung ueber den Lunera Browser (Erweiterung im Browser)
const HANDOFF = {
  'Anmeldung wird übernommen …': { en: 'Taking over your sign-in …', es: 'Recuperando tu sesión …', fr: 'Reprise de ta connexion …', it: 'Recupero dell’accesso …', pt: 'A retomar o teu início de sessão …', tr: 'Oturumun devralınıyor …', pl: 'Przejmowanie logowania …', ru: 'Перенимаем вход …', zh: '正在接管登录 …', nl: 'Aanmelding wordt overgenomen …', ja: 'サインインを引き継いでいます …' },
  'Anmeldung übernommen, Tresor wird geöffnet …': { en: 'Signed in, opening your vault …', es: 'Sesión iniciada, abriendo la caja fuerte …', fr: 'Connecté, ouverture du coffre …', it: 'Accesso eseguito, apertura della cassaforte …', pt: 'Sessão iniciada, a abrir o cofre …', tr: 'Oturum açıldı, kasa açılıyor …', pl: 'Zalogowano, otwieranie sejfu …', ru: 'Вход выполнен, открываем хранилище …', zh: '已登录，正在打开保险库 …', nl: 'Aangemeld, kluis wordt geopend …', ja: 'サインインしました。保管庫を開いています …' },
  'Anmeldung übernommen, aber der Tresor ließ sich nicht öffnen.': { en: 'Signed in, but the vault could not be opened.', es: 'Sesión iniciada, pero no se pudo abrir la caja fuerte.', fr: 'Connecté, mais le coffre n’a pas pu être ouvert.', it: 'Accesso eseguito, ma non è stato possibile aprire la cassaforte.', pt: 'Sessão iniciada, mas não foi possível abrir o cofre.', tr: 'Oturum açıldı ama kasa açılamadı.', pl: 'Zalogowano, ale nie udało się otworzyć sejfu.', ru: 'Вход выполнен, но хранилище открыть не удалось.', zh: '已登录，但无法打开保险库。', nl: 'Aangemeld, maar de kluis kon niet worden geopend.', ja: 'サインインしましたが、保管庫を開けませんでした。' },
  'Grund:': { en: 'Reason:', es: 'Motivo:', fr: 'Raison :', it: 'Motivo:', pt: 'Motivo:', tr: 'Neden:', pl: 'Powód:', ru: 'Причина:', zh: '原因：', nl: 'Reden:', ja: '理由：' },
  'unbekannter Fehler': { en: 'unknown error', es: 'error desconocido', fr: 'erreur inconnue', it: 'errore sconosciuto', pt: 'erro desconhecido', tr: 'bilinmeyen hata', pl: 'nieznany błąd', ru: 'неизвестная ошибка', zh: '未知错误', nl: 'onbekende fout', ja: '不明なエラー' },
  'Bitte melde dich zuerst im Lunera Browser an.': { en: 'Please sign in to Lunera Browser first.', es: 'Primero inicia sesión en Lunera Browser.', fr: 'Connecte-toi d’abord dans Lunera Browser.', it: 'Accedi prima a Lunera Browser.', pt: 'Inicia primeiro sessão no Lunera Browser.', tr: 'Lütfen önce Lunera Browser’da oturum aç.', pl: 'Najpierw zaloguj się w Lunera Browser.', ru: 'Сначала войди в Lunera Browser.', zh: '请先登录 Lunera Browser。', nl: 'Meld je eerst aan in Lunera Browser.', ja: 'まず Lunera Browser にサインインしてください。' },
  'Bitte im Lunera Browser öffnen.': { en: 'Please open it in Lunera Browser.', es: 'Ábrela en Lunera Browser.', fr: 'Ouvre-la dans Lunera Browser.', it: 'Aprila in Lunera Browser.', pt: 'Abre-a no Lunera Browser.', tr: 'Lütfen Lunera Browser’da aç.', pl: 'Otwórz je w Lunera Browser.', ru: 'Открой его в Lunera Browser.', zh: '请在 Lunera Browser 中打开。', nl: 'Open het in Lunera Browser.', ja: 'Lunera Browser で開いてください。' },
  'Erneut prüfen': { en: 'Check again', es: 'Comprobar de nuevo', fr: 'Vérifier à nouveau', it: 'Controlla di nuovo', pt: 'Verificar novamente', tr: 'Tekrar kontrol et', pl: 'Sprawdź ponownie', ru: 'Проверить снова', zh: '再次检查', nl: 'Opnieuw controleren', ja: 'もう一度確認' },
  'Erneut versuchen': { en: 'Try again', es: 'Reintentar', fr: 'Réessayer', it: 'Riprova', pt: 'Tentar novamente', tr: 'Tekrar dene', pl: 'Spróbuj ponownie', ru: 'Повторить', zh: '重试', nl: 'Opnieuw proberen', ja: '再試行' },
  'Mit deinem Lunera Konto anmelden': { en: 'Sign in with your Lunera account', es: 'Inicia sesión con tu cuenta Lunera', fr: 'Connecte-toi avec ton compte Lunera', it: 'Accedi con il tuo account Lunera', pt: 'Inicia sessão com a tua conta Lunera', tr: 'Lunera hesabınla oturum aç', pl: 'Zaloguj się kontem Lunera', ru: 'Войди с учётной записью Lunera', zh: '使用 Lunera 账户登录', nl: 'Meld je aan met je Lunera account', ja: 'Lunera アカウントでサインイン' },
  'Anmelden': { en: 'Sign in', es: 'Iniciar sesión', fr: 'Se connecter', it: 'Accedi', pt: 'Iniciar sessão', tr: 'Oturum aç', pl: 'Zaloguj się', ru: 'Войти', zh: '登录', nl: 'Aanmelden', ja: 'サインイン' },
  'Anmelden hat nicht geklappt.': { en: 'Sign-in failed.', es: 'No se pudo iniciar sesión.', fr: 'La connexion a échoué.', it: 'Accesso non riuscito.', pt: 'Não foi possível iniciar sessão.', tr: 'Oturum açılamadı.', pl: 'Logowanie nie powiodło się.', ru: 'Не удалось войти.', zh: '登录失败。', nl: 'Aanmelden is mislukt.', ja: 'サインインできませんでした。' },
  'Erweiterung': { en: 'Extension', es: 'Extensión', fr: 'Extension', it: 'Estensione', pt: 'Extensão', tr: 'Uzantı', pl: 'Rozszerzenie', ru: 'Расширение', zh: '扩展', nl: 'Extensie', ja: '拡張機能' },
  'nur in der Desktop-App': { en: 'only in the desktop app' },
  'Zeitüberschreitung': { en: 'Timed out' },
  'Umbenennung konnte nicht für den Lunera-Browser vermerkt werden.': { en: 'The rename could not be recorded for Lunera Browser.' },
  'Gemeinsame Anmeldung nicht lesbar': { en: 'Shared sign-in not readable' },
  'Abmelden in den anderen Lunera-Apps hat nicht geklappt.': { en: 'Signing out of the other Lunera apps failed.' },
  'Fehler': { en: 'Error' },
  'Lese Daten …': { en: 'Reading data …', es: 'Leyendo datos …', fr: 'Lecture des données …', it: 'Lettura dei dati …', pt: 'A ler os dados …', tr: 'Veriler okunuyor …', pl: 'Odczytywanie danych …', ru: 'Чтение данных …', nl: 'Gegevens lezen …', ja: 'データを読み取っています…', zh: '正在读取数据…' },
  'Die Lunera-Daten sind weiterhin nicht lesbar.': { en: 'The Lunera data is still not readable.', es: 'Los datos de Lunera siguen sin poder leerse.', fr: 'Les données de Lunera restent illisibles.', it: 'I dati di Lunera non sono ancora leggibili.', pt: 'Os dados do Lunera continuam ilegíveis.', tr: 'Lunera verileri hâlâ okunamıyor.', pl: 'Danych Lunera nadal nie można odczytać.', ru: 'Данные Lunera по-прежнему не читаются.', nl: 'De gegevens van Lunera zijn nog steeds niet leesbaar.', ja: 'Luneraのデータはまだ読み取れません。', zh: '仍无法读取 Lunera 数据。' },
  'Deine Lunera-Daten konnten nicht gelesen werden.': { en: 'Your Lunera data could not be read.', es: 'No se pudieron leer tus datos de Lunera.', fr: 'Tes données Lunera n’ont pas pu être lues.', it: 'Impossibile leggere i tuoi dati di Lunera.', pt: 'Não foi possível ler os teus dados do Lunera.', tr: 'Lunera verilerin okunamadı.', pl: 'Nie udało się odczytać twoich danych Lunera.', ru: 'Не удалось прочитать ваши данные Lunera.', nl: 'Je gegevens van Lunera konden niet worden gelezen.', ja: 'Luneraのデータを読み取れませんでした。', zh: '无法读取你的 Lunera 数据。' },
  'Es wurde nichts verändert. Die Datei ist vermutlich gerade gesperrt (z. B. durch einen Virenscanner oder eine andere Lunera-App). Bitte versuche es gleich noch einmal.': { en: 'Nothing was changed. The file is probably locked right now (e.g. by a virus scanner or another Lunera app). Please try again in a moment.', es: 'No se ha cambiado nada. Probablemente el archivo está bloqueado en este momento (por ejemplo, por un antivirus u otra aplicación de Lunera). Inténtalo de nuevo en un momento.', fr: 'Rien n’a été modifié. Le fichier est sans doute verrouillé en ce moment (par exemple par un antivirus ou une autre application Lunera). Réessaie dans un instant.', it: 'Non è stato modificato nulla. Il file è probabilmente bloccato in questo momento (ad esempio da un antivirus o da un’altra app Lunera). Riprova tra poco.', pt: 'Nada foi alterado. O ficheiro está provavelmente bloqueado neste momento (por exemplo, por um antivírus ou outra aplicação Lunera). Tenta novamente daqui a pouco.', tr: 'Hiçbir şey değiştirilmedi. Dosya şu anda büyük olasılıkla kilitli (örneğin bir virüs tarayıcısı veya başka bir Lunera uygulaması tarafından). Lütfen birazdan yeniden dene.', pl: 'Nic nie zostało zmienione. Plik jest prawdopodobnie teraz zablokowany (np. przez program antywirusowy lub inną aplikację Lunera). Spróbuj ponownie za chwilę.', ru: 'Ничего не изменено. Вероятно, файл сейчас занят (например, антивирусом или другим приложением Lunera). Повторите попытку чуть позже.', nl: 'Er is niets gewijzigd. Het bestand is waarschijnlijk even vergrendeld (bijvoorbeeld door een virusscanner of een andere Lunera-app). Probeer het zo nog eens.', ja: '何も変更されていません。ファイルが一時的にロックされているようです（ウイルス対策ソフトや別のLuneraアプリなど）。少し待ってからもう一度お試しください。', zh: '未作任何更改。文件可能暂时被占用（例如被杀毒软件或其他 Lunera 应用占用）。请稍后重试。' }
};
for (const row of IMPORT_ROWS) IMPORT_CODES.forEach((code, i) => { if (DICTS[code] && row[i + 1]) DICTS[code][row[0]] = row[i + 1]; });
for (const [de, byLang] of Object.entries(HANDOFF)) {
  for (const [code, text] of Object.entries(byLang)) if (DICTS[code]) DICTS[code][de] = text;
}

for (const row of VAULT_ROWS) VAULT_CODES.forEach((code, i) => { if (DICTS[code]) DICTS[code][row[0]] = row[i + 1]; });
Object.assign(DICTS.cs, CS.X);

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

// `langs`: Sprache der Oberfläche von Lunera, sonst die des Systems
export function resolveLanguage(pref, langs) {
  if (pref && pref !== 'auto' && SUPPORTED.includes(pref)) return pref;
  const list = langs && langs.length ? langs : navigator.languages && navigator.languages.length ? navigator.languages : [navigator.language || 'de'];
  for (const l of list) {
    const code = String(l).toLowerCase().split('-')[0];
    if (SUPPORTED.includes(code) && !DIALECTS[code]) return code;
  }
  return 'en';
}

export function currentLanguage() { return lang; }

export function locale() {
  return { en: 'en-GB', es: 'es-ES', fr: 'fr-FR', it: 'it-IT', pt: 'pt-PT', tr: 'tr-TR', pl: 'pl-PL', ru: 'ru-RU', zh: 'zh-CN', nl: 'nl-NL', ja: 'ja-JP', cs: 'cs-CZ' }[lang] || 'de-DE';
}

// Die App hieß früher „Lunera“ und heißt jetzt „Lunera Vault“. Die Wörterbücher verwenden noch den alten Namen:
// beim Nachschlagen „Lunera Vault“ → „Lunera“, in der Übersetzung „Lunera“ → „Lunera Vault“.
const BRAND_NEW = /\bLunera[ -]Vault\b/g;
const BRAND_OLD = /\bLunera\b(?! Vault)/g;
// Meldungen aus älteren Programmen und Servern tragen noch den alten Namen
const BRAND_PREV = /\bLunera([ -])Lock\b/g;

// Keine Binde- und Gedankenstriche in sichtbaren Texten (Wunsch des Nutzers), in jeder Sprache. Ausnahme: „Master-Passwort“.
// Eigene Daten (Einträge, Werte, Notizen) laufen hier nie durch (USER_CONTENT unten).
const RANGE = { de: ' bis ', en: ' to ', nl: ' tot ', fr: ' à ', es: ' a ', it: ' a ', pt: ' a ', tr: ' ile ', pl: ' do ', ru: ' до ', zh: '至', ja: '〜', cs: ' až ' };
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
    .replace(/(\p{L})-(?!(?<=\bMaster-)Passw)(?=\p{L})/gu, '$1 ')
    .replace(/(\p{L})-(?=\s)/gu, '$1')
    .replace(/,\s*,/g, ',').replace(/,\s*([.!?:])/g, '$1')
    .replace(/\u0001(\d+)\u0001/g, (_, i) => kept[+i]);
}
function tr(text) { return nodash(trLang(typeof text === 'string' ? text.replace(BRAND_PREV, 'Lunera$1Vault') : text)); }
function trLang(text) {
  if (!dict) return text;
  const t = text.trim();
  if (!t) return text;
  if (dict[t] === undefined && BRAND_NEW.test(t)) {
    BRAND_NEW.lastIndex = 0;
    const old = t.replace(BRAND_NEW, 'Lunera');
    const o = trLang(old);
    if (o === old) return text;
    return text.replace(t, () => o.replace(BRAND_OLD, 'Lunera Vault'));
  }
  let out = dict[t];
  if (out === undefined) {
    // Entsperren-Seite: der Benutzername steckt im Satz, die Vorlage steht mit $1 in der Tabelle
    const um = /^Angemeldet als (.+)\. Gib dein Master-Passwort ein, um den Tresor zu öffnen\.$/.exec(t);
    const tpl = um && dict['Angemeldet als $1. Gib dein Master-Passwort ein, um den Tresor zu öffnen.'];
    if (tpl) out = tpl.replace('$1', () => um[1]);
  }
  if (out === undefined && !PATTERNS.some(p => p.re.test(t))) {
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
