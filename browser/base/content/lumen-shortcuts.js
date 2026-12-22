/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

const { LumenPages } = ChromeUtils.importESModule(
  "moz-src:///browser/components/urlbar/UrlbarProviderLumenPages.sys.mjs"
);

const TEXT = {
  de: ["Tippe einen Namen in die Adressleiste und drücke Enter.", "Seiten", "Einstellungen", "Befehle"],
  en: ["Type a name in the address bar and press Enter.", "Pages", "Settings", "Commands"],
  nl: ["Typ een naam in de adresbalk en druk op Enter.", "Pagina’s", "Instellingen", "Opdrachten"],
  fr: ["Tapez un nom dans la barre d’adresse et appuyez sur Entrée.", "Pages", "Paramètres", "Commandes"],
  es: ["Escribe un nombre en la barra de direcciones y pulsa Intro.", "Páginas", "Ajustes", "Comandos"],
  ja: ["アドレスバーに名前を入力して Enter キーを押します。", "ページ", "設定", "コマンド"],
  pl: ["Wpisz nazwę w pasku adresu i naciśnij Enter.", "Strony", "Ustawienia", "Polecenia"],
  zh: ["在地址栏中输入名称，然后按回车键。", "页面", "设置", "命令"],
  cs: ["Napište název do adresního řádku a stiskněte Enter.", "Stránky", "Nastavení", "Příkazy"],
};

function render() {
  const lang = LumenPages.lang;
  const [intro, ...titles] = TEXT[lang];
  const title = LumenPages.label(LumenPages.byName("help"));
  document.documentElement.lang = lang;
  document.title = title;
  document.querySelector("h1").textContent = title;
  document.getElementById("intro").textContent = intro;
  const make = (tag, text) => {
    const el = document.createElement(tag);
    el.textContent = text;
    return el;
  };
  document.getElementById("groups").replaceChildren(
    ...["page", "section", "command"].flatMap((group, i) => [
      make("h2", titles[i]),
      ...LumenPages.pages()
        .filter(page => page.group == group && page.name != "help")
        .map(page => {
          const row = make("button", "");
          row.type = "button";
          row.append(make("b", "@" + page.name), make("span", LumenPages.label(page)));
          row.addEventListener("click", () =>
            LumenPages.open(window.browsingContext.topChromeWindow, page)
          );
          return row;
        }),
    ])
  );
}

render();
Services.prefs.addObserver("lumen.ui.lang", render);
window.addEventListener("unload", () =>
  Services.prefs.removeObserver("lumen.ui.lang", render)
);
