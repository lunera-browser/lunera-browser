/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */
"use strict";

/* global ExtensionAPI, Services, ChromeUtils */

const { ExtensionCommon } = ChromeUtils.importESModule(
  "resource://gre/modules/ExtensionCommon.sys.mjs"
);
const { LumenAccounts } = ChromeUtils.importESModule(
  "chrome://browser/content/LumenAccounts.sys.mjs"
);
const lumenTimer = ChromeUtils.importESModule(
  "resource://gre/modules/Timer.sys.mjs"
);
let lumenClipTimer = 0;
let lumenClipQuit = null;

function stopClipTimer() {
  lumenTimer.clearTimeout(lumenClipTimer);
  if (lumenClipQuit) {
    Services.obs.removeObserver(lumenClipQuit, "quit-application-granted");
    lumenClipQuit = null;
  }
}

function clearClipboard(expected) {
  try {
    const cb = Services.clipboard;
    const trans = Cc["@mozilla.org/widget/transferable;1"].createInstance(Ci.nsITransferable);
    trans.init(null);
    trans.addDataFlavor("text/plain");
    cb.getData(trans, cb.kGlobalClipboard);
    const data = {};
    trans.getTransferData("text/plain", data);
    if (data.value?.QueryInterface(Ci.nsISupportsString).data === expected) {
      cb.emptyClipboard(cb.kGlobalClipboard);
    }
  } catch (e) {
    // Zwischenablage leer oder kein Text: nichts zu tun
  }
}

const text = e => e.german || e.message || String(e);

this.lumenAccount = class extends ExtensionAPI {
  getAPI(context) {
    return {
      lumenAccount: {
        async getSession() {
          LumenAccounts.init();
          await LumenAccounts.refresh();
          const s = LumenAccounts.handoff();
          if (!s) {
            return { state: "none" };
          }
          if (!s.key) {
            return { state: "locked", local: !!s.local, server: s.local ? null : s.server, user: s.user };
          }
          if (s.local) {
            return { state: "local", token: s.token, user: s.user, key: s.key, meta: s.meta, openedAt: s.openedAt };
          }
          return {
            state: "ok",
            server: s.server,
            token: s.token,
            user: s.user,
            key: s.key,
            meta: s.meta,
            openedAt: s.openedAt,
          };
        },
        // Eintraege des lokalen Kontos, nur lesend und verschluesselt (Schreiben bleibt bei Lunera Vault)
        async localItems() {
          const s = LumenAccounts.handoff();
          if (!s || !s.local) {
            return null;
          }
          const shared = await LumenAccounts.readShared();
          const user = shared.localVault?.users?.[s.user.username];
          if (!user || !user.items) {
            return [];
          }
          return Object.entries(user.items)
            .filter(([, v]) => v && typeof v.data === "string")
            .map(([id, v]) => ({ id, data: v.data, updatedAt: v.updatedAt || null }));
        },
        // Eintraege speichern. null: Lunera Vault laeuft als Programm und schreibt selbst (force: trotzdem hier schreiben)
        async saveLocalItems(put, del, force) {
          try {
            const updatedAt = await LumenAccounts.saveLocalItems(put, del, !!force);
            return updatedAt && { updatedAt };
          } catch (e) {
            return { error: text(e) };
          }
        },
        async changePassword(current, next) {
          try {
            return { meta: await LumenAccounts.changePassword(current, next) };
          } catch (e) {
            return { error: text(e) };
          }
        },
        async savedLoginCount() {
          return LumenAccounts.savedLoginCount().catch(() => 0);
        },
        async takeLogins(remove) {
          return LumenAccounts.takeLogins(remove);
        },
        async recoveryAccounts() {
          return LumenAccounts.recoveryAccounts().catch(() => []);
        },
        async setRecovery(password, make) {
          try {
            return { ok: true, code: await LumenAccounts.setRecovery(password, make) };
          } catch (e) {
            return { error: text(e) };
          }
        },
        async recover(username, code, next) {
          try {
            await LumenAccounts.recover({ username, code, next });
            return { ok: true };
          } catch (e) {
            return { error: text(e), twoFactorRequired: !!e.twoFactorRequired };
          }
        },
        // Diese Seite drucken. Wird der Tresor gesperrt, schliesst sich die Druckvorschau, denn sie zeigt eine Kopie.
        async printPage() {
          const page = context.xulBrowser;
          const win = [...Services.wm.getEnumerator("navigator:browser")].find(w => w.gBrowser?.getTabForBrowser(page));
          if (!win || !LumenAccounts.handoff()?.key) {
            return false;
          }
          const stop = () => Services.obs.removeObserver(obs, LumenAccounts.TOPIC);
          const obs = {
            observe() {
              if (!LumenAccounts.handoff()?.key) {
                stop();
                context.forgetOnClose(closer);
                win.gBrowser.getTabDialogBox(page).abortAllDialogs();
              }
            },
          };
          const closer = { close: stop };
          Services.obs.addObserver(obs, LumenAccounts.TOPIC);
          context.callOnClose(closer);
          win.PrintUtils.startPrintWindow(page.browsingContext, {});
          return true;
        },
        // Master-Passwort am Homeserver geaendert: Schluesseldaten der gemeinsamen Anmeldung nachziehen
        async passwordChanged(meta) {
          try {
            return await LumenAccounts.passwordChanged(meta);
          } catch (e) {
            return false;
          }
        },
        async checkPassword(password) {
          return LumenAccounts.checkPassword(password).catch(() => false);
        },
        async lastUsed() {
          return LumenAccounts.lastUsed();
        },
        async lockOptions() {
          return LumenAccounts.lockOptions();
        },
        async setLockOptions(options) {
          await LumenAccounts.setLockOptions(options);
          return true;
        },
        async siteIcon(url) {
          return LumenAccounts.siteIcon(String(url || "")).catch(() => null);
        },
        // Als vertraulich gekennzeichnet: Windows nimmt den Text nicht in den Verlauf der Zwischenablage auf
        async copySecret(value) {
          try {
            const helper = Cc["@mozilla.org/widget/clipboardhelper;1"].getService(Ci.nsIClipboardHelper);
            helper.copyString(String(value), null, Ci.nsIClipboardHelper.Sensitive);
            return true;
          } catch (e) {
            return false;
          }
        },
        async hasAccounts() {
          return !!(await LumenAccounts.accounts()).length;
        },
        // Benutzername, wenn es auf diesem Geraet genau ein Konto gibt
        async onlyAccount() {
          const list = await LumenAccounts.accounts();
          return list.length == 1 && list[0].scope == "local" ? list[0].username : "";
        },
        async dataUnreadable() {
          return LumenAccounts.unreadable();
        },
        // Konto anlegen: Bereich Konto in den Einstellungen des Browsers
        async openAccountSettings() {
          const win = Services.wm.getMostRecentWindow("navigator:browser");
          win.gLumenAccountUI.openSettings("#konto-neu");
          return true;
        },
        // Fenster von Lunera Vault in der Symbolleiste oeffnen, sonst als Tab
        async openPopup() {
          const win = Services.wm.getMostRecentWindow("navigator:browser");
          try {
            win.focus();
            await win.gUnifiedExtensions.browserActionFor(context.extension.policy).openPopup(win, true);
          } catch (e) {
            await LumenAccounts.openLock();
          }
          return true;
        },
        // Gesperrtes Konto im Browser mit dem Master-Passwort entsperren
        async unlock(password) {
          try {
            await LumenAccounts.unlock(String(password || ""));
            return { ok: true };
          } catch (e) {
            return { error: text(e) };
          }
        },
        // Ausdruecklich sperren: der Browser vergisst den Tresorschluessel, auch den gespeicherten
        async lock() {
          try {
            await LumenAccounts.lock();
            return true;
          } catch (e) {
            return false;
          }
        },
        // Sperrzeit in Minuten, 0 = nie: nur dann bleibt der Tresor ueber einen Neustart offen
        async setAutoLock(minutes) {
          try {
            await LumenAccounts.setAutoLock(minutes);
            return true;
          } catch (e) {
            return false;
          }
        },
        // Anmelden mit dem Lunera Konto: gilt danach fuer Browser, Lunera Vault und das Add-in
        async signIn(username, password, code) {
          try {
            LumenAccounts.init();
            await LumenAccounts.signIn({
              scope: "local",
              username: String(username || ""),
              password: String(password || ""),
              code: String(code || ""),
            });
            return { ok: true };
          } catch (e) {
            return { error: text(e), twoFactorRequired: !!e.twoFactorRequired };
          }
        },
        async openBackups() {
          return LumenAccounts.openBackups();
        },
        // false: der Browser hat fuer diese Anmeldung schon selbst gefragt
        async claimSave(tabId, submittedAt) {
          const tab = context.extension.tabManager.get(tabId, null);
          return !tab || LumenAccounts.claimSave(tab.browser.browserId, submittedAt);
        },
        // Eingebetteter Bereich: erlaubt, wenn er und alles darueber zur Website der Adressleiste gehoert
        async frameAllowed(tabId, frameId) {
          const browser = context.extension.tabManager.get(tabId, null)?.browser;
          let bc = browser?.browsingContext
            ?.getAllBrowsingContextsInSubtree()
            .find(b => b.id === frameId);
          if (!bc) {
            return false;
          }
          const site = b => {
            const uri = b.currentWindowGlobal?.documentPrincipal?.URI;
            if (!uri || !(uri.schemeIs("https") || uri.schemeIs("http"))) {
              return null;
            }
            let host = uri.asciiHost;
            try {
              host = Services.eTLD.getBaseDomain(uri);
            } catch (e) {
              // IP-Adresse oder einzelner Name: nur der genaue Host
            }
            return uri.scheme + "://" + host;
          };
          const origin = b => b.currentWindowGlobal?.documentPrincipal?.originNoSuffix;
          const own = origin(bc);
          let same = true;
          const top = site(bc.top);
          for (; bc; bc = bc.parent) {
            if (!top || site(bc) !== top) {
              return false;
            }
            same &&= origin(bc) === own;
          }
          // 'origin': alle äußeren Seiten haben genau dieselbe Herkunft, 'site': nur dieselbe Website
          return same ? "origin" : "site";
        },
        async confirmFill(tabId, text) {
          const browser = context.extension.tabManager.get(tabId, null)?.browser;
          const P = Services.prompt;
          if (!browser || browser !== browser.ownerDocument.defaultView.gBrowser?.selectedBrowser) {
            return false;
          }
          const r = await P.asyncConfirmEx(
            browser.browsingContext, P.MODAL_TYPE_TAB, "Lunera Vault", String(text).slice(0, 400),
            P.STD_OK_CANCEL_BUTTONS | P.BUTTON_DELAY_ENABLE, null, null, null, null, false
          );
          return r.getProperty("buttonNumClicked") === 0;
        },
        // Kopiertes Passwort nach Ablauf aus der Zwischenablage nehmen. Laeuft im Browser, weil das Popup
        // vorher geschlossen ist, und auch beim Beenden. Geleert wird nur, wenn noch derselbe Text darin steht.
        async clearClipboardLater(value, seconds) {
          const expected = String(value || "");
          const wait = Math.min(300, Math.max(1, Number(seconds) || 30));
          stopClipTimer();
          const clear = () => {
            stopClipTimer();
            clearClipboard(expected);
          };
          lumenClipQuit = clear;
          Services.obs.addObserver(clear, "quit-application-granted");
          lumenClipTimer = lumenTimer.setTimeout(clear, wait * 1000);
          return true;
        },
        // Popup offen lassen, solange die Dateiauswahl des Imports offen ist
        async holdPopup(hold) {
          const panel = context.xulBrowser?.closest("panel");
          if (!panel) {
            return false;
          }
          if (hold) {
            panel.setAttribute("noautohide", "true");
          } else {
            panel.removeAttribute("noautohide");
          }
          return true;
        },
        // Farben des aktuellen Lunera-Designs (Pur, Farbverlauf oder Spezial, hell oder dunkel), damit
        // Lunera Vault im Browser genauso aussieht. Durchscheinende Toene werden deckend auf den Grund gelegt.
        async getDesign() {
          const win = Services.wm.getMostRecentWindow("navigator:browser");
          if (!win || !win.document?.documentElement) {
            return null;
          }
          const doc = win.document;
          const probe = doc.createElementNS("http://www.w3.org/1999/xhtml", "div");
          probe.style.display = "none";
          doc.documentElement.append(probe);
          // color-mix() liefert color(srgb ...): ueber eine 1x1-Leinwand in RGBA umrechnen
          const cv = doc.createElementNS("http://www.w3.org/1999/xhtml", "canvas");
          cv.width = cv.height = 1;
          const ctx = cv.getContext("2d", { willReadFrequently: true });
          const read = name => {
            probe.style.color = "";
            probe.style.color = `var(${name})`;
            const value = win.getComputedStyle(probe).color;
            if (!value) {
              return null;
            }
            ctx.clearRect(0, 0, 1, 1);
            ctx.fillStyle = "#000";
            ctx.fillStyle = value;
            ctx.fillRect(0, 0, 1, 1);
            const [r, g, b, a] = ctx.getImageData(0, 0, 1, 1).data;
            return [r, g, b, a / 255];
          };
          const names = {
            bg: "--lumen-bg",
            surface: "--lumen-surface",
            strong: "--lumen-surface-strong",
            field: "--lumen-field",
            fieldFocus: "--lumen-field-focus",
            text: "--lumen-text",
            text2: "--lumen-text-2",
            text3: "--lumen-text-3",
            accent: "--lumen-accent",
            link: "--lumen-link",
            edge: "--lumen-edge",
            hover: "--lumen-hover",
            primary: "--lumen-primary",
            onPrimary: "--lumen-on-primary",
          };
          const raw = {};
          for (const [key, name] of Object.entries(names)) {
            raw[key] = read(name);
          }
          probe.remove();
          if (!raw.bg || !raw.surface || !raw.text) {
            return null;
          }
          const over = (top, base) => {
            if (!top) {
              return base;
            }
            const a = top[3];
            return [0, 1, 2].map(i => top[i] * a + base[i] * (1 - a)).concat([1]);
          };
          const bg = over(raw.bg, [0, 0, 0, 1]);
          const surface = over(raw.surface, bg);
          const solid = {
            bg,
            surface,
            strong: over(raw.strong, bg),
            field: over(raw.field, surface),
            fieldFocus: over(raw.fieldFocus || raw.field, surface),
          };
          const css = c =>
            c ? `rgba(${c.slice(0, 3).map(v => Math.round(v)).join(",")},${+c[3].toFixed(3)})` : "";
          const out = {};
          for (const key of Object.keys(names)) {
            out[key] = css(solid[key] || raw[key]);
          }
          const lum = (0.2126 * bg[0] + 0.7152 * bg[1] + 0.0722 * bg[2]) / 255;
          out.dark = lum < 0.5;
          out.langs = [
            ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs")
              .LuneraStrings.lang,
          ];
          return out;
        },
        // Registrierbare Domain nach Public Suffix List (a.example.co.uk -> example.co.uk).
        // null fuer IP-Adressen, einzelne Namen und reine Suffixe (github.io): dann gilt nur der exakte Host.
        async homeServer() {
          return Services.prefs.getStringPref("lunera.private.homeServer", "").trim();
        },
        async baseDomain(host) {
          try {
            return Services.eTLD.getBaseDomainFromHost(String(host).slice(0, 253));
          } catch {
            return null;
          }
        },
        // Design des Browsers hat sich geaendert (hell oder dunkel, Stil, Farben): getDesign neu abfragen
        onDesignChanged: new ExtensionCommon.EventManager({
          context,
          name: "lumenAccount.onDesignChanged",
          register: fire => {
            // Zeitgeber des Browsers, nicht eines Fensters: das Fenster kann inzwischen geschlossen sein
            let timer = 0;
            const obs = {
              observe: () => {
                lumenTimer.clearTimeout(timer);
                timer = lumenTimer.setTimeout(() => fire.async(), 300);
              },
            };
            const prefs = ["lumen.", "ui.systemUsesDarkTheme", "browser.theme."];
            for (const p of prefs) {
              Services.prefs.addObserver(p, obs);
            }
            Services.obs.addObserver(obs, "look-and-feel-changed");
            return () => {
              lumenTimer.clearTimeout(timer);
              for (const p of prefs) {
                Services.prefs.removeObserver(p, obs);
              }
              Services.obs.removeObserver(obs, "look-and-feel-changed");
            };
          },
        }).api(),
        onChanged: new ExtensionCommon.EventManager({
          context,
          name: "lumenAccount.onChanged",
          register: fire => {
            const obs = { observe: (_, _topic, what) => fire.async(what || "") };
            Services.obs.addObserver(obs, LumenAccounts.TOPIC);
            return () => Services.obs.removeObserver(obs, LumenAccounts.TOPIC);
          },
        }).api(),
      },
    };
  }
};
