/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

var gLuneraUndo = {
  LIMIT: 50,
  undoStack: [],
  redoStack: [],
  known: new WeakSet(),
  busy: false,
  ready: false,
  batch: null,
  lastId: -1,
  PLACES_EVENTS: [
    "bookmark-added",
    "bookmark-removed",
    "bookmark-moved",
    "bookmark-title-changed",
    "bookmark-url-changed",
    "bookmark-tags-changed",
  ],

  init() {
    const commands = document.getElementById("mainCommandSet");
    const keys = document.getElementById("mainKeyset");
    const command = (id, redo) => {
      const c = document.createXULElement("command");
      c.id = id;
      c.addEventListener("command", () => this.run(redo));
      return c;
    };
    const key = (id, letter, modifiers, cmd) => {
      const k = document.createXULElement("key");
      k.id = id;
      k.setAttribute("key", letter);
      k.setAttribute("modifiers", modifiers);
      k.setAttribute("command", cmd);
      return k;
    };
    commands.append(command("cmd_luneraUndo", false), command("cmd_luneraRedo", true));
    const set = document.createXULElement("keyset");
    set.id = "luneraUndoKeyset";
    set.append(
      key("key_luneraUndo", "Z", "accel", "cmd_luneraUndo"),
      key("key_luneraRedo", "Z", "accel,shift", "cmd_luneraRedo"),
      key("key_luneraRedoY", "Y", "accel", "cmd_luneraRedo")
    );
    keys.after(set);

    this.lastPageInput = 0;
    this.beforePageInput = 0;
    window.addEventListener("keydown", e => this.pageKey(e), true);
    window.addEventListener("mousedown", e => {
      if (e.target.localName == "browser") {
        this.lastPageInput = Date.now();
      }
    }, true);

    this.onTabClose = e => this.tabClosed(e);
    this.onPin = e => this.pinChanged(e);
    this.onPlaces = () => this.placesChanged();
    gBrowser.tabContainer.addEventListener("TabClose", this.onTabClose);
    gBrowser.tabContainer.addEventListener("TabPinned", this.onPin);
    gBrowser.tabContainer.addEventListener("TabUnpinned", this.onPin);
    PlacesUtils.observers.addListener(this.PLACES_EVENTS, this.onPlaces);
    Services.obs.addObserver(this, "sessionstore-closed-objects-changed");
    this.lastPlaces = PlacesTransactions.topUndoEntry;
    if (this.lastPlaces) {
      this.known.add(this.lastPlaces);
    }
    SessionStore.promiseAllWindowsRestored.then(() => {
      this.ready = true;
      this.lastId = this.topClosedId();
    });
    window.addEventListener("unload", () => this.uninit(), { once: true });
  },

  uninit() {
    PlacesUtils.observers.removeListener(this.PLACES_EVENTS, this.onPlaces);
    Services.obs.removeObserver(this, "sessionstore-closed-objects-changed");
  },

  pageKey(e) {
    if (e.target.localName != "browser") {
      return;
    }
    const accel = AppConstants.platform == "macosx" ? e.metaKey : e.ctrlKey;
    const key = e.key.toLowerCase();
    const undoKey = accel && !e.altKey && key == "z";
    const redoKey = undoKey && e.shiftKey || (accel && !e.altKey && !e.shiftKey && key == "y" && AppConstants.platform != "macosx");
    if ((undoKey || redoKey) && window.windowUtils.IMEStatus == Ci.nsIDOMWindowUtils.IME_STATUS_DISABLED) {
      const redo = !!redoKey;
      const top = (redo ? this.redoStack : this.undoStack).at(-1);
      if ((top && top.at > this.lastPageInput) || (!redo && this.batch)) {
        e.preventDefault();
        e.stopPropagation();
        this.run(redo);
        return;
      }
    }
    if (!["Control", "Shift", "Alt", "Meta"].includes(e.key)) {
      this.beforePageInput = this.lastPageInput;
      this.lastPageInput = Date.now();
    }
  },

  push(entry) {
    entry.at = Date.now();
    this.undoStack.push(entry);
    if (this.undoStack.length > this.LIMIT) {
      this.undoStack.shift();
    }
    this.redoStack.length = 0;
  },

  // Die Kennungen steigen mit jedem geschlossenen Tab; die Reihenfolge der Liste ist bei gleicher
  // Schliesszeit nicht verlaesslich
  topClosedId() {
    return Math.max(-1, ...SessionStore.getClosedTabDataForWindow(window).map(t => t.closedId));
  },

  closedSince(id) {
    return SessionStore.getClosedTabDataForWindow(window).filter(t => t.closedId > id).length;
  },

  tabClosed(e) {
    if (this.busy || !this.ready) {
      return;
    }
    if (Date.now() - this.lastPageInput < 1000) {
      this.lastPageInput = this.beforePageInput;
    }
    if (!this.batch) {
      // nicht topClosedId(): dieser Tab kann schon in der Liste stehen
      this.batch = { before: this.lastId, tabs: 0 };
      this.batch.timer = setTimeout(() => this.flushTabs(), 1500);
    }
    // Startseiten merkt sich niemand, alle anderen treffen nacheinander in der Liste ein
    const { spec } = e.target.linkedBrowser.currentURI;
    if (spec != "about:blank" && spec != BROWSER_NEW_TAB_URL) {
      this.batch.tabs++;
    }
  },

  observe(subject, topic) {
    if (topic != "sessionstore-closed-objects-changed" || this.busy || !this.ready) {
      return;
    }
    if (this.batch) {
      setTimeout(() => this.flushTabs(true), 0);
    } else {
      this.lastId = this.topClosedId();
    }
  },

  flushTabs(early = false) {
    const batch = this.batch;
    if (!batch) {
      return;
    }
    const count = this.closedSince(batch.before);
    if (early && count < Math.max(1, batch.tabs)) {
      return;
    }
    clearTimeout(batch.timer);
    this.batch = null;
    this.lastId = this.topClosedId();
    if (count > 0) {
      this.push({ kind: "tabs", count });
    }
  },

  pinChanged(e) {
    if (this.busy || !this.ready) {
      return;
    }
    this.push({ kind: "pin", tab: e.target, pinned: e.type == "TabPinned" });
  },

  placesChanged() {
    setTimeout(() => this.takePlaces(), 0);
  },

  takePlaces() {
    const top = PlacesTransactions.topUndoEntry;
    const fresh = top && !this.known.has(top);
    if (top) {
      this.known.add(top);
    }
    if (!fresh || this.busy) {
      return;
    }
    if (BrowserWindowTracker.getTopWindow() !== window) {
      return;
    }
    this.push({ kind: "places", entry: top });
  },

  inEditable() {
    const el = document.commandDispatcher.focusedElement;
    return !!el && (el.isContentEditable || el.matches?.("input, textarea"));
  },

  async run(redo) {
    if (this.inEditable()) {
      goDoCommand(redo ? "cmd_redo" : "cmd_undo");
      return;
    }
    if (this.busy) {
      return;
    }
    for (let i = 0; this.batch && i < 12; i++) {
      this.flushTabs(true);
      if (this.batch) {
        await new Promise(r => setTimeout(r, 50));
      }
    }
    this.flushTabs();
    this.takePlaces();
    const from = redo ? this.redoStack : this.undoStack;
    const to = redo ? this.undoStack : this.redoStack;
    this.busy = true;
    try {
      while (from.length) {
        const entry = from.pop();
        if (await this.apply(entry, redo)) {
          entry.at = Date.now();
          to.push(entry);
          break;
        }
      }
    } finally {
      this.lastId = this.topClosedId();
      this.busy = false;
    }
  },

  async apply(entry, redo) {
    switch (entry.kind) {
      case "tabs":
        return this.applyTabs(entry, redo);
      case "pin":
        return this.applyPin(entry, redo);
      case "places":
        return this.applyPlaces(entry, redo);
    }
    return false;
  },

  applyTabs(entry, redo) {
    if (redo) {
      const tabs = (entry.reopened || []).filter(t => t.isConnected && !t.closing);
      if (!tabs.length) {
        return false;
      }
      const before = this.topClosedId();
      gBrowser.removeTabs(tabs, { animate: true });
      entry.count = this.closedSince(before);
      return entry.count > 0;
    }
    const reopened = SessionWindowUI.undoCloseTabs(window, entry.count);
    entry.reopened = reopened;
    return reopened.length > 0;
  },

  applyPin(entry, redo) {
    const tab = entry.tab;
    if (!tab.isConnected || tab.closing) {
      return false;
    }
    const pin = redo ? entry.pinned : !entry.pinned;
    if (tab.pinned == pin) {
      return false;
    }
    if (pin) {
      gBrowser.pinTab(tab);
    } else {
      gBrowser.unpinTab(tab);
    }
    return true;
  },

  async applyPlaces(entry, redo) {
    if (redo) {
      // Nur die gemerkte Aenderung: der Stapel gilt fuer das ganze Programm, obenauf kann inzwischen
      // die Aenderung eines anderen Fensters oder der Bibliothek liegen
      if (PlacesTransactions.topRedoEntry !== entry.entry) {
        return false;
      }
      await PlacesTransactions.redo();
    } else {
      if (PlacesTransactions.topUndoEntry !== entry.entry) {
        return false;
      }
      await PlacesTransactions.undo();
    }
    return true;
  },
};

window.addEventListener("load", () => gLuneraUndo.init(), { once: true });
