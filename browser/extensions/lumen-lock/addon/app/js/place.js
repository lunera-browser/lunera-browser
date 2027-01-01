// Rollposition und Tastaturfokus über das Neuzeichnen hinweg behalten.
// Reihenfolge in render(): keepPlaces() – Ansicht bauen, dabei markPlace() – einhängen – restorePlaces().
const ROWS = '.item[data-item], .group-head[data-group], [data-place]';
const marks = new Map();   // Bereich → { el, key }
const kept = new Map();    // Bereich → { key, top, rows, focus }
let owner = null;

// Dieselbe Zeile kann zweimal vorkommen („Für diese Seite“ und „Alle“), deshalb mit laufender Nummer
function rowsOf(el) {
  const seen = {}, out = new Map();
  for (const row of el.querySelectorAll(ROWS)) {
    const d = row.dataset, id = d.item !== undefined ? 'i' + d.item : d.group !== undefined ? 'g' + d.group : 'p' + d.place;
    seen[id] = (seen[id] || 0) + 1;
    out.set(seen[id] + id, row);
  }
  return out;
}

const topIn = (row, el) => row.getBoundingClientRect().top - el.getBoundingClientRect().top;

export function markPlace(slot, el, key) { marks.set(slot, { el, key }); }

export function keepPlaces() {
  for (const [slot, { el, key }] of marks) {
    if (!el.isConnected || !el.clientHeight) continue;   // ausgeblendet (schmale Ansicht): die letzte Position gilt weiter
    const active = document.activeElement, focusRow = el.contains(active) ? active.closest(ROWS) : null;
    const place = { key, top: el.scrollTop, rows: [], focus: null };
    for (const [id, row] of rowsOf(el)) {
      if (row === focusRow) place.focus = { id, ring: active.matches(':focus-visible') };
      const y = topIn(row, el);
      if (y + row.offsetHeight > 0 && y < el.clientHeight) place.rows.push({ id, y, chosen: row.classList.contains('active') });
    }
    kept.set(slot, place);
  }
  marks.clear();
}

// who: Schlüssel des offenen Tresors, null solange gesperrt. Ein anderer Tresor übernimmt nichts.
export function restorePlaces(who) {
  if (who !== owner || !who) kept.clear();
  owner = who || null;
  for (const slot of [...kept.keys()]) if (!marks.has(slot) || marks.get(slot).key !== kept.get(slot).key) kept.delete(slot);
  for (const [slot, { el }] of marks) {
    const place = kept.get(slot);
    if (!place || !el.clientHeight) continue;
    const rows = rowsOf(el);
    if (place.top > 0) {
      el.scrollTop = place.top;
      // Kamen darüber Zeilen dazu oder fielen weg: an der obersten sichtbaren Zeile ausrichten, nicht an der
      // gewählten (sie wandert beim Umbenennen)
      const at = place.rows.find(r => !r.chosen && rows.has(r.id)) || place.rows.find(r => rows.has(r.id));
      const by = at ? topIn(rows.get(at.id), el) - at.y : 0;
      if (Math.abs(by) >= 1) el.scrollTop += by;
    }
    const row = place.focus && rows.get(place.focus.id);
    if (row && document.activeElement === document.body) row.focus({ preventScroll: true, focusVisible: place.focus.ring });
  }
}
