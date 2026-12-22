// Lunera – anpassbares Design: Farbschemata, Akzentfarbe, Glas-Transparenz, Schriftgröße.

import { SCENES } from './scenes.js';

export const SCHEMES = {
  nacht: {
    label: 'Nachthimmel',
    accent: ['#8b7cf6', '#5b8cf0', '#3fc4d6'],
    tint: ['139,112,246', '80,120,240', '70,150,235'],
    btn: ['#1a2f78', '#2a46a6', '#3a5cc4'],
    dark: { bg: ['#121b3c', '#1a2452', '#272c62', '#0e1426'], glowA: 'rgba(112,70,140,.55)', glowB: 'rgba(30,110,140,.38)' },
    light: { bg: ['#b4c0f0', '#c6cdf2', '#d6cdef', '#b9c6ec'], glowA: 'rgba(226,170,214,.6)', glowB: 'rgba(150,220,232,.55)' }
  },
  ozean: {
    label: 'Ozean',
    accent: ['#3fa4f0', '#2f7fe0', '#2fd0c8'],
    tint: ['60,150,240', '40,120,220', '40,200,200'],
    btn: ['#0f3a6e', '#1b5a9e', '#2a78c0'],
    dark: { bg: ['#0b1a2e', '#0f2a45', '#123a5a', '#071220'], glowA: 'rgba(30,120,160,.5)', glowB: 'rgba(20,160,170,.35)' },
    light: { bg: ['#b5d6f2', '#c4e2f4', '#cdeef0', '#b3d2ec'], glowA: 'rgba(140,200,240,.6)', glowB: 'rgba(140,230,220,.55)' }
  },
  polarlicht: {
    label: 'Polarlicht',
    accent: ['#4fe0a8', '#30b8c0', '#5f8cf0'],
    tint: ['70,210,160', '40,170,180', '90,130,230'],
    btn: ['#0e4a4a', '#17706a', '#22948a'],
    dark: { bg: ['#0a1c22', '#0f2a30', '#16323e', '#08141a'], glowA: 'rgba(40,160,120,.45)', glowB: 'rgba(80,110,200,.35)' },
    light: { bg: ['#bfeadb', '#c9eee6', '#cfe4f2', '#b8e0d6'], glowA: 'rgba(140,230,190,.6)', glowB: 'rgba(160,190,240,.5)' }
  },
  abendrot: {
    label: 'Abendrot',
    accent: ['#f07c9a', '#e0607e', '#f0a85c'],
    tint: ['240,120,150', '200,90,140', '240,160,100'],
    btn: ['#6e1f3c', '#9a2e52', '#c04a62'],
    dark: { bg: ['#22122a', '#2f1636', '#3e1c3a', '#160a1a'], glowA: 'rgba(220,90,110,.45)', glowB: 'rgba(230,150,80,.32)' },
    light: { bg: ['#f4c9d6', '#f6d4dc', '#f8dccb', '#efc3cf'], glowA: 'rgba(250,170,190,.6)', glowB: 'rgba(250,200,150,.55)' }
  },
  graphit: {
    label: 'Graphit',
    accent: ['#9aa3b5', '#7a8499', '#b0b8c8'],
    tint: ['170,175,190', '140,145,160', '160,165,180'],
    btn: ['#2a2e38', '#3a404e', '#4c5364'],
    dark: { bg: ['#15171c', '#1c1f26', '#23262e', '#0f1114'], glowA: 'rgba(120,125,140,.25)', glowB: 'rgba(90,100,120,.2)' },
    light: { bg: ['#d8dbe2', '#e2e4ea', '#e8e9ee', '#d2d5dc'], glowA: 'rgba(255,255,255,.5)', glowB: 'rgba(200,205,215,.5)' }
  },
  wald: {
    label: 'Wald',
    accent: ['#8fd694', '#4fb38a', '#d6e28a'],
    tint: ['140,210,150', '80,180,140', '210,225,140'],
    btn: ['#1d4a34', '#2a6a4a', '#3a8a5e'],
    dark: { bg: ['#0d1f17', '#13301f', '#1c3a26', '#09140f'], glowA: 'rgba(70,160,100,.42)', glowB: 'rgba(170,200,90,.26)' },
    light: { bg: ['#cfe8d2', '#d8eed8', '#e4f0cf', '#c9e2cc'], glowA: 'rgba(150,220,160,.6)', glowB: 'rgba(220,230,150,.5)' }
  },
  lavendel: {
    label: 'Lavendel',
    accent: ['#c4a0ff', '#9c7cf0', '#f2a6d8'],
    tint: ['196,160,255', '156,124,240', '242,166,216'],
    btn: ['#3e2a78', '#5a3ea6', '#7652c4'],
    dark: { bg: ['#1c1430', '#271a44', '#33204e', '#130d22'], glowA: 'rgba(170,120,240,.45)', glowB: 'rgba(240,140,200,.3)' },
    light: { bg: ['#e2d6f8', '#e8dcf8', '#f2dcef', '#dccff4'], glowA: 'rgba(210,180,250,.6)', glowB: 'rgba(250,190,225,.55)' }
  },
  glut: {
    label: 'Glut',
    accent: ['#ff9a5c', '#f2643c', '#ffcf6a'],
    tint: ['255,154,92', '242,100,60', '255,207,106'],
    btn: ['#6e2a14', '#9a3c1e', '#c0532a'],
    dark: { bg: ['#22120c', '#321a10', '#3e2012', '#170b07'], glowA: 'rgba(240,110,50,.45)', glowB: 'rgba(255,190,80,.3)' },
    light: { bg: ['#f6d6c4', '#f8dfcc', '#fae8c4', '#f2cfbd'], glowA: 'rgba(255,170,120,.6)', glowB: 'rgba(255,215,140,.55)' }
  },
  mitternacht: {
    label: 'Mitternacht',
    accent: ['#6f8cff', '#4a6cf0', '#9ab4ff'],
    tint: ['111,140,255', '74,108,240', '154,180,255'],
    btn: ['#15204a', '#1e2e68', '#2a3e88'],
    dark: { bg: ['#05060a', '#080a12', '#0c0f1a', '#020306'], glowA: 'rgba(60,80,200,.22)', glowB: 'rgba(40,60,140,.18)' },
    light: { bg: ['#dfe3ef', '#e6e9f2', '#eceef5', '#d8dce9'], glowA: 'rgba(170,185,240,.5)', glowB: 'rgba(190,200,235,.45)' }
  },
  sand: {
    label: 'Sand',
    accent: ['#e8c08a', '#d09a62', '#f2dca8'],
    tint: ['232,192,138', '208,154,98', '242,220,168'],
    btn: ['#5a3c1e', '#7a5428', '#9a6c34'],
    dark: { bg: ['#1e1812', '#2a2118', '#33281c', '#14100b'], glowA: 'rgba(210,160,90,.36)', glowB: 'rgba(240,210,150,.24)' },
    light: { bg: ['#f2e4cc', '#f5ead6', '#f8eed8', '#eedfc4'], glowA: 'rgba(240,200,140,.55)', glowB: 'rgba(250,225,170,.5)' }
  },
  sternennebel: {
    label: 'Sternennebel',
    accent: ['#e6a6ff', '#b48cff', '#6fb4ff'],
    tint: ['230,166,255', '180,140,255', '111,180,255'],
    btn: ['#3a1f6e', '#5a2fa0', '#7a44c4'],
    dark: { bg: ['#120d26', '#1a1236', '#241645', '#0b0818'], glowA: 'rgba(200,90,200,.40)', glowB: 'rgba(90,120,255,.32)' },
    light: { bg: ['#e6d8f4', '#ecdff6', '#e2e4f8', '#dcd2f0'], glowA: 'rgba(240,160,220,.55)', glowB: 'rgba(160,180,250,.5)' }
  },
  gletscher: {
    label: 'Gletscher',
    accent: ['#9fe8ff', '#5cc8f0', '#c8f4ff'],
    tint: ['159,232,255', '92,200,240', '200,244,255'],
    btn: ['#0f4a6a', '#1a6a90', '#2a88b0'],
    dark: { bg: ['#0a1a24', '#0e2533', '#143244', '#07121a'], glowA: 'rgba(120,220,255,.30)', glowB: 'rgba(200,240,255,.20)' },
    light: { bg: ['#d4ecf6', '#def2f8', '#e6f6fa', '#cfe6f2'], glowA: 'rgba(180,235,255,.6)', glowB: 'rgba(220,245,255,.55)' }
  },
  komet: {
    label: 'Komet',
    accent: ['#ffd38a', '#8fa8ff', '#c9b8ff'],
    tint: ['255,211,138', '143,168,255', '201,184,255'],
    btn: ['#2a2f78', '#3a46a6', '#4a5cc4'],
    dark: { bg: ['#0b0f22', '#121835', '#1a1f45', '#080b18'], glowA: 'rgba(255,190,120,.28)', glowB: 'rgba(120,140,255,.30)' },
    light: { bg: ['#dfe0f4', '#e6e6f6', '#ece4f2', '#d8daf0'], glowA: 'rgba(255,210,160,.55)', glowB: 'rgba(170,185,250,.5)' }
  }
};

// Eigenes Farbschema: Standardfarben und Zufallsauswahl (harmonisch: Akzente auf dem Farbkreis versetzt)
export const CUSTOM_DEFAULT = { bg1: '#1a2452', bg2: '#3a2a6a', acc1: '#8b7cf6', acc2: '#3fc4d6' };
export function randomCustom() {
  const hsl = (h, s, l) => {
    s /= 100; l /= 100;
    const k = n => (n + h / 30) % 12, a = s * Math.min(l, 1 - l);
    const f = n => l - a * Math.max(-1, Math.min(k(n) - 3, Math.min(9 - k(n), 1)));
    return '#' + [f(0), f(8), f(4)].map(x => Math.round(x * 255).toString(16).padStart(2, '0')).join('');
  };
  const h = Math.floor(Math.random() * 360), d = (Math.random() < .5 ? 1 : -1) * (25 + Math.floor(Math.random() * 60));
  const w = x => (x % 360 + 360) % 360;
  return { bg1: hsl(h, 42, 13), bg2: hsl(w(h + d / 2), 38, 21), acc1: hsl(w(h + 10), 80, 70), acc2: hsl(w(h + d), 70, 64) };
}

// Stil „Pur“: einfarbig in einem ruhigen Farbton (h = Farbton in Grad, s = Sättigung in Prozent), wie im Lunera Browser.
// Gleiche Namen, Reihenfolge und Werte wie TINTS in browser.js, damit sich Browser und Lunera Vault gleich anfühlen.
export const TINTS = {
  nacht: { label: 'Nachtblau', h: 232, s: 20 },
  ruhe: { label: 'Ruhe', h: 70, s: 12 },
  grau: { label: 'Grau', h: 0, s: 0 },
  schiefer: { label: 'Schiefer', h: 215, s: 12 },
  ozean: { label: 'Ozean', h: 200, s: 22 },
  salbei: { label: 'Salbei', h: 140, s: 10 },
  wald: { label: 'Wald', h: 155, s: 18 },
  sand: { label: 'Sand', h: 38, s: 22 },
  terrakotta: { label: 'Terrakotta', h: 15, s: 24 },
  pflaume: { label: 'Pflaume', h: 300, s: 10 }
};
export const DEFAULT_TINT = 'nacht';
// Pur „Eigene“: frei gewählte Farbe → Farbton und Sättigung (die Helligkeit bestimmt weiter hell, grau oder dunkel)
export function hexTint(hex) {
  const m = /^#?([0-9a-f]{6})$/i.exec(String(hex || '')); if (!m) return TINTS[DEFAULT_TINT];
  const n = parseInt(m[1], 16), r = (n >> 16 & 255) / 255, g = (n >> 8 & 255) / 255, b = (n & 255) / 255;
  const mx = Math.max(r, g, b), mn = Math.min(r, g, b), d = mx - mn, l = (mx + mn) / 2;
  let hh = 0; if (d) hh = mx === r ? ((g - b) / d) % 6 : mx === g ? (b - r) / d + 2 : (r - g) / d + 4;
  const s = d ? d / (1 - Math.abs(2 * l - 1)) : 0;
  return { label: 'Eigene', h: Math.round((hh * 60 + 360) % 360), s: Math.round(Math.min(60, s * 100)) };
}
export function tintOf(prefs) {
  return prefs.tint === 'eigene' ? hexTint(prefs.tintColor) : TINTS[prefs.tint] || TINTS[DEFAULT_TINT];
}
// Vorschau eines Farbtons: Hintergrund, Fläche, Feld (je nach hell oder dunkel), wie die Karten im Browser
export function tintPreview(t, mode) {
  const L = mode === 'light' ? [93, 97, 88] : [12, 15, 19], sat = mode === 'light' ? Math.min(t.s * 1.8, 45) : t.s;
  return L.map(l => 'hsl(' + t.h + ' ' + sat + '% ' + l + '%)');
}

export const FONT_SIZES ={ small: '13px', normal: '14px', large: '15.5px' };

// Klicks am Rand von Knöpfen nicht verlieren: Beim Drücken schrumpft ein Knopf leicht (Animation). Lässt man
// am Rand los, liegt die Maus dann schon außerhalb – der Browser wertet das nicht als Klick. Hier wird so ein
// Klick nachgeholt, wenn die Maus sich zwischen Drücken und Loslassen kaum bewegt hat.
(function edgeClicks() {
  if (typeof document === 'undefined' || window.__lumenEdgeClicks) return;
  window.__lumenEdgeClicks = true;
  const SEL = 'button, [role="button"], .icon-btn, .btn, .tab, .tile, .acct, .swatch, .round, .big-btn, .nav-item, .item, .mi, .avatar-edit';
  let down = null;
  document.addEventListener('pointerdown', e => {
    down = null;
    if (e.button !== 0 || e.pointerType === 'touch') return;
    const el = e.target.closest && e.target.closest(SEL);
    if (el) down = { el, x: e.clientX, y: e.clientY, id: e.pointerId, clicked: false };
  }, true);
  document.addEventListener('click', e => {
    if (down && e.target && down.el.contains(e.target)) down.clicked = true;
  }, true);
  document.addEventListener('pointerup', e => {
    const d = down;
    if (!d || e.pointerId !== d.id || e.button !== 0) return;
    if (Math.hypot(e.clientX - d.x, e.clientY - d.y) > 8) { down = null; return; }
    // Kam der Klick normal an, nichts tun; sonst nach dem regulären Klick nachholen
    setTimeout(() => {
      if (down !== d) return;
      down = null;
      if (d.clicked || !d.el.isConnected || d.el.disabled || d.el.getAttribute('aria-disabled') === 'true') return;
      const up = document.elementFromPoint(e.clientX, e.clientY);
      if (up && d.el.contains(up)) return;   // regulärer Klick folgt ohnehin
      d.el.click();
    }, 0);
  }, true);
})();

function hexToRgb(hex) {
  const m = /^#?([0-9a-f]{6})$/i.exec(hex || '');
  if (!m) return null;
  const n = parseInt(m[1], 16);
  return [(n >> 16) & 255, (n >> 8) & 255, n & 255];
}

function shade(hex, f) {
  const c = hexToRgb(hex);
  if (!c) return hex;
  const t = f < 0 ? 0 : 255, p = Math.abs(f);
  return '#' + c.map(v => Math.round((t - v) * p + v).toString(16).padStart(2, '0')).join('');
}

function mixHex(a, b, f) {
  const x = hexToRgb(a), y = hexToRgb(b);
  if (!x || !y) return a;
  return '#' + x.map((v, i) => Math.round(v + (y[i] - v) * f).toString(16).padStart(2, '0')).join('');
}

function parseRgba(s) {
  const m = /rgba?\(([^)]+)\)/.exec(s || '');
  if (!m) return [0, 0, 0, 0];
  const p = m[1].split(',').map(Number);
  return [p[0], p[1], p[2], p.length > 3 ? p[3] : 1];
}

function mixRgba(a, b, f) {
  const x = parseRgba(a), y = parseRgba(b);
  const v = x.map((n, i) => n + (y[i] - n) * f);
  return `rgba(${Math.round(v[0])},${Math.round(v[1])},${Math.round(v[2])},${v[3].toFixed(3)})`;
}

const rgbStr = hex => (hexToRgb(hex) || [139, 124, 246]).join(',');

// Eigenes Farbschema aus zwei Hintergrund- und zwei Akzentfarben
function customScheme(c) {
  const bg1 = c.bg1 || '#1a2452', bg2 = c.bg2 || '#3a2a6a', a1 = c.acc1 || '#8b7cf6', a2 = c.acc2 || '#3fc4d6';
  return {
    label: 'Eigenes',
    accent: [a1, mixHex(a1, a2, 0.5), a2],
    tint: [rgbStr(a1), rgbStr(mixHex(a1, a2, 0.5)), rgbStr(a2)],
    btn: [shade(a1, -0.55), shade(a1, -0.35), shade(a1, -0.15)],
    dark: { bg: [shade(bg1, -0.15), bg1, bg2, shade(bg2, -0.45)], glowA: `rgba(${rgbStr(a1)},.40)`, glowB: `rgba(${rgbStr(a2)},.32)` },
    light: { bg: [shade(bg1, 0.72), shade(bg1, 0.8), shade(bg2, 0.78), shade(bg2, 0.7)], glowA: `rgba(${rgbStr(shade(a1, 0.5))},.55)`, glowB: `rgba(${rgbStr(shade(a2, 0.5))},.5)` }
  };
}

function getScheme(key, custom) {
  if (key === 'custom') return customScheme(custom || {});
  return SCHEMES[key] || SCHEMES.nacht;
}

export function previewGradient(key, mode, custom) {
  const s = getScheme(key, custom);
  const m = s[mode];
  const sc = key !== 'custom' && SCENES[key] && SCENES[key][mode === 'light' ? 'prevLight' : 'prevDark'];
  return `${sc ? sc + ', ' : ''}radial-gradient(90% 60% at 0% 100%, ${m.glowA}, transparent 70%), linear-gradient(160deg, ${m.bg[0]}, ${m.bg[2]})`;
}

export function applyDesign(prefs, mode) {
  const s = getScheme(prefs.scheme, prefs.custom);
  // Helligkeits-Regler: Hintergrund stufenlos zwischen der dunklen und der hellen Variante mischen
  let m = s[mode] || s.dark;
  // Hell: deutlich klarer – fast weißer, nur leicht getönter Hintergrund und weichere Farbflecken
  if (mode === 'light' && prefs.theme !== 'tone') {
    const soft = c => c.replace(/rgba\(([^)]+),\s*([\d.]+)\)/, (x, rgb, a) => 'rgba(' + rgb + ',' + (parseFloat(a) * 0.55).toFixed(3) + ')');
    m = { bg: m.bg.map(c => mixHex(c, '#f6f7fc', 0.62)), glowA: soft(m.glowA), glowB: soft(m.glowB) };
  }
  if (prefs.theme === 'tone') {
    const f = Math.max(0, Math.min(1, (Number(prefs.tone) || 0) / 100));
    m = {
      bg: s.dark.bg.map((c, i) => mixHex(c, s.light.bg[i], f)),
      glowA: mixRgba(s.dark.glowA, s.light.glowA, f),
      glowB: mixRgba(s.dark.glowB, s.light.glowB, f)
    };
  }
  const st = document.documentElement.style;
  const k = Math.max(0.2, Math.min(3, Number(prefs.glass) || 1));

  st.setProperty('--bg-1', m.bg[0]);
  st.setProperty('--bg-2', m.bg[1]);
  st.setProperty('--bg-3', m.bg[2]);
  st.setProperty('--bg-4', m.bg[3]);
  st.setProperty('--glow-a', m.glowA);
  st.setProperty('--glow-b', m.glowB);
  const scene = prefs.scheme !== 'custom' && SCENES[prefs.scheme];
  const sceneDark = mode === 'dark' || (prefs.theme === 'tone' && (Number(prefs.tone) || 0) < 50);
  st.setProperty('--scene', scene ? (sceneDark ? scene.dark : scene.light) || 'none' : 'none');

  const acc = prefs.accent ? [prefs.accent, shade(prefs.accent, 0.12), shade(prefs.accent, 0.3)] : s.accent;
  st.setProperty('--accent', `linear-gradient(135deg, ${acc[0]} 0%, ${acc[1]} 50%, ${acc[2]} 100%)`);
  st.setProperty('--teal', acc[2]);

  const btn = prefs.accent ? [shade(prefs.accent, -0.55), shade(prefs.accent, -0.35), shade(prefs.accent, -0.15)] : s.btn;
  st.setProperty('--btn-1', btn[0]);
  st.setProperty('--btn-2', btn[1]);
  st.setProperty('--btn-3', btn[2]);

  const t = prefs.accent ? (() => { const c = rgbStr(prefs.accent); return [c, c, c]; })() : s.tint;
  const a = v => Math.min(0.95, v * k).toFixed(3);
  st.setProperty('--glass', mode === 'dark'
    ? `linear-gradient(150deg, rgba(${t[0]},${a(.12)}), rgba(${t[1]},${a(.05)}) 55%, rgba(${t[2]},${a(.09)}))`
    : `linear-gradient(150deg, rgba(255,255,255,${Math.min(.9, .62 * k).toFixed(3)}), rgba(${t[1]},${a(.06)}) 55%, rgba(255,255,255,${Math.min(.85, .55 * k).toFixed(3)}))`);

  // Menü, Dialoge, aktive Schaltflächen und Auswahl ebenfalls im Design
  const a2 = v => Math.min(0.95, v).toFixed(3);
  st.setProperty('--glass-strong', mode === 'dark'
    ? `linear-gradient(150deg, rgba(${t[0]},${a2(.42)}), rgba(${t[1]},${a2(.34)}) 60%, rgba(${t[2]},${a2(.3)}))`
    : `linear-gradient(150deg, rgba(255,255,255,.94), rgba(${t[1]},.07) 60%, rgba(${t[2]},.06))`);
  st.setProperty('--sel', `rgba(${t[0]},${mode === 'dark' ? '.32' : '.2'})`);
  st.setProperty('--link', mode === 'dark' ? shade(acc[2], 0.25) : shade(acc[1], -0.35));
  // Scrollbalken in den Design-Farben
  st.setProperty('--scroll-thumb', `rgba(${rgbStr(acc[0])},${mode === 'dark' ? '.45' : '.40'})`);
  st.setProperty('--scroll-thumb-hover', `rgba(${rgbStr(acc[0])},.75)`);
  // Lichteffekt um die Maus
  st.setProperty('--mouse-glow', `rgba(${rgbStr(shade(acc[0], 0.35))},${mode === 'dark' ? '.16' : '.22'})`);
  // Verlauf der großen „Willkommen“-Schrift
  st.setProperty('--hero-2', shade(acc[0], 0.6));
  st.setProperty('--hero-3', shade(acc[2], 0.4));
  st.setProperty('--hero-l1', shade(acc[1], -0.65));
  st.setProperty('--hero-l2', shade(acc[0], -0.4));
  st.setProperty('--hero-l3', shade(acc[2], -0.4));

  // Logo und sein Leuchten in den Farben des Designs
  const logo = [shade(acc[0], -0.12), shade(acc[1], -0.22), shade(acc[2], -0.08)];
  st.setProperty('--logo-1', logo[0]);
  st.setProperty('--logo-2', logo[1]);
  st.setProperty('--logo-3', logo[2]);
  st.setProperty('--glow-1', `rgba(${rgbStr(shade(acc[0], 0.45))},1)`);
  st.setProperty('--glow-2', `rgba(${rgbStr(acc[0])},.9)`);
  st.setProperty('--glow-3', `rgba(${rgbStr(acc[1])},.65)`);
  st.setProperty('--glow-4', `rgba(${rgbStr(acc[2])},.5)`);
  document.body.classList.toggle('no-glow', prefs.glow === false);

  // Glas: normal, stark verschwommen oder ganz aus (dann feste, deckende Flächen ohne Unschärfe)
  const gm = 'normal';
  document.documentElement.dataset.glass = gm;
  if (gm === 'off') {
    st.setProperty('--glass', mode === 'dark' ? mixHex(m.bg[1], '#ffffff', 0.07) : mixHex(m.bg[1], '#ffffff', 0.62));
    st.setProperty('--glass-strong', mode === 'dark' ? mixHex(m.bg[2], '#ffffff', 0.1) : mixHex(m.bg[1], '#ffffff', 0.82));
  } else if (gm === 'blur') {
    // Milchglas: etwas mehr Weiß in der Fläche, damit die starke Unschärfe auch sichtbar wird
    st.setProperty('--glass', mode === 'dark'
      ? `linear-gradient(150deg, rgba(255,255,255,.13), rgba(${t[1]},${a(.12)}) 55%, rgba(255,255,255,.08))`
      : `linear-gradient(150deg, rgba(255,255,255,.5), rgba(${t[1]},${a(.18)}) 55%, rgba(255,255,255,.42))`);
  }
  updateFavicon(logo);
  // Eigenes Lunera-Fenster: Titelleiste in der Design-Farbe
  toHost('caption:' + m.bg[0] + ':' + mode);

  document.body.style.fontSize = FONT_SIZES[prefs.fontSize] || FONT_SIZES.normal;
}

// Nachricht an das eigene Lunera-Fenster (nur in der Desktop-App vorhanden)
function toHost(msg) {
  try { if (window.chrome && window.chrome.webview) window.chrome.webview.postMessage(msg); } catch { /* egal */ }
}

// Symbol Lunera Vault (Zeichen 70) als Kachel
function iconSvg(c, size) {
  return `<svg xmlns="http://www.w3.org/2000/svg" width="${size}" height="${size}" viewBox="0 0 100 100">` +
    `<defs><mask id="k" maskUnits="userSpaceOnUse" x="0" y="0" width="100" height="100"><rect width="100" height="100" fill="#fff"/><circle cx="50" cy="59" r="6.5" fill="#000"/><path d="M47.075,59 H52.925 L54.55,73 H45.45 Z" fill="#000" stroke="#000" stroke-width="2" stroke-linejoin="round"/></mask></defs><path fill="#3F4A52" d="M22,0 H78 A22,22 0 0 1 100,22 V78 A22,22 0 0 1 78,100 H22 A22,22 0 0 1 0,78 V22 A22,22 0 0 1 22,0 Z"/>` +
    `<g transform="translate(10 10) scale(0.8)"><g fill="none" stroke="#EEF0F1" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"><path d="M34,46 V34 A15,15 0 0 1 47.5,19"/><path d="M66,46 V34 A15,15 0 0 0 52.5,19"/></g><path mask="url(#k)" fill="#EEF0F1" d="M33,42 H67 A16,16 0 0 1 83,58 V72 A16,16 0 0 1 67,88 H33 A16,16 0 0 1 17,72 V58 A16,16 0 0 1 33,42 Z"/></g></svg>`;
}

// Jede Größe wird direkt als Vektorgrafik in genau dieser Größe gezeichnet – dadurch gestochen scharf
function renderIcon(c, size) {
  return new Promise(resolve => {
    const img = new Image(size, size);
    img.onload = () => {
      const cv = document.createElement('canvas');
      cv.width = cv.height = size;
      cv.getContext('2d').drawImage(img, 0, 0, size, size);
      resolve(cv.toDataURL('image/png'));
    };
    img.onerror = () => resolve(null);
    img.src = 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(iconSvg(c, size));
  });
}

let faviconRun = 0;
async function updateFavicon(c) {
  if (window.__lumenGeckoSettings) return; // Gecko: Tab zeigt das Zahnrad aus settings.html
  const run = ++faviconRun;
  const sizes = [16, 20, 24, 32, 40, 48, 64, 128, 256];
  const pngs = await Promise.all(sizes.map(s => renderIcon(c, s)));
  if (run !== faviconRun) return; // inzwischen neues Design gewählt
  document.querySelectorAll('link[rel="icon"]').forEach(l => l.remove());
  sizes.forEach((size, i) => {
    if (!pngs[i]) return;
    const link = document.createElement('link');
    link.rel = 'icon';
    link.type = 'image/png';
    link.sizes = `${size}x${size}`;
    link.href = pngs[i];
    document.head.appendChild(link);
  });
  // Taskleisten- und Fenstersymbol des Lunera-Fensters: alle Größen, Windows wählt die passende
  toHost('icons:' + sizes.map((s, i) => pngs[i] ? s + '=' + pngs[i].split(',')[1] : '').filter(Boolean).join(';'));
}