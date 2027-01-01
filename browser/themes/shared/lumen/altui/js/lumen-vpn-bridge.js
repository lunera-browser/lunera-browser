// Lunera: Bereich "VPN" der Einstellungsseite (nur private Ausgabe), Logik in chrome://browser/content/LuneraVpn.sys.mjs.
const PRIVAT = typeof Services !== "undefined" && Services.prefs.getBoolPref("lunera.private.edition", false);

async function pickConfig() {
  const fp = Cc["@mozilla.org/filepicker;1"].createInstance(Ci.nsIFilePicker);
  fp.init(window.browsingContext, "WireGuard", Ci.nsIFilePicker.modeOpen);
  fp.appendFilter("WireGuard (.conf)", "*.conf");
  fp.appendFilters(Ci.nsIFilePicker.filterAll);
  const res = await new Promise(r => fp.open(r));
  if (res !== Ci.nsIFilePicker.returnOK || !fp.file) return null;
  if (fp.file.fileSize > 64 * 1024) throw new Error("format");
  return { text: await IOUtils.readUTF8(fp.file.path), name: fp.file.leafName };
}

if (PRIVAT) {
  const { LuneraVpn } = ChromeUtils.importESModule("chrome://browser/content/LuneraVpn.sys.mjs");
  const prev = window.__filmMock;
  window.__filmMock = (c, a) => {
    if (c === "vpn-status") return LuneraVpn.status();
    if (c === "vpn-set") return LuneraVpn.setEnabled(!!(a && a.on));
    if (c === "vpn-remove") return LuneraVpn.removeConfig();
    if (c === "vpn-import") return pickConfig().then(f => (f ? LuneraVpn.importConfig(f.text, f.name) : null));
    return prev ? prev(c, a) : undefined;
  };
  const obs = { observe: () => window.__lumenVpnView && window.__lumenVpnView() };
  Services.obs.addObserver(obs, "lunera-vpn-changed");
  window.addEventListener("unload", () => Services.obs.removeObserver(obs, "lunera-vpn-changed"));
}
