"""Farbton aller Aufnahmen, nur hier einstellen: Schluessel wie in lumen.design.tint ("sturm", "ozean", ...).
Leer = Werkseinstellung des aufgenommenen DMG, also von selbst der neue Standard."""
TON = ""


def anwenden(m):
    """Nach dem Start aufrufen. Setzt den Ton als Vorgabe des Browsers, damit clearUserPref in den Skripten wieder hier landet, und gibt ihn dem Vault mit."""
    ton = m.run("""const d = Services.prefs.getDefaultBranch(""); if (args[0]) d.setStringPref("lumen.design.tint", args[0]); await sleep(700);
      return d.getStringPref("lumen.design.tint");""", TON)
    cmd = m.cmd

    def mit_ton(name, params=None):
        if params and "browser.storage.local.set" in str(params.get("script", "")):
            params = dict(params, script=params["script"].replace('tint: "sturm"', 'tint: "%s"' % ton))
        return cmd(name, params) if params is not None else cmd(name)
    m.cmd = mit_ton
    print("Farbton: %s%s" % (ton, "" if TON else " (Werkseinstellung)"), flush=True)
    return ton
