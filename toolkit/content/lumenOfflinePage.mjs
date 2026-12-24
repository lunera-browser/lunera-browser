/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this file,
 * You can obtain one at http://mozilla.org/MPL/2.0/. */

const LUMEN_OFFLINE_TEXTS = {
  1: { title: "No connection", text: "Lunera cannot connect to the internet right now.", retry: "Try again" },
  2: { title: "You are offline", text: "This page continues as soon as your network is back.", retry: "Try again" },
  3: {
    title: "No connection",
    text: "Lunera cannot load the page because there is no internet connection.",
    tips: ["Check Wi-Fi or network cable", "Restart the router", "Turn off VPN or proxy briefly"],
    retry: "Try again",
  },
};

// Lunera offline page; lumen.offline.page selects the design (0 = standard error page).
export function lumenShowOffline() {
  const variant = RPMGetIntPref("lumen.offline.page", 0);
  const texts = LUMEN_OFFLINE_TEXTS[variant];
  if (!texts) {
    return false;
  }
  const el = (tag, props = {}, ...children) => {
    const node = document.createElement(tag);
    Object.assign(node, props);
    node.append(...children);
    return node;
  };
  const mark = el("div", { className: "lumen-offline-mark" });
  mark.setAttribute("aria-hidden", "true");
  const main = el(
    "main",
    { className: "lumen-offline" },
    mark,
    el("h1", { textContent: texts.title }),
    el("p", { textContent: texts.text })
  );
  if (texts.tips) {
    main.append(el("ul", {}, ...texts.tips.map(t => el("li", { textContent: t }))));
  }
  if (texts.retry) {
    const button = el("button", { type: "button", textContent: texts.retry });
    button.addEventListener("click", () => {
      RPMSendAsyncMessage("Browser:EnableOnlineMode");
      button.disabled = true;
    });
    main.append(button);
  }
  if (variant == 2) {
    const l10n = (node, id) => document.l10n.setAttributes(node, id);
    l10n(document.querySelector("title"), "lumen-offline-title");
    l10n(main.querySelector("h1"), "lumen-offline-title");
    l10n(main.querySelector("p"), "lumen-offline-text");
    l10n(main.querySelector("button"), "neterror-try-again-button-2");
  } else {
    document.title = texts.title;
    document.documentElement.lang = "en";
  }
  document.head.append(
    el("link", { rel: "stylesheet", href: "chrome://global/skin/lumen-offline.css" })
  );
  document.body.className = "lumen-offline-body lumen-offline-v" + variant;
  document.body.replaceChildren(main);
  window.addEventListener("online", () => RPMSendAsyncMessage("Browser:EnableOnlineMode"), { once: true });
  return true;
}
