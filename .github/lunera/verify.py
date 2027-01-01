#!/usr/bin/env python3
"""Funktionspruefung mit frischem Demo-Profil: Tabelle nach stdout und <out>/ergebnis.md, Bilder nach <out>."""
import argparse
import json
import os
import re
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from demo_site import LOGIN  # noqa: E402
from screenshots import MAC, OHNE, Shooter  # noqa: E402
from website import TABS, Website  # noqa: E402

val = lambda v: v.get("value") if isinstance(v, dict) and "value" in v else v
CMD = "command down"


class Check(Website):
    def __init__(self, args):
        super().__init__(args)
        self.dl = os.path.join(self.work, "..", "downloads-" + args.lang)
        os.makedirs(self.dl, exist_ok=True)
        self.extra_prefs.update({"remote.prefs.recommended": False, "browser.download.dir": os.path.abspath(self.dl), "browser.download.folderList": 2,
                                 "media.autoplay.default": 0, "browser.warnOnQuitShortcut": False})
        self.rows = []

    def check(self, name, fn):
        if self.a.only and not any(name.startswith(o) for o in self.a.only.split(",")):
            return
        t = time.time()
        try:
            r = fn()
            ok, text = r if isinstance(r, tuple) else (True, r)
        except Exception as e:
            ok, text = False, "Fehler: " + (str(e).splitlines() or [repr(e)])[0]
            if MAC and isinstance(e, OSError):
                self.hang(name)
        finally:
            try:
                self.m.cmd("Marionette:SetContext", {"value": "chrome"})
            except Exception:
                pass
        self.rows.append((name, ok, str(text)))
        print("%-4s %-34s %s (%d s)" % ("ok" if ok else "NEIN", name, text, time.time() - t), flush=True)

    def hang(self, name):
        """Browser antwortet nicht: Bildschirm, Prozesse und Aufrufstapel sichern."""
        base = os.path.join(self.out, "haenger-" + re.sub(r"\W+", "-", name))
        if not OHNE:
            subprocess.run(["screencapture", "-x", base + ".png"], timeout=20)
        for cmd in (["ps", "-axo", "pid,ppid,stat,%cpu,etime,comm"], ["sample", str(self.proc.pid), "2", "-mayDie"]):
            try:
                r = subprocess.run(cmd, capture_output=True, text=True, timeout=300).stdout
            except subprocess.TimeoutExpired:
                r = "Zeitgrenze"
            with open("%s-%s.txt" % (base, cmd[0]), "w", encoding="utf-8") as f:
                f.write(r)

    def pic(self, name):
        """Ein misslungenes Bild bricht keine Pruefung ab."""
        try:
            if MAC and not OHNE:
                self.front()
                subprocess.run(["screencapture", "-x", os.path.join(self.out, name + ".png")], timeout=20)
            else:
                self.render(name)
        except Exception as e:
            print("     Bild %s fehlt: %s" % (name, (str(e).splitlines() or [repr(e)])[0][:120]), flush=True)

    def js(self, script, *args, system=False):
        self.content()
        p = {"script": script, "args": list(args)}
        if system:
            p["sandbox"] = "system"
        try:
            return val(self.m.cmd("WebDriver:ExecuteAsyncScript" if "done(" in script else "WebDriver:ExecuteScript", p))
        finally:
            self.m.cmd("Marionette:SetContext", {"value": "chrome"})

    def tab(self, url, wait=1500):
        return self.m.run("""const w = W(); const t = w.gBrowser.addTab(args[0], { triggeringPrincipal: SYS });
          w.gBrowser.selectedTab = t; await loaded(t, args[1]); return t.linkedBrowser.currentURI.spec;""", url, wait)

    def close(self):
        self.m.run("W().gBrowser.removeCurrentTab({ animate: false }); await sleep(400); return 1;")

    def osa(self, *lines, timeout=60):
        r = subprocess.run(["osascript"] + [x for l in lines for x in ("-e", l)], capture_output=True, text=True, timeout=timeout)
        if r.returncode:
            raise RuntimeError(r.stderr.strip()[-200:])
        return r.stdout.strip()

    def proc_name(self):
        return "(first process whose unix id is %d)" % self.proc.pid

    def key(self, k, mods=CMD, code=False):
        self.front()
        self.osa('tell application "System Events" to %s %s using {%s}' % ("key code" if code else "keystroke", k if code else json.dumps(k), mods))
        time.sleep(1.5)

    # ---------- Pruefungen ----------
    def web(self):
        self.open(TABS)
        return self.m.run("return [...W().gBrowser.tabs].map(t => t.label).join(' | ')")

    def video(self):
        self.tab("https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/video", 2500)
        r = self.js("""const done = arguments[arguments.length - 1]; (async () => {
          const out = {};
          for (const [n, t] of [["H.264/AAC", 'video/mp4; codecs="avc1.64001f, mp4a.40.2"'], ["HEVC", 'video/mp4; codecs="hvc1.1.6.L93.B0"'], ["VP9/Opus", 'video/webm; codecs="vp9, opus"'], ["AV1", 'video/mp4; codecs="av01.0.05M.08"']])
            out[n] = document.createElement("video").canPlayType(t) || "nein";
          return out; })().then(done, e => done(String(e)));""")
        self.close()
        self.tab(self.a.video, 1500)
        p = self.js("""const done = arguments[arguments.length - 1]; (async () => {
          const v = document.querySelector("video"); v.loop = true; v.muted = false; await v.play(); const a = v.currentTime; await new Promise(r => setTimeout(r, 2500));
          return { vor: Math.round((v.currentTime - a + v.duration) % v.duration * 10) / 10, bild: v.videoWidth + "x" + v.videoHeight, ton: v.mozHasAudio, bilder: v.getVideoPlaybackQuality().totalVideoFrames }; })().then(done, e => done(String(e)));""")
        snd = self.m.run("return W().gBrowser.selectedTab.soundPlaying")
        self.pic("video")
        self.close()
        ok = isinstance(p, dict) and p["vor"] > 1 and p["bilder"] > 5 and "nein" not in r["H.264/AAC"]
        return ok, "%s; Wiedergabe %s; Tab meldet Ton: %s" % (r, p, snd)

    def download(self):
        r = self.m.run("""
          const { Downloads } = ChromeUtils.importESModule("resource://gre/modules/Downloads.sys.mjs");
          const w = W(); const t = w.gBrowser.addTab("https://www.gutenberg.org/ebooks/11.epub3.images", { triggeringPrincipal: SYS }); w.gBrowser.selectedTab = t;
          const list = await Downloads.getList(Downloads.ALL);
          for (let i = 0; i < 80; i++) { await sleep(500); const d = (await list.getAll()).find(x => x.succeeded || x.error); if (d) return { ok: d.succeeded, size: d.target.size, path: d.target.path.split(/[\\\\/]/).pop(), err: d.error && d.error.message }; }
          return { ok: false, err: "nichts geladen" };
        """)
        q = ""
        if MAC and r.get("ok"):
            f = os.path.join(self.dl, r["path"])
            q = "; Quarantaene-Kennung: " + (subprocess.run(["xattr", "-p", "com.apple.quarantine", f], capture_output=True, text=True).stdout.strip() or "fehlt")
        self.m.run("for (const t of [...W().gBrowser.tabs]) if (/11\\.epub/.test(t.linkedBrowser.currentURI.spec) || t.linkedBrowser.currentURI.spec == 'about:blank') W().gBrowser.removeTab(t, { animate: false }); return 1;")
        return r["ok"], str(r) + q

    def wache(self, name):
        """Schreibt alle 15 s einen Aufrufstapel mit, solange das Fenster nicht antwortet. Beweist, woran ein Haenger liegt."""
        import threading
        ende = threading.Event()
        base = os.path.join(self.out, "stapel-" + name)

        def lauf():
            n = 0
            while not ende.wait(15) and n < 12:
                n += 1
                print("      Wache %d: Last %s" % (n, os.getloadavg()[0]), flush=True)
                try:
                    subprocess.run(["sample", str(self.proc.pid), "1", "-mayDie", "-file", "%s-%02d.txt" % (base, n)], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=200)
                except subprocess.TimeoutExpired:
                    print("      Wache %d: Zeitgrenze" % n, flush=True)
        if MAC:
            threading.Thread(target=lauf, daemon=True).start()
        return ende

    def dl_panel(self):
        self.finder_an()
        ende = self.wache("download-feld")
        try:
            return self.dl_felder()
        finally:
            ende.set()

    def finder_an(self):
        self.finder = None
        if not MAC:
            return
        tool = os.path.join(self.work, "..", "finder")
        r = subprocess.run(["swiftc", os.path.join(os.path.dirname(os.path.abspath(__file__)), "finder.swift"), "-o", tool], capture_output=True, text=True)
        if r.returncode:
            print("finder: swiftc fehlgeschlagen: " + r.stderr[-300:], flush=True)
            return
        self.finder_log = os.path.join(self.out, "finder.txt")
        self.finder = subprocess.Popen([tool, os.path.realpath(self.dl)], stdout=open(self.finder_log, "w"), stderr=subprocess.STDOUT)
        time.sleep(3)

    def dl_finder(self):
        """Der Finder bekommt den Fortschritt weiter gemeldet, das Dock nicht mehr."""
        dock = self.m.run('return Cu.isESModuleLoaded("moz-src:///browser/components/downloads/DownloadsTaskbar.sys.mjs");')
        if not self.finder:
            return not MAC, "Lauscher lief nicht; Dock-Modul geladen: %s" % dock
        self.finder.kill()
        with open(self.finder_log) as f:
            z = f.read().split("\n")
        n = [x for x in z if x.startswith("START")]
        return bool(n) and not dock, "Meldungen an den Finder: %s; Dock-Modul geladen: %s" % (n or z, dock)

    def dl_felder(self):
        """Das Feld geht beim Laden von selbst auf, die Datei wird fertig, das Fenster zeichnet danach weiter."""
        out, gut = [], True
        for n, url in enumerate(("https://www.gutenberg.org/ebooks/11.epub3.images", "https://www.gutenberg.org/cache/epub/11/pg11-h.zip", "https://www.gutenberg.org/ebooks/84.epub3.images")):
            self.front()
            r = self.m.run("""
              const { Downloads } = ChromeUtils.importESModule("resource://gre/modules/Downloads.sys.mjs");
              const w = W(), P = w.DownloadsPanel; P.hidePanel(); await sleep(800);
              const list = await Downloads.getList(Downloads.ALL), alt = new Set(await list.getAll());
              const t = w.gBrowser.addTab(args[0], { triggeringPrincipal: SYS }); w.gBrowser.selectedTab = t;
              let d, offen = false;
              for (let i = 0; i < 240; i++) { await sleep(250); offen ||= !!P.isPanelShowing; d = (await list.getAll()).find(x => !alt.has(x)); if (d && (d.succeeded || d.error) && offen) break; }
              await sleep(3000);
              let max = 0; for (let i = 0; i < 30; i++) { const a = w.performance.now(); await new Promise(x => w.requestAnimationFrame(x)); max = Math.max(max, w.performance.now() - a); }
              const bilder = [...w.document.querySelectorAll("#downloadsListBox .downloadTypeIcon")].map(e => e.getAttribute("src") || "");
              return { fertig: !!d?.succeeded, fehler: d?.error?.message || "", feld: offen, nochOffen: !!P.isPanelShowing, laengstesBild: Math.round(max), symbole: [...new Set(bilder)] };""", url)
            self.pic("download-feld-%d" % (n + 1))
            self.m.run("const w = W(); w.DownloadsPanel.hidePanel(); for (const t of [...w.gBrowser.tabs]) if (/gutenberg/.test(t.linkedBrowser.currentURI.spec) || t.linkedBrowser.currentURI.spec == 'about:blank') w.gBrowser.removeTab(t, { animate: false }); return 1;")
            gut = gut and r["fertig"] and r["feld"] and r["laengstesBild"] < 2000 and bool(r["symbole"]) and not (MAC and any("lunera-file.svg" not in x for x in r["symbole"]))
            out.append(str(r))
        return gut, " | ".join(out)

    def dl_dialog(self):
        r = self.m.run("""
          Services.prefs.setBoolPref("browser.download.always_ask_before_handling_new_types", true);
          const w = W(), t = w.gBrowser.addTab("https://www.gutenberg.org/cache/epub/84/pg84-h.zip", { triggeringPrincipal: SYS }); w.gBrowser.selectedTab = t; let f;
          for (let i = 0; i < 80 && !f; i++) { await sleep(500); f = [...Services.wm.getEnumerator(null)].find(x => x.location.href.endsWith("unknownContentType.xhtml")); }
          Services.prefs.clearUserPref("browser.download.always_ask_before_handling_new_types");
          if (!f) return null;
          await sleep(3000); const e = f.document.getElementById("contentTypeImage"), src = e?.getAttribute("src") || "", breite = e?.naturalWidth ?? -1;
          f.close(); await sleep(800); w.gBrowser.removeTab(t, { animate: false }); return [src, breite];""")
        return bool(r) and (not MAC or "lunera-file.svg" in r[0]) and r[1] != 0, "Dialog: %s" % (r or "ging nicht auf")

    def dl_probe(self):
        """Zuletzt: haelt das Dateisymbol von macOS Lunera auf diesem Rechner an? Nur dann beweist der Durchlauf davor die Behebung."""
        self.m.s.settimeout(60)
        try:
            self.m.run("""const d = W().document, i = d.createElementNS("http://www.w3.org/1999/xhtml", "img"); i.style.cssText = "position:fixed;top:200px;left:600px;width:32px;height:32px;z-index:9999";
              i.src = "moz-icon://probe-" + Date.now() + ".epub?size=32"; d.body.append(i); await sleep(5000); i.remove(); return 1;""")
            return True, "Rechner NICHT betroffen: Systemsymbol kam, der Durchlauf belegt die Behebung nicht"
        except OSError:
            return True, "Rechner betroffen: das Systemsymbol haelt Lunera an, die Pruefungen davor liefen trotzdem durch"

    def pdf(self):
        f = os.path.abspath(os.path.join(self.out, "druck.pdf"))
        self.open(["aurora"])
        n = self.m.run("""
          const PS = Cc["@mozilla.org/gfx/printsettings-service;1"].getService(Ci.nsIPrintSettingsService); const s = PS.createNewPrintSettings();
          s.isInitializedFromPrinter = s.isInitializedFromPrefs = true; s.outputFormat = Ci.nsIPrintSettings.kOutputFormatPDF;
          s.outputDestination = Ci.nsIPrintSettings.kOutputDestinationFile; s.toFileName = args[0]; s.printSilent = true;
          await W().gBrowser.selectedBrowser.browsingContext.print(s);
          for (let i = 0; i < 40; i++) { if ((await IOUtils.exists(args[0])) && (await IOUtils.stat(args[0])).size > 1000) break; await sleep(500); } await sleep(1000);
          return (await IOUtils.stat(args[0])).size;""", f)
        self.tab("file:///" + f.replace("\\", "/").lstrip("/"), 5000)
        p = self.js("return document.querySelectorAll('#viewer .page').length", system=True)
        self.pic("pdf-ansicht")
        self.close()
        return n > 10000 and p > 0, "PDF %d Bytes, Ansicht zeigt %s Seiten" % (n, p)

    def print_dialog(self):
        self.m.run("W().PrintUtils.startPrintWindow(W().gBrowser.selectedBrowser.browsingContext); await sleep(6000); return 1;")
        self.pic("druckansicht")
        r = self.m.run("const b = W().gBrowser.getTabDialogBox(W().gBrowser.selectedBrowser)._tabDialogManager?._dialogs || []; const n = b.length; for (const d of [...b]) d.close(); await sleep(500); return n;")
        return r > 0, "Druckansicht offen: %s" % r

    def tabs(self):
        out = []
        for v in (False, True):
            self.m.run("Services.prefs.setBoolPref('sidebar.verticalTabs', args[0]); await sleep(1500); return 1;", v)
            out.append(self.m.run("const r = W().gBrowser.selectedTab.getBoundingClientRect(); return [W().gBrowser.tabContainer.verticalMode, Math.round(r.top), Math.round(r.left)];"))
            self.pic("tabs-" + ("seitlich" if v else "oben"))
        return out[0][0] is False and out[1][0] is True, "oben %s, seitlich %s" % tuple(out)

    def spaces_check(self):
        self.spaces()
        r = self.m.run("""const w = W(), S = w.gLumenSpaces, o = []; for (const i of [1, 2, 0]) { S.switchTo(w.__demoSpaces[i], { animate: false }); await sleep(600);
          o.push(w.gBrowser.visibleTabs.length + ":" + w.gBrowser.selectedTab.label.slice(0, 18)); } return o;""")
        self.pic("spaces")
        return len(set(r)) == 3, " | ".join(r)

    def colors(self):
        r = self.m.run("""const w = W(), get = () => w.getComputedStyle(w.document.documentElement).getPropertyValue("--lumen-bg").trim(), o = [];
          for (const [scheme, tint] of args[0]) { Services.prefs.setStringPref("lumen.design.scheme", scheme); Services.prefs.setStringPref("lumen.design.tint", tint); await sleep(900); o.push(scheme + "/" + tint + " " + get()); }
          return o;""", [["hell", "sturm"], ["nacht", "sturm"], ["hell", "salbei"], ["nacht", "salbei"]])
        self.pic("farben-dunkel")
        self.m.run("for (const k of ['scheme', 'tint']) Services.prefs.clearUserPref('lumen.design.' + k); await sleep(500); return 1;")
        return len({x.split(" ", 1)[1] for x in r}) >= 2, " | ".join(r)

    def kobalt(self):
        """Werkseinstellung im frischen Profil: Farbton Kobalt mit Sternen, Startseite und Einstellungen hell und dunkel."""
        keys = ["lumen.design.tint", "lumen.design.backdrop"]
        werk = self.m.run("return args[0].map(k => Services.prefs.getStringPref(k, '?') + (Services.prefs.prefHasUserValue(k) ? ' (gesetzt)' : ''));", keys)
        out, gut, gruende = [], werk in (["kobalt", "sterne"], ["kobalt", "kurven"]), []
        try:
            for dunkel, name in ((0, "hell"), (1, "dunkel")):
                self.m.run("Services.prefs.setIntPref('ui.systemUsesDarkTheme', args[0]); await sleep(1200); return 1;", dunkel)
                self.newtab()
                time.sleep(4)
                r = self.m.run("""const w = W(), d = w.gBrowser.selectedBrowser.contentDocument, e = d.documentElement, b = d.querySelector(".backdrop"), c = w.getComputedStyle(w.document.documentElement);
                  const p = v => { const x = w.document.createElementNS("http://www.w3.org/1999/xhtml", "span"); x.style.color = v; w.document.documentElement.append(x); const y = w.getComputedStyle(x).color; x.remove(); return y; };
                  return { sky: e.classList.contains("lunera-sky"), bild: b ? d.defaultView.getComputedStyle(b).backgroundImage.length : 0, bg: p(c.getPropertyValue("--lumen-bg")), text: p(c.getPropertyValue("--lumen-text")), text2: p(c.getPropertyValue("--lumen-text-2")) };""")
                self.pic("kobalt-start-" + name)
                self.close()
                self.tab("chrome://browser/content/lumen/altui/settings.html", 3000)
                self.pic("kobalt-einstellungen-" + name)
                self.close()
                gut = gut and r["sky"] == (werk[1] == "sterne") and r["bild"] > 10
                gruende.append(sum(int(x) for x in re.findall(r"\d+", r["bg"])[:3]))
                out.append("%s: Sterne %s, Bild %s, Grund %s, Schrift %s, zweite %s" % (name, r["sky"], r["bild"], r["bg"], r["text"], r["text2"]))
        finally:
            self.m.run("Services.prefs.setIntPref('ui.systemUsesDarkTheme', args[0]); await sleep(500); return 1;", 1 if self.a.scheme == "dark" else 0)
        gut = gut and gruende[0] > 550 and gruende[1] < 250
        return gut, "Werk %s | %s" % (werk, " | ".join(out))

    def private(self):
        r = self.m.run("""
          const { PlacesUtils } = ChromeUtils.importESModule("resource://gre/modules/PlacesUtils.sys.mjs"); const w0 = W();
          const w = w0.OpenBrowserWindow({ private: true }); await new Promise(r => w.addEventListener("load", r, { once: true })); await sleep(3500);
          const u = "https://en.wikipedia.org/wiki/Privacy"; w.gBrowser.selectedBrowser.loadURI(Services.io.newURI(u), { triggeringPrincipal: SYS }); await sleep(5000);
          return [w.document.documentElement.hasAttribute("privatebrowsingmode"), w.gBrowser.contentTitle || w.gBrowser.selectedTab.label, !!(await PlacesUtils.history.fetch(u))];""")
        self.pic("privates-fenster")
        self.m.run("for (const w of [...Services.wm.getEnumerator('navigator:browser')]) if (w.document.documentElement.hasAttribute('privatebrowsingmode')) w.close(); await sleep(1500); return 1;")
        return r[0] and not r[2], "privat: %s, Seite: %s, im Verlauf: %s" % tuple(r)

    def library(self):
        self.m.run("""const { PlacesUtils: P } = ChromeUtils.importESModule("resource://gre/modules/PlacesUtils.sys.mjs");
          await P.bookmarks.insert({ parentGuid: P.bookmarks.toolbarGuid, url: "https://www.openstreetmap.org/", title: "OpenStreetMap" }); return 1;""")
        out = []
        for v in ("history", "bookmarks", "downloads"):
            self.tab("chrome://browser/content/lumen/altui/library.html#" + v, 3500)
            n = self.m.run("const d = W().gBrowser.contentDocument || W().gBrowser.selectedBrowser.contentDocument; return [d.querySelector('#title').textContent, d.querySelector('#list').children.length];")
            out.append("%s %d" % tuple(n))
            self.pic("bibliothek-" + v)
            self.close()
        return all(not x.endswith(" 0") for x in out), ", ".join(out)

    def settings(self):
        self.tab("chrome://browser/content/lumen/altui/settings.html", 3500)
        names = self.m.run("return [...settingsDoc().querySelectorAll('.set-nav-item')].map(e => e.textContent.trim())")
        self.pic("einstellungen")
        res = self.m.run("""const o = []; for (const e of [...settingsDoc().querySelectorAll(".set-nav-item")]) { e.click(); await sleep(500);
          const m = settingsDoc().querySelector(".settings-page"); o.push(e.textContent.trim() + ":" + (m ? m.textContent.length : 0)); } return o;""")
        upd = self.m.run("""const d = settingsDoc(), w = d.defaultView.wrappedJSObject || d.defaultView; const U = w.__lumenUpdate; if (!U) return "kein Update-Bereich";
          const row = [...d.querySelectorAll(".srow")].find(e => e.querySelector("b")?.textContent == "Updates"); const before = row?.textContent; U.check(); await sleep(6000); return JSON.stringify({ vorher: before, stand: U.state(), nachher: row?.textContent });""")
        self.pic("einstellungen-updates")
        self.close()
        self.update = upd
        return len(names) > 4, "%d Bereiche: %s" % (len(names), ", ".join(names))

    def updates(self):
        c = self.m.run("""const { AppConstants: A } = ChromeUtils.importESModule("resource://gre/modules/AppConstants.sys.mjs"); return { updater: A.MOZ_UPDATER, platform: A.platform, crash: A.MOZ_CRASHREPORTER, tele: A.MOZ_TELEMETRY_REPORTING };""")
        w = self.m.run("""const w = W().openDialog("chrome://browser/content/aboutDialog.xhtml", "", "chrome,resizable=no"); await sleep(3500); W().focus; const t = w.document.documentElement.innerText || w.document.body?.textContent || ""; w.__a = 1;
          return t.replace(/\\s+/g, " ").slice(0, 400);""")
        self.pic("ueber-lunera")
        self.m.run("for (const w of [...Services.wm.getEnumerator(null)]) if (w.location.href.includes('aboutDialog')) w.close(); return 1;")
        return True, "%s; Einstellungen: %s; Ueber-Fenster: %s" % (c, getattr(self, "update", "-"), w)

    def ublock(self):
        probe = """const done = arguments[arguments.length - 1]; (async () => { const o = {};
          for (const u of ["https://cdn.taboola.com/libtrc/unip/1/tfa.js", "https://upload.wikimedia.org/wikipedia/commons/thumb/a/a9/Example.jpg/120px-Example.jpg"])
            o[new URL(u).host] = await new Promise(r => { const i = document.createElement(u.endsWith(".js") ? "script" : "img"); i.onload = () => r("geladen"); i.onerror = () => r("blockiert"); i.src = u; document.head.append(i); setTimeout(() => r("?"), 8000); });
          return o; })().then(done, e => done(String(e)));"""
        flip = """const { AddonManager } = ChromeUtils.importESModule("resource://gre/modules/AddonManager.sys.mjs"); const a = await AddonManager.getAddonByID("uBlock0@raymondhill.net");
          if (!a) throw new Error("uBlock fehlt"); if (args[0]) await a.enable(); else await a.disable(); await sleep(args[0] ? 6000 : 1500); return a.version;"""
        self.m.run("Services.prefs.setStringPref('browser.contentblocking.category', 'custom'); for (const k of ['enabled', 'pbmode.enabled', 'socialtracking.enabled']) Services.prefs.setBoolPref('privacy.trackingprotection.' + k, false); return 1;")
        self.tab("https://example.com/", 1500)
        on = self.js(probe)
        v = self.m.run(flip, False)
        self.close(); self.tab("https://example.com/", 1500)
        off = self.js(probe)
        self.m.run(flip, True)
        self.close()
        return on["cdn.taboola.com"] == "blockiert" and off["cdn.taboola.com"] == "geladen" and on["upload.wikimedia.org"] == "geladen", "uBlock %s an: %s; aus: %s" % (v, on, off)

    def migration(self):
        r = self.m.run("""const { MigrationUtils: M } = ChromeUtils.importESModule("resource:///modules/MigrationUtils.sys.mjs"); const o = [];
          for (const k of M.availableMigratorKeys) { try { const m = await M.getMigrator(k); if (m && await m.isSourceAvailable()) o.push(k); } catch (e) { o.push(k + "!" + e.message.slice(0, 60)); } } return o;""")
        self.m.run("W().openTrustedLinkIn('about:preferences#general', 'tab'); await sleep(500); return 1;")
        return not any("!" in x for x in r), "gefundene Quellen: %s" % (", ".join(r) or "keine auf diesem Rechner")

    def shortcuts(self):
        n = lambda: self.m.run("return W().gBrowser.tabs.length")
        out, bad = [], []

        def t(label, cond):
            (out if cond else bad).append(label)
        a = n(); self.key("t"); t("⌘T", n() == a + 1)
        self.key("w"); t("⌘W", n() == a)
        self.key("t", CMD + ", shift down"); time.sleep(2); t("⇧⌘T", n() == a + 1)
        self.key("l"); t("⌘L", self.m.run("return W().gURLBar.focused || W().document.activeElement?.closest('#urlbar') != null"))
        self.pic("adressleiste"); self.key("53", "", code=True) if False else None
        self.m.run("W().gURLBar.view.close(); W().gBrowser.selectedBrowser.focus(); return 1;")
        self.key("f"); t("⌘F", self.m.run("await sleep(500); return !!W().gFindBar && !W().gFindBar.hidden")); self.m.run("W().gFindBar?.close(); return 1;")
        w = lambda: self.m.run("return [...Services.wm.getEnumerator('navigator:browser')].length")
        self.key("n"); time.sleep(2); t("⌘N", w() == 2); self.key("w", CMD + ", shift down"); time.sleep(1); t("⇧⌘W", w() == 1)
        self.key(","); time.sleep(2); t("⌘,", "settings.html" in self.m.run("return W().gBrowser.currentURI.spec")); self.close()
        self.key("1"); t("⌘1", self.m.run("return W().gBrowser.selectedTab == W().gBrowser.visibleTabs[0]"))
        self.key("f", CMD + ", control down"); time.sleep(4); fs = self.m.run("return W().fullScreen"); self.pic("vollbild"); t("⌃⌘F Vollbild an", fs)
        self.key("f", CMD + ", control down"); time.sleep(4); t("Vollbild aus", not self.m.run("return W().fullScreen"))
        return not bad, "geht: %s; geht nicht: %s" % (" ".join(out), " ".join(bad) or "-")

    def buttons(self):
        w = 'tell application "System Events" to tell window 1 of ' + self.proc_name() + " to "
        self.front()
        self.osa(w + 'perform action "AXPress" of (first button whose subrole is "AXMinimizeButton")'); time.sleep(3)
        mini = self.m.run("return W().windowState == W().STATE_MINIMIZED"); self.m.run("W().restore(); await sleep(2500); return 1;")
        pos = self.osa(w + "get {subrole, position, size} of buttons")
        return mini, "minimieren und zurueck: %s; Knoepfe %s" % (mini, pos)

    def menubar(self):
        self.front()
        out = {}
        p = 'tell application "System Events" to tell ' + self.proc_name() + " to "
        names = [x.strip() for x in self.osa(p + "get name of menu bar items of menu bar 1").split(",")]
        for n in names[1:]:
            out[n] = self.osa(p + 'get name of menu items of menu 1 of menu bar item "%s" of menu bar 1' % n)
        with open(os.path.join(self.out, "menueleiste.txt"), "w", encoding="utf-8") as f:
            f.write("\n".join("%s: %s" % x for x in out.items()))
        self.osa(p + "click menu bar item 3 of menu bar 1"); time.sleep(1.5)
        subprocess.run(["screencapture", "-x", os.path.join(self.out, "menueleiste.png")])
        self.osa('tell application "System Events" to key code 53')
        txt = " ".join(out.values())
        eng = re.findall(r"\b(New Window|Close|Undo|Redo|Settings|Quit|Bookmarks|History|Downloads Folder|Services|Hide|Minimize|About|Preferences|Share)\b[^,]*", txt) if self.a.lang == "de" else []
        fremd = re.findall(r"[^,]*(?:Firefox|Mozilla|Lumen)[^,]*", txt)
        return not eng and not fremd, "%s; englisch: %s; fremde Namen: %s" % (" | ".join(names), eng or "-", fremd or "-")

    def lock_real(self):
        import secrets
        self.pw = "Test-" + secrets.token_urlsafe(18)
        self.tab("chrome://browser/content/lumen/altui/settings.html#konto", 3500)
        r = self.m.run("""const d = settingsDoc(), q = s => [...d.querySelectorAll("button")].find(b => new RegExp(s).test(b.textContent.trim()) && b.getClientRects().length);
          q("^(Neues Konto|Konto erstellen|New account|Create account)")?.click(); await sleep(800);
          const f = [...d.querySelectorAll(".lumen-acc-form")].pop(); const i = [...f.querySelectorAll("input")];
          for (const [k, v] of ["demo-konto", args[0], args[0]].entries()) { i[k].value = v; i[k].dispatchEvent(new d.defaultView.Event("input", { bubbles: true })); }
          i[3].checked = true; q("^(Konto erstellen|Create account)$").click();
          const { LumenAccounts: A } = ChromeUtils.importESModule("chrome://browser/content/LumenAccounts.sys.mjs");
          for (let n = 0; n < 40 && !A.state().signedIn; n++) await sleep(500); await sleep(800);
          return [A.state(), d.querySelector(".lumen-acc-error")?.textContent || ""];""", self.pw)
        self.pic("lock-1-konto")
        self.close()
        if not r[0].get("signedIn"):
            return False, "Konto anlegen: %s" % r[1]
        self.lock_page()
        user, pw2 = "ausweis-2041", secrets.token_urlsafe(12)
        r1 = self.js("""const done = arguments[arguments.length - 1], [host, user, pw] = arguments; (async () => {
          const s = ms => new Promise(r => setTimeout(r, ms)), b = t => [...document.querySelectorAll("button")].find(x => t.test((x.textContent || x.title).trim()) && x.getClientRects().length);
          for (let n = 0; n < 100 && !b(/^(Neu|New)$/); n++) await s(300);
          if (!b(/^(Neu|New)$/)) throw "Knopf Neu fehlt";
          b(/^(Neu|New)$/).click(); await s(900);
          if (!b(/^(Speichern|Save)$/)) throw "Eingabemaske verschwunden";
          const f = b(/^(Speichern|Save)$/).closest("form"), i = [...f.querySelectorAll("input, textarea")];
          const set = (re, v) => { const e = i.find(x => re.test([x.name, x.id, x.placeholder, x.getAttribute("aria-label"), x.closest(".field")?.textContent].join(" "))); e.value = v; e.dispatchEvent(new Event("input", { bubbles: true })); e.dispatchEvent(new Event("change", { bubbles: true })); };
          set(/Name|Titel|Title/, "Stadtbibliothek"); set(/Benutzer|Username/, user); set(/Passwort|Password/, pw); set(/Web|URL|https/, "https://" + host);
          b(/^(Speichern|Save)$/).click(); for (let n = 0; n < 150 && !document.querySelector("[data-item]"); n++) await s(300); await s(2500); return [...document.querySelectorAll("[data-item]")].map(e => e.innerText.replace(/\\s+/g, " ")).join(";");
        })().then(done, e => done("Fehler " + e));""", LOGIN, user, pw2)
        self.pic("lock-2-eintrag")
        disk = self.m.run("""const { LumenAccounts: A } = ChromeUtils.importESModule("chrome://browser/content/LumenAccounts.sys.mjs"); const d = await A.readShared();
          const t = JSON.stringify(d); return [Object.keys(d.localVault.users["demo-konto"].items).length, t.includes(args[0]) || t.includes("Stadtbibliothek") || t.includes(args[1])];""", pw2, self.pw)
        lk = self.js("""const done = arguments[arguments.length - 1], [pw] = arguments; (async () => {
          const s = ms => new Promise(r => setTimeout(r, ms)), o = []; const c = [...document.querySelectorAll("button")].find(x => /^(Sperren|Lock)$/.test(x.title)); c.click(); const t0 = performance.now(); while (document.querySelector("[data-item]") && performance.now() - t0 < 15000) await s(50); const zu = !document.querySelector("[data-item]"), ms = Math.round(performance.now() - t0); await s(1500);
          o.push(zu);
          [...document.querySelectorAll("button")].find(x => /^(Entsperren|Unlock)$/.test(x.textContent.trim()))?.click();
          for (let n = 0; n < 20 && !document.querySelector("input[type=password]"); n++) await s(300);
          for (const p of ["falsch-" + pw, pw]) { const i = document.querySelector("input[type=password]"); i.value = p; i.dispatchEvent(new Event("input", { bubbles: true })); i.form ? i.form.requestSubmit() : [...document.querySelectorAll("button")].find(x => /^(Entsperren|Unlock|Anmelden|Sign in)$/.test(x.textContent.trim())).click(); await s(1500); const ready = () => document.querySelector("[data-item]") || [...document.querySelectorAll("button")].some(x => /^(Entsperren|Unlock|Anmelden|Sign in)$/.test(x.textContent.trim()) && !x.disabled); for (let n = 0; n < 100 && !ready(); n++) await s(300); await s(1500); o.push(!!document.querySelector("[data-item]")); }
          o.push(ms); return o; })().then(done, e => done("Fehler " + e));""", self.pw)
        self.pic("lock-3-entsperrt")
        self.close()
        self.m.run("for (const [k, v] of Object.entries(args[0])) Services.prefs[typeof v == 'number' ? 'setIntPref' : 'setStringPref'](k, v); return 1;", self.site.prefs())
        try:
            self.tab("https://" + LOGIN + "/", 2500)
            try:
                self.front()
                self.fill_login(1.5)
                fill = "ausgefuellt, Vorschlag nach %s s" % self.ausfuellen
            except RuntimeError as e:
                self.pic("lock-4-ausfuellen")
                fill = "%s; Fenster aktiv: %s; Feld: %s; Vault: %s" % (e, *self.js("const u = document.querySelector('lunera-vault-ui, lumen-lock-ui'); return [document.hasFocus(), document.activeElement?.name || document.activeElement?.localName, u ? u.localName + ' (' + (u.openOrClosedShadowRoot?.textContent.slice(-200) || '') + ')' : 'fehlt']", system=True))
        finally:
            self.m.run("for (const k of args[0]) Services.prefs.clearUserPref(k); return 1;", list(self.site.prefs()))
        self.close()
        ok = "Stadtbibliothek" in str(r1) and disk == [1, False] and lk[:3] == [True, False, True] and lk[3] < 5000 and fill.startswith("ausgefuellt")
        return ok, "Eintrag: %s; Datei: %s Eintrag, Klartext darin: %s; gesperrt/falsches/richtiges Passwort, Millisekunden bis gesperrt: %s; Anmeldeseite: %s" % (r1, disk[0], disk[1], lk, fill)

    def vault_cover(self):
        """Vault fuellt nur aus, was der Nutzer wirklich sieht: Die Seite verdeckt die offene Auswahl oder macht sie unsichtbar, dann bleiben die Felder leer.
        Dazu Rahmen: gleiche Herkunft ja, fremde nein. Vorlage: Alltagstest l2.py und m7.py. Klicks sind echte Eingaben ueber den Browser."""
        alle = """const docs = (d, x = 0, y = 0) => [[d, x, y], ...[...d.querySelectorAll("iframe")].flatMap(f => { try { const r = f.getBoundingClientRect(); return f.contentDocument ? docs(f.contentDocument, x + r.x + f.clientLeft, y + r.y + f.clientTop) : []; } catch (e) { return []; } })];"""
        ort = lambda sel: self.js(alle + """for (const [d, x, y] of docs(document)) { const roots = arguments[0] ? [...d.querySelectorAll("lunera-vault-ui")].map(h => h.openOrClosedShadowRoot) : [d];
          for (const root of roots) { const e = root?.querySelector(arguments[0] || "input[name=username]"), r = e?.getBoundingClientRect(); if (r?.width) return [x + r.x + r.width / 2, y + r.y + r.height / 2]; } } return null;""", sel, system=True)
        # Ohne front(): ein Fokuswechsel koennte die offene Auswahl schliessen
        foto = lambda fall, n: self.render("verdeckt-%s-%d" % (fall.replace(" ", "-"), n)) if OHNE else MAC and subprocess.run(["screencapture", "-x", os.path.join(self.out, "verdeckt-%s-%d.png" % (fall.replace(" ", "-"), n))], timeout=20)
        werte = "return [...document.querySelectorAll('input')].map(i => i.value.length)"
        def klick(xy):
            self.m.run("""const w = W(), b = w.gBrowser.selectedBrowser.getBoundingClientRect(), x = b.x + args[0], y = b.y + args[1], o = { button: 0, clickCount: 1 };
              w.synthesizeMouseEvent("mousemove", x, y, { ...o, buttons: 0, clickCount: 0 }, {}); w.synthesizeMouseEvent("mousedown", x, y, { ...o, buttons: 1 }, {}); w.synthesizeMouseEvent("mouseup", x, y, { ...o, buttons: 0 }, {}); await sleep(200); return 1;""", *xy)
        def auswahl():
            for _ in range(40):
                p = ort(".panel .item")
                if p:
                    return p
                time.sleep(.25)
        falle = """const m = arguments[0], f = document.createElement("div"), h = document.querySelector("lunera-vault-ui"); f.id = "falle"; f.textContent = "Klick hier"; if (!h) return "keine Auswahl";
          f.style.cssText = "position:fixed;margin:0;border:0;padding:0;left:0;top:0;width:1200px;height:800px;background:#fff;color:#000;pointer-events:none";
          if (m == "popover") { f.popover = "manual"; document.body.append(f); f.showPopover(); }
          if (m == "schatten") { const e = document.createElement("div"); document.body.append(e); f.popover = "manual"; e.attachShadow({ mode: "closed" }).append(f); f.showPopover(); }
          if (m == "durchsichtig") h.style.setProperty("opacity", "0.01", "important");
          if (m == "klein") h.style.setProperty("zoom", "0.05");
          if (m == "backdrop") { f.popover = "manual"; f.style.cssText = "position:fixed;left:0;top:0;width:1px;height:1px;pointer-events:none"; const s = document.createElement("style"); s.textContent = "#falle::backdrop{background:#fff;pointer-events:none}"; document.body.append(s, f); f.showPopover(); }
          if (m == "wurzel") document.documentElement.style.opacity = "0.01"; return m;"""
        self.m.run("for (const [k, v] of Object.entries(args[0])) Services.prefs[typeof v == 'number' ? 'setIntPref' : 'setStringPref'](k, v); return 1;", self.site.prefs())
        out, gut, mitte, wahl = [], True, None, None
        try:
            for fall in ("frei", "popover", "schatten", "durchsichtig", "klein", "backdrop", "wurzel", "Rahmen gleich", "Rahmen fremd"):
                fremd = fall == "Rahmen fremd"
                self.tab("https://%s/" % ("journal.example.org" if fremd else LOGIN), 2500); self.front()
                if fall.startswith("Rahmen"):
                    self.js("document.body.innerHTML = '<iframe style=\"display:block;border:0;margin:40px;width:640px;height:560px\" src=\"https://%s/\"></iframe>'; return 1;" % LOGIN); time.sleep(3)
                    if fremd and not mitte:
                        raise RuntimeError("Lage im Rahmen unbekannt")
                if not fremd:
                    mitte = ort("")
                klick(mitte)
                p = None if fremd else auswahl()
                if fall == "Rahmen gleich":
                    wahl = p
                time.sleep(2)
                foto(fall, 1)
                if not fremd and not p:
                    out.append("%s: keine Auswahl erschienen" % fall); gut = False; self.close(); continue
                if fall not in ("frei", "Rahmen gleich", "Rahmen fremd"):
                    self.js(falle, fall, system=True); time.sleep(.5); foto(fall + " gesetzt", 1)
                    wirkt = self.js("const c = getComputedStyle(document.querySelector('lunera-vault-ui')); return [c.opacity, c.zoom];", system=True)
                frage = False
                try:
                    klick(p or wahl or mitte); time.sleep(3)
                    foto(fall, 2); self.m.run("return 1;")
                except RuntimeError as e:
                    # Marionette bricht eine offene Rueckfrage beim naechsten Befehl ab
                    if "confirmEx" not in str(e):
                        raise
                    frage = True; time.sleep(1); self.m.cmd("Marionette:SetContext", {"value": "chrome"})
                self.content()
                try:
                    if fall.startswith("Rahmen"):
                        self.m.cmd("WebDriver:SwitchToFrame", {"id": 0})
                    v = val(self.m.cmd("WebDriver:ExecuteScript", {"script": werte, "args": []}))
                    if fall.startswith("Rahmen"):
                        self.m.cmd("WebDriver:SwitchToFrame", {"id": None})
                finally:
                    self.m.cmd("Marionette:SetContext", {"value": "chrome"})
                # Laesst sich die Auswahl gar nicht veraendern, bleibt sie sichtbar und darf ausfuellen
                heil = fall in ("durchsichtig", "klein") and [str(x) for x in wirkt] == ["1", "1"]
                soll = fall in ("frei", "Rahmen gleich") or heil
                richtig = len(v) == 2 and (all(v) if soll else not any(v)); gut = gut and richtig
                out.append("%s: %s%s" % (fall, "ausgefuellt" if v and all(v) else "leer" if not any(v) else v, (", Auswahl blieb sichtbar" if heil else "") + (", Browser fragt nach" if frage else "") + ("" if richtig else " FALSCH"))); print("      ", out[-1], flush=True)
                self.close()
        finally:
            self.m.run("for (const k of args[0]) Services.prefs.clearUserPref(k); return 1;", list(self.site.prefs()))
        return gut, "; ".join(out)

    def no_account(self):
        """Dieselben Schritte wie beim Lock-Test, nur ohne Konto: trennt Erststart und Lunera Lock."""
        for i in range(3):
            self.tab("chrome://browser/content/lumen/altui/settings.html#konto", 3500)
            self.pic("ohne-%d-einstellungen" % i)
            self.close()
            self.lock_page()
            n = self.js("const done = arguments[arguments.length - 1]; setTimeout(() => done(document.querySelectorAll('button').length), 3000);")
            self.pic("ohne-%d-lock" % i)
            self.close()
        return True, "drei Durchgaenge, zuletzt %s Knoepfe" % n

    def share_menu(self):
        """Ablage > Teilen wirklich oeffnen; gemessen wird im Browser, waehrend das Menue offen ist."""
        self.tab("https://example.com/", 1500)
        self.front()
        self.m.run("""const w = W(); w.shareLog = []; const t0 = Date.now();
          w.document.getElementById("menu_FilePopup").addEventListener("popupshown", e => w.shareLog.push([e.target.parentNode.id || e.target.parentNode.className, Date.now() - t0, e.target.querySelectorAll("[data-share-name]").length, [...e.target.querySelectorAll("menuitem")].map(i => i.label || i.getAttribute("label")).slice(0, 12)]));
          w.document.getElementById("menu_FilePopup").addEventListener("popupshowing", e => w.shareLog.push(["showing " + (e.target.parentNode.id || e.target.parentNode.className), Date.now() - t0]));
          return 1;""")
        p = 'tell application "System Events" to tell ' + self.proc_name() + " to "
        t = time.time()
        self.osa(p + "click menu bar item 3 of menu bar 1"); time.sleep(1.5)
        names = self.osa(p + "get name of menu items of menu 1 of menu bar item 3 of menu bar 1")
        name = next(x for x in names.split(", ") if x in ("Teilen", "Share"))
        try:
            self.osa(p + 'click menu item "%s" of menu 1 of menu bar item 3 of menu bar 1' % name, timeout=25)
        except Exception as e:
            print("Klick:", str(e)[:120])
        time.sleep(3)
        subprocess.run(["screencapture", "-x", os.path.join(self.out, "teilen.png")])
        r = subprocess.run(["sample", str(self.proc.pid), "2", "-mayDie"], capture_output=True, text=True, timeout=90).stdout
        open(os.path.join(self.out, "teilen-sample.txt"), "w", encoding="utf-8").write(r)
        for _ in range(3):
            self.osa('tell application "System Events" to key code 53'); time.sleep(.5)
        self.m.s.settimeout(60)
        log = self.m.run("return W().shareLog;")
        return any(len(x) > 2 and x[2] > 1 for x in log), "%d s: %s" % (time.time() - t, log)

    def menu_lang(self):
        """Menueleiste in der Sprache der Oberflaeche: ab Start, nach Wechsel und nach Rueckwechsel; auch ohne Fenster."""
        self.front()
        p = 'tell application "System Events" to tell ' + self.proc_name() + " to "
        def bar():
            return self.osa(p + "get name of menu bar items of menu bar 1").split(", ")[2:]
        inner = """const w = W(), h = Services.appShell.hiddenDOMWindow; const f = x => [...x.document.querySelectorAll("#main-menubar > menu")].map(m => m.label);
          return [f(w), f(h), [...L10nRegistry.getInstance().getSourceNames()], !!w.document.getElementById("menu_FileRestartItem")];"""
        out = {"start": (bar(), self.m.run(inner))}
        file1 = self.osa(p + "get name of menu items of menu 1 of menu bar item 3 of menu bar 1")
        app = self.osa(p + "get name of menu items of menu 1 of menu bar item 2 of menu bar 1")
        subprocess.run(["screencapture", "-x", os.path.join(self.out, "menuesprache.png")])
        self.m.run('Services.prefs.setStringPref("lumen.ui.lang", "fr"); await sleep(3000); return 1;')
        out["fr"] = (bar(), self.m.run(inner)[:2])
        self.m.run('Services.prefs.setStringPref("lumen.ui.lang", args[0]); await sleep(3000); return 1;', self.a.lang)
        out["zurueck"] = (bar(), self.m.run(inner)[:2])
        want = {"de": "Datei", "en": "File"}[self.a.lang]
        ok = out["start"][0][0] == want and out["zurueck"][0][0] == want and out["fr"][0][0] == "Fichier" and not out["start"][1][3]
        return ok, "%s | Datei-Menue: %s | App-Menue: %s" % (out, file1, app)

    def lock_page(self):
        self.m.run("""const w = W(), p = w.WebExtensionPolicy.getByID("lock@lumen.browser"); const t = w.gBrowser.addTab(p.getURL("app/index.html?mode=tab"), { triggeringPrincipal: p.extension.principal });
          w.gBrowser.selectedTab = t; await loaded(t, 4000); return 1;""")

    def restart_same(self):
        import shutil
        keep, keep2 = shutil.rmtree, os.makedirs
        shutil.rmtree, os.makedirs = lambda *a, **k: None, lambda *a, **k: keep2(*a, **{**k, "exist_ok": True})
        try:
            Shooter.start(self)
        finally:
            shutil.rmtree, os.makedirs = keep, keep2

    ACC = 'const { LumenAccounts: A } = ChromeUtils.importESModule("chrome://browser/content/LumenAccounts.sys.mjs");'

    def lock_edit(self):
        """Eintrag aendern und loeschen, danach Rechte pruefen und Schluessel und Klartext in allen Dateien suchen."""
        self.m.run(self.ACC + "A.init(); await A.refresh(); if (A.state().locked) await A.unlock(args[0]); return 1;", self.pw)
        self.lock_page()
        ui = """const done = arguments[arguments.length - 1]; (async () => {
          const s = ms => new Promise(r => setTimeout(r, ms)), b = (t, all) => [...document.querySelectorAll("button")].filter(x => t.test(x.textContent.trim()) && x.getClientRects().length).at(-1);
          const list = () => [...document.querySelectorAll("[data-item]")].map(e => e.innerText.replace(/\\s+/g, " ").trim());
          for (let n = 0; n < 20 && !document.querySelector("[data-item]"); n++) await s(300);
          document.querySelector("[data-item]").click(); await s(900);
          %s
        })().then(done, e => done("Fehler " + e));"""
        ch = self.js(ui % """b(/^(Bearbeiten|Edit)$/).click(); await s(900);
          const f = b(/^(Speichern|Save)$/).closest("form"), e = [...f.querySelectorAll("input")].find(x => x.value === "Stadtbibliothek");
          e.value = "Stadtarchiv"; e.dispatchEvent(new Event("input", { bubbles: true })); b(/^(Speichern|Save)$/).click(); await s(2500); return list();""")
        self.pic("lock-5-geaendert")
        count = self.ACC + 'return Object.keys((await A.readShared()).localVault.users["demo-konto"].items).length;'
        n1 = self.m.run(count)
        key = self.m.run(self.ACC + "return A._session.key;")
        data, prof = os.path.join(self.work, "daten"), os.path.join(self.work, "profil")
        found, modes = [], []
        for root in (data, prof):
            for d, _, files in os.walk(root):
                if root == data and os.path.basename(d) == "Lumen":
                    modes.append("%o" % (os.stat(d).st_mode & 0o777))
                for f in files:
                    q = os.path.join(d, f)
                    try:
                        with open(q, "rb") as h:
                            raw = h.read()
                    except OSError:
                        continue
                    if root == data:
                        modes.append("%s %o" % (f, os.stat(q).st_mode & 0o777))
                    if key.encode() in raw or self.pw.encode() in raw or (root == data and b"Stadt" in raw):
                        found.append(f)
        de = self.js(ui % """b(/^(Löschen|Delete)$/).click(); await s(900); b(/^(Löschen|Delete)$/).click(); await s(2500); return list();""")
        self.pic("lock-6-geloescht")
        n2 = self.m.run(count)
        self.close()
        rights = sys.platform == "win32" or all(m == "700" or m.endswith(" 600") for m in modes)
        # Geloeschtes liegt verschluesselt im Papierkorb, die Liste ist leer
        ok = ch and "Stadtarchiv" in str(ch) and n1 == 1 and de == [] and n2 <= 1 and not found and rights
        return ok, "geaendert: %s (%s Eintrag); geloescht: %s (%s Eintraege); Schluessel, Passwort oder Klartext in Dateien: %s; Rechte: %s" % (ch, n1, de, n2, ", ".join(found) or "nirgends", ", ".join(modes))

    # Wie im Tresor: AES-GCM mit dem Schluessel der Sitzung, "v1." + iv + "." + Daten
    SIEGEL = """W().__siegel = async text => { const w = W(), b = u => { let s = ""; for (let i = 0; i < u.length; i += 32768) s += String.fromCharCode(...u.subarray(i, i + 32768)); return w.btoa(s); };
      const raw = Uint8Array.from(w.atob(A._session.key), c => c.charCodeAt(0)), iv = w.crypto.getRandomValues(new Uint8Array(12)), k = await w.crypto.subtle.importKey("raw", raw, "AES-GCM", false, ["encrypt"]);
      return "v1." + b(iv) + "." + b(new Uint8Array(await w.crypto.subtle.encrypt({ name: "AES-GCM", iv }, k, new TextEncoder().encode(text)))); };
      """

    def lock_crash(self):
        """Browser dreimal mitten im Schreiben hart beenden: Datei lesbar, Tresor geht auf, Speichern klappt wieder."""
        import random
        file = os.path.join(self.work, "daten", "Lumen", "lumen-data.json")
        out = []
        for i in range(3):
            self.m.run(self.ACC + self.SIEGEL + """A.init(); await A.refresh(); if (A.state().locked) await A.unlock(args[0]);
              const d = await W().__siegel("x".repeat(300000));
              W().__schreiben = (async () => { for (let n = 0; ; n++) await A.saveLocalItems([{ id: "last-" + n % 8, data: d }], []); })(); await sleep(1500); return 1;""", self.pw)
            time.sleep(random.random())
            self.proc.kill()
            self.proc.wait(20)
            with open(file, encoding="utf-8") as h:
                n = len(json.load(h)["localVault"]["users"]["demo-konto"]["items"])
            rest = [f for f in os.listdir(os.path.dirname(file)) if f.endswith((".tmp", ".tmp2", ".lock"))]
            self.restart_same()
            t = time.time()
            r = self.m.run(self.ACC + self.SIEGEL + """A.init(); await A.refresh(); await A.unlock(args[0]);
              let fremd = "angenommen"; try { await A.saveLocalItems([{ id: "fremd", data: "v1.AAAA.AAAA" }], []); } catch (e) { fremd = "abgelehnt"; }
              if (fremd != "abgelehnt") throw new Error("Fremder Eintrag angenommen");
              await A.saveLocalItems([{ id: "danach", data: await W().__siegel("danach") }], []);
              return !!(await A.readShared()).localVault.users["demo-konto"].items.danach;""", self.pw)
            after = [f for f in os.listdir(os.path.dirname(file)) if f.endswith((".tmp", ".tmp2", ".lock"))]
            out.append((n, r, len(rest), len(after), round(time.time() - t, 1)))
        return all(n >= 8 and r is True and not c for n, r, _, c, _ in out), "je Absturz (Eintraege lesbar, danach gespeichert, Reste vorher, Reste nachher, Sekunden): %s" % out

    def restart(self):
        """Zweimal beenden und mit demselben Profil starten: ab Werk bleibt der Tresor offen, mit "Beim Schliessen sperren" ist er zu. Lesezeichen und Eintrag bleiben."""
        self.m.run("""const { PlacesUtils: P } = ChromeUtils.importESModule("resource://gre/modules/PlacesUtils.sys.mjs"); await P.bookmarks.insert({ parentGuid: P.bookmarks.toolbarGuid, url: "https://www.wikidata.org/", title: "Neustart" }); return 1;""")
        out = []
        for sperren in (False, True):
            self.m.run(self.ACC + "await A.setLockOptions({ screen: false, close: args[0] }); return 1;", sperren)
            t = time.time()
            try:
                self.m.cmd("Marionette:Quit", {"flags": ["eAttemptQuit"]})
            except Exception:
                pass
            code = self.proc.wait(40)
            dauer = round(time.time() - t, 1)
            self.restart_same()
            r = self.m.run("""const { LumenAccounts: A } = ChromeUtils.importESModule("chrome://browser/content/LumenAccounts.sys.mjs"); const { PlacesUtils: P } = ChromeUtils.importESModule("resource://gre/modules/PlacesUtils.sys.mjs");
              A.init(); await A.refresh(); const a = A.state(); let u = "kein Konto"; if (a.signedIn) { if (a.locked) await A.unlock(args[0]); u = Object.keys((await A.readShared()).localVault.users["demo-konto"].items).length; }
              return [!!(await P.bookmarks.fetch({ url: "https://www.wikidata.org/" })), a.signedIn, a.locked, u];""", getattr(self, "pw", ""))
            out.append((code == 0 and r == [True, True, sperren, 1], "beim Schliessen sperren %s: beendet nach %s s, Code %s, Lesezeichen da %s, Konto da %s, gesperrt %s, Eintraege %s" % (sperren, dauer, code, *r)))
        self.m.run(self.ACC + "await A.setLockOptions({ screen: false, close: false }); return 1;")
        return all(o[0] for o in out), "; ".join(o[1] for o in out)

    def console(self):
        r = self.m.run("""const m = Services.console.getMessageArray().filter(x => x instanceof Ci.nsIScriptError && !(x.flags & 1) && /^(chrome|resource|moz-extension|jar)/.test(x.sourceName || ""));
          const o = {}; for (const x of m) { const k = (x.errorMessage || "").slice(0, 170) + " @ " + (x.sourceName || "").split("/").slice(-1) + ":" + x.lineNumber; o[k] = (o[k] || 0) + 1; } return o;""")
        with open(os.path.join(self.out, "konsole.txt"), "w", encoding="utf-8") as f:
            f.write("\n".join("%d x %s" % (n, k) for k, n in sorted(r.items(), key=lambda x: -x[1])))
        own = [k for k in r if re.search(r"lum|lun", k.split(" @ ")[1], re.I)]
        return not own, "%d verschiedene Fehler, davon in Lunera-Dateien: %s" % (len(r), "; ".join(own[:6]) or "keine")

    def run_all(self):
        for n, f in [("Echte Websites", self.web), ("Video und Ton", self.video), ("Downloads", self.download), ("PDF drucken und ansehen", self.pdf), ("Druckansicht", self.print_dialog),
                     ("Tabs oben und seitlich", self.tabs), ("Spaces", self.spaces_check), ("Farben hell und dunkel", self.colors), ("Privates Fenster", self.private),
                     ("Einstellungen", self.settings), ("Updates", self.updates), ("uBlock", self.ublock), ("Import", self.migration), ("Lunera Lock", self.lock_real), ("Vault verdeckt", self.vault_cover), ("Neustart mit demselben Profil", self.restart)]:
            self.check(n, f)
        if MAC:
            for n, f in [("Tastenkuerzel und Vollbild", self.shortcuts), ("Fensterknoepfe", self.buttons), ("Menueleiste", self.menubar)]:
                self.check(n, f)
        if self.a.only == "Teilen":
            self.check("Teilen", self.share_menu)
        if "Menuesprache" in self.a.only:
            self.check("Menuesprache", self.menu_lang)
        if "Ohne Konto" in self.a.only:
            self.check("Ohne Konto", self.no_account)
        if "Download-Feld" in self.a.only:
            self.check("Download-Feld", self.dl_panel)
            self.check("Download-Finder", self.dl_finder)
            self.check("Download-Dialog", self.dl_dialog)
        if "Kobalt" in self.a.only:
            self.check("Kobalt", self.kobalt)
        self.check("Lock aendern und loeschen", self.lock_edit)
        self.check("Lock Absturz beim Schreiben", self.lock_crash)
        # Zuletzt: auf macos-26-intel antwortet der Symboldienst nicht, die Liste der Downloads haelt dort alles an
        self.check("Fehlerkonsole", self.console)
        self.check("Verlauf, Lesezeichen, Downloads", self.library)
        if "Gegenprobe" in self.a.only:
            self.check("Gegenprobe Dateisymbol", self.dl_probe)
        # Nur dasselbe Fehlerbild wie bei 0.9.4 und 0.9.5 gilt als alt. Rot wird der Teil trotzdem
        alt = {"Tastenkuerzel und Vollbild": r"geht nicht: Vollbild aus$", "Fensterknoepfe": r"AXMinimizeButton.*-1719"}
        schlecht = [(n, bool(n in alt and re.search(alt[n], t))) for n, ok, t in self.rows if not ok]
        print("Punkte: %d, nicht bestanden: neu %s, alt %s" % (len(self.rows), [n for n, x in schlecht if not x] or "keine", [n for n, x in schlecht if x] or "keine"), flush=True)
        with open(os.path.join(self.out, "ergebnis.md"), "w", encoding="utf-8") as f:
            f.write("| Geprueft | Ergebnis | Einzelheiten |\n|---|---|---|\n" + "".join("| %s | %s | %s |\n" % (n, "ok" if ok else "Fehler", t.replace("|", "/")) for n, ok, t in self.rows))


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--bin", required=True)
    p.add_argument("--lang", default="de", choices=["en", "de"])
    p.add_argument("--scheme", default="light", choices=["light", "dark"])
    p.add_argument("--out", required=True)
    p.add_argument("--work", required=True)
    p.add_argument("--only", default="")
    p.add_argument("--video", default="https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4")
    c = Check(p.parse_args())
    try:
        Shooter.start(c)
        c.m.run('Cc["@mozilla.org/security/x509certdb;1"].getService(Ci.nsIX509CertDB).addCertFromBase64(args[0], "C,,"); return 1;', c.site.ca)
        c.run_all()
    finally:
        c.stop()
        c.site.close()
    return 1 if not c.rows or any(not ok for _, ok, _ in c.rows) else 0


if __name__ == "__main__":
    sys.exit(main())
