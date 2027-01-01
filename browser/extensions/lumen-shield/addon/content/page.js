// Lunera Schutz: Skript in jeder Seite (alle Frames, vor den Skripten der Seite). Vereint, was Lunera fuer Windows
// getrennt einsetzt: Staerke fuer diese Website (FlagJs), leere Werbeflaechen ausblenden (cosmetic.js), in der Staerke
// "streng" zusaetzlich allgemeine Werbeflaechen, die automatische Reparatur (repair.js) und deren Hinweis.
// __lumenShieldFlags = { m: Staerke, c: Werbeflaechen ausblenden (1/0), s: { host: Staerke } } setzt background.js davor.
/* global __lumenShieldFlags */
(function () {
  'use strict';
  if (window.__lumenShieldPage) return;
  window.__lumenShieldPage = 1;
  var f = typeof __lumenShieldFlags === 'object' && __lumenShieldFlags ? __lumenShieldFlags : { m: 'normal', c: 1, s: {} };
  var h = location.hostname.toLowerCase(), m = null, x = h;
  if (!h) { try { h = x = window.top.location.hostname.toLowerCase(); } catch (e) { } }
  while (x) {
    if (Object.prototype.hasOwnProperty.call(f.s, x)) { m = f.s[x]; break; }
    var i = x.indexOf('.');
    if (i < 0) break;
    x = x.slice(i + 1);
  }
  if (!m) m = f.m;
  var top = false;
  try { top = window.top === window; } catch (e) { }

  // ---------------------------------------------------------------- Werbeflaechen
  // Nur eindeutige Werbe Selektoren, keine allgemeinen Klassen wie ".ad", damit nie echter Inhalt verschwindet.
  var HIDE = '{display:none!important;visibility:hidden!important;height:0!important;min-height:0!important}';
  var COSMETIC = [
    'ins.adsbygoogle', '.adsbygoogle', '[id^="google_ads_iframe"]', '[id^="div-gpt-ad"]', '[id^="gpt-ad-"]', 'div[data-google-query-id]',
    'iframe[src*="doubleclick.net"]', 'iframe[src*="googlesyndication.com"]', 'iframe[src*="amazon-adsystem.com"]', 'iframe[src*="adnxs.com"]',
    '[id^="taboola-"]', '.trc_related_container', '.trc-content-sponsored', '[data-widget-id][class*="OUTBRAIN"]', '.OUTBRAIN', '.ob-widget',
    '[id^="outbrain_widget"]', '.mgid-wrapper', '[id^="mgid_"]', '[id^="ScriptRoot"]', '.revcontent', '[id^="rc-widget"]',
    'a[href*="://ad.doubleclick.net/"]', 'a[href*="://adclick.g.doubleclick.net/"]', 'a[href*="googleadservices.com/pagead/aclk"]',
    // nicht ".adsbox" (Koeder, an dem Seiten Werbeblocker erkennen) und nicht aria-label "Anzeige" (heisst auch "Display")
    '.ad-slot', '.ad-unit', '.ad-banner', '.advertisement-banner', '[data-ad-slot]', '[data-ad-unit]', '[data-adunit]',
    '[aria-label="Advertisement"]', '[aria-label="Werbung"]', 'amp-ad', 'amp-embed[type="taboola"]', 'amp-sticky-ad'
  ].join(',') + HIDE;
  var STRICT = '.ad,.ads,.advert,.advertisement,.sponsored-content,.sponsor-box,[id^="ad-container"],.ad-container,[class^="ad-container"],[class*=" ad-container"],[data-ad],[id^="ad_"],[class^="ad_"]{display:none!important}';
  var yt = /(^|\.)youtube(-nocookie)?\.com$/.test(h);   // YouTube hat einen eigenen Blocker
  var css = '';
  if (m !== 'off' && f.c) {
    if (!yt) css += COSMETIC;
    if (m === 'strict') css += STRICT;
  }
  function addStyle() {
    if (!css || document.getElementById('lumen-cosmetic')) return;
    var root = document.documentElement;
    if (!root) return;
    var s = document.createElement('style');
    s.id = 'lumen-cosmetic';
    s.textContent = css;
    (document.head || root).appendChild(s);
    // Verbietet die Seite eingefuegte Stile, uebernimmt Lunera das ueber die Erweiterung
    setTimeout(function () {
      var ok = false;
      try { ok = !!(s.sheet && s.sheet.cssRules.length); } catch (e) { ok = true; }
      if (!ok) browser.runtime.sendMessage({ t: 'cosmetic', css: css }).catch(function () { });
    }, 0);
  }
  if (css) {
    if (document.documentElement) addStyle();
    else document.addEventListener('readystatechange', addStyle, { once: true });
    document.addEventListener('DOMContentLoaded', addStyle, { once: true });
  }

  if (!top) return;

  // ---------------------------------------------------------------- Hinweis nach der Reparatur
  browser.runtime.onMessage.addListener(function (msg) {
    if (msg && msg.t === 'toast') showToast(msg);
  });
  function showToast(msg) {
    var host = document.createElement('lumen-shield-toast');
    var sr = host.attachShadow({ mode: 'closed' });
    var why = msg.reason === 'wall' ? 'The page showed a block against ad blockers.' : 'The page stayed empty.';
    var dark = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches;
    var st = document.createElement('style');
    st.textContent = ':host{all:initial;position:fixed;z-index:2147483647;left:50%;bottom:22px;transform:translateX(-50%)}' +
      '.t{display:flex;align-items:center;gap:10px;max-width:min(620px,calc(100vw - 32px));padding:11px 12px 11px 14px;border-radius:14px;' +
      'font:13.5px/1.4 "Segoe UI",system-ui,sans-serif;box-shadow:0 10px 30px rgba(0,0,0,.28);transition:opacity .2s,transform .2s;' +
      (dark ? 'background:#151933;color:#eef0ff;border:1px solid #262b4d}' : 'background:#fff;color:#1a1d33;border:1px solid #e3e5f0}') +
      '.t.out{opacity:0;transform:translateY(8px)}svg{flex:none;width:18px;height:18px}' +
      'button{flex:none;font:inherit;font-weight:600;cursor:pointer;border-radius:9px;padding:5px 12px;border:1px solid ' + (dark ? '#3a4070' : '#d5d8ea') + ';' +
      'background:' + (dark ? '#20254a' : '#f4f5fb') + ';color:inherit}button:hover{border-color:#6d5ce8}';
    var box = document.createElement('div');
    box.className = 't';
    box.innerHTML = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3l7.5 2.8v5.6c0 4.4-3.1 8.3-7.5 9.3-4.4-1-7.5-4.9-7.5-9.3V5.8z"/></svg>';
    var txt = document.createElement('span');
    txt.textContent = 'Protection relaxed until restart: ' + msg.site + ' → ' + (msg.label || msg.mode) + '. ' + why;
    // Nur echte Klicks zaehlen, nicht von der Seite ausgeloeste
    function action(label, t) {
      var b = document.createElement('button');
      b.type = 'button';
      b.textContent = label;
      b.addEventListener('click', function (e) {
        if (!e.isTrusted) return;
        host.remove();
        browser.runtime.sendMessage({ t: t, site: msg.site, prev: msg.prev }).catch(function () { });
      });
      return b;
    }
    box.append(txt);
    if (msg.keep) box.append(action('Keep', 'keep'));
    box.append(action('Undo', 'undo'));
    sr.append(st, box);
    (document.body || document.documentElement).appendChild(host);
    setTimeout(function () { box.classList.add('out'); setTimeout(function () { host.remove(); }, 220); }, 12000);
  }

  // ---------------------------------------------------------------- Automatische Reparatur (repair.js)
  // Prueft kurz nach dem Laden, ob die Seite wegen des Blockers kaputt aussieht, und meldet das an Lunera Schutz.
  //  wall:  die Seite verlangt, den Werbeblocker auszuschalten (Sperre ueber der Seite oder fast leere Seite mit Hinweis)
  //  blank: die Seite bleibt leer (kein Text, keine Bilder, kein Video)
  if (!/^https?:$/.test(location.protocol) || yt) return;
  var WALL = new RegExp([
    '(ad\\s?-?block(er)?|werbe\\s?-?blocker|werbeblocker|adblocker)[\\s\\S]{0,140}(deaktivier|ausschalt|abschalt|pausier|ausnahme|erlaub|zulass|whitelist|disable|turn(ed)?\\s?off|pause|allow)',
    '(deaktivier|ausschalt|abschalt|disable|turn\\s?off|pause)[\\s\\S]{0,90}(ad\\s?-?block(er)?|werbe\\s?-?blocker|werbeblocker)',
    '(ad\\s?-?block(er)?|werbe\\s?-?blocker|werbeblocker)\\s+(detected|erkannt|entdeckt|aktiv)',
    'adblockwall'
  ].join('|'), 'i');
  var sent = false;
  function post(r) {
    if (sent) return;
    sent = true;
    browser.runtime.sendMessage({ t: 'broken', r: r }).catch(function () { });
  }
  function big(el) { var r = el.getBoundingClientRect(); return r.width > 240 && r.height > 120; }
  function text(el) { try { return (el.innerText || '').slice(0, 6000); } catch (e) { return ''; } }
  function wall() {
    var b = document.body;
    if (!b) return false;
    var all = text(b);
    if (all.length < 4000 && WALL.test(all + ' ' + document.title)) return true;
    var els = b.querySelectorAll('div,section,aside,dialog,[role="dialog"]');
    for (var i = 0; i < els.length && i < 3000; i++) {
      var el = els[i], cs;
      try { cs = getComputedStyle(el); } catch (e) { continue; }
      if ((cs.position === 'fixed' || cs.position === 'sticky' || el.tagName === 'DIALOG') && cs.display !== 'none' && cs.visibility !== 'hidden' && big(el) && WALL.test(text(el))) return true;
    }
    return false;
  }
  function blank() {
    var b = document.body;
    if (!b) return false;
    if (text(b).replace(/\s+/g, '').length > 40) return false;
    if (document.querySelector('video,canvas,embed,object,svg[width]')) return false;
    var md = document.querySelectorAll('img,iframe,picture');
    for (var i = 0; i < md.length; i++) if (big(md[i])) return false;
    return true;
  }
  function check(last) {
    if (sent || document.hidden && !last || m === 'off') return;
    try {
      if (wall()) post('wall');
      else if (last && blank()) post('blank');
    } catch (e) { }
  }
  function start() {
    setTimeout(function () { check(false); }, 2500);
    setTimeout(function () { check(true); }, 7000);
  }
  if (document.readyState === 'complete') start(); else window.addEventListener('load', start, { once: true });
})();
