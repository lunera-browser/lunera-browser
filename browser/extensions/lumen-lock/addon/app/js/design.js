// Lunera – Design: Farbton, Schriftgröße, Symbol. Die Farben selbst stehen in app.css.

// Einfarbig in einem ruhigen Farbton (h = Farbton in Grad, s = Sättigung in Prozent), wie im Lunera Browser.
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
// „Eigene“: frei gewählte Farbe → Farbton und Sättigung (die Helligkeit bestimmt weiter hell oder dunkel)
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
  const SEL = 'button, [role="button"], .icon-btn, .btn, .tab, .tile, .acct, .round, .big-btn, .nav-item, .item, .mi, .avatar-edit';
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

export function applyDesign(prefs) {
  document.body.style.fontSize = FONT_SIZES[prefs.fontSize] || FONT_SIZES.normal;
  updateFavicon();
}

// Nachricht an das eigene Lunera-Fenster (nur in der Desktop-App vorhanden)
function toHost(msg) {
  try { if (window.chrome && window.chrome.webview) window.chrome.webview.postMessage(msg); } catch { /* egal */ }
}

// Symbol Lunera Vault (Zeichen 70) als Kachel
function iconSvg(size) {
  return `<svg xmlns="http://www.w3.org/2000/svg" width="${size}" height="${size}" viewBox="0 0 100 100">` +
    `<defs><mask id="k" maskUnits="userSpaceOnUse" x="0" y="0" width="100" height="100"><rect width="100" height="100" fill="#fff"/><circle cx="50" cy="59" r="6.5" fill="#000"/><path d="M47.075,59 H52.925 L54.55,73 H45.45 Z" fill="#000" stroke="#000" stroke-width="2" stroke-linejoin="round"/></mask></defs><path fill="#3F4A52" d="M22,0 H78 A22,22 0 0 1 100,22 V78 A22,22 0 0 1 78,100 H22 A22,22 0 0 1 0,78 V22 A22,22 0 0 1 22,0 Z"/>` +
    `<g transform="translate(10 10) scale(0.8)"><g fill="none" stroke="#EEF0F1" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"><path d="M34,46 V34 A15,15 0 0 1 47.5,19"/><path d="M66,46 V34 A15,15 0 0 0 52.5,19"/></g><path mask="url(#k)" fill="#EEF0F1" d="M33,42 H67 A16,16 0 0 1 83,58 V72 A16,16 0 0 1 67,88 H33 A16,16 0 0 1 17,72 V58 A16,16 0 0 1 33,42 Z"/></g></svg>`;
}

// Jede Größe wird direkt als Vektorgrafik in genau dieser Größe gezeichnet – dadurch gestochen scharf
function renderIcon(size) {
  return new Promise(resolve => {
    const img = new Image(size, size);
    img.onload = () => {
      const cv = document.createElement('canvas');
      cv.width = cv.height = size;
      cv.getContext('2d').drawImage(img, 0, 0, size, size);
      resolve(cv.toDataURL('image/png'));
    };
    img.onerror = () => resolve(null);
    img.src = 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(iconSvg(size));
  });
}

let faviconRun = 0;
async function updateFavicon() {
  const run = ++faviconRun;
  const sizes = [16, 20, 24, 32, 40, 48, 64, 128, 256];
  const pngs = await Promise.all(sizes.map(s => renderIcon(s)));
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