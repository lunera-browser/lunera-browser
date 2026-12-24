// Lunera: zeigt nur die Einstellungsseite der bisherigen Oberflaeche (Vorlage fuer about:preferences).
import { translate } from "./i18n-browser.js";
// Erst wenn die Einstellungs-Bruecke openSettings uebernommen hat, sonst landen Aenderungen nicht in den Prefs.
// Ebenso die Werbeblocker-Bruecke (hoechstens 3 s, damit die Seite bei einem Fehler dort trotzdem aufgeht).
const t0 = Date.now();
const ready = () => window.__lumenPreview && (typeof Services === "undefined" ||
  (window.__lumenSettingsBridge && (window.__lumenShieldBridge || Date.now() - t0 > 3000)));
const wait = () => new Promise(r => {
  if (ready()) { r(window.__lumenPreview); return; }
  const t = setInterval(() => { if (ready()) { clearInterval(t); r(window.__lumenPreview); } }, 5);
});
const P = await wait();
await P.startGuest();
P.S.user = { guest: false, uid: "lumen", username: "lumen", scope: "local" };
if (typeof Services !== "undefined" && P.S.win) {
  P.S.win.version = Services.prefs.getStringPref("lunera.version", "") || Services.appinfo.version;
  P.S.win.engine = "Gecko " + Services.appinfo.platformVersion;
}
P.openSettings();
document.documentElement.classList.add("lumen-settings-only");

// Gruppen in der Navigation. Unter Design und Startseite steht nur der Hinweis auf den Space.
const GROUPS = { "Design": "Aussehen und Start", "Sicherheit und Datenschutz": "Schutz", "Tabs": "Browser" };
// Farbtoene der alten Seite (TINTS in browser.js), fuer die Akzentlinie in der Mini-Vorschau
const TINT_HS = { sturm: [210, 20], ruhe: [70, 12], nacht: [232, 20], grau: [0, 0], schiefer: [215, 12], ozean: [200, 22], salbei: [140, 10], wald: [155, 18], sand: [38, 22], terrakotta: [15, 24], pflaume: [300, 10] };

// Die Oberflaeche wird nach dem Zeichnen uebersetzt: Bereiche unter dem deutschen und dem uebersetzten Namen finden
const both = map => {
  const out = {};
  for (const [k, v] of Object.entries(map)) { out[k] = v; out[translate(k)] = v; }
  return out;
};
const SPACE_SECTIONS = both({ "Design": "Farbton und Hintergrund gelten nur im Space „%s“.", "Startseite": "Gilt nur im Space „%s“." });
function spaceName() {
  try {
    const list = JSON.parse(Services.prefs.getStringPref("lumen.spaces", "[]"));
    if (!Array.isArray(list) || !list.length) return "";
    const id = Services.prefs.getStringPref("lumen.space.current", "");
    const sp = list.find(x => x && x.id == id) || list[0];
    const name = String((sp && sp.name) || "").trim();
    return name.length > 40 ? name.slice(0, 39) + "…" : name;
  } catch { return ""; }
}
// Nach einem Update steht bei „Über“ ein Punkt, bis der Bereich angeklickt wurde
const NEWS_PREF = "lunera.news.seen";
const newsVersion = typeof Services === "undefined" ? "" : Services.prefs.getStringPref("lunera.version", "");
let news = false;
if (newsVersion) {
  const seen = Services.prefs.getStringPref(NEWS_PREF, "");
  if (!seen) Services.prefs.setStringPref(NEWS_PREF, newsVersion);
  news = !!seen && seen !== newsVersion;
}
window.__lumenNewsSeen = () => {
  if (!news) return;
  news = false;
  Services.prefs.setStringPref(NEWS_PREF, newsVersion);
  document.querySelector(".lumen-nav-dot")?.remove();
};
const ABOUT = new Set(["Über", translate("Über")]);
function decorate() {
  const groups = both(GROUPS);
  const space = typeof Services === "undefined" ? "" : spaceName();
  for (const item of document.querySelectorAll(".set-nav-item")) {
    const label = item.textContent.trim();
    const group = groups[label];
    const prev = item.previousElementSibling;
    if (group && !(prev && prev.classList.contains("lumen-nav-group"))) {
      const g = document.createElement("div");
      g.className = "lumen-nav-group";
      g.textContent = group;
      item.before(g);
    }
    if (news && ABOUT.has(label) && !item.querySelector(".lumen-nav-dot")) {
      const dot = document.createElement("i");
      dot.className = "lumen-nav-dot";
      dot.setAttribute("role", "img");
      dot.setAttribute("aria-label", translate("Neuerungen"));
      dot.title = translate("Neuerungen");
      item.append(dot);
      item.addEventListener("click", window.__lumenNewsSeen, { once: true });
    }
  }
  for (const h of document.querySelectorAll(".set-sec-h")) {
    const title = h.textContent.trim();
    const text = space && SPACE_SECTIONS[title] ? translate(SPACE_SECTIONS[title]).replace("%s", () => space) : "";
    const next = h.nextElementSibling;
    if (text && next && next.classList.contains("lumen-sec-sub")) {
      if (next.textContent !== text) next.textContent = text;
    } else if (text) {
      const p = document.createElement("p");
      p.className = "lumen-sec-sub";
      p.textContent = text;
      h.after(p);
    }
  }
  const light = document.documentElement.dataset.theme === "light";
  for (const card of document.querySelectorAll(".tint-card")) {
    const hs = card.dataset.k === "ruhe" && !light ? [168, 13] : TINT_HS[card.dataset.k];
    const acc = hs ? `hsl(${hs[0]} ${Math.min(hs[1] * 2.4, 46)}% ${light ? 32 : 74}%)` : "var(--text-2)";
    if (card.style.getPropertyValue("--tc-acc") !== acc) card.style.setProperty("--tc-acc", acc);
  }
}
decorate();
let queued = false;
new MutationObserver(() => {
  if (queued) return;
  queued = true;
  requestAnimationFrame(() => { queued = false; decorate(); });
}).observe(document.body, { childList: true, subtree: true, attributes: true, attributeFilter: ["data-theme"] });
new MutationObserver(decorate).observe(document.documentElement, { attributes: true, attributeFilter: ["data-theme"] });

// Farbwaehler im Stil der Einstellungsseite statt des Windows-Farbfensters: Farbfeld (Farbton und Saettigung),
// Helligkeit, Vorschau und Hex. Gilt fuer alle Farbfelder der Einstellungen.

const hexToHsv = hex => {
  const n = parseInt(hex.slice(1), 16), r = (n >> 16) / 255, g = ((n >> 8) & 255) / 255, b = (n & 255) / 255;
  const max = Math.max(r, g, b), d = max - Math.min(r, g, b);
  let h = 0;
  if (d) h = max === r ? ((g - b) / d) % 6 : max === g ? (b - r) / d + 2 : (r - g) / d + 4;
  return { h: (h * 60 + 360) % 360, s: max ? d / max : 0, v: max };
};
const hsvToHex = ({ h, s, v }) => {
  const f = k => { const x = (k + h / 60) % 6; return v - v * s * Math.max(0, Math.min(x, 4 - x, 1)); };
  return "#" + [f(5), f(3), f(1)].map(c => Math.round(c * 255).toString(16).padStart(2, "0")).join("");
};
const el = (tag, cls, attrs = {}) => Object.assign(document.createElement(tag), cls ? { className: cls } : {}, attrs);

let picker = null;
function closePicker() {
  if (!picker) return;
  picker.input.dispatchEvent(new Event("change", { bubbles: true }));
  picker.box.remove();
  document.removeEventListener("mousedown", picker.outside, true);
  document.removeEventListener("keydown", picker.key, true);
  picker = null;
}

function makePalette(input) {
  const read = () => hexToHsv(/^#[0-9a-f]{6}$/i.test(input.value) ? input.value : "#5b6bb0");
  let hsv = read();
  const box = el("div", "lumen-cp");
  box.setAttribute("aria-label", translate("Farbe wählen"));
  const field = el("div", "lumen-cp-field");
  const knob = el("i", "lumen-cp-knob");
  field.append(knob);
  const light = el("input", "lumen-cp-light", { type: "range", min: 0, max: 100, autocomplete: "off" });
  light.setAttribute("aria-label", translate("Helligkeit"));
  const prev = el("span", "lumen-cp-prev");
  const hex = el("input", "input lumen-cp-hex", { spellcheck: false, maxLength: 7, autocomplete: "off" });
  hex.setAttribute("aria-label", "Hex");

  const paint = (fromHex = false, silent = false) => {
    const val = hsvToHex(hsv);
    field.style.setProperty("--cp-v", hsv.v);
    knob.style.left = (hsv.h / 360) * 100 + "%";
    knob.style.top = (1 - hsv.s) * 100 + "%";
    knob.style.background = val;
    light.value = Math.round(hsv.v * 100);
    light.style.setProperty("--cp-full", hsvToHex({ ...hsv, v: 1 }));
    prev.style.background = val;
    if (!fromHex) hex.value = val;
    if (silent) return;
    input.value = val;
    input.dispatchEvent(new Event("input", { bubbles: true }));
  };

  const drag = e => {
    const r = field.getBoundingClientRect();
    hsv.h = Math.min(Math.max((e.clientX - r.left) / r.width, 0), 1) * 359.9;
    hsv.s = 1 - Math.min(Math.max((e.clientY - r.top) / r.height, 0), 1);
    if (hsv.v < 0.15) hsv.v = 0.6;
    paint();
  };
  field.addEventListener("pointerdown", e => { try { field.setPointerCapture(e.pointerId); } catch { /* synthetisch */ } drag(e); });
  field.addEventListener("pointermove", e => { if (field.hasPointerCapture(e.pointerId)) drag(e); });
  light.addEventListener("input", () => { hsv.v = light.value / 100; paint(); });
  hex.addEventListener("input", () => {
    const v = hex.value.trim().replace(/^([0-9a-f]{6})$/i, "#$1");
    if (/^#[0-9a-f]{6}$/i.test(v)) { hsv = hexToHsv(v); paint(true); }
  });

  box.append(
    field,
    el("div", "lumen-cp-row", {}),
    el("div", "lumen-cp-foot", {}),
  );
  const lightRow = box.children[1];
  lightRow.append(el("span", "lumen-cp-label", { textContent: translate("Helligkeit") }), light);
  const foot = box.children[2];
  foot.append(prev, hex);
  const load = (next = input) => { input = next; hsv = read(); paint(false, true); };
  load();
  return { box, load };
}

function openPicker(input) {
  closePicker();
  const { box } = makePalette(input);
  box.setAttribute("role", "dialog");
  document.body.append(box);

  const a = input.getBoundingClientRect(), w = box.offsetWidth, hgt = box.offsetHeight;
  box.style.left = Math.max(8, Math.min(a.right - w, innerWidth - w - 8)) + "px";
  box.style.top = (a.bottom + 8 + hgt > innerHeight ? Math.max(8, a.top - hgt - 8) : a.bottom + 8) + "px";

  picker = {
    box, input,
    outside: e => { if (!box.contains(e.target) && e.target !== input) closePicker(); },
    key: e => { if (e.key === "Escape") { e.stopPropagation(); closePicker(); } },
  };
  document.addEventListener("mousedown", picker.outside, true);
  document.addEventListener("keydown", picker.key, true);
}

// Eigene Farben: eine feste Palette fuer alle vier Felder, das angetippte Feld wird bearbeitet
const palettes = new WeakMap();
function pickField(input) {
  const box = input.closest(".custom-box");
  let palette = palettes.get(box);
  if (!palette) {
    palette = makePalette(input);
    palette.box.classList.add("inline");
    palette.box.setAttribute("role", "group");
    box.append(palette.box);
    box.addEventListener("lumen-colors", () => pickField(box.querySelector(".cc-input[aria-current]") || box.querySelector(".cc-input")));
    palettes.set(box, palette);
  }
  palette.load(input);
  for (const i of box.querySelectorAll(".cc-input")) {
    i.closest(".cc-field").classList.toggle("active", i === input);
    if (i === input) i.setAttribute("aria-current", "true"); else i.removeAttribute("aria-current");
  }
}
const setupPalettes = () => {
  for (const box of document.querySelectorAll(".custom-box")) {
    if (!palettes.has(box)) pickField(box.querySelector(".cc-input"));
  }
};
new MutationObserver(setupPalettes).observe(document.body, { childList: true, subtree: true });
setupPalettes();

document.addEventListener("click", e => {
  const input = e.target.closest && e.target.closest('input[type="color"]');
  if (!input) return;
  e.preventDefault();
  if (input.closest(".custom-box")) { pickField(input); return; }
  if (picker && picker.input === input) closePicker(); else openPicker(input);
}, true);

// Dieselben Farben wie das Browserfenster: aufgeloeste --lumen-* Werte des Fensters als --lp-* uebernehmen
const LP = ["bg", "surface", "surface-strong", "field", "field-focus", "edge", "hover", "text", "text-2", "text-3", "accent", "link", "primary", "on-primary"];
const chromeColors = () => {
  let w = null;
  try { w = window.browsingContext.topChromeWindow; } catch { /* ohne Fenster */ }
  const root = document.documentElement;
  if (!w || !w.document || !w.document.documentElement) { root.classList.remove("lumen-chrome-colors"); return; }
  const probe = w.document.createElement("div");
  w.document.documentElement.append(probe);
  for (const k of LP) {
    probe.style.color = `var(--lumen-${k})`;
    root.style.setProperty(`--lp-${k}`, w.getComputedStyle(probe).color);
  }
  probe.remove();
  root.style.colorScheme = w.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
  root.classList.add("lumen-chrome-colors");
};
let colorTimer = 0;
const recolor = () => { clearTimeout(colorTimer); colorTimer = setTimeout(chromeColors, 120); };
chromeColors();
matchMedia("(prefers-color-scheme: dark)").addEventListener("change", recolor);
if (typeof Services !== "undefined") {
  const obs = { observe: recolor };
  const branches = ["ui.systemUsesDarkTheme", "lumen.design.", "lumen.toolbar.", "browser.theme."];
  branches.forEach(b => Services.prefs.addObserver(b, obs));
  window.addEventListener("unload", () => branches.forEach(b => Services.prefs.removeObserver(b, obs)), { once: true });
}
