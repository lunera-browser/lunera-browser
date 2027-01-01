// Lunera – eigener YouTube-Werbeblocker. Das Programm setzt dieses Skript in jede Seite ein, bevor deren eigene Skripte
// laufen; es arbeitet nur auf youtube.com (auch m., music., youtube-nocookie.com). Vorweg (nur www.youtube.com):
// Videos mit einem Werbefrei-Parameter anfragen, damit sie ohne Werbung und ohne Wartezeit sofort starten. Dann drei Stufen:
//  1. Werbedaten aus den Antworten des Players entfernen (ytInitialPlayerResponse, ytInitialData, /youtubei/v1/player,
//     /next, /browse …): adPlacements, playerAds, adSlots – ohne diese Daten spielt der Player keine Werbung ab.
//  2. Werbeflächen (gesponserte Kacheln, Banner, Overlays) per CSS ausblenden.
//  3. Notbremse: läuft trotzdem Werbung, wird sie stummgeschaltet, vorgespult und „Überspringen“ geklickt.
(function () {
  'use strict';
  if (!/(^|\.)youtube(-nocookie)?\.com$/.test(location.hostname)) return;
  if (window.__lumenYtAds) return;
  try { Object.defineProperty(window, '__lumenYtAds', { value: 1 }); } catch (e) { window.__lumenYtAds = 1; }

  // ---------------------------------------------------------------- 1. Werbedaten entfernen
  // Hinweis: Bei Videos mit Werbung hält YouTube den Videostrom auf dem Server so lange zurück, wie die Werbung dauern
  // würde (SABR-Antwort „backoffTimeMs“, Zähler läuft auf dem Server). Abschnitt 0 unten umgeht das.
  var KEYS = ['adPlacements', 'playerAds', 'adSlots', 'adBreakHeartbeatParams'];
  var DROP = {
    adSlotRenderer: 1, displayAdRenderer: 1, promotedSparklesWebRenderer: 1, promotedSparklesTextSearchRenderer: 1,
    promotedVideoRenderer: 1, compactPromotedVideoRenderer: 1, searchPyvRenderer: 1, inFeedAdLayoutRenderer: 1,
    bannerPromoRenderer: 1, statementBannerRenderer: 1, brandVideoSingletonRenderer: 1, brandVideoShelfRenderer: 1,
    adActionInterstitialRenderer: 1, playerLegacyDesktopWatchAdsRenderer: 1, videoMastheadAdV3Renderer: 1,
    actionCompanionAdRenderer: 1, companionAdRenderer: 1, primetimePromoRenderer: 1
  };
  // schneller Vortest auf dem Text: nur Antworten mit Werbung werden überhaupt angefasst
  var RX = /"(adPlacements|playerAds|adSlots|adBreakHeartbeatParams|adSlotRenderer|displayAdRenderer|promoted\w*Renderer|searchPyvRenderer|inFeedAdLayoutRenderer|bannerPromoRenderer|statementBannerRenderer|brandVideo\w*Renderer|adActionInterstitialRenderer|playerLegacyDesktopWatchAdsRenderer|videoMastheadAdV3Renderer|\w*CompanionAdRenderer|companionAdRenderer|enforcementMessageViewModel)"|engagement-panel-ads/;
  var YTI = /\/youtubei\/v1\/(player|next|browse|search|reel|guide|get_watch)/;

  function hasDrop(o) { if (!o || typeof o !== 'object') return false; for (var k in o) if (DROP[k] === 1) return true; return false; }
  function isAdItem(x) {
    if (!x || typeof x !== 'object' || Array.isArray(x)) return false;
    if (hasDrop(x)) return true;
    if (x.richItemRenderer && hasDrop(x.richItemRenderer.content)) return true;
    if (x.richSectionRenderer && hasDrop(x.richSectionRenderer.content)) return true;
    var e = x.engagementPanelSectionListRenderer;
    return !!(e && e.targetId === 'engagement-panel-ads');
  }
  function prune(o, depth) {
    if (!o || typeof o !== 'object' || depth > 60) return false;
    var hit = false, i, k;
    if (Array.isArray(o)) {
      for (i = o.length - 1; i >= 0; i--) {
        if (isAdItem(o[i])) { o.splice(i, 1); hit = true; }
        else if (o[i] && typeof o[i] === 'object' && prune(o[i], depth + 1)) hit = true;
      }
      return hit;
    }
    for (i = 0; i < KEYS.length; i++) if (Object.prototype.hasOwnProperty.call(o, KEYS[i])) { delete o[KEYS[i]]; hit = true; }
    // Hinweis „Werbeblocker verstoßen gegen die Nutzungsbedingungen“
    if (o.enforcementMessageViewModel) { delete o.enforcementMessageViewModel; hit = true; }
    for (k in o) {
      if (!Object.prototype.hasOwnProperty.call(o, k)) continue;
      var v = o[k];
      if (v && typeof v === 'object' && prune(v, depth + 1)) hit = true;
    }
    return hit;
  }
  function safePrune(o) { try { return prune(o, 0); } catch (e) { return false; } }

  // ---------------------------------------------------------------- 0. Sofort abspielen
  // Lunera fragt den Player mit dem Parameter „oAEBogYBLg“ an (aus den Filtern von uBlock Origin). Damit liefert YouTube
  // das Video ohne Werbung und ohne die Wartezeit aus. Geht das bei einem Video nicht, wird es normal neu geladen.
  var NOAD = 'oAEBogYBLg', SWAP_HOST = location.hostname === 'www.youtube.com', TRICKED = {}, NOTRICK = {};
  function cfg(name) { try { return window.ytcfg && ytcfg.get ? ytcfg.get(name) : undefined; } catch (e) { return undefined; } }
  function hasAds(r) { return !!(r && (r.adPlacements || r.playerAds || r.adSlots)); }
  function playable(r) { return !!(r && r.playabilityStatus && r.playabilityStatus.status === 'OK' && r.streamingData); }
  function apiHeaders() {
    var h = { 'content-type': 'application/json' };
    var n = cfg('INNERTUBE_CONTEXT_CLIENT_NAME'), v = cfg('INNERTUBE_CLIENT_VERSION'), vis = cfg('VISITOR_DATA');
    if (n) h['x-youtube-client-name'] = String(n);
    if (v) h['x-youtube-client-version'] = v;
    if (vis) h['x-goog-visitor-id'] = vis;
    return h;
  }
  // Die Player-Anfrage (/youtubei/v1/player und get_watch) baut YouTube mit JSON.stringify – dort wird der Parameter gesetzt.
  // Nur normale Videos auf www.youtube.com (Shorts, Einbettungen und YouTube Music bleiben unberührt).
  function tweak(o) {
    var pr = o.playerRequest || o, ctx = pr.context || o.context;
    if (!pr || typeof pr.videoId !== 'string' || !pr.playbackContext || !pr.playbackContext.contentPlaybackContext) return;
    if (!ctx || !ctx.client || ctx.client.clientName !== 'WEB' || NOTRICK[pr.videoId]) return;
    var cur = pr.playbackContext.contentPlaybackContext.currentUrl || location.pathname;
    if (!SWAP_HOST || /^\/(shorts|embed)\//.test(cur)) return;
    pr.params = NOAD;
    TRICKED[pr.videoId] = 1;
  }
  var js = JSON.stringify;
  var stringify = function (v) {
    try { if (v && typeof v === 'object' && !Array.isArray(v) && (v.playerRequest || v.playbackContext)) tweak(v); } catch (e) { }
    return js.apply(this, arguments);
  };
  try { Object.defineProperty(stringify, 'name', { value: 'stringify' }); } catch (e) { }
  stringify.toString = function () { return js.toString(); };
  JSON.stringify = stringify;
  // Kommt ein so angefragtes Video nicht abspielbar zurück: ohne den Parameter neu laden (einmal je Video)
  function checkPlayable() {
    var p = document.querySelector('#movie_player');
    if (!p || !p.getPlayerResponse || !p.getVideoData || !p.loadVideoById) return;
    var r = p.getPlayerResponse(), id = p.getVideoData().video_id;
    if (!r || !r.playabilityStatus || !id || !TRICKED[id] || NOTRICK[id]) return;
    if (r.videoDetails && r.videoDetails.videoId && r.videoDetails.videoId !== id) return;
    if (r.playabilityStatus.status === 'OK') return;
    NOTRICK[id] = 1;
    try { p.loadVideoById(id); } catch (e) { }
  }
  // Erster Aufruf einer Watch-Seite: der Player steht schon im HTML (mit Werbung). Dann synchron neu anfragen.
  function syncPost(path, body) {
    var x = new XMLHttpRequest();
    x.open('POST', path, false);
    var h = apiHeaders();
    for (var k in h) x.setRequestHeader(k, h[k]);
    x.send(body);
    return x.status === 200 ? jp.call(JSON, x.responseText) : null;
  }
  function replaceInitial(r) {
    try {
      if (!SWAP_HOST || !hasAds(r) || !playable(r) || !r.videoDetails || !/^\/watch/.test(location.pathname)) return r;
      var id = r.videoDetails.videoId, ctx = cfg('INNERTUBE_CONTEXT');
      if (!id || !ctx) return r;
      var body = { context: ctx, videoId: id, params: NOAD, racyCheckOk: true, contentCheckOk: true,
        playbackContext: { contentPlaybackContext: { html5Preference: 'HTML5_PREF_WANTS', signatureTimestamp: cfg('STS'), currentUrl: location.pathname + location.search } } };
      var n = syncPost('/youtubei/v1/player?prettyPrint=false', JSON.stringify(body));
      if (!playable(n) || !n.videoDetails || n.videoDetails.videoId !== id) return r;
      TRICKED[id] = 1;
      return n;
    } catch (e) { return r; }
  }

  // JSON.parse: Player-Antworten kommen oft als Text und werden hier geparst
  var jp = JSON.parse;
  var parse = function (text, reviver) {
    var r = jp.apply(this, arguments);
    if (r && typeof r === 'object' && typeof text === 'string' && text.length > 40) {
      if (RX.test(text)) safePrune(r);
    }
    return r;
  };
  try { Object.defineProperty(parse, 'name', { value: 'parse' }); } catch (e) { }
  parse.toString = function () { return jp.toString(); };
  JSON.parse = parse;

  // fetch-Antworten (Response.json) der YouTube-Schnittstelle
  var rj = Response.prototype.json;
  Response.prototype.json = function () {
    var url = '';
    try { url = this.url || ''; } catch (e) { }
    var p = rj.apply(this, arguments);
    if (!YTI.test(url)) return p;
    return p.then(function (d) { if (d && typeof d === 'object') safePrune(d); return d; });
  };
  var rt = Response.prototype.text;
  Response.prototype.text = function () {
    var url = '';
    try { url = this.url || ''; } catch (e) { }
    var p = rt.apply(this, arguments);
    if (!YTI.test(url)) return p;
    return p.then(cleanText);
  };

  function cleanText(s) {
    if (typeof s !== 'string') return s;
    if (!RX.test(s)) return s;
    var pre = '', body = s;
    if (body.slice(0, 4) === ")]}'") { var nl = body.indexOf('\n'); pre = body.slice(0, nl + 1); body = body.slice(nl + 1); }
    try { var o = jp.call(JSON, body); if (prune(o, 0)) return pre + JSON.stringify(o); } catch (e) { }
    return s;
  }

  // XMLHttpRequest (ältere Wege des Players)
  var X = XMLHttpRequest.prototype, xo = X.open;
  X.open = function (m, u) { try { this.__lumenUrl = String(u); } catch (e) { } return xo.apply(this, arguments); };
  ['responseText', 'response'].forEach(function (name) {
    var d = Object.getOwnPropertyDescriptor(X, name);
    if (!d || !d.get) return;
    Object.defineProperty(X, name, {
      configurable: true, enumerable: d.enumerable,
      get: function () {
        var v = d.get.call(this);
        try {
          if (this.readyState !== 4 || !this.__lumenUrl || !YTI.test(this.__lumenUrl)) return v;
          if (typeof v === 'string') {
            var c = this.__lumenCache;
            if (c && c[0] === v) return c[1];
            var out = cleanText(v);
            this.__lumenCache = [v, out];
            return out;
          }
          if (v && typeof v === 'object' && !(v instanceof ArrayBuffer) && !(v instanceof Blob) && !(v instanceof Document)) safePrune(v);
        } catch (e) { }
        return v;
      }
    });
  });

  // Daten, die schon im HTML der Seite stehen (var ytInitialPlayerResponse = {…})
  function trap(name) {
    var val;
    try {
      Object.defineProperty(window, name, {
        configurable: true, enumerable: true,
        get: function () { return val; },
        set: function (v) {
          if (name === 'ytInitialPlayerResponse' && v && typeof v === 'object') v = replaceInitial(v);
          if (v && typeof v === 'object') safePrune(v);
          val = v;
        }
      });
    } catch (e) { }
  }
  trap('ytInitialPlayerResponse');
  trap('ytInitialData');
  trap('ytInitialReelWatchSequenceResponse');

  // ---------------------------------------------------------------- 2. Werbeflächen ausblenden
  var CSS = [
    'ytd-ad-slot-renderer', 'ytd-in-feed-ad-layout-renderer', 'ytd-banner-promo-renderer', 'ytd-statement-banner-renderer',
    'ytd-promoted-sparkles-web-renderer', 'ytd-promoted-sparkles-text-search-renderer', 'ytd-promoted-video-renderer',
    'ytd-compact-promoted-video-renderer', 'ytd-display-ad-renderer', 'ytd-search-pyv-renderer',
    'ytd-player-legacy-desktop-watch-ads-renderer', 'ytd-action-companion-ad-renderer', 'ytd-companion-slot-renderer',
    'ytd-video-masthead-ad-v3-renderer', 'ytd-primetime-promo-renderer', 'ytd-brand-video-singleton-renderer',
    '#masthead-ad', '#player-ads', '#panels ytd-engagement-panel-section-list-renderer[target-id="engagement-panel-ads"]',
    'ytd-rich-item-renderer:has(ytd-ad-slot-renderer)', 'ytd-rich-section-renderer:has(ytd-statement-banner-renderer)',
    'ytd-rich-section-renderer:has(ytd-ad-slot-renderer)', 'ytd-search ytd-item-section-renderer:has(> #contents > ytd-ad-slot-renderer:only-child)',
    '.ytp-ad-module', '.ytp-ad-overlay-container', '.ytp-ad-overlay-slot', '.ytp-ad-image-overlay', '.ytp-ad-text-overlay',
    '.ytp-ad-player-overlay', '.ytp-ad-player-overlay-layout', '.ytp-suggested-action-badge',
    'ytm-promoted-sparkles-web-renderer', 'ytm-companion-ad-renderer', 'ytm-companion-slot', 'ad-slot-renderer',
    'ytm-rich-item-renderer:has(ad-slot-renderer)', 'ytm-promoted-video-renderer',
    'ytd-enforcement-message-view-model', 'tp-yt-paper-dialog:has(ytd-enforcement-message-view-model)'
  ].join(',\n') + '{display:none!important}';
  function addCss() {
    var root = document.documentElement;
    if (!root) return false;
    var s = document.createElement('style');
    s.id = 'lumen-yt-adblock';
    s.textContent = CSS;
    (document.head || root).appendChild(s);
    return true;
  }
  if (!addCss()) {
    var mo = new MutationObserver(function () { if (addCss()) mo.disconnect(); });
    mo.observe(document, { childList: true });
  }

  // ---------------------------------------------------------------- 3. Notbremse für Werbung, die doch startet
  var SKIP = '.ytp-skip-ad-button,.ytp-ad-skip-button,.ytp-ad-skip-button-modern,.ytp-ad-skip-button-slot button,' +
    '.ytp-ad-skip-button-container button,.ytp-preview-ad__skip-button,button[class*="skip-ad"]';
  var inAd = false, wasMuted = false, oldRate = 1;
  function tick() {
    checkPlayable();
    var p =document.querySelector('#movie_player.ad-showing, .html5-video-player.ad-showing, .html5-video-player.ad-interrupting');
    var v = p ? p.querySelector('video') : null;
    if (p && v) {
      if (!inAd) { inAd = true; wasMuted = v.muted; oldRate = v.playbackRate || 1; }
      if (!v.muted) v.muted = true;
      try { if (v.playbackRate !== 16) v.playbackRate = 16; } catch (e) { }
      if (isFinite(v.duration) && v.duration > 0 && v.currentTime < v.duration - 0.3) { try { v.currentTime = v.duration - 0.1; } catch (e) { } }
      var b = p.querySelectorAll(SKIP);
      for (var i = 0; i < b.length; i++) { try { b[i].click(); } catch (e) { } }
    } else if (inAd) {
      inAd = false;
      var mv = document.querySelector('#movie_player video, .html5-video-player video');
      if (mv) {
        mv.muted = wasMuted;
        try { mv.playbackRate = oldRate === 16 ? 1 : oldRate; } catch (e) { }
      }
    }
    var oc = document.querySelector('.ytp-ad-overlay-close-button');
    if (oc) { try { oc.click(); } catch (e) { } }
    // Werbeblocker-Hinweis: Dialog schließen und Video weiterlaufen lassen
    var en = document.querySelector('ytd-enforcement-message-view-model');
    if (en) {
      var dlg = en.closest('tp-yt-paper-dialog');
      if (dlg) dlg.remove(); else en.remove();
      var bd = document.querySelectorAll('tp-yt-iron-overlay-backdrop.opened');
      for (var j = 0; j < bd.length; j++) bd[j].classList.remove('opened');
      var pv = document.querySelector('#movie_player video');
      if (pv && pv.paused) { try { pv.play(); } catch (e) { } }
    }
  }
  setInterval(tick, 250);
  // sofort reagieren, wenn der Player in den Werbemodus wechselt
  document.addEventListener('loadedmetadata', function () { setTimeout(tick, 0); }, true);
  document.addEventListener('playing', function () { setTimeout(tick, 0); }, true);
})();
