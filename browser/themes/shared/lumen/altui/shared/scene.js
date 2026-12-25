// Lunera – Lichteffekt um den Mauszeiger.
// Ein einziges, app-weites Leuchten (statt eines Effekts pro Feld): bleibt beim Wechsel zwischen
// Feldern sichtbar, flackert nicht und bewegt sich weich hinter dem Mauszeiger her.
// Es liegt über allem, fängt aber keine Klicks ab; bewegt wird es per GPU (transform).

export function initScene(enabled = () => true) {
  const glow = document.createElement('div');
  glow.id = 'glow';
  glow.setAttribute('aria-hidden', 'true');
  document.body.appendChild(glow);

  const reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;
  let tx = innerWidth / 2, ty = innerHeight / 3;   // Ziel (Maus)
  let x = tx, y = ty;                              // aktuelle Position
  let visible = false, running = false;

  const frame = () => {
    // weich nachziehen
    x += (tx - x) * (reduce ? 1 : 0.18);
    y += (ty - y) * (reduce ? 1 : 0.18);
    glow.style.transform = `translate3d(${x}px, ${y}px, 0) translate(-50%, -50%)`;
    if (Math.abs(tx - x) > 0.3 || Math.abs(ty - y) > 0.3) requestAnimationFrame(frame);
    else running = false;
  };
  const kick = () => { if (!running) { running = true; requestAnimationFrame(frame); } };

  addEventListener('pointermove', e => {
    // Nur für die Maus – auf dem Handy würde das Licht dem Finger folgen
    if (e.pointerType !== 'mouse') { glow.classList.remove('on'); visible = false; return; }
    if (!enabled()) { glow.classList.remove('on'); return; }
    tx = e.clientX;
    ty = e.clientY;
    if (!visible) { visible = true; x = tx; y = ty; glow.classList.add('on'); }
    kick();
  }, { passive: true });

  // Maus verlässt das Fenster: Licht langsam ausblenden
  document.documentElement.addEventListener('mouseleave', () => { visible = false; glow.classList.remove('on'); });
  addEventListener('blur', () => { visible = false; glow.classList.remove('on'); });
}
