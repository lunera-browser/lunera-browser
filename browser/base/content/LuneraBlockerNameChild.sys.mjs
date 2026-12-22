/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

export class LuneraBlockerNameChild extends JSWindowActorChild {
  async handleEvent() {
    const box = this.document.getElementById("hostname");
    if (!box) {
      return;
    }
    const name = await this.sendQuery("Name");
    if (!name || !this.contentWindow) {
      return;
    }
    const update = () => {
      const [first, second] = box.children;
      if (!first.textContent && second.textContent == name) {
        return;
      }
      first.textContent = "";
      second.textContent = name;
    };
    update();
    new this.contentWindow.MutationObserver(update).observe(box, {
      childList: true,
      characterData: true,
      subtree: true,
    });
  }
}
