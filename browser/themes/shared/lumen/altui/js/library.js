/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

"use strict";

const lazy = {};
ChromeUtils.defineESModuleGetters(lazy, {
  BookmarkHTMLUtils: "resource://gre/modules/BookmarkHTMLUtils.sys.mjs",
  BookmarkJSONUtils: "resource://gre/modules/BookmarkJSONUtils.sys.mjs",
  DownloadHistory: "resource://gre/modules/DownloadHistory.sys.mjs",
  Downloads: "resource://gre/modules/Downloads.sys.mjs",
  DownloadsCommon:
    "moz-src:///browser/components/downloads/DownloadsCommon.sys.mjs",
  FileUtils: "resource://gre/modules/FileUtils.sys.mjs",
  MigrationUtils: "resource:///modules/MigrationUtils.sys.mjs",
  PlacesBackups: "resource://gre/modules/PlacesBackups.sys.mjs",
  PlacesTransactions: "resource://gre/modules/PlacesTransactions.sys.mjs",
  PlacesUtils: "resource://gre/modules/PlacesUtils.sys.mjs",
  PrivateBrowsingUtils: "resource://gre/modules/PrivateBrowsingUtils.sys.mjs",
  Sanitizer: "resource:///modules/Sanitizer.sys.mjs",
});

// Reihenfolge: de, en, nl, fr, es, ja, pl, zh, cs
const LANGS = ["de", "en", "nl", "fr", "es", "ja", "pl", "zh", "cs"];
const TEXT = {
  library: ["Bibliothek", "Library", "Bibliotheek", "Bibliothèque", "Biblioteca", "ライブラリ", "Biblioteka", "资料库", "Knihovna"],
  history: ["Verlauf", "History", "Geschiedenis", "Historique", "Historial", "履歴", "Historia", "历史记录", "Historie"],
  bookmarks: ["Lesezeichen", "Bookmarks", "Bladwijzers", "Marque-pages", "Marcadores", "ブックマーク", "Zakładki", "书签", "Záložky"],
  downloads: ["Downloads", "Downloads", "Downloads", "Téléchargements", "Descargas", "ダウンロード", "Pobrane", "下载", "Stahování"],
  searchHistory: ["Verlauf durchsuchen", "Search history", "Geschiedenis doorzoeken", "Rechercher dans l’historique", "Buscar en el historial", "履歴を検索", "Szukaj w historii", "搜索历史记录", "Hledat v historii"],
  searchBookmarks: ["Lesezeichen durchsuchen", "Search bookmarks", "Bladwijzers doorzoeken", "Rechercher dans les marque-pages", "Buscar en marcadores", "ブックマークを検索", "Szukaj w zakładkach", "搜索书签", "Hledat v záložkách"],
  searchDownloads: ["Downloads durchsuchen", "Search downloads", "Downloads doorzoeken", "Rechercher dans les téléchargements", "Buscar en descargas", "ダウンロードを検索", "Szukaj w pobranych", "搜索下载", "Hledat ve stahování"],
  today: ["Heute", "Today", "Vandaag", "Aujourd’hui", "Hoy", "今日", "Dzisiaj", "今天", "Dnes"],
  yesterday: ["Gestern", "Yesterday", "Gisteren", "Hier", "Ayer", "昨日", "Wczoraj", "昨天", "Včera"],
  sort: ["Sortieren", "Sort", "Sorteren", "Trier", "Ordenar", "並べ替え", "Sortuj", "排序", "Řadit"],
  sortTime: ["Nach Zeit", "By time", "Op tijd", "Par date", "Por fecha", "日時順", "Według czasu", "按时间", "Podle času"],
  sortName: ["Nach Name", "By name", "Op naam", "Par nom", "Por nombre", "名前順", "Według nazwy", "按名称", "Podle názvu"],
  sortVisits: ["Nach Besuchen", "By visits", "Op bezoeken", "Par visites", "Por visitas", "訪問回数順", "Według odwiedzin", "按访问次数", "Podle návštěv"],
  sortOwn: ["Eigene Reihenfolge", "Own order", "Eigen volgorde", "Ordre personnel", "Orden propio", "独自の順序", "Własna kolejność", "自定义顺序", "Vlastní pořadí"],
  sortAdded: ["Zuletzt hinzugefügt", "Recently added", "Laatst toegevoegd", "Ajoutés récemment", "Añadidos recientemente", "最近追加した順", "Ostatnio dodane", "最近添加", "Naposledy přidané"],
  clearHistory: ["Verlauf löschen …", "Clear history …", "Geschiedenis wissen …", "Effacer l’historique …", "Borrar historial …", "履歴を消去…", "Wyczyść historię …", "清除历史记录…", "Vymazat historii …"],
  clearDownloads: ["Liste leeren", "Clear list", "Lijst wissen", "Vider la liste", "Vaciar lista", "リストを消去", "Wyczyść listę", "清空列表", "Vymazat seznam"],
  emptyHistory: ["Noch kein Verlauf.", "No history yet.", "Nog geen geschiedenis.", "Pas encore d’historique.", "Aún no hay historial.", "履歴はまだありません。", "Brak historii.", "暂无历史记录。", "Zatím žádná historie."],
  emptyBookmarks: ["Dieser Ordner ist leer.", "This folder is empty.", "Deze map is leeg.", "Ce dossier est vide.", "Esta carpeta está vacía.", "このフォルダーは空です。", "Ten folder jest pusty.", "此文件夹为空。", "Tato složka je prázdná."],
  emptyDownloads: ["Noch keine Downloads.", "No downloads yet.", "Nog geen downloads.", "Aucun téléchargement pour l’instant.", "Aún no hay descargas.", "ダウンロードはまだありません。", "Brak pobranych plików.", "暂无下载。", "Zatím žádná stahování."],
  noResults: ["Keine Treffer für „$1“.", "No results for “$1”.", "Geen resultaten voor ‘$1’.", "Aucun résultat pour « $1 ».", "Sin resultados para «$1».", "「$1」に一致する項目はありません。", "Brak wyników dla „$1”.", "没有与“$1”匹配的结果。", "Žádné výsledky pro „$1“."],
  open: ["Öffnen", "Open", "Openen", "Ouvrir", "Abrir", "開く", "Otwórz", "打开", "Otevřít"],
  openNewTab: ["In neuem Tab öffnen", "Open in new tab", "Openen in nieuw tabblad", "Ouvrir dans un nouvel onglet", "Abrir en pestaña nueva", "新しいタブで開く", "Otwórz w nowej karcie", "在新标签页中打开", "Otevřít v novém panelu"],
  delete: ["Löschen", "Delete", "Verwijderen", "Supprimer", "Eliminar", "削除", "Usuń", "删除", "Smazat"],
  edit: ["Bearbeiten", "Edit", "Bewerken", "Modifier", "Editar", "編集", "Edytuj", "编辑", "Upravit"],
  save: ["Speichern", "Save", "Opslaan", "Enregistrer", "Guardar", "保存", "Zapisz", "保存", "Uložit"],
  cancel: ["Abbrechen", "Cancel", "Annuleren", "Annuler", "Cancelar", "キャンセル", "Anuluj", "取消", "Zrušit"],
  selected: ["$1 ausgewählt", "$1 selected", "$1 geselecteerd", "$1 sélectionné(s)", "$1 seleccionados", "$1 件を選択中", "Zaznaczono: $1", "已选择 $1 项", "Vybráno: $1"],
  name: ["Name", "Name", "Naam", "Nom", "Nombre", "名前", "Nazwa", "名称", "Název"],
  address: ["Adresse", "Address", "Adres", "Adresse", "Dirección", "アドレス", "Adres", "地址", "Adresa"],
  tags: ["Schlagwörter", "Tags", "Labels", "Étiquettes", "Etiquetas", "タグ", "Etykiety", "标签", "Štítky"],
  tagsHint: ["Mit Komma trennen", "Separate with commas", "Scheid met komma’s", "Séparer par des virgules", "Separar con comas", "カンマで区切る", "Oddziel przecinkami", "用逗号分隔", "Oddělte čárkami"],
  newBookmark: ["Neues Lesezeichen", "New bookmark", "Nieuwe bladwijzer", "Nouveau marque-page", "Nuevo marcador", "新しいブックマーク", "Nowa zakładka", "新建书签", "Nová záložka"],
  newFolder: ["Neuer Ordner", "New folder", "Nieuwe map", "Nouveau dossier", "Nueva carpeta", "新しいフォルダー", "Nowy folder", "新建文件夹", "Nová složka"],
  undo: ["Rückgängig", "Undo", "Ongedaan maken", "Annuler l’action", "Deshacer", "元に戻す", "Cofnij", "撤销", "Zpět"],
  redo: ["Wiederholen", "Redo", "Opnieuw", "Rétablir", "Rehacer", "やり直す", "Ponów", "重做", "Znovu"],
  more: ["Mehr", "More", "Meer", "Plus", "Más", "その他", "Więcej", "更多", "Více"],
  sortFolder: ["Diesen Ordner nach Name ordnen", "Sort this folder by name", "Deze map op naam sorteren", "Trier ce dossier par nom", "Ordenar esta carpeta por nombre", "このフォルダーを名前順に並べ替え", "Sortuj ten folder według nazwy", "按名称排序此文件夹", "Seřadit tuto složku podle názvu"],
  importHtml: ["Aus Datei importieren …", "Import from file …", "Importeren uit bestand …", "Importer depuis un fichier …", "Importar desde archivo …", "ファイルからインポート…", "Importuj z pliku …", "从文件导入…", "Importovat ze souboru …"],
  exportHtml: ["In Datei exportieren …", "Export to file …", "Exporteren naar bestand …", "Exporter vers un fichier …", "Exportar a archivo …", "ファイルにエクスポート…", "Eksportuj do pliku …", "导出到文件…", "Exportovat do souboru …"],
  backup: ["Sicherung erstellen …", "Create backup …", "Reservekopie maken …", "Créer une sauvegarde …", "Crear copia de seguridad …", "バックアップを作成…", "Utwórz kopię zapasową …", "创建备份…", "Vytvořit zálohu …"],
  restore: ["Sicherung wiederherstellen …", "Restore backup …", "Reservekopie terugzetten …", "Restaurer une sauvegarde …", "Restaurar copia de seguridad …", "バックアップを復元…", "Przywróć kopię zapasową …", "恢复备份…", "Obnovit zálohu …"],
  restoreConfirm: ["Alle jetzigen Lesezeichen werden durch die Sicherung ersetzt. Fortfahren?", "All current bookmarks will be replaced by the backup. Continue?", "Alle huidige bladwijzers worden door de reservekopie vervangen. Doorgaan?", "Tous les marque-pages actuels seront remplacés par la sauvegarde. Continuer ?", "Todos los marcadores actuales se sustituirán por la copia. ¿Continuar?", "現在のブックマークはすべてバックアップに置き換えられます。続けますか？", "Wszystkie obecne zakładki zostaną zastąpione kopią. Kontynuować?", "当前所有书签将被备份替换。要继续吗？", "Všechny současné záložky budou nahrazeny zálohou. Pokračovat?"],
  restoreError: ["Die Datei ist keine gültige Sicherung.", "The file is not a valid backup.", "Het bestand is geen geldige reservekopie.", "Le fichier n’est pas une sauvegarde valide.", "El archivo no es una copia válida.", "このファイルは有効なバックアップではありません。", "Plik nie jest prawidłową kopią zapasową.", "该文件不是有效的备份。", "Soubor není platná záloha."],
  importBrowser: ["Aus anderem Browser importieren …", "Import from another browser …", "Importeren uit andere browser …", "Importer depuis un autre navigateur …", "Importar desde otro navegador …", "他のブラウザーからインポート…", "Importuj z innej przeglądarki …", "从其他浏览器导入…", "Importovat z jiného prohlížeče …"],
  classic: ["Klassische Ansicht", "Classic view", "Klassieke weergave", "Vue classique", "Vista clásica", "クラシック表示", "Widok klasyczny", "经典视图", "Klasické zobrazení"],
  toolbar: ["Lesezeichen-Symbolleiste", "Bookmarks toolbar", "Bladwijzerwerkbalk", "Barre personnelle", "Barra de marcadores", "ブックマークツールバー", "Pasek zakładek", "书签工具栏", "Lišta záložek"],
  menu: ["Lesezeichen-Menü", "Bookmarks menu", "Bladwijzermenu", "Menu des marque-pages", "Menú de marcadores", "ブックマークメニュー", "Menu zakładek", "书签菜单", "Nabídka záložek"],
  other: ["Weitere Lesezeichen", "Other bookmarks", "Andere bladwijzers", "Autres marque-pages", "Otros marcadores", "他のブックマーク", "Pozostałe zakładki", "其他书签", "Ostatní záložky"],
  mobile: ["Mobile Lesezeichen", "Mobile bookmarks", "Mobiele bladwijzers", "Marque-pages mobiles", "Marcadores del móvil", "モバイルのブックマーク", "Zakładki z telefonu", "移动设备书签", "Záložky z mobilu"],
  untitled: ["Ohne Titel", "Untitled", "Zonder titel", "Sans titre", "Sin título", "タイトルなし", "Bez tytułu", "无标题", "Bez názvu"],
  showFolder: ["Im Ordner zeigen", "Show in folder", "Tonen in map", "Afficher dans le dossier", "Mostrar en carpeta", "フォルダーで表示", "Pokaż w folderze", "在文件夹中显示", "Zobrazit ve složce"],
  copyLink: ["Adresse kopieren", "Copy address", "Adres kopiëren", "Copier l’adresse", "Copiar dirección", "アドレスをコピー", "Kopiuj adres", "复制地址", "Kopírovat adresu"],
  retry: ["Erneut versuchen", "Try again", "Opnieuw proberen", "Réessayer", "Reintentar", "再試行", "Spróbuj ponownie", "重试", "Zkusit znovu"],
  removeFromList: ["Aus Liste entfernen", "Remove from list", "Uit lijst verwijderen", "Retirer de la liste", "Quitar de la lista", "リストから削除", "Usuń z listy", "从列表中移除", "Odebrat ze seznamu"],
  stFailed: ["Fehlgeschlagen", "Failed", "Mislukt", "Échec", "Error", "失敗", "Niepowodzenie", "失败", "Selhalo"],
  stCanceled: ["Abgebrochen", "Canceled", "Geannuleerd", "Annulé", "Cancelada", "キャンセル済み", "Anulowano", "已取消", "Zrušeno"],
  stMissing: ["Datei verschoben oder gelöscht", "File moved or deleted", "Bestand verplaatst of verwijderd", "Fichier déplacé ou supprimé", "Archivo movido o eliminado", "ファイルは移動または削除されました", "Plik przeniesiony lub usunięty", "文件已移动或删除", "Soubor přesunut nebo smazán"],
  copied: ["Adresse kopiert", "Address copied", "Adres gekopieerd", "Adresse copiée", "Dirección copiada", "アドレスをコピーしました", "Skopiowano adres", "已复制地址", "Adresa zkopírována"],
  deleted: ["$1 gelöscht", "$1 deleted", "$1 verwijderd", "$1 supprimé(s)", "$1 eliminados", "$1 件を削除しました", "Usunięto: $1", "已删除 $1 项", "Smazáno: $1"],
  visits: ["$1× besucht", "visited $1×", "$1× bezocht", "visité $1×", "visitado $1×", "訪問 $1 回", "odwiedzono $1×", "访问 $1 次", "navštíveno $1×"],
  blockedUrl: ["Diese Adresse lässt sich hier nicht öffnen.", "This address cannot be opened here.", "Dit adres kan hier niet worden geopend.", "Cette adresse ne peut pas être ouverte ici.", "Esta dirección no se puede abrir aquí.", "このアドレスはここでは開けません。", "Tego adresu nie można tutaj otworzyć.", "无法在此处打开该地址。", "Tuto adresu zde nelze otevřít."],
  badUrl: ["Bitte eine gültige Adresse eingeben.", "Please enter a valid address.", "Voer een geldig adres in.", "Veuillez saisir une adresse valide.", "Introduce una dirección válida.", "有効なアドレスを入力してください。", "Wpisz prawidłowy adres.", "请输入有效的地址。", "Zadejte platnou adresu."],
};

const VIEWS = ["history", "bookmarks", "downloads"];
const PAGE = 200;
const $ = id => document.getElementById(id);
const topWin = window.browsingContext.topChromeWindow;

let lang = "de";
const state = {
  view: "history",
  q: "",
  sort: { history: "time", bookmarks: "own", downloads: "time" },
  folder: null,
  items: [],
  sel: new Set(),
  anchor: null,
  more: false,
  token: 0,
};

function resolveLang() {
  lang = ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs").LuneraStrings.lang;
  document.documentElement.lang = lang;
}

function t(key, arg) {
  const s = TEXT[key]?.[LANGS.indexOf(lang)] ?? TEXT[key]?.[1] ?? key;
  return arg === undefined ? s : s.replace("$1", () => String(arg));
}

const plain = key => t(key).replace(/\s*…$/, "");

function el(tag, props = {}, ...kids) {
  const node = document.createElement(tag);
  for (const [k, v] of Object.entries(props)) {
    if (k == "class") {
      node.className = v;
    } else if (k == "text") {
      node.textContent = v;
    } else if (k in node && k != "list") {
      node[k] = v;
    } else {
      node.setAttribute(k, v);
    }
  }
  node.append(...kids.filter(k => k != null));
  return node;
}

const ico = name => el("span", { class: "ico ico-" + name });

// ------------------------------------------------------------------ Zeit und Groesse

function dayKey(ms) {
  const d = new Date(ms);
  return d.getFullYear() * 10000 + d.getMonth() * 100 + d.getDate();
}

function dayLabel(ms) {
  const now = new Date();
  const key = dayKey(ms);
  if (key == dayKey(now.getTime())) {
    return t("today");
  }
  const y = new Date(now.getFullYear(), now.getMonth(), now.getDate() - 1);
  if (key == dayKey(y.getTime())) {
    return t("yesterday");
  }
  const d = new Date(ms);
  const opts = { weekday: "long", day: "numeric", month: "long" };
  if (d.getFullYear() != now.getFullYear()) {
    opts.year = "numeric";
  }
  return new Intl.DateTimeFormat(lang, opts).format(d);
}

const clock = ms =>
  new Intl.DateTimeFormat(lang, { hour: "2-digit", minute: "2-digit" }).format(new Date(ms));

function size(bytes) {
  if (!(bytes >= 0)) {
    return "";
  }
  const units = ["B", "KB", "MB", "GB", "TB"];
  let i = 0;
  let n = bytes;
  while (n >= 1000 && i < units.length - 1) {
    n /= 1024;
    i++;
  }
  return (
    new Intl.NumberFormat(lang, { maximumFractionDigits: i && n < 100 ? 1 : 0 }).format(n) +
    " " +
    units[i]
  );
}

function host(url) {
  try {
    const u = new URL(url);
    return u.host || u.protocol.replace(/:$/, "");
  } catch {
    return "";
  }
}

// ------------------------------------------------------------------ Hinweis und Menue

let toastTimer = 0;
function toast(text, action = null) {
  const box = $("toast");
  box.replaceChildren(text);
  if (action) {
    box.append(
      el("button", {
        type: "button",
        text: action.label,
        onclick: () => {
          box.hidden = true;
          action.run();
        },
      })
    );
  }
  box.hidden = false;
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => (box.hidden = true), action ? 6000 : 2600);
}

function closeMenu() {
  $("menu").hidden = true;
  $("menu").replaceChildren();
}

function openMenu(anchor, entries, point = null) {
  const menu = $("menu");
  menu.replaceChildren(
    ...entries.map(e =>
      e
        ? el("button", {
            type: "button",
            role: "menuitem",
            text: e.label,
            onclick: () => {
              closeMenu();
              e.run();
            },
          })
        : el("hr")
    )
  );
  menu.hidden = false;
  const r = point
    ? { left: point.x, right: point.x, bottom: point.y, top: point.y }
    : anchor.getBoundingClientRect();
  const w = menu.offsetWidth;
  const h = menu.offsetHeight;
  const left = Math.max(8, Math.min(point ? r.left : r.right - w, innerWidth - w - 8));
  const top = r.bottom + 4 + h > innerHeight - 8 ? Math.max(8, r.top - h - 4) : r.bottom + 4;
  menu.style.left = left + "px";
  menu.style.top = top + "px";
  menu.querySelector("button")?.focus();
}

// ------------------------------------------------------------------ Oeffnen

function openUrl(url, where = "current") {
  let scheme = "";
  try {
    scheme = Services.io.extractScheme(url);
  } catch {}
  if (!scheme || scheme == "javascript" || scheme == "data") {
    toast(t("blockedUrl"));
    return;
  }
  topWin.openTrustedLinkIn(url, where);
}

function whereFor(e) {
  if (e.button == 1 || e.ctrlKey || e.metaKey) {
    return "tabshifted";
  }
  return e.shiftKey ? "window" : "current";
}

// ------------------------------------------------------------------ Verlauf

const History = {
  offset: 0,

  async load(reset = true) {
    const token = state.token;
    if (reset) {
      this.offset = 0;
    }
    const sort = state.sort.history;
    const order =
      sort == "name"
        ? "COALESCE(NULLIF(h.title, ''), h.url) COLLATE NOCASE ASC"
        : sort == "visits"
          ? "h.visit_count DESC, h.last_visit_date DESC"
          : "h.last_visit_date DESC";
    const params = { limit: PAGE + 1, offset: this.offset };
    let where = "h.hidden = 0 AND h.last_visit_date NOT NULL";
    if (state.q) {
      where += " AND (h.title LIKE :q ESCAPE '/' OR h.url LIKE :q ESCAPE '/')";
      params.q = "%" + state.q.replace(/[%_/]/g, "/$&") + "%";
    }
    const db = await lazy.PlacesUtils.promiseDBConnection();
    const rows = await db.executeCached(
      `SELECT h.url, h.title, h.visit_count, h.last_visit_date FROM moz_places h
       WHERE ${where} ORDER BY ${order} LIMIT :limit OFFSET :offset`,
      params
    );
    if (token != state.token) {
      return null;
    }
    const items = rows.slice(0, PAGE).map(r => {
      const url = r.getResultByName("url");
      const time = r.getResultByName("last_visit_date") / 1000;
      const visits = r.getResultByName("visit_count");
      return {
        id: url,
        kind: "page",
        url,
        title: r.getResultByName("title") || url,
        sub: host(url),
        meta: sort == "visits" ? t("visits", visits) : clock(time),
        day: sort == "time" ? time : null,
        icon: "page-icon:" + url,
      };
    });
    this.offset += items.length;
    state.more = rows.length > PAGE;
    return items;
  },

  actions() {
    return [
      { name: "tab", icon: "external", label: t("openNewTab") },
      { name: "delete", icon: "trash", label: t("delete") },
    ];
  },

  async remove(items) {
    await lazy.PlacesUtils.history.remove(items.map(i => i.url));
  },

  tools() {
    return [
      el("button", {
        type: "button",
        class: "btn",
        text: t("clearHistory"),
        onclick: () => lazy.Sanitizer.showUI(topWin),
      }),
    ];
  },

  menu() {
    return [];
  },

  sorts: ["time", "name", "visits"],
  empty: "emptyHistory",
  classic: "History",
};

// ------------------------------------------------------------------ Lesezeichen

const Bookmarks = {
  byGuid: new Map(),
  parent: new Map(),
  roots: [],
  editing: null,

  rootName(guid) {
    const B = lazy.PlacesUtils.bookmarks;
    return {
      [B.toolbarGuid]: t("toolbar"),
      [B.menuGuid]: t("menu"),
      [B.unfiledGuid]: t("other"),
      [B.mobileGuid]: t("mobile"),
    }[guid];
  },

  titleOf(node) {
    return this.rootName(node.guid) || node.title || (node.uri ? node.uri : t("untitled"));
  },

  isFolder: node => node.type == "text/x-moz-place-container",
  isPage: node => node.type == "text/x-moz-place",

  async readTree() {
    const B = lazy.PlacesUtils.bookmarks;
    const tree = await lazy.PlacesUtils.promiseBookmarksTree(B.rootGuid);
    this.byGuid.clear();
    this.parent.clear();
    const walk = (node, parent) => {
      this.byGuid.set(node.guid, node);
      if (parent) {
        this.parent.set(node.guid, parent.guid);
      }
      for (const kid of node.children || []) {
        walk(kid, node);
      }
    };
    walk(tree, null);
    const order = [B.toolbarGuid, B.menuGuid, B.unfiledGuid, B.mobileGuid];
    this.roots = order
      .map(g => this.byGuid.get(g))
      .filter(n => n && (n.guid != B.mobileGuid || n.children?.length));
  },

  path(guid) {
    const out = [];
    for (let g = guid; g && this.byGuid.has(g); g = this.parent.get(g)) {
      if (g == lazy.PlacesUtils.bookmarks.rootGuid) {
        break;
      }
      out.unshift(this.byGuid.get(g));
    }
    return out;
  },

  toItem(node, withPath = false) {
    if (this.isFolder(node)) {
      const count = (node.children || []).filter(k => !k.type.endsWith("separator")).length;
      return {
        id: node.guid,
        kind: "folder",
        title: this.titleOf(node),
        meta: String(count),
        root: !!this.rootName(node.guid),
        node,
      };
    }
    const tags = node.tags ? node.tags.split(",").map(s => "#" + s.trim()).join(" ") : "";
    const where = withPath
      ? this.path(this.parent.get(node.guid)).map(n => this.titleOf(n)).join(" › ")
      : "";
    return {
      id: node.guid,
      kind: "page",
      url: node.uri,
      title: node.title || node.uri,
      sub: [host(node.uri), tags, where].filter(Boolean).join("  ·  "),
      icon: "page-icon:" + node.uri,
      node,
    };
  },

  async load() {
    const token = state.token;
    await this.readTree();
    if (token != state.token) {
      return null;
    }
    state.more = false;
    if (state.folder && !this.byGuid.has(state.folder)) {
      state.folder = null;
    }
    if (state.q) {
      const q = state.q.toLowerCase();
      const hits = [];
      for (const node of this.byGuid.values()) {
        if (
          this.isPage(node) &&
          [node.title, node.uri, node.tags].some(s => s && s.toLowerCase().includes(q))
        ) {
          hits.push(node);
        }
      }
      return this.sorted(hits).map(n => this.toItem(n, true));
    }
    if (!state.folder) {
      return this.roots.map(n => this.toItem(n));
    }
    const kids = (this.byGuid.get(state.folder).children || []).filter(
      k => this.isFolder(k) || this.isPage(k)
    );
    return this.sorted(kids).map(n => this.toItem(n));
  },

  sorted(nodes) {
    const sort = state.sort.bookmarks;
    if (sort == "name") {
      const name = n => this.titleOf(n).toLowerCase();
      return [...nodes].sort(
        (a, b) =>
          this.isFolder(b) - this.isFolder(a) || name(a).localeCompare(name(b), lang)
      );
    }
    if (sort == "added") {
      return [...nodes].sort((a, b) => (b.dateAdded || 0) - (a.dateAdded || 0));
    }
    return nodes;
  },

  actions(item) {
    if (item.root) {
      return [];
    }
    const out = [
      { name: "edit", icon: "edit", label: t("edit") },
      { name: "delete", icon: "trash", label: t("delete") },
    ];
    if (item.kind == "page") {
      out.unshift({ name: "tab", icon: "external", label: t("openNewTab") });
    }
    return out;
  },

  async remove(items) {
    const guids = items.filter(i => !i.root).map(i => i.id);
    if (guids.length) {
      await lazy.PlacesTransactions.Remove({ guids }).transact();
    }
  },

  fixUrl(text) {
    const raw = text.trim();
    for (const candidate of [raw, "https://" + raw]) {
      try {
        const u = new URL(candidate);
        if (u.protocol != "javascript:" && u.protocol != "data:" && (u.host || u.pathname)) {
          return u.href;
        }
      } catch {}
    }
    return null;
  },

  // Bearbeiten in der Zeile; ohne item ein neuer Eintrag (kind: "page" oder "folder")
  editor(item, kind = item?.kind) {
    const isNew = !item;
    const field = (key, value, hint) => {
      const input = el("input", { type: "text", value: value || "", spellcheck: false });
      if (hint) {
        input.placeholder = hint;
      }
      return [el("label", { text: t(key) }), input];
    };
    const [nameL, name] = field("name", item?.node.title);
    const parts = [nameL, name];
    let url = null;
    let tags = null;
    if (kind == "page") {
      let urlL, tagsL;
      [urlL, url] = field("address", item?.node.uri);
      [tagsL, tags] = field("tags", item?.node.tags?.split(",").join(", "), t("tagsHint"));
      parts.push(urlL, url, tagsL, tags);
    }
    const close = () => {
      this.editing = null;
      render();
    };
    const save = async () => {
      const title = name.value.trim();
      const href = url ? this.fixUrl(url.value) : null;
      if (url && !href) {
        url.setAttribute("aria-invalid", "true");
        url.focus();
        toast(t("badUrl"));
        return;
      }
      const want = tags
        ? [...new Set(tags.value.split(",").map(s => s.trim()).filter(Boolean))]
        : [];
      const PT = lazy.PlacesTransactions;
      const parentGuid = state.folder || lazy.PlacesUtils.bookmarks.unfiledGuid;
      const txns = [];
      if (isNew && kind == "folder") {
        txns.push(PT.NewFolder({ parentGuid, title: title || t("newFolder") }));
      } else if (isNew) {
        txns.push(PT.NewBookmark({ parentGuid, url: href, title: title || href, tags: want }));
      } else {
        const node = item.node;
        if (title != (node.title || "")) {
          txns.push(PT.EditTitle({ guid: node.guid, title }));
        }
        if (url) {
          const had = node.tags ? node.tags.split(",") : [];
          if (href != node.uri) {
            txns.push(PT.EditUrl({ guid: node.guid, url: href }));
          }
          const drop = had.filter(x => !want.includes(x));
          const add = want.filter(x => !had.includes(x));
          if (drop.length) {
            txns.push(PT.Untag({ urls: [href], tags: drop }));
          }
          if (add.length) {
            txns.push(PT.Tag({ urls: [href], tags: add }));
          }
        }
      }
      if (txns.length == 1) {
        await txns[0].transact();
      } else if (txns.length) {
        await PT.batch(txns);
      }
      this.editing = null;
      reload();
    };
    const form = el(
      "div",
      { class: "editor", role: "group" },
      ...parts,
      el(
        "div",
        { class: "editor-foot" },
        el("button", { type: "button", class: "btn", text: t("cancel"), onclick: close }),
        el("button", {
          type: "button",
          class: "btn primary",
          text: t("save"),
          onclick: () => save().catch(console.error),
        })
      )
    );
    form.addEventListener("keydown", e => {
      e.stopPropagation();
      if (e.key == "Escape") {
        close();
      } else if (e.key == "Enter" && e.target.localName == "input") {
        e.preventDefault();
        save().catch(console.error);
      }
    });
    setTimeout(() => {
      name.focus();
      name.select();
    }, 0);
    return form;
  },

  startNew(kind) {
    if (state.q) {
      state.q = "";
      $("q").value = "";
    }
    this.editing = { isNew: true, kind };
    reload();
  },

  pick(mode, title, setup) {
    return new Promise(resolve => {
      const fp = Cc["@mozilla.org/filepicker;1"].createInstance(Ci.nsIFilePicker);
      fp.init(window.browsingContext, title, mode);
      setup(fp);
      fp.open(result => resolve(result == Ci.nsIFilePicker.returnCancel ? null : fp));
    });
  },

  async importHtml() {
    const fp = await this.pick(Ci.nsIFilePicker.modeOpen, plain("importHtml"), f =>
      f.appendFilters(Ci.nsIFilePicker.filterHTML)
    );
    if (fp?.fileURL) {
      await lazy.BookmarkHTMLUtils.importFromURL(fp.fileURL.spec);
      reload();
    }
  },

  async exportHtml() {
    const fp = await this.pick(Ci.nsIFilePicker.modeSave, plain("exportHtml"), f => {
      f.appendFilters(Ci.nsIFilePicker.filterHTML);
      f.defaultString = "bookmarks.html";
    });
    if (fp?.file) {
      await lazy.BookmarkHTMLUtils.exportToFile(fp.file.path);
    }
  },

  async backup() {
    const fp = await this.pick(Ci.nsIFilePicker.modeSave, plain("backup"), f => {
      f.appendFilter("JSON", "*.json");
      f.defaultString = lazy.PlacesBackups.getFilenameForDate();
      f.defaultExtension = "json";
    });
    if (fp?.file) {
      await lazy.PlacesBackups.saveBookmarksToJSONFile(fp.file.path);
    }
  },

  async restore() {
    const fp = await this.pick(Ci.nsIFilePicker.modeOpen, plain("restore"), f => {
      f.appendFilter("JSON", "*.json;*.jsonlz4");
      f.appendFilters(Ci.nsIFilePicker.filterAll);
    });
    if (!fp?.file) {
      return;
    }
    const path = fp.file.path;
    if (!/\.json(lz4)?$/i.test(path)) {
      toast(t("restoreError"));
      return;
    }
    if (!Services.prompt.confirm(window, plain("restore"), t("restoreConfirm"))) {
      return;
    }
    try {
      await lazy.BookmarkJSONUtils.importFromFile(path, { replace: true });
    } catch {
      toast(t("restoreError"));
    }
    reload();
  },

  async undo(redo = false) {
    await (redo ? lazy.PlacesTransactions.redo() : lazy.PlacesTransactions.undo());
    reload();
  },

  tools() {
    return [
      el("button", { type: "button", class: "btn", onclick: () => this.startNew("page") }, ico("plus"), t("newBookmark")),
      el("button", { type: "button", class: "btn", text: t("newFolder"), onclick: () => this.startNew("folder") }),
    ];
  },

  menu() {
    const out = [];
    if (lazy.PlacesTransactions.topUndoEntry) {
      out.push({ label: t("undo"), run: () => this.undo().catch(console.error) });
    }
    if (lazy.PlacesTransactions.topRedoEntry) {
      out.push({ label: t("redo"), run: () => this.undo(true).catch(console.error) });
    }
    if (state.folder && !state.q) {
      out.push({
        label: t("sortFolder"),
        run: async () => {
          await lazy.PlacesTransactions.SortByName({ guid: state.folder }).transact();
          reload();
        },
      });
    }
    if (out.length) {
      out.push(null);
    }
    out.push(
      { label: t("importHtml"), run: () => this.importHtml().catch(console.error) },
      { label: t("exportHtml"), run: () => this.exportHtml().catch(console.error) },
      { label: t("backup"), run: () => this.backup().catch(console.error) },
      { label: t("restore"), run: () => this.restore().catch(console.error) },
      {
        label: t("importBrowser"),
        run: () =>
          lazy.MigrationUtils.showMigrationWizard(topWin, {
            entrypoint: lazy.MigrationUtils.MIGRATION_ENTRYPOINTS.PLACES,
          }),
      },
      null
    );
    return out;
  },

  sorts: ["own", "name", "added"],
  empty: "emptyBookmarks",
  classic: "AllBookmarks",
};

// ------------------------------------------------------------------ Downloads

const Dl = {
  list: null,
  all: new Map(),
  ids: new WeakMap(),
  next: 1,
  timer: 0,

  type() {
    return lazy.PrivateBrowsingUtils.isContentWindowPrivate(window)
      ? lazy.Downloads.ALL
      : lazy.Downloads.PUBLIC;
  },

  async init() {
    if (this.list) {
      return;
    }
    this.list = await lazy.DownloadHistory.getList({ type: this.type() });
    this.view = {
      onDownloadAdded: d => {
        const id = "d" + this.next++;
        this.ids.set(d, id);
        this.all.set(id, d);
        d.refresh?.().catch(() => {});
        this.changed();
      },
      onDownloadChanged: () => this.changed(),
      onDownloadRemoved: d => {
        this.all.delete(this.ids.get(d));
        this.changed();
      },
    };
    await this.list.addView(this.view);
    addEventListener("unload", () => this.list.removeView(this.view), { once: true });
  },

  changed() {
    if (state.view != "downloads") {
      return;
    }
    clearTimeout(this.timer);
    this.timer = setTimeout(() => reload(true), 150);
  },

  nameOf(d) {
    const path = d.target?.path || "";
    return path.split(/[\\/]/).pop() || d.source?.url || t("untitled");
  },

  status(d) {
    if (!d.stopped) {
      return d.hasProgress
        ? size(d.currentBytes) + " / " + size(d.totalBytes)
        : size(d.currentBytes);
    }
    if (d.succeeded) {
      if (d.target?.exists === false) {
        return t("stMissing");
      }
      const bytes = d.target?.size ?? d.totalBytes;
      return bytes > 0 ? size(bytes) : "";
    }
    return d.error ? t("stFailed") : t("stCanceled");
  },

  async load() {
    const token = state.token;
    await this.init();
    if (token != state.token) {
      return null;
    }
    state.more = false;
    const q = state.q.toLowerCase();
    const sort = state.sort.downloads;
    const time = d => (d.startTime ? new Date(d.startTime).getTime() : 0);
    let list = [...this.all.entries()];
    if (q) {
      list = list.filter(
        ([, d]) => this.nameOf(d).toLowerCase().includes(q) || (d.source?.url || "").toLowerCase().includes(q)
      );
    }
    list.sort(([, a], [, b]) =>
      sort == "name" ? this.nameOf(a).localeCompare(this.nameOf(b), lang) : time(b) - time(a)
    );
    return list.map(([id, d]) => {
      const name = this.nameOf(d);
      const when = time(d);
      return {
        id,
        kind: "download",
        url: d.source?.url || "",
        title: name,
        sub: [host(d.source?.url || ""), this.status(d)].filter(Boolean).join("  ·  "),
        meta: when ? clock(when) : "",
        day: sort == "time" && when ? when : null,
        icon: "moz-icon://" + encodeURIComponent(name) + "?size=32",
        dim: d.succeeded && d.target?.exists === false,
        progress: !d.stopped && d.hasProgress ? d.progress : null,
        d,
      };
    });
  },

  actions(item) {
    const d = item.d;
    const out = [];
    if (!d.stopped) {
      out.push({ name: "stop", icon: "x", label: t("cancel") });
    } else if (d.succeeded) {
      if (d.target?.exists !== false) {
        out.push({ name: "open", icon: "external", label: t("open") });
        out.push({ name: "show", icon: "folder", label: t("showFolder") });
      }
    } else {
      out.push({ name: "retry", icon: "reload", label: t("retry") });
    }
    out.push({ name: "copy", icon: "copy", label: t("copyLink") });
    out.push({ name: "delete", icon: "trash", label: t("removeFromList") });
    return out;
  },

  async remove(items) {
    for (const item of items) {
      await lazy.DownloadsCommon.deleteDownload(item.d).catch(console.error);
    }
  },

  async clear() {
    const list = await lazy.Downloads.getList(this.type());
    await list.removeFinished();
    await lazy.PlacesUtils.history.removeVisitsByFilter({
      transition: lazy.PlacesUtils.history.TRANSITIONS.DOWNLOAD,
    });
  },

  tools() {
    return [
      el("button", {
        type: "button",
        class: "btn",
        text: t("clearDownloads"),
        disabled: ![...this.all.values()].some(d => d.stopped),
        onclick: () => this.clear().catch(console.error),
      }),
    ];
  },

  menu() {
    return [];
  },

  sorts: ["time", "name"],
  empty: "emptyDownloads",
  classic: "Downloads",
};

const MODEL = { history: History, bookmarks: Bookmarks, downloads: Dl };
const model = () => MODEL[state.view];

// ------------------------------------------------------------------ Zeichnen

function progressBar(percent) {
  const fill = el("span");
  fill.style.width = Math.round(percent) + "%";
  return el("div", { class: "progress" }, fill);
}

function rowFor(item) {
  const fav =
    item.kind == "folder"
      ? el("span", { class: "ico ico-folder fav" })
      : el("img", { class: "fav", src: item.icon, alt: "", loading: "lazy" });
  const acts = el(
    "div",
    { class: "acts" },
    ...model()
      .actions(item)
      .map(a =>
        el("button", { type: "button", class: "act", title: a.label, "aria-label": a.label, "data-act": a.name, tabIndex: -1 }, ico(a.icon))
      )
  );
  const row = el(
    "div",
    {
      class: "row" + (item.dim ? " dim" : ""),
      role: "option",
      tabIndex: -1,
      "aria-selected": state.sel.has(item.id) ? "true" : "false",
      "data-id": item.id,
    },
    fav,
    el("div", { class: "text" }, el("span", { class: "title", text: item.title, title: item.title }), el("span", { class: "sub", text: item.sub || "" })),
    item.progress != null ? progressBar(item.progress) : null,
    el("span", { class: "meta", text: item.meta || "" }),
    acts
  );
  return row;
}

function appendRows(items, lastDay) {
  const frag = document.createDocumentFragment();
  let day = lastDay;
  for (const item of items) {
    if (item.day != null) {
      const key = dayKey(item.day);
      if (key != day) {
        day = key;
        frag.append(el("h3", { class: "day", text: dayLabel(item.day) }));
      }
    }
    frag.append(rowFor(item));
  }
  $("list").append(frag);
  return day;
}

let lastDay = null;

function renderChrome() {
  const m = model();
  document.title = t(state.view);
  document.documentElement.dataset.view = state.view;
  $("nav-title").textContent = t("library");
  for (const b of document.querySelectorAll(".nav-item")) {
    b.querySelector(".nav-label").textContent = t(b.dataset.view);
    b.setAttribute("aria-selected", b.dataset.view == state.view ? "true" : "false");
  }
  $("title").textContent = t(state.view);
  const key = "search" + state.view[0].toUpperCase() + state.view.slice(1);
  $("q").placeholder = t(key);
  $("q").setAttribute("aria-label", t(key));
  $("sort").setAttribute("aria-label", t("sort"));
  $("sort").replaceChildren(
    ...m.sorts.map(s => el("option", { value: s, text: t("sort" + s[0].toUpperCase() + s.slice(1)) }))
  );
  $("sort").value = state.sort[state.view];
  const more = el("button", { type: "button", class: "btn icon", title: t("more"), "aria-label": t("more"), "aria-haspopup": "menu" }, ico("dots"));
  more.onclick = e => {
    e.stopPropagation();
    if (!$("menu").hidden) {
      closeMenu();
      return;
    }
    openMenu(more, [...m.menu(), { label: t("classic"), run: openClassic }]);
  };
  $("tools").replaceChildren(...m.tools(), more);
  $("sel-open").textContent = state.view == "downloads" ? t("open") : t("openNewTab");
  $("sel-delete").textContent = state.view == "downloads" ? t("removeFromList") : t("delete");
  $("sel-cancel").textContent = t("cancel");
  renderCrumbs();
}

function renderCrumbs() {
  const box = $("crumbs");
  const show = state.view == "bookmarks" && state.folder && !state.q;
  box.hidden = !show;
  if (!show) {
    box.replaceChildren();
    return;
  }
  const path = Bookmarks.path(state.folder);
  const parts = [el("button", { type: "button", class: "crumb", text: t("bookmarks"), onclick: () => goFolder(null) })];
  path.forEach((node, i) => {
    parts.push(ico("chevron"));
    const last = i == path.length - 1;
    const b = el("button", { type: "button", class: "crumb", text: Bookmarks.titleOf(node) });
    if (last) {
      b.setAttribute("aria-current", "page");
    } else {
      b.onclick = () => goFolder(node.guid);
    }
    parts.push(b);
  });
  box.replaceChildren(...parts);
}

function renderSelection() {
  const n = state.sel.size;
  $("selbar").hidden = !n;
  $("bar").hidden = !!n;
  $("selcount").textContent = n ? t("selected", n) : "";
  for (const row of $("list").querySelectorAll(".row")) {
    row.setAttribute("aria-selected", state.sel.has(row.dataset.id) ? "true" : "false");
  }
  const openable = selectedItems().some(i => i.kind != "folder");
  $("sel-open").hidden = !openable;
}

function render() {
  renderChrome();
  const list = $("list");
  list.replaceChildren();
  lastDay = null;
  if (state.view == "bookmarks" && Bookmarks.editing?.isNew) {
    list.append(Bookmarks.editor(null, Bookmarks.editing.kind));
  }
  const editing = state.view == "bookmarks" ? Bookmarks.editing?.id : null;
  if (editing) {
    const i = state.items.findIndex(x => x.id == editing);
    if (i < 0) {
      Bookmarks.editing = null;
      lastDay = appendRows(state.items, null);
    } else {
      appendRows(state.items.slice(0, i), null);
      list.append(Bookmarks.editor(state.items[i]));
      appendRows(state.items.slice(i + 1), null);
    }
  } else {
    lastDay = appendRows(state.items, null);
  }
  const empty = $("empty");
  empty.hidden = !!state.items.length || !!(state.view == "bookmarks" && Bookmarks.editing);
  empty.textContent = state.q ? t("noResults", state.q) : t(model().empty);
  renderSelection();
}

async function reload(keepScroll = false) {
  const token = ++state.token;
  const top = $("main").scrollTop;
  const focusId = document.activeElement?.closest?.(".row")?.dataset.id;
  let items;
  try {
    items = await model().load(true);
  } catch (e) {
    console.error(e);
    items = [];
  }
  if (!items || token != state.token) {
    return;
  }
  state.items = items;
  const ids = new Set(items.map(i => i.id));
  for (const id of [...state.sel]) {
    if (!ids.has(id)) {
      state.sel.delete(id);
    }
  }
  render();
  if (keepScroll) {
    $("main").scrollTop = top;
    if (focusId) {
      rowById(focusId)?.focus({ preventScroll: true });
    }
  } else {
    $("main").scrollTop = 0;
  }
}

async function loadMore() {
  if (!state.more || state.view != "history" || loadMore.busy) {
    return;
  }
  loadMore.busy = true;
  try {
    const items = await History.load(false);
    if (items) {
      state.items.push(...items);
      lastDay = appendRows(items, lastDay);
      renderSelection();
    }
  } finally {
    loadMore.busy = false;
  }
}

// ------------------------------------------------------------------ Auswahl und Aktionen

const rowById = id => $("list").querySelector(`.row[data-id="${CSS.escape(id)}"]`);
const itemById = id => state.items.find(i => i.id == id);
const selectedItems = () => state.items.filter(i => state.sel.has(i.id));
const rows = () => [...$("list").querySelectorAll(".row")];

function clearSelection() {
  state.sel.clear();
  state.anchor = null;
  renderSelection();
}

function toggle(id) {
  if (state.sel.has(id)) {
    state.sel.delete(id);
  } else {
    state.sel.add(id);
  }
  state.anchor = id;
  renderSelection();
}

function selectRange(id) {
  const order = state.items.map(i => i.id);
  const a = order.indexOf(state.anchor ?? id);
  const b = order.indexOf(id);
  if (a < 0 || b < 0) {
    toggle(id);
    return;
  }
  for (let i = Math.min(a, b); i <= Math.max(a, b); i++) {
    state.sel.add(order[i]);
  }
  renderSelection();
}

function goFolder(guid) {
  state.folder = guid;
  state.sel.clear();
  Bookmarks.editing = null;
  reload();
}

function activate(item, e) {
  if (item.kind == "folder") {
    if (state.q) {
      state.q = "";
      $("q").value = "";
    }
    goFolder(item.id);
  } else if (item.kind == "page") {
    openUrl(item.url, whereFor(e));
  } else if (item.d.succeeded && item.d.target?.exists !== false) {
    lazy.DownloadsCommon.openDownload(item.d);
  }
}

async function removeItems(items) {
  items = items.filter(i => !i.root);
  if (!items.length) {
    return;
  }
  await model().remove(items);
  for (const i of items) {
    state.sel.delete(i.id);
  }
  toast(
    t("deleted", items.length),
    state.view == "bookmarks"
      ? { label: t("undo"), run: () => Bookmarks.undo().catch(console.error) }
      : null
  );
  await reload(true);
}

function act(name, item, e) {
  switch (name) {
    case "tab":
      openUrl(item.url, "tab");
      break;
    case "delete":
      removeItems([item]).catch(console.error);
      break;
    case "edit":
      Bookmarks.editing = { id: item.id };
      render();
      break;
    case "open":
      lazy.DownloadsCommon.openDownload(item.d);
      break;
    case "show":
      try {
        lazy.DownloadsCommon.showDownloadedFile(new lazy.FileUtils.File(item.d.target.path));
      } catch (ex) {
        console.error(ex);
      }
      break;
    case "copy":
      lazy.DownloadsCommon.copyDownloadLink(item.d);
      toast(t("copied"));
      break;
    case "retry":
      item.d.start().catch(() => {});
      break;
    case "stop":
      item.d.cancel().catch(() => {});
      break;
    default:
      activate(item, e);
  }
}

function openClassic() {
  const hook = topWin.PlacesCommandHook;
  if (hook?.showClassicOrganizer) {
    hook.showClassicOrganizer(model().classic);
  } else {
    topWin.openDialog(
      "chrome://browser/content/places/places.xhtml",
      "",
      "chrome,toolbar=yes,dialog=no,resizable",
      model().classic
    );
  }
}

function setView(view, push = true) {
  if (!VIEWS.includes(view)) {
    view = "history";
  }
  if (push && location.hash.slice(1) != view) {
    location.hash = view;
    return;
  }
  state.view = view;
  state.q = "";
  $("q").value = "";
  state.sel.clear();
  state.items = [];
  Bookmarks.editing = null;
  closeMenu();
  render();
  reload();
}

// ------------------------------------------------------------------ Ereignisse

function wire() {
  for (const b of document.querySelectorAll(".nav-item")) {
    b.addEventListener("click", () => setView(b.dataset.view));
  }
  addEventListener("hashchange", () => setView(location.hash.slice(1).toLowerCase(), false));

  let qTimer = 0;
  $("q").addEventListener("input", () => {
    clearTimeout(qTimer);
    qTimer = setTimeout(() => {
      state.q = $("q").value.trim();
      Bookmarks.editing = null;
      reload();
    }, 140);
  });
  $("sort").addEventListener("change", () => {
    state.sort[state.view] = $("sort").value;
    reload();
  });

  const list = $("list");
  const hit = e => {
    const row = e.target.closest?.(".row");
    return row ? { row, item: itemById(row.dataset.id) } : null;
  };
  list.addEventListener("click", e => {
    const h = hit(e);
    if (!h?.item) {
      return;
    }
    const button = e.target.closest(".act");
    if (button) {
      act(button.dataset.act, h.item, e);
      return;
    }
    if (e.shiftKey && state.sel.size) {
      selectRange(h.item.id);
    } else if (e.ctrlKey || e.metaKey) {
      toggle(h.item.id);
    } else if (state.sel.size) {
      toggle(h.item.id);
    } else if (h.item.kind == "download") {
      h.row.focus();
    } else {
      activate(h.item, e);
    }
  });
  list.addEventListener("dblclick", e => {
    const h = hit(e);
    if (h?.item?.kind == "download" && !e.target.closest(".act")) {
      activate(h.item, e);
    }
  });
  list.addEventListener("auxclick", e => {
    const h = hit(e);
    if (e.button == 1 && h?.item?.kind == "page") {
      e.preventDefault();
      openUrl(h.item.url, "tabshifted");
    }
  });
  list.addEventListener("contextmenu", e => {
    const h = hit(e);
    if (!h?.item) {
      return;
    }
    e.preventDefault();
    const entries = model()
      .actions(h.item)
      .map(a => ({ label: a.label, run: () => act(a.name, h.item, e) }));
    if (h.item.kind != "download" || entries.length) {
      if (h.item.kind == "page") {
        entries.unshift({ label: t("open"), run: () => openUrl(h.item.url, "current") });
      }
      openMenu(h.row, entries, { x: e.clientX, y: e.clientY });
    }
  });
  list.addEventListener("keydown", e => {
    const row = e.target.closest?.(".row");
    if (!row || e.target.closest(".editor")) {
      return;
    }
    const all = rows();
    const i = all.indexOf(row);
    const item = itemById(row.dataset.id);
    const move = to => {
      const next = all[Math.max(0, Math.min(all.length - 1, to))];
      if (next) {
        e.preventDefault();
        next.focus();
        if (e.shiftKey) {
          state.anchor ??= row.dataset.id;
          selectRange(next.dataset.id);
        }
      }
    };
    switch (e.key) {
      case "ArrowDown":
        move(i + 1);
        break;
      case "ArrowUp":
        move(i - 1);
        break;
      case "Home":
        move(0);
        break;
      case "End":
        move(all.length - 1);
        break;
      case "Enter":
        if (item && e.target == row) {
          e.preventDefault();
          activate(item, e);
        }
        break;
      case " ":
        if (item && e.target == row) {
          e.preventDefault();
          toggle(item.id);
        }
        break;
      case "Delete":
        if (item) {
          e.preventDefault();
          const items = state.sel.size ? selectedItems() : [item];
          const next = all[i + 1] || all[i - 1];
          removeItems(items).then(() => (next && rowById(next.dataset.id) || rows()[0])?.focus()).catch(console.error);
        }
        break;
      case "F2":
        if (item && state.view == "bookmarks" && !item.root) {
          e.preventDefault();
          act("edit", item, e);
        }
        break;
    }
  });
  list.addEventListener("focusin", e => {
    const row = e.target.closest?.(".row");
    if (row) {
      for (const r of list.querySelectorAll('.row[tabindex="0"]')) {
        r.tabIndex = -1;
      }
      row.tabIndex = 0;
    }
  });

  $("sel-cancel").addEventListener("click", clearSelection);
  $("sel-delete").addEventListener("click", () => removeItems(selectedItems()).catch(console.error));
  $("sel-open").addEventListener("click", () => {
    const items = selectedItems().filter(i => i.kind != "folder").slice(0, 50);
    for (const item of items) {
      if (item.kind == "page") {
        openUrl(item.url, "tabshifted");
      } else if (item.d.succeeded && item.d.target?.exists !== false) {
        lazy.DownloadsCommon.openDownload(item.d);
      }
    }
    clearSelection();
  });

  addEventListener("keydown", e => {
    const typing = e.target.closest?.("input, select, .editor");
    if (e.key == "Escape") {
      if (!$("menu").hidden) {
        closeMenu();
      } else if (state.sel.size) {
        clearSelection();
      } else if (e.target == $("q") && $("q").value) {
        $("q").value = "";
        state.q = "";
        reload();
      }
      return;
    }
    const mod = e.ctrlKey || e.metaKey;
    if (mod && e.key.toLowerCase() == "f") {
      e.preventDefault();
      $("q").focus();
      $("q").select();
    } else if (!typing && e.key == "/") {
      e.preventDefault();
      $("q").focus();
    } else if (!typing && mod && e.key.toLowerCase() == "a") {
      e.preventDefault();
      for (const i of state.items) {
        if (!i.root) {
          state.sel.add(i.id);
        }
      }
      renderSelection();
    } else if (!typing && mod && e.key.toLowerCase() == "z" && state.view == "bookmarks") {
      e.preventDefault();
      Bookmarks.undo(e.shiftKey).catch(console.error);
    } else if (!typing && mod && e.key.toLowerCase() == "y" && state.view == "bookmarks") {
      e.preventDefault();
      Bookmarks.undo(true).catch(console.error);
    } else if (!typing && e.key == "ArrowDown" && !e.target.closest(".row")) {
      rows()[0]?.focus();
      e.preventDefault();
    }
  });
  addEventListener("click", e => {
    if (!$("menu").hidden && !e.target.closest("#menu")) {
      closeMenu();
    }
  });
  $("main").addEventListener("scroll", closeMenu, { passive: true });

  new IntersectionObserver(
    entries => entries.some(x => x.isIntersecting) && loadMore().catch(console.error),
    { root: $("main"), rootMargin: "600px" }
  ).observe($("more-sentinel"));

  let placesTimer = 0;
  let stale = false;
  const onPlaces = () => {
    if (state.view == "downloads" || Bookmarks.editing) {
      return;
    }
    if (document.hidden || (state.view == "history" && History.offset > PAGE)) {
      stale = true;
      return;
    }
    clearTimeout(placesTimer);
    placesTimer = setTimeout(() => reload(true), 250);
  };
  document.addEventListener("visibilitychange", () => {
    if (!document.hidden && stale) {
      stale = false;
      reload(true);
    }
  });
  const EVENTS = [
    "page-visited", "page-removed", "page-title-changed", "history-cleared",
    "bookmark-added", "bookmark-removed", "bookmark-moved",
    "bookmark-title-changed", "bookmark-url-changed", "bookmark-tags-changed",
  ];
  PlacesObservers.addListener(EVENTS, onPlaces);
  const langObserver = () => {
    resolveLang();
    render();
    reload(true);
  };
  Services.prefs.addObserver("lumen.ui.lang", langObserver);
  addEventListener(
    "unload",
    () => {
      PlacesObservers.removeListener(EVENTS, onPlaces);
      Services.prefs.removeObserver("lumen.ui.lang", langObserver);
    },
    { once: true }
  );
}

resolveLang();
wire();
setView(location.hash.slice(1).toLowerCase(), false);
