#!/usr/bin/env python3
"""seitenprobe.py <ordner>: laedt die Seiten der Szenenliste mit dem Firefox des Linux-Rechners, 1172x800 wie die Flaeche neben der Seitenleiste, hell und dunkel. Klickt nur "Reject all" bei Google. Schreibt Bilder und seiten.json"""
import json, os, sys, time
from concurrent.futures import ThreadPoolExecutor
from selenium import webdriver
from selenium.webdriver.firefox.options import Options
SEITEN = {
    "maps": "https://www.google.com/maps/@45.9936,9.2572,12.5z?hl=en", "maps-bellagio": "https://www.google.com/maps/place/Bellagio,+Province+of+Como,+Italy/@45.9870,9.2500,13z?hl=en",
    "booking": "https://www.booking.com/region/it/lake-como.html", "lonely-italy": "https://www.lonelyplanet.com/destinations/italy", "seat61": "https://www.seat61.com/",
    "yosemite": "https://www.nps.gov/yose/index.htm", "alltrails": "https://www.alltrails.com/parks/us/california/yosemite-national-park", "natgeo": "https://www.nationalgeographic.com/", "youtube": "https://www.youtube.com/",
    "github": "https://github.com/python/cpython", "mdn": "https://developer.mozilla.org/en-US/", "figma": "https://www.figma.com/", "airbnb": "https://www.airbnb.com/", "airbnb-como": "https://www.airbnb.com/lake-como-italy/stays",
    "ikea": "https://www.ikea.com/us/en/", "goodreads": "https://www.goodreads.com/", "etsy": "https://www.etsy.com/", "reddit": "https://www.reddit.com/", "bbcweather": "https://www.bbc.com/weather", "nasa": "https://www.nasa.gov/",
    "lego": "https://www.lego.com/en-us", "yellowstone": "https://www.nps.gov/yell/index.htm", "lonely-kyoto": "https://www.lonelyplanet.com/destinations/japan/kansai/kyoto", "bandcamp": "https://bandcamp.com/", "smithsonian": "https://www.smithsonianmag.com/", "khan": "https://www.khanacademy.org/",
}
LOOK = """
const hit = n => { for (; n && n.nodeType == 1; n = n.parentElement) { const c = getComputedStyle(n), r = n.getBoundingClientRect(); if ((c.position == "fixed" || n.localName == "dialog") && r.height > innerHeight * .12 && r.top > 60) return (n.innerText || n.localName).trim().slice(0, 140) || n.localName; } return null; };
const v = [...document.images].filter(i => { const r = i.getBoundingClientRect(); return r.width > 40 && r.height > 40 && r.bottom > 0 && r.top < innerHeight; }), t = document.body ? document.body.innerText : "";
return { titel: document.title.slice(0, 100), adresse: location.href.slice(0, 160), darueber: [...new Set([.12, .5, .88].flatMap(x => [.35, .6, .8, .95].map(y => document.elementsFromPoint(innerWidth * x, innerHeight * y).map(hit).find(Boolean))).filter(Boolean))],
  sperre: /captcha|verify you are human|access denied|unusual traffic|just a moment|robot/i.test(document.title + t.slice(0, 1500)), bilder: v.filter(i => i.complete && i.naturalWidth).length + "/" + v.length, zeichen: t.length };"""
ziel = sys.argv[1]
os.makedirs(ziel, exist_ok=True)

def lauf(teil):
    schema, keys = teil
    o = Options(); o.add_argument("-headless"); o.page_load_strategy = "eager"
    for k, v in {"layout.css.prefers-color-scheme.content-override": 0 if schema == "dunkel" else 1, "intl.accept_languages": "en-US, en", "media.autoplay.default": 5}.items():
        o.set_preference(k, v)
    d = webdriver.Firefox(options=o); d.set_page_load_timeout(40); d.set_window_size(1172, 885); out = {}
    for k in keys:
        try:
            try:
                d.get(SEITEN[k])
            except Exception as e:
                print("   ", k, "Laden:", str(e)[:80], flush=True)
            time.sleep(4)
            if "consent.google" in d.current_url:
                b = [x for x in d.find_elements("css selector", "button") if (x.text or "").strip().lower() == "reject all"]
                out[k + "-einwilligung"] = "abgelehnt" if b else "ohne Knopf"
                if b:
                    b[0].click()
            time.sleep(9)
            out[k] = d.execute_script(LOOK)
            d.save_screenshot(os.path.join(ziel, "%s-%s.png" % (k, schema)))
        except Exception as e:
            out[k] = {"fehler": str(e)[:200]}
        print(schema, k, json.dumps(out[k], ensure_ascii=False), flush=True)
    d.quit()
    return schema, out

alle = list(SEITEN)
teile = [(s, alle[i::3]) for s in ("hell", "dunkel") for i in range(3)]
ges = {"hell": {}, "dunkel": {}}
with ThreadPoolExecutor(3) as p:
    for s, o in p.map(lauf, teile):
        ges[s].update(o)
json.dump(ges, open(os.path.join(ziel, "seiten.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
