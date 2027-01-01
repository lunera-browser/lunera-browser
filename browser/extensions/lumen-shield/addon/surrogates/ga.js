// Lunera Ersatzskript (ga), aus ui/inject/surrogates.js
(function () {
  'use strict';
  var w = window, name = w.GoogleAnalyticsObject || 'ga', old = w[name], q = old && old.q ? old.q : [];
  function later(f) { if (typeof f === 'function') setTimeout(function () { try { f(); } catch (e) { } }, 1); }
  function Tracker() { }
  Tracker.prototype.get = function () { return undefined; };
  Tracker.prototype.set = function () { };
  Tracker.prototype.send = function () { var a = arguments[arguments.length - 1]; if (a && typeof a === 'object') later(a.hitCallback); };
  var t = new Tracker();
  function ga() {
    var a = arguments, last = a[a.length - 1];
    if (typeof a[0] === 'function') { var f = a[0]; later(function () { f(t); }); return; }
    if (last && typeof last === 'object' && typeof last.hitCallback === 'function') later(last.hitCallback);
  }
  ga.create = function () { return t; };
  ga.getByName = function () { return t; };
  ga.getAll = function () { return [t]; };
  ga.remove = function () { };
  ga.loaded = true;
  w[name] = ga;
  for (var i = 0; i < q.length; i++) { try { ga.apply(null, q[i]); } catch (e) { } }
})();
