/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

export class LumenCtrlDragParent extends JSWindowActorParent {
  receiveMessage(message) {
    if (message.name != "LumenCtrlDrag:Move") {
      return;
    }
    if (!Services.prefs.getBoolPref("lumen.window.ctrlDrag", true)) {
      return;
    }
    // Nur ganze, endliche Schritte in vernuenftiger Groesse: eine Seite soll das Fenster nicht vom Bildschirm schieben
    const step = v => (Number.isFinite(v) ? Math.max(-400, Math.min(400, Math.round(v))) : 0);
    const dx = step(message.data && message.data.dx);
    const dy = step(message.data && message.data.dy);
    const win = this.browsingContext.topChromeWindow;
    if ((dx || dy) && win && win.windowState == win.STATE_NORMAL) {
      win.moveBy(dx, dy);
    }
  }
}
