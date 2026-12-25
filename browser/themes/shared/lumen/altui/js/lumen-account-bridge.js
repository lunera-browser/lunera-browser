// Lunera: Konto in den Einstellungen (Anmelden, Profil, Abmelden). Die Anmeldung gilt fuer Browser,
// Lunera Vault und das Lunera Vault Add-in gemeinsam (LumenAccounts.sys.mjs, Datei active-session.dat).
import { icon } from "./icons.js";
import { IS_WIN } from "./platform.js";

const Prefs = typeof Services !== "undefined" ? Services.prefs : null;

if (Prefs) {
  const { LumenAccounts } = ChromeUtils.importESModule("chrome://browser/content/LumenAccounts.sys.mjs");
  const en = () => {
    const w = window.browsingContext?.topChromeWindow;
    return w?.lumenUiGerman ? !w.lumenUiGerman() : Prefs.getStringPref("lumen.ui.lang", "de") !== "de";
  };
  const tr = (de, e) => (en() ? e : de);

  const make = (tag, attrs, ...kids) => {
    const el = document.createElement(tag);
    for (const [k, v] of Object.entries(attrs || {})) {
      if (v == null || v === false) continue;
      if (k.startsWith("on")) el.addEventListener(k.slice(2), v);
      else if (k === "class") el.className = v;
      else if (k === "style") el.style.cssText = v;
      else if (k === "value") el.value = v;
      else el.setAttribute(k, v === true ? "" : v);
    }
    for (const c of kids.flat()) if (c != null && c !== false) el.append(c.nodeType ? c : document.createTextNode(String(c)));
    return el;
  };

  const privat = Prefs.getBoolPref("lunera.private.edition", false);
  const homeServer = () => Prefs.getStringPref("lunera.private.homeServer", "").trim();
  const view = { accounts: [], profile: null, error: "", busy: false, need2fa: false, pick: null, create: false, other: privat && !!homeServer() };

  const avatar = (p, size) => {
    const a = make("div", { class: "avatar lumen-acc-avatar", style: `width:${size}px;height:${size}px;font-size:${Math.round(size * 0.42)}px` });
    if (p && p.avatar && /^data:image\//.test(p.avatar)) {
      a.append(make("img", { src: p.avatar, alt: "", style: "width:100%;height:100%;border-radius:50%;object-fit:cover" }));
    } else {
      if (p && p.color) a.style.background = p.color;
      a.textContent = ((p && (p.displayName || p.username)) || "?").trim().charAt(0).toUpperCase();
    }
    return a;
  };

  // Profil bearbeiten: derselbe Dialog wie in der Lunera-Oberflaeche (browser.js profileDialog)
  const openProfile = async () => {
    const P = window.__lumenPreview;
    const p = view.profile;
    if (!P || !P.profileDialog || !p) return;
    P.S.user = { scope: p.scope, username: p.username };
    P.S.shared = await LumenAccounts.readShared();
    P.profileDialog();
  };

  const editableAvatar = (p, size) => make("span", { class: "avatar-btn", title: tr("Profil bearbeiten", "Edit profile"), onclick: openProfile },
    avatar(p, size),
    make("span", { class: "avatar-edit", "aria-hidden": "true" }, icon("edit")));

  const scopeLabel = scope => (scope === "local" ? tr("Konto auf diesem Gerät", "Account on this device") : scope);

  // Angemeldet, aber der Tresorschluessel fehlt (nach Neustart oder Anmeldung in Lunera Vault)
  const unlockRow = () => {
    const pw = make("input", { class: "input", type: "password", autocomplete: "off", placeholder: tr("Master Passwort", "Master password") });
    const go = async () => {
      if (view.busy) return;
      view.busy = true; view.error = "";
      render();
      try {
        await LumenAccounts.unlock(pw.value);
      } catch (e) {
        view.error = e.message || String(e);
      }
      view.busy = false;
      await refresh();
    };
    pw.addEventListener("keydown", e => { if (e.key === "Enter") go(); });
    return make("div", { class: "lumen-acc-form" },
      make("div", { class: "srow" },
        make("div", { class: "txt" },
          make("b", null, tr("Gesperrt", "Locked")),
          make("span", null, tr("Zum Ausfüllen von Passwörtern bitte mit dem Master Passwort entsperren.", "Unlock with your master password to fill in passwords.")))),
      pw,
      view.error ? make("div", { class: "lumen-acc-error", role: "alert" }, view.error) : null,
      make("div", { class: "lumen-acc-actions" },
        make("button", { class: "btn btn-primary btn-sm", type: "button", disabled: view.busy ? "" : null, onclick: go }, view.busy ? tr("Entsperren …", "Unlocking …") : tr("Entsperren", "Unlock"))));
  };

  const signedIn = p => {
    const name = p ? p.displayName : "";
    return [
      make("div", { class: "srow lumen-acc-me" },
        editableAvatar(p, 48),
        make("div", { class: "txt" },
          make("b", { translate: "no" }, name),
          make("span", null, make("span", { translate: "no" }, p.username), ` · ${scopeLabel(p.scope)}${p.role ? " · " + p.role : ""}`)),
        make("button", { class: "btn btn-sm", type: "button", onclick: openProfile }, tr("Profil bearbeiten", "Edit profile"))),
      LumenAccounts.state().locked ? unlockRow() : null,
      make("div", { class: "srow" },
        make("div", { class: "txt" },
          make("b", null, tr("Lunera Vault", "Lunera Vault")),
          make("span", null, IS_WIN
            ? tr("Das Add-in und Lunera Vault sind automatisch mit diesem Konto angemeldet.", "The add-in and Lunera Vault are signed in with this account automatically.")
            : tr("Das Add-in ist automatisch mit diesem Konto angemeldet.", "The add-in is signed in with this account automatically."))),
        make("div", { class: "lumen-acc-actions" },
          make("button", { class: "btn btn-sm", type: "button", onclick: () => LumenAccounts.openLock() }, tr("Lunera Vault öffnen", "Open Lunera Vault")),
          make("button", { class: "btn btn-sm", type: "button", onclick: async () => { await LumenAccounts.signOut(); await refresh(); } }, tr("Abmelden", "Sign out")))),
    ];
  };

  const strength = pw => {
    let pool = 0;
    if (/[a-z]/.test(pw)) pool += 26;
    if (/[A-Z]/.test(pw)) pool += 26;
    if (/[0-9]/.test(pw)) pool += 10;
    if (/[^a-zA-Z0-9]/.test(pw)) pool += 30;
    let bits = Math.round(pw.length * Math.log2(Math.max(pool, 2)));
    if (/^(.)\1+$/.test(pw)) bits = Math.min(bits, 10);
    return bits;
  };

  const createForm = () => {
    const user = make("input", { class: "input", type: "text", autocomplete: "off", spellcheck: "false", maxlength: "32", placeholder: tr("Benutzername", "Username"), value: view.pick || "" });
    const pw = make("input", { class: "input", type: "password", autocomplete: "new-password", placeholder: tr("Master Passwort", "Master password") });
    const pw2 = make("input", { class: "input", type: "password", autocomplete: "new-password", placeholder: tr("Master Passwort wiederholen", "Repeat master password") });
    const ack = make("input", { type: "checkbox" });
    const go = async () => {
      if (view.busy) return;
      view.error = "";
      view.pick = user.value;
      const p = pw.value;
      if (!/^[a-z0-9._-]{3,32}$/.test(user.value.trim().toLowerCase())) view.error = tr("Benutzername: 3 bis 32 Zeichen, nur a bis z, 0 bis 9, Punkt, Minus, Unterstrich.", "Username: 3 to 32 characters, only a to z, 0 to 9, dot, minus, underscore.");
      else if (p.length < 10) view.error = tr("Das Master Passwort braucht mindestens 10 Zeichen.", "The master password needs at least 10 characters.");
      else if (strength(p) < 40) view.error = tr("Das Master Passwort ist zu schwach.", "The master password is too weak.");
      else if (p !== pw2.value) view.error = tr("Die Passwörter stimmen nicht überein.", "The passwords do not match.");
      else if (!ack.checked) view.error = tr("Bitte den Hinweis zum Master Passwort bestätigen.", "Please confirm the note about the master password.");
      err.textContent = view.error;
      if (view.error) return;
      view.busy = true;
      submit.disabled = true;
      submit.textContent = tr("Konto wird erstellt …", "Creating account …");
      try {
        await LumenAccounts.createLocalAccount({ username: user.value, password: p });
        view.create = false; view.pick = null;
        view.busy = false;
        await refresh();
      } catch (e) {
        view.busy = false;
        view.error = e.message || String(e);
        err.textContent = view.error;
        submit.disabled = false;
        submit.textContent = tr("Konto erstellen", "Create account");
      }
    };
    const err = make("div", { class: "lumen-acc-error", role: "alert" }, view.error);
    const submit = make("button", { class: "btn btn-primary btn-sm", type: "button", onclick: go }, tr("Konto erstellen", "Create account"));
    for (const f of [user, pw, pw2]) f.addEventListener("keydown", e => { if (e.key === "Enter") go(); });
    return [
      make("div", { class: "srow" },
        make("div", { class: "txt" },
          make("b", null, tr("Neues Konto", "New account")),
          make("span", null, tr("Das Konto liegt verschlüsselt auf diesem Gerät und gilt für Browser, Lunera Vault und das Add-in.", "The account is stored encrypted on this device and works for the browser, Lunera Vault and the add-in.")))),
      make("div", { class: "lumen-acc-form" }, user, pw, pw2,
        make("label", { class: "lumen-acc-check" }, ack,
          make("span", null, tr("Ich weiß: Vergesse ich das Master Passwort, sind die Daten verloren.", "I understand: if I forget the master password, the data is lost."))),
        err,
        make("div", { class: "lumen-acc-actions" }, submit,
          make("button", { class: "btn btn-sm", type: "button", onclick: () => { if (!view.busy) { view.create = false; view.error = ""; render(); } } }, tr("Abbrechen", "Cancel")))),
    ];
  };

  const signedOut = () => {
    if (view.create) return createForm();
    const user = make("input", { class: "input", type: "text", autocomplete: "off", spellcheck: "false", placeholder: tr("Benutzername", "Username"), value: view.pick || "" });
    const pw = make("input", { class: "input", type: "password", autocomplete: "off", placeholder: tr("Master Passwort", "Master password") });
    const code = view.need2fa ? make("input", { class: "input", type: "text", inputmode: "numeric", autocomplete: "off", placeholder: tr("2FA Code", "2FA code"), maxlength: "7" }) : null;
    const server = view.other ? make("input", { class: "input", type: "text", autocomplete: "off", spellcheck: "false", placeholder: tr("Adresse des Homeservers", "Home server address"), value: homeServer() }) : null;
    const go = async () => {
      if (view.busy) return;
      view.busy = true; view.error = "";
      render();
      try {
        await LumenAccounts.signIn({
          scope: server && server.value.trim() ? server.value.trim() : "local",
          username: user.value, password: pw.value, code: code ? code.value : "",
        });
        view.need2fa = false; view.pick = null;
      } catch (e) {
        view.error = e.message || String(e);
        view.need2fa = !!e.twoFactorRequired;
        view.pick = user.value;
      }
      view.busy = false;
      await refresh();
    };
    const keys = e => { if (e.key === "Enter") go(); };
    for (const f of [user, pw, code, server]) if (f) f.addEventListener("keydown", keys);
    const chips = view.accounts.filter(a => a.scope === "local").map(a => make("button", {
      class: "lumen-acc-chip" + (view.pick === a.username ? " active" : ""), type: "button",
      onclick: () => { view.pick = a.username; render(); },
    }, avatar(a, 22), make("span", { translate: "no" }, a.displayName)));
    return [
      make("div", { class: "srow" },
        make("div", { class: "txt" },
          make("b", null, tr("Nicht angemeldet", "Not signed in")),
          make("span", null, tr("Melde dich mit deinem Lunera Konto an. Browser, Lunera Vault und das Add-in teilen sich die Anmeldung.", "Sign in with your Lunera account. Browser, Lunera Vault and the add-in share the sign-in.")))),
      chips.length ? make("div", { class: "lumen-acc-chips" }, chips) : null,
      make("div", { class: "lumen-acc-form" }, user, pw, code, server,
        view.error ? make("div", { class: "lumen-acc-error", role: "alert" }, view.error) : null,
        make("div", { class: "lumen-acc-actions" },
          make("button", { class: "btn btn-primary btn-sm", type: "button", disabled: view.busy ? "" : null, onclick: go }, view.busy ? tr("Anmelden …", "Signing in …") : tr("Anmelden", "Sign in")),
          make("button", { class: "btn btn-sm", type: "button", onclick: () => { view.create = true; view.error = ""; view.pick = null; render(); } }, tr("Konto erstellen", "Create account")),
          privat ? make("button", { class: "btn btn-sm", type: "button", onclick: () => { view.other = !view.other; render(); } },
            view.other ? tr("Nur dieses Gerät", "This device only") : tr("Homeserver", "Home server")) : null)),
    ];
  };

  const userIcon = () => {
    const NS = "http://www.w3.org/2000/svg";
    const svg = document.createElementNS(NS, "svg");
    for (const [k, v] of Object.entries({ viewBox: "0 0 24 24", fill: "none", stroke: "currentColor", "stroke-width": "1.75", "stroke-linecap": "round", "stroke-linejoin": "round", "aria-hidden": "true" })) svg.setAttribute(k, v);
    const head = document.createElementNS(NS, "circle");
    head.setAttribute("cx", "12"); head.setAttribute("cy", "8"); head.setAttribute("r", "4");
    const body = document.createElementNS(NS, "path");
    body.setAttribute("d", "M4.5 20c1.2-3.6 4.2-5.5 7.5-5.5s6.3 1.9 7.5 5.5");
    svg.append(head, body);
    return svg;
  };

  const sectionEl = () => make("section", { class: "set-sec lumen-account", id: "set-sec-account" },
    make("h2", { class: "set-sec-h" }, make("span", null, tr("Konto", "Account"))),
    make("div", { class: "set-card" }, view.profile ? signedIn(view.profile) : signedOut()));

  const navEl = () => make("button", {
    class: "set-nav-item lumen-acc-nav", type: "button",
    onclick: () => document.getElementById("set-sec-account")?.scrollIntoView({ block: "start" }),
  }, view.profile ? avatar(view.profile, 20) : userIcon(), make("span", view.profile ? { translate: "no" } : null, view.profile ? view.profile.displayName : tr("Anmelden", "Sign in")));

  let rendering = false;
  function render() {
    const page = document.querySelector(".set-page");
    const list = document.querySelector(".set-nav-list");
    if (!page || !list || rendering) return;
    rendering = true;
    try {
      const wasFocused = document.activeElement && document.activeElement.closest(".lumen-account") ? document.activeElement.placeholder : null;
      const keep = view.create && !view.profile && page.querySelector(".lumen-account .lumen-acc-check");
      if (!keep) {
        page.querySelector(".lumen-account")?.remove();
        page.prepend(sectionEl());
      }
      list.querySelector(".lumen-acc-nav")?.remove();
      list.prepend(navEl());
      if (wasFocused) page.querySelector(`.lumen-account input[placeholder="${wasFocused}"]`)?.focus();
    } finally {
      rendering = false;
    }
  }

  async function refresh() {
    LumenAccounts.init();
    view.accounts = await LumenAccounts.accounts();
    view.profile = await LumenAccounts.profile();
    render();
  }

  const link = document.createElement("link");
  link.rel = "stylesheet";
  link.href = "css/lumen-account.css";
  document.head.append(link);

  const observer = { observe: () => refresh().catch(console.error) };
  Services.obs.addObserver(observer, LumenAccounts.TOPIC);
  window.addEventListener("unload", () => Services.obs.removeObserver(observer, LumenAccounts.TOPIC), { once: true });
  window.addEventListener("focus", () => { if (!view.profile) refresh().catch(console.error); });

  new MutationObserver(() => {
    const page = document.querySelector(".set-page");
    if (page && !rendering && !page.querySelector(".lumen-account")) render();
  }).observe(document.documentElement, { childList: true, subtree: true });

  const prev = window.__filmMock;
  window.__filmMock = (c, a) => {
    if (c === "open-lock") return LumenAccounts.openLock();
    if (c === "profile-save") return LumenAccounts.saveProfileField(a.field, a.key, a.value);
    return prev ? prev(c, a) : undefined;
  };

  await refresh();
  // settings.html#konto zeigt das Konto, #profil oeffnet gleich den Profil-Dialog (Kontomenue im Browserfenster)
  const openFromHash = async () => {
    if (location.hash !== "#konto" && location.hash !== "#profil") return;
    const edit = location.hash === "#profil";
    history.replaceState(null, "", location.pathname);
    document.getElementById("set-sec-account")?.scrollIntoView({ block: "start" });
    if (edit) {
      await new Promise(r => { const t = setInterval(() => { if (window.__lumenPreview?.profileDialog && document.querySelector(".set-sec-h")) { clearInterval(t); r(); } }, 50); });
      openProfile();
    }
  };
  window.addEventListener("hashchange", openFromHash);
  openFromHash();
}
