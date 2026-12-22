#!/usr/bin/env python3
"""einfuehrung.py --bin <programm> --lang <sprache> --scheme light|dark --out <ordner> --work <ordner> [--texte]
Jeder Schritt der Einfuehrung als Bild, dazu alle Texte aus Einfuehrung, Import und Einstellungen in einstellungen-<sprache>.json"""
import argparse, json, os, sys, time
from screenshots import Shooter

p = argparse.ArgumentParser()
for x in ("bin", "lang", "scheme", "out", "work"):
    p.add_argument("--" + x, required=True)
p.add_argument("--texte", action="store_true")
a = p.parse_args()
s = Shooter(a)
suf = "%s-%s" % ({"light": "hell", "dark": "dunkel"}[a.scheme], a.lang)
DOC = "const d = settingsDoc(); const win = d.defaultView;"
SICHTBAR = r"""
const texte = root => { const o = []; const t = d.createTreeWalker(root, 4); while (t.nextNode()) { const v = t.currentNode.data.trim(); const e = t.currentNode.parentElement;
  if (v && e.checkVisibility()) o.push(v); } return o; };
const breit = root => [...root.querySelectorAll("*")].filter(e => e.checkVisibility() && !e.closest("svg") && (e.scrollWidth > e.clientWidth + 1) && e.clientWidth > 0 && win.getComputedStyle(e).overflowX != "visible").map(e => (e.className || e.tagName) + ": " + e.textContent.slice(0, 50));
"""
try:
    s.start()
    s.m.cmd("WebDriver:SetWindowRect", {"x": 60, "y": 40, "width": 1280, "height": 820})
    s.m.run("""const w = W(); w.gBrowser.selectedTab = w.gBrowser.addTrustedTab("chrome://browser/content/lumen/altui/settings.html#welcome");
      for (let i = 0; i < 80; i++) { await sleep(150); if (settingsDoc()?.querySelector(".panel.welcome .wl-view")) break; } await sleep(900); return 1;""")
    n = s.m.run(DOC + "return d.querySelectorAll('.wl-dots span').length;")
    out = {"schritte": []}
    for i in range(n):
        out["schritte"].append(s.m.run(DOC + SICHTBAR + "const v = d.querySelector('.wl-view:not(.out)'); const p = d.querySelector('.panel.welcome'); return { texte: texte(p), zuBreit: breit(p), hoch: v.scrollHeight > v.clientHeight + 1, schrift: win.getComputedStyle(v).fontFamily };"))
        if not a.texte:
            s.shot("einfuehrung-%d-%s" % (i + 1, suf))
        if i == 4:
            q = s.m.run(DOC + SICHTBAR + "d.querySelector('.wl-actions .wl-action').click(); for (let i = 0; i < 60 && d.querySelector('.wl-picker').hidden; i++) await sleep(200); await sleep(300); return texte(d.querySelector('.panel.welcome'));")
            out["import"] = q
            if not a.texte:
                s.shot("einfuehrung-5-import-" + suf)
        if i < n - 1:
            s.m.run(DOC + "d.querySelector('.wl-foot .btn-primary').click(); await sleep(700); return 1;")
    s.m.run(DOC + "d.querySelector('.wl-foot .btn-primary').click(); await sleep(1500); return 1;")
    s.m.run(DOC + "for (let i = 0; i < 40 && !d.querySelector('.set-sec'); i++) await sleep(200); const k = d.querySelector('[aria-controls=hk-list]'); if (k && d.getElementById('hk-list').hidden) k.click(); await sleep(300); return 1;")
    out["einstellungen"] = s.m.run(DOC + SICHTBAR + "for (let i = 0; i < 40 && !d.querySelector('.set-sec'); i++) await sleep(200); await sleep(800); return texte(d.querySelector('.set-page'));")
    out["tasten"] = s.m.run(DOC + "return [...d.querySelectorAll('.hk-row')].map(r => [r.querySelector('.hk-name').textContent, ...[...r.querySelectorAll('kbd')].map(k => k.textContent)]);")
    if not a.texte:
        for k, sec in (("tasten", ".hk-box"), ("ende", ".def-ctl")):
            s.m.run(DOC + "d.querySelector('%s').scrollIntoView({ block: 'start', behavior: 'instant' }); await sleep(600); return 1;" % sec)
            s.shot("einstellungen-%s-%s" % (k, suf))
    json.dump(out, open(os.path.join(s.out, "einstellungen-%s.json" % a.lang), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
finally:
    s.stop()
