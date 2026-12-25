/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

import { LuneraKeys } from "chrome://browser/content/LuneraKeys.sys.mjs";

const THRESHOLD = 4;

export class LumenCtrlDragChild extends JSWindowActorChild {
  #start = null;
  #last = null;
  #dragging = false;
  #suppressClick = false;
  #moveTarget = null;

  #track(on) {
    if (on == !!this.#moveTarget) {
      return;
    }
    if (on) {
      const target = this.docShell?.chromeEventHandler;
      if (target) {
        target.addEventListener("mousemove", this, true);
        this.#moveTarget = target;
      }
    } else {
      this.#moveTarget.removeEventListener("mousemove", this, true);
      this.#moveTarget = null;
    }
  }

  didDestroy() {
    this.#track(false);
  }

  handleEvent(event) {
    switch (event.type) {
      case "mousedown":
        this.#onMouseDown(event);
        break;
      case "mousemove":
        this.#onMouseMove(event);
        break;
      case "mouseup":
        this.#onMouseUp(event);
        break;
      case "click":
        if (this.#suppressClick) {
          this.#suppressClick = false;
          event.preventDefault();
          event.stopPropagation();
        }
        break;
    }
  }

  #onMouseDown(event) {
    this.#suppressClick = false;
    if (
      event.button !== 0 ||
      !LuneraKeys.dragKey(event) ||
      !Services.prefs.getBoolPref("lumen.window.ctrlDrag", true)
    ) {
      return;
    }
    const target = event.composedTarget ?? event.target;
    if (
      target?.closest?.(
        "a[href], area[href], button, summary, label, input, textarea, select, [contenteditable=''], [contenteditable='true']"
      )
    ) {
      return;
    }
    this.#start = { x: event.screenX, y: event.screenY };
    this.#last = this.#start;
    this.#dragging = false;
    this.#track(true);
    event.preventDefault();
  }

  #onMouseMove(event) {
    if (!this.#start) {
      return;
    }
    if (!(event.buttons & 1)) {
      this.#start = null;
      this.#dragging = false;
      this.#track(false);
      return;
    }
    if (!this.#dragging) {
      if (
        Math.abs(event.screenX - this.#start.x) < THRESHOLD &&
        Math.abs(event.screenY - this.#start.y) < THRESHOLD
      ) {
        return;
      }
      this.#dragging = true;
    }
    event.preventDefault();
    this.sendAsyncMessage("LumenCtrlDrag:Move", {
      dx: event.screenX - this.#last.x,
      dy: event.screenY - this.#last.y,
    });
    this.#last = { x: event.screenX, y: event.screenY };
  }

  #onMouseUp(event) {
    if (this.#dragging) {
      this.#suppressClick = true;
      event.preventDefault();
    }
    this.#start = null;
    this.#dragging = false;
    this.#track(false);
  }
}
