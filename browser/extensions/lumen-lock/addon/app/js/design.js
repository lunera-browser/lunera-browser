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
  const SEL = 'button, [role="button"], .icon-btn, .btn, .tab, .tile, .acct, .round, .big-btn, .nav-item, .item, .mi';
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
}
