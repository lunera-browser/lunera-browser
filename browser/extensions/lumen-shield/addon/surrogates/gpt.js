// Lunera Ersatzskript (gpt), aus ui/inject/surrogates.js
(function () {
  'use strict';
  var w = window, old = w.googletag || {}, queue = (old.cmd && old.cmd.length) ? old.cmd : [];
  function chain(o, names) { names.forEach(function (n) { o[n] = function () { return o; }; }); return o; }
  function slot(path, id) {
    var s = chain({}, ['addService', 'clearCategoryExclusions', 'clearTargeting', 'defineSizeMapping', 'set', 'setCategoryExclusion',
      'setClickUrl', 'setCollapseEmptyDiv', 'setConfig', 'setForceSafeFrame', 'setSafeFrameConfig', 'setTargeting', 'updateTargetingFromMap']);
    s.get = function () { return null; };
    s.getAdUnitPath = function () { return path || ''; };
    s.getSlotElementId = function () { return id || ''; };
    s.getTargeting = function () { return []; };
    s.getTargetingKeys = function () { return []; };
    s.getResponseInformation = function () { return null; };
    s.getSizes = function () { return []; };
    return s;
  }
  var svc = chain({}, ['addEventListener', 'removeEventListener', 'clear', 'clearCategoryExclusions', 'clearTagForChildDirectedTreatment',
    'clearTargeting', 'collapseEmptyDivs', 'disableInitialLoad', 'display', 'enableAsyncRendering', 'enableLazyLoad', 'enableSingleRequest',
    'enableSyncRendering', 'enableVideoAds', 'refresh', 'set', 'setCategoryExclusion', 'setCentering', 'setCookieOptions', 'setForceSafeFrame',
    'setLocation', 'setPrivacySettings', 'setPublisherProvidedId', 'setRequestNonPersonalizedAds', 'setSafeFrameConfig',
    'setTagForChildDirectedTreatment', 'setTargeting', 'setVideoContent', 'updateCorrelator', 'setRefreshUnfilledSlots']);
  svc.get = function () { return null; };
  svc.getAttributeKeys = function () { return []; };
  svc.getTargeting = function () { return []; };
  svc.getTargetingKeys = function () { return []; };
  svc.getSlots = function () { return []; };
  svc.isInitialLoadDisabled = function () { return false; };
  svc.definePassback = function () { return slot(); };
  svc.defineOutOfPagePassback = function () { return slot(); };
  var sizes = { addSize: function () { return sizes; }, build: function () { return []; } };
  var gt = {
    apiReady: true, pubadsReady: true, _loaded_: true,
    cmd: { push: function () { for (var i = 0; i < arguments.length; i++) { try { arguments[i].call(w); } catch (e) { } } return 1; } },
    pubads: function () { return svc; }, companionAds: function () { return svc; }, content: function () { return svc; },
    defineSlot: function (p, s, id) { return slot(p, id); }, defineOutOfPageSlot: function (p, id) { return slot(p, id); },
    destroySlots: function () { return true; }, disablePublisherConsole: function () { }, display: function () { },
    enableServices: function () { }, getVersion: function () { return ''; }, openConsole: function () { },
    setAdIframeTitle: function () { }, setConfig: function () { }, getConfig: function () { return {}; },
    sizeMapping: function () { return sizes; }, privacySettings: function () { },
    enums: { OutOfPageFormat: {}, TrafficSource: {} }, secureSignalProviders: { push: function () { } }
  };
  w.googletag = gt;
  for (var i = 0; i < queue.length; i++) { try { queue[i].call(w); } catch (e) { } }
})();
