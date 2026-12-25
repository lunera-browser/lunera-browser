// Lunera: Vorgaben fuer die Einstellungsseite der bisherigen Oberflaeche im Gecko-Build.
window.__lumenGeckoSettings = true;
document.documentElement.classList.add("lumen-settings-only");
const LUMEN_ACCEPT_LANGS = {
  de: "de-DE, de, en-US, en", en: "en-US, en", nl: "nl, en-US, en", fr: "fr-FR, fr, en-US, en", es: "es-ES, es, en-US, en",
  ja: "ja, en-US, en", pl: "pl, en-US, en", zh: "zh-CN, zh, en-US, en", cs: "cs, en-US, en",
};
const lumenSetUiLang = lang => {
  Services.prefs.setStringPref("lumen.ui.lang", lang);
  if (LUMEN_ACCEPT_LANGS[lang]) Services.prefs.setStringPref("intl.accept_languages", LUMEN_ACCEPT_LANGS[lang]);
  else Services.prefs.clearUserPref("intl.accept_languages");
};
const lumenRestart = () => {
  const cancel = Cc["@mozilla.org/supports-PRBool;1"].createInstance(Ci.nsISupportsPRBool);
  Services.obs.notifyObservers(cancel, "quit-application-requested", "restart");
  if (cancel.data) return false;
  Services.startup.quit(Ci.nsIAppStartup.eAttemptQuit | Ci.nsIAppStartup.eRestart);
  return true;
};
window.__filmMock = (c, a) => {
  if (c === "kv-get" && a && a.key === "uiLang") {
    return { s: "ok", v: JSON.stringify(Services.prefs.getStringPref("lumen.ui.lang", "de")) };
  }
  if (c === "kv-set" && a && a.key === "uiLang") {
    try { lumenSetUiLang(JSON.parse(a.value) || "auto"); } catch { return false; }
    return 1;
  }
  if (c === "ui-lang" && a) {
    lumenSetUiLang(a.lang || "auto");
    return true;
  }
  if (c === "relaunch") {
    setTimeout(lumenRestart, 0);
    return true;
  }
  return undefined;
};
