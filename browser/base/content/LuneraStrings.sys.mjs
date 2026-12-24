/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

// Texte der Oberflaeche nach lumen.ui.lang. Die Fluent-Texte liegen je Sprache als vollstaendige Dateien
// unter chrome://browser/content/lunera-l10n/<sprache>/ und werden als eigene Quelle ueber die mitgelieferten
// englischen gelegt (gilt auch in Inhaltsprozessen). Englisch bleibt das Original.
// Reihenfolge je Eintrag der Tabellen hier: de, nl, fr, es, ja, pl, zh, cs.

const LANGS = ["de", "nl", "fr", "es", "ja", "pl", "zh", "cs"];
const SOURCE = "lunera-l10n-";

// .properties-Dateien, die je Sprache durch die Fassung unter lunera-l10n/<sprache>/props/ ersetzt werden
// OVERRIDES-BEGIN
const OVERRIDES = [
  ["chrome://browser/locale/browser.properties", "browser.properties"],
  ["chrome://browser/locale/downloads/downloads.properties", "downloads.properties"],
  ["chrome://browser/locale/sitePermissions.properties", "sitePermissions.properties"],
  ["chrome://browser/locale/customizableui/customizableWidgets.properties", "customizableWidgets.properties"],
  ["chrome://browser/locale/search.properties", "search.properties"],
  ["chrome://browser/locale/places/bookmarkProperties.properties", "bookmarkProperties.properties"],
  ["chrome://browser/locale/siteData.properties", "siteData.properties"],
  ["chrome://browser/locale/safebrowsing/safebrowsing.properties", "safebrowsing.properties"],
  ["chrome://global/locale/contentAreaCommands.properties", "contentAreaCommands.properties"],
  ["chrome://global/locale/filepicker.properties", "filepicker.properties"],
  ["chrome://global/locale/autocomplete.properties", "autocomplete.properties"],
  ["chrome://global/locale/viewSource.properties", "viewSource.properties"],
  ["chrome://global/locale/narrate.properties", "narrate.properties"],
  ["chrome://global/locale/extensions.properties", "extensions.properties"],
  ["chrome://global/locale/commonDialogs.properties", "commonDialogs.properties"],
  ["chrome://global/locale/dialog.properties", "dialog.properties"],
  ["chrome://global/locale/keys.properties", "keys.properties"],
  ["chrome://global-platform/locale/platformKeys.properties", "platformKeys.properties"],
  ["chrome://mozapps/locale/downloads/unknownContentType.properties", "unknownContentType.properties"],
  ["chrome://mozapps/locale/downloads/downloads.properties", "mozappsDownloads.properties"],
  ["chrome://places/locale/places.properties", "places.properties"],
  ["chrome://passwordmgr/locale/passwordmgr.properties", "passwordmgr.properties"],
  ["chrome://global/locale/layout/HtmlForm.properties", "HtmlForm.properties"],
  ["chrome://global/locale/layout/MediaDocument.properties", "MediaDocument.properties"],
  ["chrome://global/locale/appstrings.properties", "appstrings.properties"],
  ["chrome://global/locale/nsWebBrowserPersist.properties", "nsWebBrowserPersist.properties"],
  ["chrome://global/locale/printing.properties", "printing.properties"],
  ["chrome://global/locale/dom/dom.properties", "dom.properties"],
  ["chrome://browser/locale/taskbar.properties", "taskbar.properties"],
  ["chrome://alerts/locale/alert.properties", "alert.properties"],
  ["chrome://necko/locale/necko.properties", "necko.properties"],
  ["chrome://pippki/locale/pippki.properties", "pippki.properties"],
];
// OVERRIDES-END

// PATHS-BEGIN
const PATHS = [
  "browser/aboutDialog.ftl",
  "browser/aboutLogins.ftl",
  "browser/aboutPolicies.ftl",
  "browser/aboutPrivateBrowsing.ftl",
  "browser/aboutRestartRequired.ftl",
  "browser/aboutRobots.ftl",
  "browser/aboutSessionRestore.ftl",
  "browser/aboutTabCrashed.ftl",
  "browser/aboutUnloads.ftl",
  "browser/accounts.ftl",
  "browser/addonNotifications.ftl",
  "browser/allTabsMenu.ftl",
  "browser/appExtensionFields.ftl",
  "browser/appMenuNotifications.ftl",
  "browser/appmenu.ftl",
  "browser/backgroundtasks/defaultagent.ftl",
  "browser/backupSettings.ftl",
  "browser/browser.ftl",
  "browser/browserContext.ftl",
  "browser/browserSets.ftl",
  "browser/clearDataForSite.ftl",
  "browser/confirmationHints.ftl",
  "browser/contentCrash.ftl",
  "browser/contentSharing.ftl",
  "browser/contextual-manager.ftl",
  "browser/customizeMode.ftl",
  "browser/customkeys.ftl",
  "browser/defaultBrowserNotification.ftl",
  "browser/downloads.ftl",
  "browser/editBookmarkOverlay.ftl",
  "browser/extensionsUI.ftl",
  "browser/firefoxRelay.ftl",
  "browser/firefoxView.ftl",
  "browser/fxviewTabList.ftl",
  "browser/genai.ftl",
  "browser/identityCredentialNotification.ftl",
  "browser/linuxDesktopEntry.ftl",
  "browser/lumen.ftl",
  "browser/menubar.ftl",
  "browser/migrationWizard.ftl",
  "browser/openTabs.ftl",
  "browser/originControls.ftl",
  "browser/pageInfo.ftl",
  "browser/panelUI.ftl",
  "browser/panicButton.ftl",
  "browser/permissions.ftl",
  "browser/places.ftl",
  "browser/placesPrompts.ftl",
  "browser/policy-messages.ftl",
  "browser/preferences/applicationManager.ftl",
  "browser/preferences/clearSiteData.ftl",
  "browser/preferences/colors.ftl",
  "browser/preferences/connection.ftl",
  "browser/preferences/containers.ftl",
  "browser/preferences/fonts.ftl",
  "browser/preferences/formAutofill.ftl",
  "browser/preferences/fxaPairDevice.ftl",
  "browser/preferences/languages.ftl",
  "browser/preferences/permissions.ftl",
  "browser/preferences/preferences.ftl",
  "browser/preferences/selectBookmark.ftl",
  "browser/preferences/siteDataSettings.ftl",
  "browser/preonboarding.ftl",
  "browser/profile/default-bookmarks.ftl",
  "browser/profiles.ftl",
  "browser/protections.ftl",
  "browser/protectionsPanel.ftl",
  "browser/recentlyClosed.ftl",
  "browser/reportBrokenSite.ftl",
  "browser/safeMode.ftl",
  "browser/safebrowsing/blockedSite.ftl",
  "browser/sanitize.ftl",
  "browser/screenshots.ftl",
  "browser/search.ftl",
  "browser/setDesktopBackground.ftl",
  "browser/sidebar.ftl",
  "browser/sidebarMenu.ftl",
  "browser/sitePermissions.ftl",
  "browser/siteProtections.ftl",
  "browser/speechDispatcher.ftl",
  "browser/spotlight.ftl",
  "browser/sync.ftl",
  "browser/syncedTabs.ftl",
  "browser/tabContextMenu.ftl",
  "browser/tabbrowser.ftl",
  "browser/taskbartabs.ftl",
  "browser/termsofuse.ftl",
  "browser/textRecognition.ftl",
  "browser/toolbarContextMenu.ftl",
  "browser/toolbarDropHandler.ftl",
  "browser/touchbar/touchbar.ftl",
  "browser/translations.ftl",
  "browser/unifiedExtensions.ftl",
  "browser/webProtocolHandler.ftl",
  "browser/webrtc-preview.ftl",
  "browser/webrtcIndicator.ftl",
  "crashreporter/aboutcrashes.ftl",
  "crashreporter/crashreporter.ftl",
  "devtools/client/aboutdebugging.ftl",
  "devtools/client/accessibility.ftl",
  "devtools/client/application.ftl",
  "devtools/client/compatibility.ftl",
  "devtools/client/inspector.ftl",
  "devtools/client/netmonitor.ftl",
  "devtools/client/perftools.ftl",
  "devtools/client/storage.ftl",
  "devtools/client/styleeditor.ftl",
  "devtools/client/toolbox-options.ftl",
  "devtools/client/toolbox.ftl",
  "devtools/client/tooltips.ftl",
  "devtools/server/actors/webconsole/commands/experimental-commands.ftl",
  "devtools/shared/debugger-paused-reasons.ftl",
  "devtools/shared/highlighters.ftl",
  "devtools/shared/webconsole-commands.ftl",
  "dom/XMLPrettyPrint.ftl",
  "dom/media.ftl",
  "dom/xslt.ftl",
  "locales-preview/aboutRestricted.ftl",
  "locales-preview/smartWindow-aboutAddons.ftl",
  "netwerk/necko.ftl",
  "security/certificates/certManager.ftl",
  "security/certificates/deviceManager.ftl",
  "security/pippki/pippki.ftl",
  "services/accounts.ftl",
  "toolkit/about/aboutAbout.ftl",
  "toolkit/about/aboutAddons.ftl",
  "toolkit/about/aboutCompat.ftl",
  "toolkit/about/aboutHttpsOnlyError.ftl",
  "toolkit/about/aboutLogging.ftl",
  "toolkit/about/aboutMozilla.ftl",
  "toolkit/about/aboutNetworking.ftl",
  "toolkit/about/aboutPDF.ftl",
  "toolkit/about/aboutProcesses.ftl",
  "toolkit/about/aboutProfiles.ftl",
  "toolkit/about/aboutReader.ftl",
  "toolkit/about/aboutServiceWorkers.ftl",
  "toolkit/about/aboutSupport.ftl",
  "toolkit/about/aboutThirdParty.ftl",
  "toolkit/about/aboutTranslations.ftl",
  "toolkit/about/aboutWebauthn.ftl",
  "toolkit/about/aboutWebrtc.ftl",
  "toolkit/about/aboutWindowsMessages.ftl",
  "toolkit/about/certviewer.ftl",
  "toolkit/about/config.ftl",
  "toolkit/about/url-classifier.ftl",
  "toolkit/downloads/downloadUI.ftl",
  "toolkit/downloads/downloadUtils.ftl",
  "toolkit/formautofill/formAutofill.ftl",
  "toolkit/global/alert.ftl",
  "toolkit/global/antiTracking.ftl",
  "toolkit/global/appPicker.ftl",
  "toolkit/global/arrowscrollbox.ftl",
  "toolkit/global/browser-utils.ftl",
  "toolkit/global/commonDialog.ftl",
  "toolkit/global/contextual-identity.ftl",
  "toolkit/global/cookieBannerHandling.ftl",
  "toolkit/global/createProfileWizard.ftl",
  "toolkit/global/cspErrors.ftl",
  "toolkit/global/datetimebox.ftl",
  "toolkit/global/datetimepicker.ftl",
  "toolkit/global/extensionPermissions.ftl",
  "toolkit/global/extensions.ftl",
  "toolkit/global/handlerDialog.ftl",
  "toolkit/global/htmlForm.ftl",
  "toolkit/global/mozBadge.ftl",
  "toolkit/global/mozBoxBase.ftl",
  "toolkit/global/mozBreadcrumbGroup.ftl",
  "toolkit/global/mozButton.ftl",
  "toolkit/global/mozFiveStar.ftl",
  "toolkit/global/mozInputFolder.ftl",
  "toolkit/global/mozMessageBar.ftl",
  "toolkit/global/mozPageHeader.ftl",
  "toolkit/global/mozSupportLink.ftl",
  "toolkit/global/notification.ftl",
  "toolkit/global/popupnotification.ftl",
  "toolkit/global/processTypes.ftl",
  "toolkit/global/profileDowngrade.ftl",
  "toolkit/global/profileSelection.ftl",
  "toolkit/global/resetProfile.ftl",
  "toolkit/global/resistFingerPrinting.ftl",
  "toolkit/global/run-from-dmg.ftl",
  "toolkit/global/textActions.ftl",
  "toolkit/global/tree.ftl",
  "toolkit/global/unknownContentType.ftl",
  "toolkit/global/videocontrols.ftl",
  "toolkit/global/wizard.ftl",
  "toolkit/intl/languageNames.ftl",
  "toolkit/intl/regionNames.ftl",
  "toolkit/main-window/autocomplete.ftl",
  "toolkit/main-window/findbar.ftl",
  "toolkit/neterror/certError.ftl",
  "toolkit/neterror/netError.ftl",
  "toolkit/neterror/nsserrors.ftl",
  "toolkit/passwordmgr/passwordmgr.ftl",
  "toolkit/payments/payments.ftl",
  "toolkit/pdfviewer/viewer.ftl",
  "toolkit/pictureinpicture/pictureinpicture.ftl",
  "toolkit/preferences/preferences.ftl",
  "toolkit/printing/printDialogs.ftl",
  "toolkit/printing/printPreview.ftl",
  "toolkit/printing/printUI.ftl",
  "toolkit/updates/backgroundupdate.ftl",
  "toolkit/updates/elevation.ftl",
  "toolkit/updates/history.ftl",
  "toolkit/webauthnDialog.ftl",
];
// PATHS-END

const CANCEL = ["Abbrechen", "Annuleren", "Annuler", "Cancelar", "キャンセル", "Anuluj", "取消", "Zrušit"];
const DOWNLOADS = ["Downloads", "Downloads", "Téléchargements", "Descargas", "ダウンロード", "Pobrane", "下载", "Stahování"];
const CLOSE = ["Schließen", "Sluiten", "Fermer", "Cerrar", "閉じる", "Zamknij", "关闭", "Zavřít"];

const DOWNLOAD_STATES = {
  stateStarting: ["Wird gestartet …", "Starten…", "Démarrage…", "Iniciando…", "開始中…", "Rozpoczynanie…", "正在开始…", "Spouštění…"],
  stateFailed: ["Fehlgeschlagen", "Mislukt", "Échec", "Fallida", "失敗", "Niepowodzenie", "失败", "Selhalo"],
  stateBlocked: ["Gesperrt", "Geblokkeerd", "Bloqué", "Bloqueada", "ブロック済み", "Zablokowano", "已拦截", "Zablokováno"],
  statePaused: ["Angehalten", "Gepauzeerd", "En pause", "En pausa", "一時停止中", "Wstrzymano", "已暂停", "Pozastaveno"],
  stateCanceled: ["Abgebrochen", "Geannuleerd", "Annulé", "Cancelada", "キャンセル", "Anulowano", "已取消", "Zrušeno"],
  stateCompleted: ["Abgeschlossen", "Voltooid", "Terminé", "Completada", "完了", "Ukończono", "已完成", "Dokončeno"],
  fileMovedOrMissing: ["Datei verschoben oder gelöscht", "Bestand verplaatst of ontbreekt", "Fichier déplacé ou manquant", "Archivo movido o no encontrado", "ファイルが移動または削除されました", "Plik przeniesiony lub usunięty", "文件已移动或丢失", "Soubor přesunut nebo chybí"],
  fileDeleted: ["Datei gelöscht", "Bestand verwijderd", "Fichier supprimé", "Archivo eliminado", "ファイルを削除しました", "Plik usunięty", "文件已删除", "Soubor smazán"],
  sizeUnknown: ["Größe unbekannt", "Onbekende grootte", "Taille inconnue", "Tamaño desconocido", "サイズ不明", "Nieznany rozmiar", "大小未知", "Neznámá velikost"],
};

const OK = ["OK", "OK", "OK", "Aceptar", "OK", "OK", "确定", "OK"];

const PROPERTIES = {
  commonDialogs: {
    Alert: ["Hinweis", "Melding", "Alerte", "Alerta", "警告", "Komunikat", "提示", "Upozornění"],
    Confirm: ["Bestätigen", "Bevestigen", "Confirmer", "Confirmar", "確認", "Potwierdź", "确认", "Potvrzení"],
    ConfirmCheck: ["Bestätigen", "Bevestigen", "Confirmer", "Confirmar", "確認", "Potwierdź", "确认", "Potvrzení"],
    Prompt: ["Eingabe", "Invoer", "Saisie", "Entrada", "入力", "Wprowadź", "输入", "Zadání"],
    PromptUsernameAndPassword3: ["Anmeldung erforderlich – %S", "Aanmelding vereist – %S", "Authentification requise – %S", "Autenticación requerida – %S", "認証が必要です – %S", "Wymagane uwierzytelnienie – %S", "需要身份验证 – %S", "Vyžadováno přihlášení – %S"],
    PromptPassword3: ["Passwort erforderlich – %S", "Wachtwoord vereist – %S", "Mot de passe requis – %S", "Contraseña requerida – %S", "パスワードが必要です – %S", "Wymagane hasło – %S", "需要密码 – %S", "Vyžadováno heslo – %S"],
    Select: ["Auswählen", "Selecteren", "Sélectionner", "Seleccionar", "選択", "Wybierz", "选择", "Výběr"],
    OK,
    Cancel: CANCEL,
    Yes: ["&Ja", "&Ja", "&Oui", "&Sí", "はい(&Y)", "&Tak", "是(&Y)", "&Ano"],
    No: ["&Nein", "&Nee", "&Non", "&No", "いいえ(&N)", "&Nie", "否(&N)", "&Ne"],
    Save: ["&Speichern", "&Opslaan", "&Enregistrer", "&Guardar", "保存(&S)", "&Zapisz", "保存(&S)", "&Uložit"],
    Revert: ["&Zurücksetzen", "&Terugzetten", "&Rétablir", "&Revertir", "元に戻す(&R)", "&Przywróć", "还原(&R)", "&Vrátit"],
    DontSave: ["&Nicht speichern", "&Niet opslaan", "&Ne pas enregistrer", "&No guardar", "保存しない(&N)", "&Nie zapisuj", "不保存(&N)", "&Neukládat"],
    ScriptDlgGenericHeading: ["[JavaScript-Anwendung]", "[JavaScript-toepassing]", "[Application JavaScript]", "[Aplicación JavaScript]", "[JavaScript アプリケーション]", "[Aplikacja JavaScript]", "[JavaScript 应用程序]", "[Aplikace JavaScript]"],
    ScriptDlgHeading: ["Die Seite %S meldet:", "De pagina op %S meldt:", "La page %S indique :", "La página %S dice:", "%S のページの内容:", "Strona %S informuje:", "%S 的页面显示：", "Stránka %S hlásí:"],
    ScriptDlgNullPrincipalHeading: ["Diese Seite meldet:", "Deze pagina meldt:", "Cette page indique :", "Esta página dice:", "このページの内容:", "Ta strona informuje:", "此页面显示：", "Tato stránka hlásí:"],
    ScriptDialogLabel: ["Weitere Dialoge dieser Seite verhindern", "Voorkomen dat deze pagina meer dialoogvensters opent", "Empêcher cette page d’ouvrir d’autres boîtes de dialogue", "Evitar que esta página cree más diálogos", "このページによる追加のダイアログ表示を抑止する", "Nie pozwalaj tej stronie otwierać kolejnych okien dialogowych", "阻止此页面创建更多对话框", "Zabránit této stránce ve vytváření dalších dialogů"],
    ScriptDialogLabelNullPrincipal: ["Dieser Seite keine weiteren Meldungen erlauben", "Deze website niet meer toestaan meldingen te tonen", "Ne plus autoriser ce site à afficher des messages", "No permitir que este sitio vuelva a mostrar avisos", "このサイトによる以後のダイアログ表示を許可しない", "Nie pozwalaj tej witrynie wyświetlać kolejnych komunikatów", "不再允许此网站弹出提示", "Nepovolovat tomuto webu zobrazovat další výzvy"],
    ScriptDialogLabelContentPrincipal: ["%S keine weiteren Meldungen erlauben", "%S niet meer toestaan meldingen te tonen", "Ne plus autoriser %S à afficher des messages", "No permitir que %S vuelva a mostrar avisos", "%S による以後のダイアログ表示を許可しない", "Nie pozwalaj witrynie %S wyświetlać kolejnych komunikatów", "不再允许 %S 弹出提示", "Nepovolovat serveru %S zobrazovat další výzvy"],
    EnterLoginForRealm3: ["%2$S verlangt Benutzername und Passwort. Die Seite meldet: „%1$S“", "%2$S vraagt om uw gebruikersnaam en wachtwoord. De website meldt: ‘%1$S’", "%2$S demande un nom d’utilisateur et un mot de passe. Le site indique : « %1$S »", "%2$S solicita su nombre de usuario y contraseña. El sitio dice: «%1$S»", "%2$S がユーザー名とパスワードを求めています。サイトからのメッセージ: “%1$S”", "%2$S prosi o nazwę użytkownika i hasło. Komunikat witryny: „%1$S”", "%2$S 要求输入用户名和密码。网站提示：“%1$S”", "%2$S vyžaduje uživatelské jméno a heslo. Sdělení serveru: „%1$S“"],
    EnterLoginForProxy3: ["Der Proxy %2$S verlangt Benutzername und Passwort. Die Seite meldet: „%1$S“", "De proxy %2$S vraagt om een gebruikersnaam en wachtwoord. De website meldt: ‘%1$S’", "Le proxy %2$S demande un nom d’utilisateur et un mot de passe. Le site indique : « %1$S »", "El proxy %2$S solicita un nombre de usuario y una contraseña. El sitio dice: «%1$S»", "プロキシー %2$S がユーザー名とパスワードを求めています。サイトからのメッセージ: “%1$S”", "Serwer proxy %2$S prosi o nazwę użytkownika i hasło. Komunikat witryny: „%1$S”", "代理 %2$S 要求输入用户名和密码。网站提示：“%1$S”", "Proxy %2$S vyžaduje uživatelské jméno a heslo. Sdělení serveru: „%1$S“"],
    EnterUserPasswordFor2: ["%1$S verlangt Benutzername und Passwort.", "%1$S vraagt om uw gebruikersnaam en wachtwoord.", "%1$S demande un nom d’utilisateur et un mot de passe.", "%1$S solicita su nombre de usuario y contraseña.", "%1$S がユーザー名とパスワードを求めています。", "%1$S prosi o nazwę użytkownika i hasło.", "%1$S 要求输入用户名和密码。", "%1$S vyžaduje uživatelské jméno a heslo."],
    EnterUserPasswordForCrossOrigin2: ["%1$S verlangt Benutzername und Passwort. Achtung: Dein Passwort geht nicht an die Website, die du gerade besuchst!", "%1$S vraagt om uw gebruikersnaam en wachtwoord. Let op: uw wachtwoord wordt niet verzonden naar de website die u nu bezoekt!", "%1$S demande un nom d’utilisateur et un mot de passe. Attention : votre mot de passe ne sera pas envoyé au site que vous visitez actuellement !", "%1$S solicita su nombre de usuario y contraseña. Atención: su contraseña no se enviará al sitio web que está visitando.", "%1$S がユーザー名とパスワードを求めています。警告: パスワードは現在表示しているサイトには送信されません。", "%1$S prosi o nazwę użytkownika i hasło. Uwaga: hasło nie zostanie wysłane do obecnie odwiedzanej witryny!", "%1$S 要求输入用户名和密码。警告：您的密码不会发送到当前访问的网站！", "%1$S vyžaduje uživatelské jméno a heslo. Pozor: heslo nebude odesláno webu, který právě navštěvujete!"],
    EnterPasswordFor: ["Passwort für %1$S auf %2$S eingeben", "Voer het wachtwoord in voor %1$S op %2$S", "Saisissez le mot de passe de %1$S sur %2$S", "Introduzca la contraseña de %1$S en %2$S", "%2$S の %1$S のパスワードを入力してください", "Podaj hasło użytkownika %1$S na %2$S", "输入 %1$S 在 %2$S 上的密码", "Zadejte heslo pro %1$S na %2$S"],
    EnterCredentials: ["Diese Seite bittet dich, dich anzumelden.", "Deze website vraagt u zich aan te melden.", "Ce site vous demande de vous connecter.", "Este sitio le pide que inicie sesión.", "このサイトはログインを求めています。", "Ta witryna prosi o zalogowanie.", "此网站要求您登录。", "Tento web vás žádá o přihlášení."],
    EnterPasswordOnlyFor: ["Diese Seite bittet dich, dich als %S anzumelden.", "Deze website vraagt u zich aan te melden als %S.", "Ce site vous demande de vous connecter en tant que %S.", "Este sitio le pide que inicie sesión como %S.", "このサイトは %S としてのログインを求めています。", "Ta witryna prosi o zalogowanie jako %S.", "此网站要求您以 %S 的身份登录。", "Tento web vás žádá o přihlášení jako %S."],
    EnterCredentialsCrossOrigin: ["Diese Seite bittet dich, dich anzumelden. Achtung: Deine Zugangsdaten gehen an %S, nicht an die Website, die du gerade besuchst.", "Deze website vraagt u zich aan te melden. Let op: uw aanmeldgegevens worden gedeeld met %S, niet met de website die u nu bezoekt.", "Ce site vous demande de vous connecter. Attention : vos identifiants seront transmis à %S et non au site que vous visitez actuellement.", "Este sitio le pide que inicie sesión. Atención: sus datos de acceso se compartirán con %S, no con el sitio web que está visitando.", "このサイトはログインを求めています。警告: ログイン情報は現在表示しているサイトではなく %S と共有されます。", "Ta witryna prosi o zalogowanie. Uwaga: dane logowania zostaną przekazane do %S, a nie do obecnie odwiedzanej witryny.", "此网站要求您登录。警告：您的登录信息将发送给 %S，而不是当前访问的网站。", "Tento web vás žádá o přihlášení. Pozor: přihlašovací údaje budou sdíleny s %S, ne s webem, který právě navštěvujete."],
    SignIn: ["Anmelden", "Aanmelden", "Connexion", "Iniciar sesión", "ログイン", "Zaloguj", "登录", "Přihlásit"],
  },
  dialog: {
    "button-accept": OK,
    "button-cancel": CANCEL,
    "button-help": ["Hilfe", "Help", "Aide", "Ayuda", "ヘルプ", "Pomoc", "帮助", "Nápověda"],
    "button-disclosure": ["Mehr Infos", "Meer info", "Plus d’infos", "Más información", "詳細", "Więcej informacji", "详细信息", "Více informací"],
  },
};

// Sprachen des Betriebssystems. Nicht requestedLocales oder navigator.languages: dort steht fuer Webseiten en-US.
function systemLocales() {
  try {
    const list = Cc["@mozilla.org/intl/ospreferences;1"].getService(Ci.mozIOSPreferences).systemLocales;
    if (list.length) {
      return list;
    }
  } catch (e) {
    console.error(e);
  }
  return Services.locale.requestedLocales;
}

function resolve(pref = Services.prefs.getStringPref("lumen.ui.lang", "de")) {
  const wanted = pref == "auto" ? systemLocales() : [pref];
  for (const tag of wanted) {
    const lang = String(tag).toLowerCase().split("-")[0];
    if (lang == "en" || LANGS.includes(lang)) {
      return lang;
    }
  }
  return "en";
}

const DICTIONARIES = { cs: "cs-CZ", de: "de-DE", nl: "nl", fr: "fr", es: "es-ES", pl: "pl" };

const WEB_LANGUAGES = {
  de: "de-DE, de, en-US, en",
  en: "en-US, en",
  nl: "nl, en-US, en",
  fr: "fr-FR, fr, en-US, en",
  es: "es-ES, es, en-US, en",
  ja: "ja, en-US, en",
  pl: "pl, en-US, en",
  zh: "zh-CN, zh, en-US, en",
  cs: "cs, en-US, en",
};

// Werte, die Lunera beim Start selbst setzt, zaehlen nicht als eingerichtet.
const FRESH = "lumen.profile.fresh";
const OWN_PREFS = ["lumen.spaces.", "lumen.spacesettings.", "lumen.lock.", "lumen.vault.", "lumen.safety.", "lumen.ui.lang"];

export const LuneraStrings = {
  _new: null,

  // Steht einmal fest, bevor Lunera beim ersten Start etwas schreibt, und gilt bis zur Einfuehrung.
  isNewProfile() {
    if (this._new === null) {
      const { prefs } = Services;
      this._new =
        !prefs.getBoolPref("lumen.onboarded", false) &&
        (prefs.getBoolPref(FRESH, false) ||
          !prefs
            .getChildList("lumen.")
            .some(name => prefs.prefHasUserValue(name) && !OWN_PREFS.some(own => name.startsWith(own))));
      if (this._new) {
        prefs.setBoolPref(FRESH, true);
      }
    }
    return this._new;
  },

  onboarded() {
    Services.prefs.setBoolPref("lumen.onboarded", true);
    Services.prefs.clearUserPref(FRESH);
  },

  // Neues Profil: Sprache aus dem Installer (defaults/pref/lunera-installer.js), sonst die des Rechners.
  chooseFirstLanguage() {
    if (Services.prefs.prefHasUserValue("lumen.ui.lang") || !this.isNewProfile()) {
      return;
    }
    const chosen = Services.prefs.getStringPref("lumen.installer.lang", "");
    Services.prefs.setStringPref("lumen.ui.lang", chosen in WEB_LANGUAGES ? chosen : "auto");
    this.setWebLanguages();
  },

  setWebLanguages() {
    Services.prefs.setStringPref("intl.accept_languages", WEB_LANGUAGES[resolve()]);
  },

  language() {
    return resolve();
  },

  languageTag() {
    const lang = resolve();
    return { en: "en-US", zh: "zh-CN" }[lang] ?? lang;
  },

  // Nur die Vorgabe, eine eigene Wahl hat Vorrang. Gecko liest die Vorgabe als Adresse einer .properties-Datei
  setDictionary() {
    const dictionary = DICTIONARIES[resolve()] ?? "en-US";
    Services.prefs
      .getDefaultBranch("")
      .setStringPref("spellchecker.dictionary", `data:text/plain,spellchecker.dictionary=${dictionary}`);
  },

  // Ohne Woerterbuch der eingestellten Sprache waere jeder Text rot unterringelt
  setSpellcheck() {
    const list = Cc["@mozilla.org/spellchecker/engine;1"]
      .getService(Ci.mozISpellCheckingEngine)
      .getDictionaryList();
    const has =
      Services.prefs.prefHasUserValue("spellchecker.dictionary") ||
      list.some(tag => tag.toLowerCase().split(/[-_]/)[0] == resolve());
    Services.prefs.getDefaultBranch("").setIntPref("layout.spellcheckDefault", has ? 1 : 0);
  },

  dateLocale() {
    const lang = resolve();
    const [region] = Cc["@mozilla.org/intl/ospreferences;1"].getService(Ci.mozIOSPreferences).regionalPrefsLocales;
    if (region?.toLowerCase().split("-")[0] == lang) {
      return region;
    }
    return lang == "en" ? "en-GB" : WEB_LANGUAGES[lang].split(",")[0];
  },

  _started: false,
  _lang: null,

  init() {
    if (this._started) {
      return;
    }
    this._started = true;
    this.isNewProfile();
    ChromeUtils.idleDispatch(() => this.setSpellcheck());
    Services.obs.addObserver(() => this.setSpellcheck(), "spellcheck-dictionary-update");
    Services.prefs.addObserver("spellchecker.dictionary", () => this.setSpellcheck());
    this.chooseFirstLanguage();
    if (
      Services.prefs.getStringPref("lumen.ui.lang", "") == "auto" &&
      !Services.prefs.prefHasUserValue("intl.accept_languages")
    ) {
      this.setWebLanguages();
    }
    this.setDictionary();
    Services.prefs.addObserver("lumen.ui.lang", () => {
      this.setDictionary();
      this.setSpellcheck();
      if (this.apply()) {
        Services.obs.notifyObservers(null, "startupcache-invalidate");
        for (const win of Services.wm.getEnumerator("navigator:browser")) {
          Object.defineProperty(win, "gBrowserBundle", {
            value: Services.strings.createBundle("chrome://browser/locale/browser.properties"),
            configurable: true,
            writable: true,
          });
        }
        Services.obs.notifyObservers(null, "intl:app-locales-changed");
        Services.ppmm.loadProcessScript("chrome://browser/content/lunera-l10n/process.js", false);
      }
    });
    this.apply();
  },

  // Sprache der Oberflaeche; "auto" folgt dem Betriebssystem
  get lang() {
    return resolve();
  },

  get systemLang() {
    return resolve("auto");
  },

  word(name) {
    const list = { downloads: DOWNLOADS, close: CLOSE }[name];
    const index = LANGS.indexOf(resolve());
    return index >= 0 ? list[index] : { downloads: "Downloads", close: "Close" }[name];
  },

  bundle(name, original) {
    const table = PROPERTIES[name];
    const pick = key => {
      const index = LANGS.indexOf(resolve());
      return index >= 0 && table[key] ? table[key][index] : null;
    };
    return {
      GetStringFromName(key) {
        return pick(key) ?? original.GetStringFromName(key);
      },
      formatStringFromName(key, params = []) {
        const text = pick(key);
        if (text === null) {
          return original.formatStringFromName(key, params);
        }
        let next = 0;
        return text.replace(/%(?:(\d+)\$)?S/g, (all, n) => params[n ? n - 1 : next++] ?? "");
      },
    };
  },

  downloadStates() {
    const index = LANGS.indexOf(resolve());
    const out = {};
    if (index >= 0) {
      for (const [name, list] of Object.entries(DOWNLOAD_STATES)) {
        out[name] = list[index];
      }
    }
    return out;
  },

  own(text) {
    const lang = resolve();
    if (lang == "en" || !LANGS.includes(lang)) {
      return text;
    }
    if (this._ownLang != lang) {
      this._ownLang = lang;
      try {
        this._own = JSON.parse(
          Cu.readUTF8URI(Services.io.newURI(`chrome://browser/content/lunera-l10n/${lang}/own.json`))
        );
      } catch (e) {
        this._own = {};
      }
    }
    return this._own[text] || text;
  },

  // Eine Umleitung auf eine fehlende Datei laesst den Hauptprozess endlos wachsen
  _propsFor(lang) {
    try {
      const uri = Cc["@mozilla.org/chrome/chrome-registry;1"]
        .getService(Ci.nsIChromeRegistry)
        .convertChromeURL(Services.io.newURI(`chrome://browser/content/lunera-l10n/${lang}/props/`));
      const names =
        uri instanceof Ci.nsIFileURL
          ? uri.file.directoryEntries
          : Cc["@mozilla.org/addons/addon-manager-startup;1"]
              .getService(Ci.amIAddonManagerStartup)
              .enumerateJARSubtree(uri);
      return new Set(Array.from(names, entry => entry.leafName ?? entry.split("/").at(-1)));
    } catch (e) {
      console.error(e);
      return new Set();
    }
  },

  apply() {
    const lang = resolve();
    if (lang == this._lang) {
      return false;
    }
    this._lang = lang;
    const registry = L10nRegistry.getInstance();
    const old = registry.getSourceNames().filter(name => name.startsWith(SOURCE));
    if (old.length) {
      registry.removeSources(old);
    }
    this._chrome?.destruct();
    this._chrome = null;
    const props = LANGS.includes(lang) ? this._propsFor(lang) : new Set();
    if (props.size) {
      this._chrome = Cc["@mozilla.org/addons/addon-manager-startup;1"]
        .getService(Ci.amIAddonManagerStartup)
        .registerChrome(
          Services.io.newFileURI(Services.dirsvc.get("GreD", Ci.nsIFile)),
          OVERRIDES.filter(([, file]) => props.has(file)).map(([url, file]) => ["override", url, `chrome://browser/content/lunera-l10n/${lang}/props/${file}`])
        );
    }
    Services.strings.flushBundles();
    if (LANGS.includes(lang)) {
      const pre = `chrome://browser/content/lunera-l10n/${lang}/`;
      registry.registerSources([
        new L10nFileSource(SOURCE + lang, "app", Services.locale.packagedLocales, pre, {}, PATHS.map(path => pre + path)),
      ]);
    }
    return true;
  },
};
