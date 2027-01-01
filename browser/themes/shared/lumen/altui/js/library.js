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
  FormHistory: "resource://gre/modules/FormHistory.sys.mjs",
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
  clearRange: ["Zeitraum", "Time range", "Periode", "Période", "Periodo", "期間", "Okres", "时间范围", "Období"],
  lastHour: ["Letzte Stunde", "Last hour", "Laatste uur", "Dernière heure", "Última hora", "過去 1 時間", "Ostatnia godzina", "最近一小时", "Poslední hodina"],
  lastWeek: ["Letzte 7 Tage", "Last 7 days", "Laatste 7 dagen", "7 derniers jours", "Últimos 7 días", "過去 7 日間", "Ostatnie 7 dni", "最近 7 天", "Posledních 7 dní"],
  allData: ["Gesamter Zeitraum", "All time", "Alles", "Depuis le début", "Desde siempre", "全期間", "Cały okres", "全部时间", "Za celou dobu"],
  clearAlso: ["Was gelöscht wird", "What is deleted", "Wat wordt gewist", "Éléments à effacer", "Qué se borra", "消去する項目", "Co zostanie usunięte", "要清除的内容", "Co se smaže"],
  cookies: ["Cookies und Websitedaten", "Cookies and site data", "Cookies en websitegegevens", "Cookies et données de sites", "Cookies y datos de sitios", "Cookie とサイトデータ", "Ciasteczka i dane witryn", "Cookie 和网站数据", "Cookies a data stránek"],
  cookiesHint: ["Meldet dich von den meisten Websites ab", "Signs you out of most websites", "Meldt je af bij de meeste websites", "Te déconnecte de la plupart des sites", "Cierra tu sesión en la mayoría de los sitios", "ほとんどのサイトからログアウトします", "Wyloguje cię z większości witryn", "会使你在大多数网站上退出登录", "Odhlásí tě z většiny stránek"],
  cache: ["Bilder und Dateien im Cache", "Cached images and files", "Afbeeldingen en bestanden in de cache", "Images et fichiers en cache", "Imágenes y archivos en caché", "キャッシュされた画像とファイル", "Obrazy i pliki w pamięci podręcznej", "缓存的图片和文件", "Obrázky a soubory v mezipaměti"],
  formdata: ["Formulardaten", "Form data", "Formuliergegevens", "Données de formulaires", "Datos de formularios", "フォームデータ", "Dane formularzy", "表单数据", "Data formulářů"],
  cleared: ["Gelöscht: $1", "Deleted: $1", "Gewist: $1", "Effacé : $1", "Borrado: $1", "消去しました: $1", "Usunięto: $1", "已清除：$1", "Smazáno: $1"],
  clearFailed: ["Nicht alles ließ sich löschen. Bitte versuche es noch einmal.", "Not everything could be deleted. Please try again.", "Niet alles kon worden gewist. Probeer het opnieuw.", "Tout n’a pas pu être effacé. Réessaie.", "No se pudo borrar todo. Inténtalo de nuevo.", "一部を消去できませんでした。もう一度お試しください。", "Nie udało się usunąć wszystkiego. Spróbuj ponownie.", "部分内容无法清除，请重试。", "Nepodařilo se smazat vše. Zkus to znovu."],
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
  toolbar: ["Lesezeichen-Symbolleiste", "Bookmarks toolbar", "Bladwijzerwerkbalk", "Barre personnelle", "Barra de marcadores", "ブックマークツールバー", "Pasek zakładek", "书签工具栏", "Lišta záložek"],
  menu: ["Lesezeichen-Menü", "Bookmarks menu", "Bladwijzermenu", "Menu des marque-pages", "Menú de marcadores", "ブックマークメニュー", "Menu zakładek", "书签菜单", "Nabídka záložek"],
  other: ["Weitere Lesezeichen", "Other bookmarks", "Andere bladwijzers", "Autres marque-pages", "Otros marcadores", "他のブックマーク", "Pozostałe zakładki", "其他书签", "Ostatní záložky"],
  mobile: ["Mobile Lesezeichen", "Mobile bookmarks", "Mobiele bladwijzers", "Marque-pages mobiles", "Marcadores del móvil", "モバイルのブックマーク", "Zakładki z telefonu", "移动设备书签", "Záložky z mobilu"],
  untitled: ["Ohne Titel", "Untitled", "Zonder titel", "Sans titre", "Sin título", "タイトルなし", "Bez tytułu", "无标题", "Bez názvu"],
  showFolder: ["Im Ordner zeigen", "Show in folder", "Tonen in map", "Afficher dans le dossier", "Mostrar en carpeta", "フォルダーで表示", "Pokaż w folderze", "在文件夹中显示", "Zobrazit ve složce"],
  copyLink: ["Adresse kopieren", "Copy address", "Adres kopiëren", "Copier l’adresse", "Copiar dirección", "アドレスをコピー", "Kopiuj adres", "复制地址", "Kopírovat adresu"],
  removeFromList: ["Aus Liste entfernen", "Remove from list", "Uit lijst verwijderen", "Retirer de la liste", "Quitar de la lista", "リストから削除", "Usuń z listy", "从列表中移除", "Odebrat ze seznamu"],
  stMissing: ["Datei verschoben oder gelöscht", "File moved or deleted", "Bestand verplaatst of verwijderd", "Fichier déplacé ou supprimé", "Archivo movido o eliminado", "ファイルは移動または削除されました", "Plik przeniesiony lub usunięty", "文件已移动或删除", "Soubor přesunut nebo smazán"],
  copied: ["Adresse kopiert", "Address copied", "Adres gekopieerd", "Adresse copiée", "Dirección copiada", "アドレスをコピーしました", "Skopiowano adres", "已复制地址", "Adresa zkopírována"],
  deleted: ["$1 gelöscht", "$1 deleted", "$1 verwijderd", "$1 supprimé(s)", "$1 eliminados", "$1 件を削除しました", "Usunięto: $1", "已删除 $1 项", "Smazáno: $1"],
  visits: ["$1× besucht", "visited $1×", "$1× bezocht", "visité $1×", "visitado $1×", "訪問 $1 回", "odwiedzono $1×", "访问 $1 次", "navštíveno $1×"],
  blockedUrl: ["Diese Adresse lässt sich hier nicht öffnen.", "This address cannot be opened here.", "Dit adres kan hier niet worden geopend.", "Cette adresse ne peut pas être ouverte ici.", "Esta dirección no se puede abrir aquí.", "このアドレスはここでは開けません。", "Tego adresu nie można tutaj otworzyć.", "无法在此处打开该地址。", "Tuto adresu zde nelze otevřít."],
  moveTo: ["Verschieben nach …", "Move to …", "Verplaatsen naar …", "Déplacer vers …", "Mover a …", "移動先…", "Przenieś do …", "移动到…", "Přesunout do …"],
  moved: ["$1 verschoben", "$1 moved", "$1 verplaatst", "$1 déplacé(s)", "$1 movidos", "$1 件を移動しました", "Przeniesiono: $1", "已移动 $1 项", "Přesunuto: $1"],
  deleteSite: ["Alles von dieser Website löschen", "Delete everything from this website", "Alles van deze website verwijderen", "Tout supprimer de ce site", "Eliminar todo de este sitio web", "このサイトの履歴をすべて削除", "Usuń wszystko z tej witryny", "删除此网站的全部记录", "Smazat vše z tohoto webu"],
  dayConfirm: ["Verlauf dieses Tages löschen?\n\n$2\nEinträge: $1", "Delete the history of this day?\n\n$2\nEntries: $1", "Geschiedenis van deze dag verwijderen?\n\n$2\nItems: $1", "Supprimer l’historique de cette journée ?\n\n$2\nEntrées : $1", "¿Eliminar el historial de este día?\n\n$2\nEntradas: $1", "この日の履歴を削除しますか？\n\n$2\n項目数: $1", "Usunąć historię z tego dnia?\n\n$2\nWpisy: $1", "删除这一天的历史记录吗？\n\n$2\n条目数：$1", "Smazat historii tohoto dne?\n\n$2\nPoložky: $1"],
  siteConfirm: ["Gesamten Verlauf dieser Website löschen, auch von ihren Subdomains?\n\n$2\nEinträge: $1", "Delete the entire history of this website, including its subdomains?\n\n$2\nEntries: $1", "De volledige geschiedenis van deze website verwijderen, ook van de subdomeinen?\n\n$2\nItems: $1", "Supprimer tout l’historique de ce site, sous-domaines compris ?\n\n$2\nEntrées : $1", "¿Eliminar todo el historial de este sitio web, incluidos sus subdominios?\n\n$2\nEntradas: $1", "このサイト（サブドメインを含む）の履歴をすべて削除しますか？\n\n$2\n項目数: $1", "Usunąć całą historię tej witryny, łącznie z subdomenami?\n\n$2\nWpisy: $1", "删除此网站（包括其子域名）的全部历史记录吗？\n\n$2\n条目数：$1", "Smazat celou historii tohoto webu včetně subdomén?\n\n$2\nPoložky: $1"],
  badUrl: ["Bitte eine gültige Adresse eingeben.", "Please enter a valid address.", "Voer een geldig adres in.", "Veuillez saisir une adresse valide.", "Introduce una dirección válida.", "有効なアドレスを入力してください。", "Wpisz prawidłowy adres.", "请输入有效的地址。", "Zadejte platnou adresu."],
  dlRunning: ["Lädt", "Downloading", "Bezig met downloaden", "En cours", "Descargando", "ダウンロード中", "Trwa pobieranie", "正在下载", "Stahuje se"],
  dlWaiting: ["Wartet auf dich", "Needs your attention", "Wacht op jou", "En attente de ta part", "Te espera", "対応が必要", "Czeka na ciebie", "等待你处理", "Čeká na tebe"],
  dlDone: ["Fertig", "Done", "Klaar", "Terminés", "Terminadas", "完了", "Gotowe", "已完成", "Hotovo"],
  dlPause: ["Pause", "Pause", "Pauzeren", "Mettre en pause", "Pausar", "一時停止", "Wstrzymaj", "暂停", "Pozastavit"],
  dlResume: ["Weiter", "Resume", "Hervatten", "Reprendre", "Reanudar", "再開", "Wznów", "继续", "Pokračovat"],
  dlAgain: ["Noch einmal", "Try again", "Opnieuw", "Réessayer", "Reintentar", "再試行", "Jeszcze raz", "重试", "Zkusit znovu"],
  dlFolder: ["Ordner öffnen", "Open folder", "Map openen", "Ouvrir le dossier", "Abrir carpeta", "フォルダーを開く", "Otwórz folder", "打开文件夹", "Otevřít složku"],
  dlAllow: ["Trotzdem behalten …", "Keep anyway …", "Toch behouden …", "Conserver quand même …", "Conservar de todos modos …", "それでも保存…", "Zachowaj mimo to …", "仍然保留…", "Přesto ponechat …"],
  dlOf: ["$1 von $2", "$1 of $2", "$1 van $2", "$1 sur $2", "$1 de $2", "$1 / $2", "$1 z $2", "$1 / $2", "$1 z $2"],
  dlLeft: ["noch $1", "$1 left", "nog $1", "encore $1", "faltan $1", "残り $1", "pozostało: $1", "剩余 $1", "zbývá $1"],
  dlPausedAt: ["Pausiert bei $1", "Paused at $1", "Gepauzeerd op $1", "En pause à $1", "En pausa en $1", "$1 で一時停止中", "Wstrzymano przy $1", "已暂停，$1", "Pozastaveno na $1"],
  dlNet: ["Verbindung abgebrochen", "Connection lost", "Verbinding verbroken", "Connexion interrompue", "Conexión interrumpida", "接続が切れました", "Połączenie przerwane", "连接已中断", "Spojení přerušeno"],
  dlDisk: ["Die Datei ließ sich nicht speichern", "The file could not be saved", "Het bestand kon niet worden opgeslagen", "Le fichier n’a pas pu être enregistré", "No se pudo guardar el archivo", "ファイルを保存できませんでした", "Nie udało się zapisać pliku", "无法保存文件", "Soubor se nepodařilo uložit"],
  dlBlocked: ["Gesperrt", "Blocked", "Geblokkeerd", "Bloqué", "Bloqueada", "ブロックされました", "Zablokowano", "已拦截", "Zablokováno"],
  dlMalware: ["Gesperrt, die Datei gilt als gefährlich", "Blocked, this file is considered dangerous", "Geblokkeerd, dit bestand geldt als gevaarlijk", "Bloqué, ce fichier est considéré comme dangereux", "Bloqueada, el archivo se considera peligroso", "ブロックされました。危険なファイルとされています", "Zablokowano, plik uchodzi za niebezpieczny", "已拦截，该文件被视为危险文件", "Zablokováno, soubor je považován za nebezpečný"],
  dlUnwanted: ["Gesperrt, die Datei ist vermutlich unerwünscht", "Blocked, this file is probably unwanted", "Geblokkeerd, dit bestand is waarschijnlijk ongewenst", "Bloqué, ce fichier est probablement indésirable", "Bloqueada, el archivo probablemente no es deseado", "ブロックされました。望ましくないファイルの可能性があります", "Zablokowano, plik jest prawdopodobnie niechciany", "已拦截，该文件可能不受欢迎", "Zablokováno, soubor je pravděpodobně nežádoucí"],
  dlUncommon: ["Gesperrt, die Datei wird selten geladen", "Blocked, this file is rarely downloaded", "Geblokkeerd, dit bestand wordt zelden gedownload", "Bloqué, ce fichier est rarement téléchargé", "Bloqueada, el archivo se descarga pocas veces", "ブロックされました。あまりダウンロードされないファイルです", "Zablokowano, plik jest rzadko pobierany", "已拦截，该文件很少被下载", "Zablokováno, soubor se stahuje jen zřídka"],
  dlInsecure: ["Gesperrt, die Verbindung war nicht sicher", "Blocked, the connection was not secure", "Geblokkeerd, de verbinding was niet veilig", "Bloqué, la connexion n’était pas sécurisée", "Bloqueada, la conexión no era segura", "ブロックされました。接続が安全ではありませんでした", "Zablokowano, połączenie nie było bezpieczne", "已拦截，连接不安全", "Zablokováno, spojení nebylo zabezpečené"],
  dlDeleted: ["gelöscht", "deleted", "verwijderd", "supprimé", "eliminado", "削除済み", "usunięty", "已删除", "smazáno"],
  dlGone: ["nicht mehr da", "missing", "ontbreekt", "introuvable", "no está", "見つかりません", "brak pliku", "找不到", "chybí"],
  dlCanceled: ["abgebrochen", "canceled", "geannuleerd", "annulé", "cancelada", "中止", "anulowano", "已取消", "zrušeno"],
  dlFailed: ["fehlgeschlagen", "failed", "mislukt", "échec", "error", "失敗", "nieudane", "失败", "selhalo"],
  dlClearAsk: ["Liste leeren?", "Clear the list?", "Lijst wissen?", "Vider la liste ?", "¿Vaciar la lista?", "リストを消去しますか？", "Wyczyścić listę?", "清空列表？", "Vymazat seznam?"],
  dlClearHint: ["Deine Dateien bleiben erhalten.", "Your files are kept.", "Je bestanden blijven bewaard.", "Tes fichiers sont conservés.", "Tus archivos se conservan.", "ファイルは残ります。", "Twoje pliki zostaną zachowane.", "你的文件会保留。", "Tvoje soubory zůstanou zachovány."],
  dlClearGo: ["Leeren", "Clear", "Wissen", "Vider", "Vaciar", "消去", "Wyczyść", "清空", "Vymazat"],
  dlRemoved: ["Aus der Liste entfernt: $1", "Removed from the list: $1", "Uit de lijst verwijderd: $1", "Retirés de la liste : $1", "Quitados de la lista: $1", "リストから削除しました: $1", "Usunięto z listy: $1", "已从列表移除：$1", "Odebráno ze seznamu: $1"],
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
  loaded: false,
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

const words = () => state.q.toLowerCase().split(/\s+/).filter(Boolean);
const matches = (...fields) => {
  const text = fields.filter(Boolean).join("\n").toLowerCase();
  return words().every(w => text.includes(w));
};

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
let toastTime = 0;

// Solange man den Hinweis liest oder das Fenster nicht sieht, laeuft die Zeit nicht ab
function armToast() {
  const box = $("toast");
  clearTimeout(toastTimer);
  if (!box.hidden && !document.hidden && !box.matches(":hover, :focus-within")) {
    toastTimer = setTimeout(() => (box.hidden = true), toastTime);
  }
}
document.addEventListener("visibilitychange", armToast);
for (const type of ["mouseenter", "mouseleave", "focusin", "focusout"]) {
  $("toast").addEventListener(type, () => setTimeout(armToast, 0));
}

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
  toastTime = action ? 6000 : 2600;
  armToast();
}

function closeMenu() {
  $("menu").hidden = true;
  $("menu").replaceChildren();
}

function closeConfirm(back = false) {
  $("confirm").hidden = true;
  if (back) {
    $("dl-clear")?.focus();
  }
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
            style: e.indent ? `padding-inline-start: ${10 + 16 * e.indent}px` : "",
            onclick: ev => {
              ev.stopPropagation();
              if (!e.keep) {
                closeMenu();
              }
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

  async load(reset = true, keep = 0) {
    const token = state.token;
    if (reset) {
      this.offset = 0;
    }
    const count = Math.max(PAGE, keep);
    const sort = state.sort.history;
    const order =
      sort == "name"
        ? "COALESCE(NULLIF(h.title, ''), h.url) COLLATE NOCASE ASC"
        : sort == "visits"
          ? "h.visit_count DESC, h.last_visit_date DESC"
          : "h.last_visit_date DESC";
    const params = { limit: count + 1, offset: this.offset };
    let where = "h.hidden = 0 AND h.last_visit_date NOT NULL";
    words().slice(0, 20).forEach((w, i) => {
      where += ` AND (h.title LIKE :q${i} ESCAPE '/' OR h.url LIKE :q${i} ESCAPE '/')`;
      params["q" + i] = "%" + w.replace(/[%_/]/g, "/$&") + "%";
    });
    const db = await lazy.PlacesUtils.promiseDBConnection();
    const rows = await db.executeCached(
      `SELECT h.url, h.title, h.visit_count, h.last_visit_date FROM moz_places h
       WHERE ${where} ORDER BY ${order} LIMIT :limit OFFSET :offset`,
      params
    );
    if (token != state.token) {
      return null;
    }
    const items = rows.slice(0, count).map(r => {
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
    state.more = rows.length > count;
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

  site(url) {
    try {
      const uri = Services.io.newURI(url);
      if (!uri.schemeIs("http") && !uri.schemeIs("https")) {
        return "";
      }
      try {
        return Services.eTLD.getBaseDomain(uri);
      } catch {
        return uri.host;
      }
    } catch {
      return "";
    }
  },

  async urls(where, params) {
    const db = await lazy.PlacesUtils.promiseDBConnection();
    const rows = await db.execute(
      `SELECT h.url FROM moz_places h WHERE h.hidden = 0 AND h.last_visit_date NOT NULL AND ${where}`,
      params
    );
    return rows.map(r => r.getResultByName("url"));
  },

  async confirmed(key, urls, name) {
    if (!urls.length) {
      return false;
    }
    const count = new Intl.NumberFormat(lang).format(urls.length);
    return Services.prompt.confirm(window, t("history"), t(key, count).replace("$2", () => name));
  },

  async removeDay(ms) {
    const d = new Date(ms);
    const from = new Date(d.getFullYear(), d.getMonth(), d.getDate()).getTime();
    const to = new Date(d.getFullYear(), d.getMonth(), d.getDate() + 1).getTime() - 1;
    const urls = await this.urls("h.last_visit_date BETWEEN :from AND :to", {
      from: from * 1000,
      to: to * 1000 + 999,
    });
    if (!(await this.confirmed("dayConfirm", urls, dayLabel(ms)))) {
      return;
    }
    await lazy.PlacesUtils.history.removeVisitsByFilter({
      beginDate: new Date(from),
      endDate: new Date(to),
    });
    toast(t("deleted", urls.length));
    await reload(true);
  },

  async removeSite(url) {
    const site = this.site(url);
    if (!site) {
      return;
    }
    const rev = site.split("").reverse().join("");
    const urls = await this.urls("h.rev_host BETWEEN :rev || '.' AND :rev || '/'", { rev });
    if (!(await this.confirmed("siteConfirm", urls, site))) {
      return;
    }
    await lazy.PlacesUtils.history.removeByFilter({ host: "." + site });
    toast(t("deleted", urls.length));
    await reload(true);
  },

  tools() {
    return [
      el("button", {
        type: "button",
        class: "btn",
        text: t("clearHistory"),
        onclick: () => ClearHistory.open(),
      }),
    ];
  },

  menu() {
    return [];
  },

  sorts: ["time", "name", "visits"],
  empty: "emptyHistory",
};

const ClearHistory = {
  RANGES: [
    ["lastHour", () => Date.now() - 3600000],
    ["today", () => new Date().setHours(0, 0, 0, 0)],
    ["lastWeek", () => Date.now() - 7 * 86400000],
    ["allData", null],
  ],
  KINDS: [
    ["history", "history"],
    ["cookies", "cookiesAndStorage", "cookiesHint"],
    ["cache", "cache"],
    ["formdata", "formdata"],
  ],

  async count(since) {
    const db = await lazy.PlacesUtils.promiseDBConnection();
    const rows = await db.executeCached(
      `SELECT COUNT(DISTINCT v.place_id) AS n FROM moz_historyvisits v JOIN moz_places h ON h.id = v.place_id
       WHERE h.hidden = 0 AND v.visit_date >= :since`,
      { since: since * 1000 }
    );
    return rows[0].getResultByName("n");
  },

  open() {
    const box = $("clear");
    if (box.open) {
      return;
    }
    const go = el("button", { type: "submit", class: "btn primary", text: t("delete") });
    const ranges = this.RANGES.map(([key, since], i) => {
      const count = el("span", { class: "count" });
      this.count(since ? since() : 0)
        .then(n => (count.textContent = new Intl.NumberFormat(lang).format(n)))
        .catch(console.error);
      return el(
        "label",
        { class: "choice" },
        el("input", { type: "radio", name: "range", value: key, checked: !i }),
        el("span", { class: "grow", text: t(key) }),
        count
      );
    });
    const kinds = this.KINDS.map(([key, item, hint], i) =>
      el(
        "label",
        { class: "choice" },
        el("input", { type: "checkbox", name: "kind", value: item, checked: !i }),
        el("span", { class: "grow" }, t(key), hint ? el("small", { text: t(hint) }) : null)
      )
    );
    const form = el(
      "form",
      { method: "dialog" },
      el("h3", { id: "clear-title", text: plain("clearHistory") }),
      el("fieldset", {}, el("legend", { text: t("clearRange") }), ...ranges),
      el("fieldset", {}, el("legend", { text: t("clearAlso") }), ...kinds),
      el(
        "div",
        { class: "actions" },
        el("button", { type: "button", class: "btn", text: t("cancel"), onclick: () => box.close() }),
        go
      )
    );
    const items = () => [...form.querySelectorAll("[name=kind]:checked")].map(b => b.value);
    form.addEventListener("change", () => (go.disabled = !items().length));
    form.addEventListener("submit", e => {
      e.preventDefault();
      const key = form.querySelector("[name=range]:checked").value;
      box.close();
      this.run(key, items());
    });
    box.replaceChildren(form);
    closeMenu();
    box.showModal();
    form.querySelector("[name=range]").focus();
  },

  async run(key, items) {
    const since = this.RANGES.find(r => r[0] == key)[1];
    try {
      await lazy.Sanitizer.sanitize(
        items,
        since
          ? { ignoreTimespan: false, range: [since() * 1000, Date.now() * 1000] }
          : { ignoreTimespan: true }
      );
      if (!since && items.includes("history") && !items.includes("formdata")) {
        await lazy.FormHistory.update({ op: "remove", fieldname: "searchbar-history" });
      }
      toast(t("cleared", t(key)));
    } catch (e) {
      console.error(e);
      toast(t("clearFailed"));
    }
    await reload();
  },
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
      const hits = [];
      for (const node of this.byGuid.values()) {
        if (this.isPage(node) && matches(node.title, node.uri, node.tags)) {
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

  // Ordner, in die sich die Eintraege legen lassen: nicht in sich selbst und nicht in den eigenen Inhalt
  targets(guids) {
    const out = [];
    const walk = (node, depth) => {
      if (guids.includes(node.guid)) {
        return;
      }
      out.push({ guid: node.guid, title: this.titleOf(node), depth });
      for (const kid of node.children || []) {
        if (this.isFolder(kid)) {
          walk(kid, depth + 1);
        }
      }
    };
    this.roots.forEach(r => walk(r, 0));
    return out;
  },

  canMove(guids, parentGuid) {
    return (
      !!guids.length &&
      guids.every(g => this.byGuid.has(g) && !this.rootName(g)) &&
      this.targets(guids).some(x => x.guid == parentGuid)
    );
  },

  // index: Platz in der jetzigen Reihenfolge des Zielordners, ohne Angabe ans Ende
  async move(guids, parentGuid, index = null) {
    if (!this.canMove(guids, parentGuid)) {
      return;
    }
    const B = lazy.PlacesUtils.bookmarks;
    await lazy.PlacesTransactions.Move({
      guids,
      newParentGuid: parentGuid,
      newIndex: index ?? B.DEFAULT_INDEX,
    }).transact();
    for (const g of guids) {
      state.sel.delete(g);
    }
    toast(t("moved", guids.length), { label: t("undo"), run: () => this.undo().catch(console.error) });
    await reload(true);
  },

  // was mit einem Eintrag zusammen bewegt wird: die Auswahl, wenn er dazugehoert
  group(item) {
    const items = state.sel.has(item.id) ? selectedItems() : [item];
    return items.filter(i => !i.root).map(i => i.id);
  },

  moveMenu(item, anchor, point) {
    const guids = this.group(item);
    openMenu(
      anchor,
      this.targets(guids)
        .filter(x => x.guid != this.parent.get(guids[0]) || guids.length > 1)
        .map(x => ({ label: x.title, indent: x.depth, run: () => this.move(guids, x.guid).catch(console.error) })),
      point
    );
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
      const parentGuid = state.folder;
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
    state.folder ??= lazy.PlacesUtils.bookmarks.unfiledGuid;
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
};

// ------------------------------------------------------------------ Downloads

const Dl = {
  list: null,
  all: new Map(),
  ids: new WeakMap(),
  next: 1,
  timer: 0,
  seconds: new WeakMap(),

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
      onDownloadChanged: d => this.update(d),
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

  refresh() {
    for (const d of this.all.values()) {
      if (d.succeeded) {
        d.refresh?.().catch(() => {});
      }
    }
  },

  // Nur der Stand aendert sich: die Zeile bleibt stehen, damit Fokus und Zeiger nicht springen
  update(d) {
    const id = this.ids.get(d);
    const row = state.view == "downloads" && id ? rowById(id) : null;
    if (!row || row.dataset.sig != this.signature(d)) {
      this.changed();
    } else if (this.group(d) == "load") {
      this.paint(row, d);
    }
  },

  // Dieselbe Quelle wie der Ring am Download-Knopf
  get source() {
    return topWin.gLuneraDownloadRow;
  },

  blocked(d) {
    return !!d.hasBlockedData || !!d.error?.becauseBlocked || !!d.error?.becauseBlockedByReputationCheck || !!d.error?.becauseBlockedByParentalControls || !!d.error?.becauseBlockedByContentAnalysis;
  },

  // Verlaufseintraege aus frueheren Sitzungen haben kein start() und warten auf niemanden
  group(d) {
    if (d.start && this.source.isRunning(d)) {
      return "load";
    }
    if (d.start && !d.succeeded && (d.error || this.source.isPaused(d))) {
      return "wait";
    }
    return "done";
  },

  signature(d) {
    const group = this.group(d);
    return [group, group == "load" ? !!d.hasPartialData : this.status(d), this.nameOf(d)].join("|");
  },

  nameOf(d) {
    const path = d.target?.path || "";
    return path.split(/[\\/]/).pop() || d.source?.url || t("untitled");
  },

  loaded(d) {
    if (!(d.totalBytes > 0)) {
      return size(d.currentBytes);
    }
    const total = size(d.totalBytes);
    const now = size(d.currentBytes);
    const unit = " " + total.split(" ").pop();
    return t("dlOf")
      .replace("$1", now.endsWith(unit) ? now.slice(0, -unit.length) : now)
      .replace("$2", total);
  },

  timeLeft(d) {
    if (!(d.speed > 0) || !(d.totalBytes > d.currentBytes)) {
      return "";
    }
    const last = this.seconds.get(d) ?? -1;
    const s = lazy.DownloadsCommon.smoothSeconds((d.totalBytes - d.currentBytes) / d.speed, last);
    this.seconds.set(d, s);
    const unit = (n, name) => new Intl.NumberFormat(lang, { style: "unit", unit: name, unitDisplay: "long" }).format(n);
    const minutes = Math.ceil(s / 60);
    let text = unit(Math.ceil(s), "second");
    if (s >= 36000) {
      text = unit(Math.round(s / 3600), "hour");
    } else if (minutes >= 60) {
      text = [unit(Math.floor(minutes / 60), "hour"), minutes % 60 ? unit(minutes % 60, "minute") : ""].join(" ").trim();
    } else if (s >= 60) {
      text = unit(minutes, "minute");
    }
    return t("dlLeft", text);
  },

  why(d) {
    const { Error: E } = lazy.Downloads;
    if (this.blocked(d)) {
      switch (d.error?.reputationCheckVerdict) {
        case E.BLOCK_VERDICT_MALWARE:
          return t("dlMalware");
        case E.BLOCK_VERDICT_POTENTIALLY_UNWANTED:
          return t("dlUnwanted");
        case E.BLOCK_VERDICT_UNCOMMON:
          return t("dlUncommon");
        case E.BLOCK_VERDICT_INSECURE:
          return t("dlInsecure");
      }
      return t("dlBlocked");
    }
    return d.error?.becauseTargetFailed ? t("dlDisk") : t("dlNet");
  },

  status(d) {
    const group = this.group(d);
    if (group == "load") {
      return [this.loaded(d), this.timeLeft(d)].filter(Boolean).join(", ");
    }
    if (group == "wait") {
      return d.error ? this.why(d) : t("dlPausedAt", this.loaded(d));
    }
    if (d.succeeded) {
      if (d.deleted || d.target?.exists === false) {
        return t(d.deleted ? "dlDeleted" : "dlGone");
      }
      const bytes = d.target?.size ?? d.totalBytes;
      return bytes >= 0 ? size(bytes) : "";
    }
    if (this.blocked(d)) {
      return t("dlBlocked");
    }
    return t(d.error ? "dlFailed" : "dlCanceled");
  },

  when(ms) {
    const now = new Date();
    if (dayKey(ms) == dayKey(now.getTime())) {
      return clock(ms);
    }
    if (dayKey(ms) == dayKey(new Date(now.getFullYear(), now.getMonth(), now.getDate() - 1).getTime())) {
      return new Intl.RelativeTimeFormat(lang, { numeric: "auto" }).format(-1, "day");
    }
    const d = new Date(ms);
    const other = d.getFullYear() != now.getFullYear();
    return new Intl.DateTimeFormat(lang, other ? { day: "numeric", month: "numeric", year: "numeric" } : { day: "numeric", month: "short" }).format(d);
  },

  async load() {
    const token = state.token;
    await this.init();
    if (token != state.token) {
      return null;
    }
    state.more = false;
    const sort = state.sort.downloads;
    const time = d => {
      const v = d.startTime || d.endTime;
      return v ? new Date(v).getTime() : 0;
    };
    let list = [...this.all.entries()].map(([id, d]) => ({ id, d, name: this.nameOf(d), when: time(d), group: this.group(d) }));
    if (state.q) {
      list = list.filter(x => matches(x.name, x.d.source?.url));
    }
    const names = new Intl.Collator(lang, { numeric: true });
    const order = ["load", "wait", "done"];
    list.sort(
      (a, b) =>
        order.indexOf(a.group) - order.indexOf(b.group) ||
        (sort == "name" ? names.compare(a.name, b.name) : b.when - a.when)
    );
    return list.map(({ id, d, name, when, group }) => ({
      id,
      kind: "download",
      group,
      url: d.source?.url || "",
      title: name,
      host: host(d.source?.url || ""),
      sub: this.status(d),
      meta: when ? this.when(when) : "",
      icon:
        Services.appinfo.OS == "Darwin"
          ? "chrome://global/skin/icons/lunera-file.svg"
          : "moz-icon://" + encodeURIComponent(name) + "?size=32",
      dim: group == "done" && !(d.succeeded && !d.deleted && d.target?.exists !== false),
      d,
    }));
  },

  actions(item) {
    const d = item.d;
    const copy = { name: "copy", icon: "copy", label: t("copyLink") };
    const remove = { name: "delete", icon: "trash", label: t("removeFromList") };
    if (item.group == "load") {
      return [
        ...(d.hasPartialData ? [{ name: "pause", icon: "pause", label: t("dlPause") }] : []),
        { name: "stop", icon: "x", label: t("cancel") },
        ...(item.short ? [] : [copy]),
      ];
    }
    if (item.group == "wait") {
      if (!d.error) {
        return [{ name: "start", label: t("dlResume"), main: true }, { name: "stop", icon: "x", label: t("cancel") }, copy];
      }
      if (this.blocked(d)) {
        const allow = d.hasBlockedData && Services.prefs.getBoolPref("browser.safebrowsing.allowOverride", true);
        return [
          { name: "delete", label: t("delete"), main: true },
          ...(allow ? [{ name: "allow", icon: "check", label: t("dlAllow") }] : []),
          copy,
        ];
      }
      return [{ name: "start", label: t("dlAgain"), main: true }, copy, remove];
    }
    if (!item.dim) {
      return [{ name: "open", icon: "external", label: t("open") }, { name: "show", icon: "folder", label: t("showFolder") }, copy, remove];
    }
    return [...(this.blocked(d) ? [] : [{ name: "start", icon: "reload", label: t("dlAgain") }]), copy, remove];
  },

  row(item) {
    const button = a =>
      a.main
        ? el("button", { type: "button", class: "btn", text: a.label, "data-act": a.name, tabIndex: -1 })
        : el("button", { type: "button", class: "act", title: a.label, "aria-label": a.label, "data-act": a.name, tabIndex: -1 }, ico(a.icon));
    const all = this.actions({ ...item, short: true });
    const acts = el("div", { class: "acts" }, ...all.filter(a => !a.main).map(button));
    const main = all.find(a => a.main);
    const done = item.group == "done";
    const gone = done && item.dim && item.d.succeeded ? t("stMissing") : "";
    const row = el(
      "div",
      {
        class: "row dl dl-" + item.group + (item.dim ? " dim" : "") + (item.d.error && !done ? " bad" : ""),
        role: "option",
        tabIndex: -1,
        "aria-selected": state.sel.has(item.id) ? "true" : "false",
        "data-id": item.id,
        "data-sig": this.signature(item.d),
      },
      el("img", { class: "fav", src: item.icon, alt: "", loading: "lazy" }),
      el(
        "div",
        { class: "text" },
        el("span", { class: "title", text: item.title, title: item.title }),
        done ? el("span", { class: "host", text: item.host, title: item.host }) : el("span", { class: "sub", text: item.sub })
      ),
      ...(done
        ? [el("span", { class: "meta size", text: item.sub, title: gone }), el("span", { class: "meta when", text: item.meta })]
        : []),
      item.group == "load" ? el("span", { class: "pct" }) : null,
      acts,
      main ? button(main) : null
    );
    if (item.group == "load") {
      this.paint(row, item.d);
    } else {
      row.setAttribute("aria-label", [item.title, gone || item.sub, done ? item.host : "", item.meta].filter(Boolean).join(", "));
    }
    return row;
  },

  paint(row, d) {
    const percent = this.source.percent([d]);
    const text = percent === null ? "" : percent + " %";
    row.style.setProperty("--p", (percent ?? 0) + "%");
    row.querySelector(".pct").textContent = text;
    row.querySelector(".sub").textContent = this.status(d);
    row.setAttribute("aria-label", [this.nameOf(d), text, this.status(d)].filter(Boolean).join(", "));
  },

  async remove(items) {
    for (const item of items) {
      await lazy.DownloadsCommon.deleteDownload(item.d).catch(console.error);
    }
  },

  start(d) {
    if (d.start) {
      d.start().catch(() => {});
    } else {
      topWin.DownloadURL(d.source.url, d.target?.path ? this.nameOf(d) : null, topWin.document);
    }
  },

  async stop(d) {
    d.cancel().catch(() => {});
    await d.removePartialData().catch(console.error);
    await d.target.refresh();
    this.changed();
  },

  async allow(d) {
    const action = await lazy.DownloadsCommon.confirmUnblockDownload({
      verdict: d.error?.reputationCheckVerdict,
      becauseBlockedByReputationCheck: !!d.error?.becauseBlockedByReputationCheck,
      window: topWin,
      dialogType: "unblock",
    });
    if (action == "unblock") {
      await d.unblock();
    }
  },

  // Angehaltenes, Gesperrtes und Fortsetzbares bleibt stehen, sonst gingen halbe Dateien verloren
  clearable(d) {
    return d.stopped && !d.hasPartialData && !d.hasBlockedData;
  },

  async clear() {
    for (const type of new Set([this.type(), lazy.Downloads.PUBLIC])) {
      const list = await lazy.Downloads.getList(type);
      await list.removeFinished(d => this.clearable(d));
    }
    await lazy.PlacesUtils.history.removeVisitsByFilter({
      transition: lazy.PlacesUtils.history.TRANSITIONS.DOWNLOAD,
    });
  },

  askClear(anchor) {
    const box = $("confirm");
    if (!box.hidden) {
      closeConfirm();
      return;
    }
    closeMenu();
    const no = el("button", { type: "button", class: "btn", text: t("cancel"), onclick: () => closeConfirm(true) });
    const yes = el("button", {
      type: "button",
      class: "btn primary",
      text: t("dlClearGo"),
      onclick: () => {
        closeConfirm();
        this.clear().catch(console.error);
      },
    });
    box.replaceChildren(
      el("strong", { id: "confirm-title", text: t("dlClearAsk") }),
      el("p", { id: "confirm-text", text: t("dlClearHint") }),
      el("div", { class: "actions" }, no, yes)
    );
    box.hidden = false;
    const r = anchor.getBoundingClientRect();
    box.style.top = r.bottom + 6 + "px";
    box.style.left = Math.max(8, r.right - box.offsetWidth) + "px";
    no.focus();
  },

  async openFolder() {
    const path = await lazy.Downloads.getPreferredDownloadsDirectory();
    lazy.DownloadsCommon.showDirectory(new lazy.FileUtils.File(path));
  },

  tools() {
    const folder = el("button", { type: "button", class: "btn", onclick: () => this.openFolder().catch(console.error) }, ico("folder"), t("dlFolder"));
    if (![...this.all.values()].some(d => this.clearable(d))) {
      return [folder];
    }
    return [
      folder,
      el("button", {
        type: "button",
        class: "btn",
        id: "dl-clear",
        text: t("clearDownloads"),
        "aria-haspopup": "dialog",
        onclick: e => {
          e.stopPropagation();
          this.askClear(e.currentTarget);
        },
      }),
    ];
  },

  menu() {
    return [];
  },

  sorts: ["time", "name"],
  empty: "emptyDownloads",
};

const MODEL = { history: History, bookmarks: Bookmarks, downloads: Dl };
const model = () => MODEL[state.view];

// ------------------------------------------------------------------ Zeichnen

function rowFor(item) {
  if (item.kind == "download") {
    return Dl.row(item);
  }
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
      draggable: state.view == "bookmarks" && !item.root ? "true" : "false",
    },
    fav,
    el("div", { class: "text" }, el("span", { class: "title", text: item.title, title: item.title }), el("span", { class: "sub", text: item.sub || "" })),
    el("span", { class: "meta", text: item.meta || "" }),
    acts
  );
  return row;
}

function appendRows(items, lastDay) {
  const frag = document.createDocumentFragment();
  let day = lastDay;
  let group = null;
  for (const item of items) {
    if (item.group && item.group != group && !state.q) {
      group = item.group;
      frag.append(el("h3", { class: "group", text: t({ load: "dlRunning", wait: "dlWaiting", done: "dlDone" }[group]) }));
    }
    if (item.day != null) {
      const key = dayKey(item.day);
      if (key != day) {
        day = key;
        const label = dayLabel(item.day);
        frag.append(
          el(
            "h3",
            { class: "day" },
            el("span", { text: label }),
            state.view == "history" && !state.q
              ? el("button", {
                  type: "button",
                  class: "day-del",
                  text: t("delete"),
                  "aria-label": t("delete") + ": " + label,
                  onclick: () => History.removeDay(item.day).catch(console.error),
                })
              : null
          )
        );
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
  if (state.view == "downloads" && state.loaded && Dl.all.size && (state.q || Dl.all.size > 20)) {
    const n = x => new Intl.NumberFormat(lang).format(x);
    const count = state.q ? t("dlOf").replace("$1", n(state.items.length)).replace("$2", n(Dl.all.size)) : n(Dl.all.size);
    $("title").append(el("span", { class: "count", text: count }));
  }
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
    openMenu(more, m.menu());
  };
  $("tools").replaceChildren(...m.tools(), ...(m.menu().length ? [more] : []));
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
    const b = el("button", { type: "button", class: "crumb", text: Bookmarks.titleOf(node), "data-guid": node.guid });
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
  $("bar").hidden = !!n || (state.view == "downloads" && state.loaded && !Dl.all.size);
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
  empty.hidden = !state.loaded || !!state.items.length || !!(state.view == "bookmarks" && Bookmarks.editing);
  empty.textContent = state.q ? t("noResults", state.q) : t(model().empty);
  renderSelection();
  if (state.view == "downloads" && rows()[0]) {
    rows()[0].tabIndex = 0;
  }
}

async function reload(keepScroll = false) {
  const token = ++state.token;
  const top = $("main").scrollTop;
  const focused = document.activeElement;
  const focusId = focused?.closest?.(".row")?.dataset.id;
  const focusAct = state.view == "downloads" && focused?.dataset?.act;
  let items;
  try {
    items = await model().load(true, keepScroll ? state.items.length : 0);
  } catch (e) {
    console.error(e);
    items = [];
  }
  if (!items || token != state.token) {
    return;
  }
  state.items = items;
  state.loaded = true;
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
      const row = rowById(focusId);
      const button = focusAct && (row?.querySelector(`[data-act="${focusAct}"]`) || row?.querySelector(".btn"));
      (button || row)?.focus({ preventScroll: true });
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
    const known = new Set(state.items.map(i => i.id));
    const items = (await History.load(false))?.filter(i => !known.has(i.id));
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
  items = items.filter(i => !i.root && i.group != "load");
  if (!items.length) {
    return;
  }
  await model().remove(items);
  for (const i of items) {
    state.sel.delete(i.id);
  }
  toast(
    t(state.view == "downloads" ? "dlRemoved" : "deleted", items.length),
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
    case "start":
      Dl.start(item.d);
      break;
    case "pause":
      item.d.cancel().catch(() => {});
      break;
    case "stop":
      Dl.stop(item.d).catch(console.error);
      break;
    case "allow":
      Dl.allow(item.d).catch(console.error);
      break;
    default:
      activate(item, e);
  }
}

function setView(view, push = true) {
  const clear = view == "loeschen";
  if (clear) {
    view = "history";
    push = false;
    window.history.replaceState(null, "", "#history");
  }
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
  state.loaded = false;
  Bookmarks.editing = null;
  closeMenu();
  closeConfirm();
  $("clear").close();
  render();
  reload();
  if (clear) {
    ClearHistory.open();
  }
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
    const button = e.target.closest("[data-act]");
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
      if (e.detail < 2) {
        activate(h.item, e);
      }
    } else {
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
      if (state.view == "history" && History.site(h.item.url)) {
        entries.push({ label: t("deleteSite"), run: () => History.removeSite(h.item.url).catch(console.error) });
      }
      if (state.view == "bookmarks" && !h.item.root) {
        const point = { x: e.clientX, y: e.clientY };
        entries.splice(entries.length - 1, 0, { label: t("moveTo"), keep: true, run: () => Bookmarks.moveMenu(h.item, h.row, point) });
      }
      openMenu(h.row, entries, { x: e.clientX, y: e.clientY });
    }
  });
  let drag = null;
  const clearDrop = () => {
    for (const n of document.querySelectorAll("[data-drop]")) {
      n.removeAttribute("data-drop");
    }
  };
  // wohin der Zeiger gerade zeigt: in einen Ordner (Mitte der Zeile) oder zwischen zwei Zeilen
  const dropAt = e => {
    const h = hit(e);
    if (!drag || !h?.item || state.q) {
      return null;
    }
    const r = h.row.getBoundingClientRect();
    const part = (e.clientY - r.top) / r.height;
    const order = state.sort.bookmarks == "own" && state.folder && !h.item.root;
    if (h.item.kind == "folder" && (!order || (part > 0.25 && part < 0.75))) {
      return Bookmarks.canMove(drag, h.item.id) ? { row: h.row, how: "into", parent: h.item.id } : null;
    }
    if (!order || drag.includes(h.item.id) || !Bookmarks.canMove(drag, state.folder)) {
      return null;
    }
    const after = part >= 0.5;
    return { row: h.row, how: after ? "after" : "before", parent: state.folder, index: h.item.node.index + (after ? 1 : 0) };
  };
  list.addEventListener("dragstart", e => {
    const h = hit(e);
    if (state.view != "bookmarks" || !h?.item || h.item.root || e.target.closest(".editor")) {
      e.preventDefault();
      return;
    }
    drag = Bookmarks.group(h.item);
    e.dataTransfer.effectAllowed = "move";
    e.dataTransfer.setData("text/plain", h.item.url || h.item.title);
    if (h.item.url) {
      e.dataTransfer.setData("text/uri-list", h.item.url);
    }
  });
  list.addEventListener("dragover", e => {
    const d = dropAt(e);
    clearDrop();
    if (d) {
      e.preventDefault();
      e.dataTransfer.dropEffect = "move";
      d.row.dataset.drop = d.how;
    }
  });
  list.addEventListener("dragleave", e => {
    if (!list.contains(e.relatedTarget)) {
      clearDrop();
    }
  });
  list.addEventListener("drop", e => {
    const d = dropAt(e);
    clearDrop();
    if (d) {
      e.preventDefault();
      Bookmarks.move(drag, d.parent, d.index).catch(console.error);
    }
  });
  addEventListener("drop", e => {
    if (drag) {
      e.preventDefault();
    }
  });
  addEventListener("dragend", () => {
    drag = null;
    clearDrop();
  });
  const crumbGuid = e => {
    const b = e.target.closest?.(".crumb");
    return drag && b && b.dataset.guid && b.dataset.guid != state.folder && Bookmarks.canMove(drag, b.dataset.guid) ? b : null;
  };
  $("crumbs").addEventListener("dragover", e => {
    const b = crumbGuid(e);
    clearDrop();
    if (b) {
      e.preventDefault();
      e.dataTransfer.dropEffect = "move";
      b.dataset.drop = "into";
    }
  });
  $("crumbs").addEventListener("dragleave", clearDrop);
  $("crumbs").addEventListener("drop", e => {
    const b = crumbGuid(e);
    clearDrop();
    if (b) {
      e.preventDefault();
      Bookmarks.move(drag, b.dataset.guid).catch(console.error);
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
      case "ArrowRight":
      case "ArrowLeft":
        if (item?.kind == "download") {
          e.preventDefault();
          const stops = [row, ...row.querySelectorAll("[data-act]")];
          const step = (e.key == "ArrowRight") == (document.dir != "rtl") ? 1 : -1;
          stops[Math.max(0, Math.min(stops.length - 1, stops.indexOf(e.target) + step))].focus();
        }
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
      if (!$("confirm").hidden) {
        closeConfirm(true);
      } else if (!$("menu").hidden) {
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
    if (!$("confirm").hidden && !e.target.closest("#confirm")) {
      closeConfirm();
    }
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
    if (!document.hidden && state.view == "downloads") {
      Dl.refresh();
    }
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
