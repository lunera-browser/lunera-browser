/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

"use strict";

window.addEventListener("DOMContentLoaded", () => {
  const target = new URLSearchParams(location.search).get("u") || "";
  let url = null;
  try {
    url = new URL(target);
  } catch (e) {}
  const ok = url && (url.protocol == "https:" || url.protocol == "http:");
  document.getElementById("host").textContent = ok ? url.hostname : "This page";
  document.getElementById("back").addEventListener("click", () => {
    if (history.length > 1) {
      history.back();
    } else {
      location.replace(Services.prefs.getStringPref("browser.startup.homepage", "about:blank"));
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
