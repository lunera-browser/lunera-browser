/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

/* eslint-env mozilla/frame-script */

// Laeuft in der Hintergrundseite von uBlock Origin, siehe LuneraTrackers.sys.mjs
addMessageListener("Lunera:TrackerLists", async function once(message) {
  removeMessageListener("Lunera:TrackerLists", once);
  const { id, on, lists } = message.data;
  let ok = false;
  try {
    const ubo = content.wrappedJSObject.µBlock;
    if (!ubo?.isReadyPromise) {
      throw new Error("uBlock Origin laedt noch");
    }
    await ubo.isReadyPromise;
    const now = Array.from(ubo.selectedFilterLists);
    const want = on ? [...new Set([...now, ...lists])] : now.filter(k => !lists.includes(k));
    if (want.length != now.length) {
      await ubo.saveSelectedFilterLists(Cu.cloneInto(want, content));
      await ubo.loadFilterLists();
    }
    ok = true;
  } catch (e) {
    console.error(e);
  }
  sendAsyncMessage("Lunera:TrackerLists", { id, ok });
});
