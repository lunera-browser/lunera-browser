"""Demo-Seiten fuer die Pruefung im Simulator."""
import http.server, os, ssl, struct, subprocess, sys, tempfile, threading, time, zlib

def png(n=96, bg=(47, 89, 128)):
    raw = b"".join(b"\0" + bytes(v for x in range(n) for v in ((249, 250, 251) if 30 < x < 66 and 30 < y < 66 else bg)) for y in range(n))
    c = lambda t, d: struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d))
    return b"\x89PNG\r\n\x1a\n" + c(b"IHDR", struct.pack(">IIBBBBB", n, n, 8, 2, 0, 0, 0)) + c(b"IDAT", zlib.compress(raw)) + c(b"IEND", b"")

ICON = png()
STYLE = """<meta name=viewport content="width=device-width"><meta name=color-scheme content="light dark"><link rel="apple-touch-icon" href="/icon.png">
<style>body{font:17px/1.55 -apple-system;margin:24px 20px;max-width:640px}h1{font-size:28px;line-height:1.2}a,button{display:block;margin:14px 0;font:inherit}</style>"""
LONG = "Donaudampfschifffahrtsgesellschaftskapitänsmütze und andere sehr lange Wörter: " + "Wie zusammengesetzte Hauptwörter entstehen, " * 3
CHAT = """<style>html,body{background:#fff;margin:0;padding:0;max-width:none;height:100%;overflow:hidden}
main{display:none;flex-direction:column;height:HOCH;background:#111;color:#eee}main.da{display:flex}main.hell{background:#f2dfb8;color:#111}
section{flex:1;overflow:auto;padding:0 20px}footer{padding:0 20px 12px}</style>
<main><section><h1>Chatprobe</h1><p>Der Inhalt scrollt nur innen.</p><div style='height:1500px'></div><p>Letzte Nachricht</p></section><footer>Fuss des Chats</footer></main>
<script>const m=document.querySelector('main');setTimeout(()=>{m.className='da';let n=0;setInterval(()=>{n++;m.className=n%2?'da hell':'da';history.pushState(0,'','?n='+n)},2000)},6000)</script>"""
INPUT = """<style>html,body{background:#fff;margin:0;padding:0;max-width:none}
main{height:100dvh;overflow:hidden;background:#111;color:#eee;position:relative}main.hell{background:#f2dfb8;color:#111}
section{height:100%;overflow:auto;padding:0 20px;box-sizing:border-box}form{position:fixed;left:20px;right:20px;bottom:12px}
input{width:100%;box-sizing:border-box;font:inherit;padding:12px;border:0;border-radius:12px;background:#333;color:#fff}
i{position:absolute;top:0;left:0;width:1px;height:calc(100vh + 60px)}</style>
<main><section><h1>Eingabeprobe</h1><button onclick="document.querySelector('main').classList.toggle('hell')">Farbe wechseln</button><p id=t>Noch nichts</p><div style='height:1500px'></div></section>
<form onsubmit="document.activeElement.blur();return false"><input placeholder="Antworten" aria-label="Antworten" oninput="document.getElementById('t').textContent='Text '+this.value"></form></main><i></i>"""
# Dieselbe Seite bis zum Bildschirmrand, unten ein roter Streifen. Einmal mit Abstand fuer die sichere Zone, einmal ohne.
COVER = INPUT.replace("<i></i>", "<u></u><script>setInterval(()=>{document.getElementById('z').textContent='Zone '+Math.round(document.querySelector('u').getBoundingClientRect().height)},300)</script>") \
    .replace("<p id=t>", "<p id=z>Zone</p><p id=t>").replace("<style>", "<meta name=viewport content='width=device-width,viewport-fit=cover'><style>main::after{content:'';position:fixed;left:0;right:0;bottom:0;height:24px;background:#e61a1a}u{position:absolute;top:0;width:1px;height:env(safe-area-inset-bottom)}")
# Chat wie duck.ai: Das Feld mit Knoepfen darunter setzt sich selbst direkt ueber die Tastatur.
BOX = """<meta name=viewport content='width=device-width,viewport-fit=cover'><style>html,body{background:#111;color:#eee;margin:0;padding:0;max-width:none;height:100%;overflow:hidden}
main{padding:0 20px}form{position:fixed;left:12px;right:12px;bottom:0;margin-bottom:calc(12px + env(safe-area-inset-bottom));background:#333;border-radius:24px;padding:16px}form.auf{margin-bottom:12px}
textarea{display:block;width:100%;box-sizing:border-box;height:52px;font:inherit;background:none;color:#fff;border:0;outline:0;resize:none}form button{margin:8px 0 0;height:40px}</style>
<main><h1>Chatfeld</h1><p id=t>Noch nichts</p></main><form onsubmit="return false"><textarea aria-label="Nachricht" oninput="document.getElementById('t').textContent='Text '+this.value"></textarea><button type=button onclick="document.getElementById('t').textContent='Gesendet'">Senden</button></form>
<script>const v=visualViewport,f=document.querySelector('form'),go=()=>{const k=innerHeight-v.height-v.offsetTop,a=v.height<innerHeight-100;f.className=a?'auf':'';f.style.bottom=(a?k:0)+'px'};v.onresize=v.onscroll=go;go()</script>"""
FOOT = """<style>html,body{background:#111;color:#eee;margin:0;padding:0;max-width:none}
div{height:calc(100dvh - 60px);overflow:hidden}p{margin:0;padding:0 20px;height:40px;line-height:40px}main{padding-bottom:80px}
footer{position:fixed;left:0;right:0;bottom:0;height:60px;background:#444}footer button{margin:0;height:60px;width:100%}</style>
<main><div><p>Fussprobe</p></div><p>Letzte Zeile</p></main><footer><button>Feste Leiste</button></footer>"""
# Lange Seite mit eigener sicherer Zone und fester Leiste. Am Ende darf die Leiste sich nicht abheben.
COVER_LONG = """<meta name=viewport content='width=device-width,viewport-fit=cover'><style>html,body{background:#111;color:#eee;margin:0;padding:0;max-width:none}
p{margin:0;padding:0 20px;height:40px;line-height:40px}main{padding-bottom:calc(60px + env(safe-area-inset-bottom))}u{position:absolute;top:0;width:1px;height:env(safe-area-inset-bottom)}
footer{position:fixed;left:0;right:0;bottom:0;padding-bottom:env(safe-area-inset-bottom);background:#444}footer button{margin:0;height:60px;width:100%}</style>
<main><p>Langprobe</p><div style='height:1400px'></div><p>Letzte Zeile</p></main><u></u><footer><button id=z>Zone</button></footer>
<script>setInterval(()=>{document.getElementById('z').textContent='Zone '+Math.round(document.querySelector('u').getBoundingClientRect().height)},300)</script>"""
# Zwei Seiten derselben Website mit eigener sicherer Zone und einer Abdunklung. tief ist der kleinste Wert, seit die Zone da ist.
STAY = """<meta name=viewport content='width=device-width,viewport-fit=cover'><style>html,body{background:#111;color:#eee;margin:0;padding:0;max-width:none}
main{padding:20px}u{position:absolute;top:0;width:1px;height:env(safe-area-inset-bottom)}a,button{display:block;margin:20px 0;color:#eee;background:#333;font:inherit;padding:12px;border:0}
#d{display:none;position:fixed;inset:0;background:#000a;cursor:pointer}#d.an{display:block}</style>
<main><h1>NAME</h1><p id=z>Zone 0 tief 0</p><a href="ZIEL">Andere Seite</a><button onclick="d.className='an';setTimeout(()=>d.className='',2500)">Abdunkeln</button><p id=s>offen 0</p></main><u></u><div id=d></div>
<script>const d=document.getElementById('d');let low=0,n=0;setInterval(()=>{const h=Math.round(document.querySelector('u').getBoundingClientRect().height);if(h>50&&!low)low=h;if(low)low=Math.min(low,h);
const z=document.getElementById('z'),s='Zone '+h+' tief '+low;if(z.textContent!==s)z.textContent=s},50);
new MutationObserver(()=>{if(!d.className)document.getElementById('s').textContent='offen '+(++n)}).observe(d,{attributes:true,attributeFilter:['class']})</script>"""
BARE = COVER.replace("#e61a1a", "transparent")
PAGES = {
    "/artikel": ("Polarlicht über Tromsø", """<h1>Polarlicht über Tromsø</h1><p>Polarlichter entstehen, wenn geladene Teilchen des Sonnenwinds auf die obere Atmosphäre treffen. In Nordnorwegen sind sie von September bis März zu sehen.</p>
<p>Am häufigsten ist grünes Licht. Es stammt von Sauerstoff in rund hundert Kilometern Höhe.</p>
<a href="/zweite">Zweite Seite</a><a href="/lang" target="_blank">Neues Fenster</a>
<button onclick="document.getElementById('a').textContent=confirm('Wirklich senden?')?'Antwort ja':'Antwort nein'">Nachfrage</button><p id=a></p><a href="/datei">Datei laden</a>"""),
    "/lesen": ("Lesen", "<a href='/zweite' target='_blank' style='position:fixed;left:20px;top:30%;padding:12px;background:#fff'>Neuer Tab</a>" + "".join(f"<p>Zeile {i}</p>" for i in range(1, 80))),
    "/zweite": ("Zweite Seite", "<h1>Seite zwei</h1><p>Ein kurzer Text.</p>"),
    "/lang": (LONG, "<h1>Langer Titel</h1><p>Diese Seite hat einen sehr langen Titel.</p>"),
    "/schwarz": ("Schwarz", "<style>html{background:#000;color:#fff}</style><h1>Schwarz</h1><p>Dunkler Grund</p><div style='height:1500px'></div><p>Letzte Zeile</p>"),
    "/weiss": ("Weiß", "<style>html{background:#fff;color:#000}</style><h1>Hell</h1><p>Heller Grund</p>"),
    "/voll": ("Voll", "<style>html{background:#fff}body{margin:0}main{position:absolute;inset:0;background:#0f0f0f;color:#fff}</style><main>Dunkle Fläche</main>"),
    # Wie viele Chat-Seiten: so hoch wie der freie Platz, innen scrollend. Der Grund ist weiss, der Behaelter wird erst nach 6 Sekunden dunkel.
    # Danach wechselt die Farbe alle 2 Sekunden, die Adresse aendert sich ohne neues Laden.
    "/chat": ("Chat", CHAT.replace("HOCH", "100dvh")),
    "/chat-vh": ("Chat", CHAT.replace("HOCH", "100vh")),
    # Eingabefeld fest am unteren Rand. Das Dokument ist 60 Punkte hoeher als sein Inhalt und weiss, der Inhalt dunkel.
    "/eingabe": ("Eingabe", INPUT),
    "/chatfeld": ("Chatfeld", BOX),
    # Feste Leiste ueber dem Ende einer Seite, die nur wenig hoeher ist als der freie Platz. Die letzte Zeile muss sich darueber schieben lassen.
    "/fuss": ("Fuss", FOOT),
    "/cover": ("Cover", COVER.replace("bottom:12px", "bottom:calc(12px + env(safe-area-inset-bottom))")),
    "/cover-ohne": ("Cover ohne Abstand", BARE),
    "/cover-fokus": ("Cover mit Fokus", BARE + "<script>document.querySelector('input').focus()</script>"),
    "/cover-absolut": ("Cover mit Ueberstand", BARE.replace("form{position:fixed", "form{position:absolute") + "<b style='position:absolute;top:0;width:1px;height:calc(100dvh + 60px)'></b>"),
    "/cover-lang": ("Cover lang", COVER_LONG),
    "/cover-eins": ("Cover eins", STAY.replace("NAME", "Erste Seite").replace("ZIEL", "/cover-zwei")),
    "/cover-zwei": ("Cover zwei", STAY.replace("NAME", "Zweite Seite").replace("ZIEL", "/cover-eins")),
    "/bunt": ("Bunt", "<style>body{margin:0;max-width:none}div{height:60px}</style>" + "".join(f"<div style='background:hsl({i*37%360} 80% 50%)'>Streifen {i}</div>" for i in range(30)) + "<button style='position:fixed;left:20px;bottom:0;margin:0;font-size:20px' onclick=\"this.textContent='Fuss getroffen'\">Fuss der Seite</button>"),
    "/fenster": ("Fenster", """<h1>Fensterprobe</h1><button onclick="const w=window.open('http://127.0.0.1:8080/zweite');setTimeout(()=>{w.location='about:blank';setTimeout(()=>w.document.write('<h1>Selbst gefuellt</h1>'),800)},2500)">Fenster oeffnen</button>"""),
    # Adressanzeige beim Laden.
    "/aufrufe": ("Aufrufe", """<h1>Adressprobe</h1><button onclick="const w=window.open('http://127.0.0.1:8080/langsam');setTimeout(()=>{try{(w.document.body||w.document.documentElement).innerHTML='<h1>Inhalt eins</h1>';document.title='Gefuellt eins'}catch(e){document.title=e.name}},1500)">Fenster eins</button>
<button onclick="const w=window.open('http://127.0.0.1:8080/langsam');setTimeout(()=>{try{w.document.write('<h1>Inhalt zwei</h1>');w.document.close();document.title='Gefuellt zwei'}catch(e){document.title=e.name}},1500)">Fenster zwei</button>
<button onclick="const w=window.open('');w.document.write('<h1>Inhalt vier</h1>');w.document.close()">Druckfenster</button>
<button onclick="location='http://127.0.0.1:8080/langsam';setTimeout(()=>document.querySelector('h1').textContent='Inhalt drei',1500)">Weiter</button>
<button onclick="location='http://127.0.0.1:8079/';setTimeout(()=>prompt('Name?'),2500)">Dialog</button>"""),
    "/nebenan": ("Nebenan", """<h1>Ursprungsseite</h1><a href="http://127.0.0.1:8080/werbung" target="_blank">Anderer Name</a><button onclick="n()">Nachladen</button><p id=n>Nachtrag wartet</p>
<script>function n(){const s=document.createElement('script'),e=document.getElementById('n');s.onload=()=>e.textContent='Nachtrag geladen';s.onerror=()=>e.textContent='Nachtrag blockiert';s.src='https://securepubads.g.doubleclick.net/tag/js/gpt.js?'+Date.now();document.body.append(s)}</script>"""),
    "/ohne": ("", "<p>Seite ohne Titel</p>"),
    "/werbung": ("Werbetest", """<h1>Werbetest</h1><p id=w>Werbung wartet</p><p id=t>Tracker wartet</p><p id=e>Eigenes wartet</p><ins class="adsbygoogle" style="display:block">Anzeigenplatz</ins>
<script>function l(u,i,n){const s=document.createElement('script');s.onload=()=>document.getElementById(i).textContent=n+' geladen';s.onerror=()=>document.getElementById(i).textContent=n+' blockiert';s.src=u;document.body.append(s)}
l('https://securepubads.g.doubleclick.net/tag/js/gpt.js','w','Werbung');l('https://www.google-analytics.com/analytics.js','t','Tracker');l('/eigen.js','e','Eigenes')</script>"""),
}

class H(http.server.BaseHTTPRequestHandler):
    def send(self, body, kind, extra=(), code=200):
        self.send_response(code)
        for k, v in (("Content-Type", kind), ("Content-Length", str(len(body))), ("Cache-Control", "no-store"), *extra): self.send_header(k, v)
        self.end_headers(); self.wfile.write(body)
    def do_GET(self):
        p = self.path.split("?")[0]
        if p == "/icon.png": return self.send(ICON, "image/png")
        if p == "/eigen.js": return self.send(b"1", "text/javascript")
        if p == "/datei": return self.send(b"Demo", "text/plain", [("Content-Disposition", 'attachment; filename="Reiseplan.txt"')])
        if p == "/anmeldung":
            if self.headers.get("Authorization") == "Basic ZGVtbzpkZW1v": return self.send("<!doctype html><meta charset=utf-8><title>Router</title><p>Angemeldet am Router</p>".encode(), "text/html; charset=utf-8")
            return self.send(b"Anmeldung noetig", "text/plain", [("WWW-Authenticate", 'Basic realm="Router"')], 401)
        if p == "/langsam":
            time.sleep(90)
            return self.send("<!doctype html><meta charset=utf-8><title>Langsam</title><p>Endlich da</p>".encode(), "text/html; charset=utf-8")
        if p not in PAGES: return self.send(b"404", "text/plain", code=404)
        t, b = PAGES[p]
        self.send(f"<!doctype html><html lang=de><meta charset=utf-8><title>{t}</title>{STYLE}{b}".encode(), "text/html; charset=utf-8")

def secure():
    # Selbst erstelltes Zertifikat wie bei einem Router zu Hause, nur fuer diesen Lauf.
    d = tempfile.mkdtemp(); k, c = os.path.join(d, "k.pem"), os.path.join(d, "c.pem")
    subprocess.run(["openssl", "req", "-x509", "-newkey", "rsa:2048", "-nodes", "-days", "2", "-subj", "/CN=localhost", "-keyout", k, "-out", c], check=True, capture_output=True)
    x = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER); x.load_cert_chain(c, k)
    s = http.server.ThreadingHTTPServer(("127.0.0.1", 8443), H); s.socket = x.wrap_socket(s.socket, server_side=True)
    threading.Thread(target=s.serve_forever, daemon=True).start()

try: secure()
except Exception as e: print("Kein HTTPS:", e, flush=True)
http.server.ThreadingHTTPServer(("127.0.0.1", int(sys.argv[1]) if len(sys.argv) > 1 else 8080), H).serve_forever()
