// Lunera Ersatzskript (gtm), aus ui/inject/surrogates.js
(function () {
  'use strict';
  var w = window;
  function later(f) { if (typeof f === 'function') setTimeout(function () { try { f(); } catch (e) { } }, 1); }
  function handle(o) {
    if (!o) return;
    if (typeof o.eventCallback === 'function') later(o.eventCallback);
    // gtag('event', name, { event_callback: fn }) landet als arguments-Objekt im dataLayer
    if (o[0] === 'event' && o[2] && typeof o[2].event_callback === 'function') later(o[2].event_callback);
  }
  var dl = w.dataLayer;
  if (!dl || typeof dl.push !== 'function') dl = w.dataLayer = [];
  try { for (var i = 0; i < dl.length; i++) handle(dl[i]); } catch (e) { }
  var push = Array.prototype.push;
  dl.push = function () { for (var i = 0; i < arguments.length; i++) { try { handle(arguments[i]); } catch (e) { } } return push.apply(this, arguments); };
  // „Anti-Flicker“ von Google Optimize: die Seite ist versteckt, bis das Skript lädt
  try { if (dl.hide && typeof dl.hide.end === 'function') dl.hide.end(); } catch (e) { }
  if (typeof w.gtag !== 'function') w.gtag = function () { dl.push(arguments); };
  w.google_tag_manager = w.google_tag_manager || {};
  w.google_tag_data = w.google_tag_data || {};
})();
