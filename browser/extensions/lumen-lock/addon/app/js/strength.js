// Lunera Vault: Passwortstärke. Bekannte Wörter, Jahre und einfache Reihen zählen kaum.

const WORDS = new Set(('passwort password kennwort passwd pass login admin administrator root user test demo gast guest geheim secret master schluessel schlüssel key ' +
  'hallo hello hallo servus welcome willkommen start anmeldung zugang internet computer laptop handy iphone samsung android windows apple google facebook instagram amazon netflix paypal youtube twitter tiktok spotify ebay microsoft lunera vault tresor ' +
  'sommer winter herbst frühling fruehling spring summer autumn januar februar märz maerz april mai juni juli august september oktober november dezember january february march may june july october december ' +
  'montag dienstag mittwoch donnerstag freitag samstag sonntag monday tuesday wednesday thursday friday saturday sunday ' +
  'schatz liebe love iloveyou ichliebedich baby engel angel prinzessin princess sonne sunshine sonnenschein mond moon stern star himmel regen blume flower ' +
  'mama papa oma opa mutter vater bruder schwester familie family freund friend kind hund katze maus pferd tiger löwe loewe dog cat horse lion bear dragon drache monkey affe vogel fisch butterfly ' +
  'fussball fußball football soccer baseball basketball hockey tennis bayern dortmund schalke hamburg berlin münchen muenchen koeln köln wien zürich zuerich deutschland germany austria schweiz europa ' +
  'superman batman spiderman pokemon pikachu minecraft fortnite roblox starwars matrix naruto shadow ninja killer hunter ranger ' +
  'michael thomas andreas stefan peter daniel alexander christian martin markus sebastian david robert jessica jennifer michelle nicole sabrina sandra anna maria julia laura lena lisa sarah sophie emma mia hannah leon lukas felix jonas paul max tim jan nico charlie george jordan harley ashley andrew joshua matthew ' +
  'haus auto geld money bank arbeit work schule school büro buero office garten kaffee coffee pizza schokolade chocolate zucker bier wein cookie cheese kuchen apfel banane orange ' +
  'gott jesus gold silber silver diamond power freedom freiheit trustno letmein access changeme default temp abc asdf qwertz qwerty azerty superstar computer server router wlan wifi').split(/\s+/));
const MAX_WORD = 16;
const LEET = { 0: 'o', 1: 'i', 3: 'e', 4: 'a', 5: 's', 7: 't', '@': 'a', $: 's', '!': 'i' };
const RUNS = ['abcdefghijklmnopqrstuvwxyz', '01234567890', 'qwertzuiopü', 'qwertyuiop', 'asdfghjklöä', 'yxcvbnm', 'zxcvbnm', 'azertyuiop', 'qayxswedc'];
const LABELS = ['–', 'Schwach', 'Mittel', 'Stark', 'Sehr stark'];

const back = s => [...s].reverse().join('');
const ALL_RUNS = [...RUNS, ...RUNS.map(back)];

function runAt(low, i) {
  let same = 1;
  while (low[i + same] === low[i]) same++;
  let best = same >= 3 ? same : 0;
  for (const r of ALL_RUNS) {
    let at = r.indexOf(low[i]);
    if (at < 0) continue;
    let n = 1;
    while (at + n < r.length && low[i + n] === r[at + n]) n++;
    if (n >= 3 && n > best) best = n;
  }
  return best;
}

function wordAt(low, plain, i, own) {
  for (let n = Math.min(MAX_WORD, low.length - i); n >= 3; n--) {
    for (const s of [low.slice(i, i + n), plain.slice(i, i + n)]) if (WORDS.has(s) || own.has(s)) return n;
  }
  return 0;
}

// known: eigene Angaben wie Benutzername und Website, sie zählen wie bekannte Wörter
export function passwordStrength(pw, known = []) {
  if (!pw) return { bits: 0, label: LABELS[0], level: 0 };
  const text = String(pw).slice(0, 256);
  const low = text.toLowerCase();
  const plain = [...low].map(c => LEET[c] || c).join('').slice(0, low.length);
  const own = new Set(known.flatMap(k => String(k || '').toLowerCase().split(/[^\p{L}\d]+/u)).filter(k => k.length >= 4));
  let pool = 0;
  if (/[a-z]/.test(text)) pool += 26;
  if (/[A-Z]/.test(text)) pool += 26;
  if (/[0-9]/.test(text)) pool += 10;
  if (/[^a-zA-Z0-9]/.test(text)) pool += 30;
  const each = Math.log2(Math.max(pool, 2));
  let bits = 0;
  for (let i = 0; i < low.length;) {
    const word = wordAt(low, plain, i, own), run = runAt(low, i);
    const year = /^(19|20)\d\d/.test(low.slice(i, i + 4)) ? 4 : 0;
    if (word && word >= run) { bits += 9; i += word; }
    else if (year && year >= run) { bits += 5; i += year; }
    else if (run) { bits += 4 + Math.log2(run); i += run; }
    else { bits += each; i++; }
  }
  bits = Math.round(bits);
  const level = bits < 40 ? 1 : bits < 60 ? 2 : bits < 80 ? 3 : 4;
  return { bits, label: LABELS[level], level };
}
