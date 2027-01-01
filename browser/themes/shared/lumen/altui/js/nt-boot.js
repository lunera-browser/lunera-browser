// Lunera – Neuer Tab: Design und Inhalt vom letzten Mal sofort anwenden, noch bevor die Seite gezeichnet wird.
// (Ohne das blitzte erst Grau, dann das Standard-Design und erst danach das gewählte Design auf.)
// Bis das Design feststeht, bleibt die Seite unsichtbar (newtab.css: html:not(.themed)), darunter steht die Fensterfarbe.
(function () {
  var html0 = document.documentElement;
  var shown = false;
  function show() { if (shown) return; shown = true; html0.classList.add('themed'); }
  setTimeout(show, 900);   // Sicherheitsnetz: nie dauerhaft unsichtbar
  window.__ntShow = show;
  try {
    var s = localStorage.getItem('lumen.nt');
    if (!s) return;   // erster Start: newtab.js zeigt die Seite, sobald die Daten da sind
    var d = JSON.parse(s);
    var html = document.documentElement;
    if (d.vars) html.setAttribute('style', d.vars);
    // die Farben der Oberfläche gelten schon fürs erste Bild (sonst kurz die alte Farbformel, bis die Daten da sind)
    if (d.vars && d.vars.indexOf('--lp-bg') >= 0) html.classList.add('lumen-chrome-colors');
    html.setAttribute('data-theme', d.mode || 'dark');
    html.setAttribute('data-tone', d.tone || '');
    html.setAttribute('data-glass', d.glass || 'normal');
    // auch Stil und Farbton gleich richtig (sonst kurz das Standard-Design, bis newtab.js geladen ist)
    if (d.simple === true) html.classList.add('simple');
    if (d.reduceMotion) html.classList.add('reduce-motion');
    if (d.minimal !== false) html.classList.add('minimal');
    if (d.flat) { html.classList.add('flat'); html.style.setProperty('--th', String(d.th || 0)); html.style.setProperty('--ts', String(d.ts || 0)); }
    if (d.bg) html.style.backgroundColor = d.bg;   // sofort die richtige Grundfarbe (statt Dunkelblau aus der CSS)
    window.__ntBoot = d;
    window.__ntRaw = s;
  } catch (e) { /* erster Start: Standard */ }
})();
