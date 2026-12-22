// Lunera: Design vom letzten Mal sofort anwenden, noch bevor das Fenster zum ersten Mal gezeichnet wird.
// Ohne das blitzte beim Start erst das Standard-Design auf, bis die Einstellungen des Kontos geladen waren.
// Läuft synchron als erstes Skript im <body> (CSP erlaubt nur Skripte aus Lunera selbst).
// Bis das Design feststeht, bleibt die Oberfläche unsichtbar (browser.css: html:not(.themed)), darunter steht die Fensterfarbe.
(function () {
  var html0 = document.documentElement;
  setTimeout(function () { html0.classList.add('themed'); }, 1500);   // Sicherheitsnetz: nie dauerhaft unsichtbar
  try {
    var s = localStorage.getItem('lumen.boot');
    if (!s) return;   // erster Start: browser.js zeigt die Oberfläche nach applyTheme()
    var d = JSON.parse(s), html = document.documentElement, body = document.body;
    if (d.vars) html.setAttribute('style', d.vars);
    html.setAttribute('data-theme', d.mode || 'dark');
    html.setAttribute('data-tone', d.tone || '');
    if (d.glass) html.setAttribute('data-glass', d.glass);
    if (d.simple) html.classList.add('simple');
    if (d.reduceMotion) html.classList.add('reduce-motion');
    if (d.bg) html.style.backgroundColor = d.bg;
    if (body) {
      if (d.flat) body.classList.add('flat');
      if (d.minimal) body.classList.add('minimal');
      body.style.setProperty('--th', String(d.th || 0));
      body.style.setProperty('--ts', String(d.ts || 0));
    }
    window.__uiBoot = d;
    html.classList.add('themed');
  } catch (e) { /* erster Start: Standard */ }
})();
