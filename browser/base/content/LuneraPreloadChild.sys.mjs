/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

// Lunera: ruht die Maus kurz auf einem Link, wird die Verbindung zum Ziel schon aufgebaut
// (nur Verbindung, die Seite selbst wird nicht geladen). Schalter lunera.preload.hover, ab Werk aus.

const lazy = {};
ChromeUtils.defineESModuleGetters(lazy, {
  PrivateBrowsingUtils: "resource://gre/modules/PrivateBrowsingUtils.sys.mjs",
  clearTimeout: "resource://gre/modules/Timer.sys.mjs",
  setTimeout: "resource://gre/modules/Timer.sys.mjs",
});

const DWELL_MS = 80;
const MAX_ORIGINS = 40;

export class LuneraPreloadChild extends JSWindowActorChild {
  #timer = 0;
  #link = null;
  #done = new Set();

  handleEvent(event) {
    const target = event.composedTarget ?? event.target;
    const link = target?.closest?.("a[href], area[href]") || null;
    if (link === this.#link) {
      return;
    }
    this.#link = link;
    lazy.clearTimeout(this.#timer);
    this.#timer = 0;
    if (link) {
      this.#timer = lazy.setTimeout(() => this.#connect(link), DWELL_MS);
    }
  }

  didDestroy() {
    lazy.clearTimeout(this.#timer);
    this.#link = null;
  }

  #connect(link) {
    this.#timer = 0;
    const win = this.contentWindow;
    if (
      !win ||
      this.#link !== link ||
      this.#done.size >= MAX_ORIGINS ||
      Services.prefs.getBoolPref("lunera.preload.metered", false) ||
      lazy.PrivateBrowsingUtils.isContentWindowPrivate(win)
    ) {
      return;
    }
    let uri;
    try {
      uri = Services.io.newURI(link.href);
    } catch (e) {
      return;
    }
    const doc = this.document;
    if (!uri.schemeIs("https") && !uri.schemeIs("http")) {
      return;
    }
    const sameSite = (() => {
      try {
        return (
          Services.eTLD.getBaseDomain(uri) ==
          Services.eTLD.getBaseDomain(doc.documentURIObject)
        );
      } catch (e) {
        return uri.host == doc.documentURIObject.host;
      }
    })();
    if (!uri.schemeIs("https") && !sameSite) {
      return;
    }
    if (!doc.documentURIObject.schemeIs("https") && !doc.documentURIObject.schemeIs("http")) {
      return;
    }
    const origin = uri.prePath;
    if (this.#done.has(origin) || origin == doc.documentURIObject.prePath) {
      return;
    }
    this.#done.add(origin);
    try {
      const principal = Services.scriptSecurityManager.createContentPrincipal(
        uri,
        doc.nodePrincipal.originAttributes
      );
      Services.io
        .QueryInterface(Ci.nsISpeculativeConnect)
        .speculativeConnect(uri, principal, this.docShell, false);
    } catch (e) {
      console.error(e);
    }
  }
}
