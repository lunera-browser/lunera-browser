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
            return { state: "local", token: s.token, user: s.user, key: s.key, meta: s.meta };
          }
          return {
            state: "ok",
            server: s.server,
            token: s.token,
            user: s.user,
            key: s.key,
            meta: s.meta,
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
        // Eintraege speichern, wo der Browser den Tresor selbst schreibt (macOS, Linux). null: Lunera Vault schreibt.
        async saveLocalItems(put, del) {
          try {
            const updatedAt = await LumenAccounts.saveLocalItems(put, del);
            return updatedAt && { updatedAt };
          } catch (e) {
            return { error: e.message || String(e) };
          }
        },
        // Gesperrtes Konto im Browser mit dem Master-Passwort entsperren
        async unlock(password) {
          try {
            await LumenAccounts.unlock(String(password || ""));
            return { ok: true };
          } catch (e) {
            return { error: e.message || String(e) };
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
            return { error: e.message || String(e), twoFactorRequired: !!e.twoFactorRequired };
          }
        },
        async startLock() {
          return LumenAccounts.startLock();
        },
        // Kopiertes Passwort nach Ablauf aus der Zwischenablage nehmen. Laeuft im Browser, weil das Popup
        // vorher geschlossen ist. Geleert wird nur, wenn noch derselbe Text darin steht.
        async clearClipboardLater(text, seconds) {
          const expected = String(text || "");
          const wait = Math.min(300, Math.max(1, Number(seconds) || 30));
          lumenTimer.clearTimeout(lumenClipTimer);
          lumenClipTimer = lumenTimer.setTimeout(() => {
            try {
              const cb = Services.clipboard;
              const trans = Cc["@mozilla.org/widget/transferable;1"].createInstance(
                Ci.nsITransferable
              );
              trans.init(null);
              trans.addDataFlavor("text/plain");
              cb.getData(trans, cb.kGlobalClipboard);
              const data = {};
              trans.getTransferData("text/plain", data);
              const now = data.value?.QueryInterface(Ci.nsISupportsString).data;
              if (now === expected) {
                cb.emptyClipboard(cb.kGlobalClipboard);
              }
            } catch (e) {
              // Zwischenablage leer oder kein Text: nichts zu tun
            }
          }, wait * 1000);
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
            const obs = { observe: () => fire.async() };
            Services.obs.addObserver(obs, LumenAccounts.TOPIC);
            return () => Services.obs.removeObserver(obs, LumenAccounts.TOPIC);
          },
        }).api(),
      },
    };
  }
};
