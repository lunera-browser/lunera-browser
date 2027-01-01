/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

"use strict";

// Titel, Text, Zurueck, Trotzdem oeffnen
const TEXTS = {
  de: ["Gefährliche Seite", "{host} ist als Betrugs- oder Schadseite gemeldet. Dort könnten Passwörter oder Geld gestohlen werden. Lunera hat die Seite nicht geöffnet.", "Zurück", "Trotzdem öffnen"],
  en: ["Dangerous page", "{host} has been reported as a scam or malware site. Passwords or money could be stolen there. Lunera did not open the page.", "Back", "Open anyway"],
  nl: ["Gevaarlijke pagina", "{host} is gemeld als oplichtings- of malwaresite. Daar kunnen wachtwoorden of geld worden gestolen. Lunera heeft de pagina niet geopend.", "Terug", "Toch openen"],
  fr: ["Page dangereuse", "{host} a été signalé comme site frauduleux ou malveillant. Des mots de passe ou de l’argent pourraient y être volés. Lunera n’a pas ouvert la page.", "Retour", "Ouvrir quand même"],
  es: ["Página peligrosa", "{host} está denunciado como sitio fraudulento o malicioso. Allí podrían robarte contraseñas o dinero. Lunera no ha abierto la página.", "Atrás", "Abrir de todos modos"],
  ja: ["危険なページ", "{host} は詐欺サイトまたは有害サイトとして報告されています。パスワードやお金を盗まれるおそれがあるため、Lunera はこのページを開きませんでした。", "戻る", "それでも開く"],
  pl: ["Niebezpieczna strona", "Witryna {host} została zgłoszona jako oszukańcza lub szkodliwa. Można tam stracić hasła lub pieniądze. Lunera nie otworzyła strony.", "Wstecz", "Otwórz mimo to"],
  zh: ["危险页面", "{host} 已被举报为诈骗或恶意网站。你的密码或钱财可能会在那里被盗。Lunera 没有打开此页面。", "返回", "仍要打开"],
  cs: ["Nebezpečná stránka", "Web {host} je nahlášen jako podvodný nebo škodlivý. Mohl by tam někdo ukrást hesla nebo peníze. Lunera stránku neotevřela.", "Zpět", "Přesto otevřít"],
};

window.addEventListener("DOMContentLoaded", () => {
  const { lang } = ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs").LuneraStrings;
  const [title, text, back, openLabel] = TEXTS[lang] || TEXTS.en;
  document.documentElement.lang = lang;
  document.title = title;
  document.querySelector("h1").textContent = title;
  document.getElementById("back").textContent = back;
  document.getElementById("open").textContent = openLabel;
  const target = new URLSearchParams(location.search).get("u") || "";
  let url = null;
  try {
    url = new URL(target);
  } catch (e) {}
  const ok = url && (url.protocol == "https:" || url.protocol == "http:");
  const name = document.createElement("strong");
  name.textContent = ok ? url.hostname : "?";
  const [before, after] = text.split("{host}");
  document.getElementById("text").append(before, name, after);
  document.getElementById("back").addEventListener("click", () => {
    if (history.length > 1) {
      history.back();
    } else {
      location.replace(window.browsingContext.topChromeWindow.BROWSER_NEW_TAB_URL);
    }
  });
  const open = document.getElementById("open");
  open.hidden = !ok;
  open.addEventListener("click", () => {
    const { LumenFilters } = ChromeUtils.importESModule(
      "chrome://browser/content/LumenFilters.sys.mjs"
    );
    LumenFilters.allowOnce(url.hostname);
    location.replace(url.href);
  });
});
