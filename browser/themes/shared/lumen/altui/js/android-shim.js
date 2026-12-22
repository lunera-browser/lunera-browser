// Lunera – auf Android gibt es kein chrome.webview: dieselbe Schnittstelle über die App nachbilden
(function () {
  if (!window.LumenAndroid || (window.chrome && window.chrome.webview)) return;
  var listeners = [];
  window.chrome = window.chrome || {};
  window.chrome.webview = {
    postMessage: function (m) { window.LumenAndroid.post(typeof m === 'string' ? m : JSON.stringify(m)); },
    addEventListener: function (type, fn) { if (type === 'message') listeners.push(fn); }
  };
  window.__lumenDeliver = function (json) {
    var data = JSON.parse(json);
    listeners.forEach(function (fn) { fn({ data: data }); });
  };
})();
