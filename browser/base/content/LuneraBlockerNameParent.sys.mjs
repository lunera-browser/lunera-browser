/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

export class LuneraBlockerNameParent extends JSWindowActorParent {
  receiveMessage() {
    const { embedderElement, topChromeWindow } = this.browsingContext.top;
    const tab = topChromeWindow?.gBrowser?.selectedTab;
    const browser = tab?.linkedBrowser;
    if (
      !browser ||
      browser == embedderElement ||
      /^https?$/.test(browser.currentURI.scheme)
    ) {
      return null;
    }
    return tab.label;
  }
}
