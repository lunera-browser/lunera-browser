# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

options-select-default-tools-label = Standard-Entwicklerwerkzeuge
options-tool-not-supported-label = * Vom aktuellen Ziel der Werkzeugkiste nicht unterstützt
options-select-additional-tools-label = Von Add-ons installierte Entwicklerwerkzeuge
options-select-enabled-toolbox-buttons-label = Verfügbare Schaltflächen der Werkzeugkiste
options-context-inspector = Inspektor
options-show-user-agent-styles-label = Browser-Stile anzeigen
options-show-user-agent-styles-tooltip =
    .title = Wenn aktiviert, werden die vom Browser geladenen Standardstile angezeigt.
options-show-user-agent-shadow-dom-label = Shadow-DOM des Browsers anzeigen
options-show-user-agent-shadow-dom-tooltip =
    .title = Wenn aktiviert, werden vom Browser verwaltete Shadow-DOM-Elemente angezeigt.
options-collapse-attrs-label = DOM-Attribute kürzen
options-collapse-attrs-tooltip =
    .title = Lange Attribute im Inspektor kürzen
options-show-comments-label = Kommentare anzeigen
options-show-comments-tooltip =
    .title = Kommentarknoten im Inspektor anzeigen
options-inspector-draggable-properties-label = Größenwerte durch Klicken und Ziehen bearbeiten
options-inspector-draggable-properties-tooltip =
    .title = Größenwerte in der Regelansicht des Inspektors durch Klicken und Ziehen bearbeiten.
options-inspector-simplified-highlighters-label = Einfachere Hervorhebungen bei prefers-reduced-motion verwenden
options-inspector-simplified-highlighters-tooltip =
    .title = Aktiviert vereinfachte Hervorhebungen, wenn prefers-reduced-motion aktiviert ist. Statt gefüllter Rechtecke werden Linien um hervorgehobene Elemente gezeichnet, um Blitzeffekte zu vermeiden.
options-inspector-rules-focus-next-on-enter-label = Nächstes Eingabefeld mit <kbd>Eingabetaste</kbd> fokussieren
options-inspector-rules-focus-next-on-enter-tooltip =
    .title = Wenn aktiviert, springt der Fokus beim Drücken der Eingabetaste während der Bearbeitung eines Selektors, eines Eigenschaftsnamens oder eines Werts zum nächsten Eingabefeld.
options-default-color-unit-label = Standard-Farbeinheit
options-default-color-unit-authored = Wie im Original
options-default-color-unit-name = Farbnamen
options-webconsole-label = Web-Konsole
options-webconsole-split-console-label = Geteilte Konsole aktivieren
options-webconsole-split-console-tooltip =
    .title = Geteilte Konsole mit der Escape-Taste öffnen
options-styleeditor-label = Stilbearbeitung
options-stylesheet-autocompletion-label = CSS automatisch vervollständigen
options-stylesheet-autocompletion-tooltip =
    .title = CSS-Eigenschaften, -Werte und -Selektoren bei der Eingabe in der Stilbearbeitung automatisch vervollständigen
options-screenshot-label = Verhalten bei Bildschirmfotos
options-screenshot-clipboard-only-label = Bildschirmfoto nur in Zwischenablage
options-screenshot-clipboard-tooltip2 =
    .title = Speichert das Bildschirmfoto direkt in der Zwischenablage
options-screenshot-audio-label = Kamerageräusch abspielen
options-screenshot-audio-tooltip =
    .title = Aktiviert das Kamerageräusch beim Aufnehmen eines Bildschirmfotos
options-sourceeditor-label = Editor-Einstellungen
options-sourceeditor-detectindentation-tooltip =
    .title = Einrückung anhand des Quelltexts ermitteln
options-sourceeditor-detectindentation-label = Einrückung erkennen
options-sourceeditor-autoclosebrackets-tooltip =
    .title = Schließende Klammern automatisch einfügen
options-sourceeditor-autoclosebrackets-label = Klammern automatisch schließen
options-sourceeditor-expandtab-tooltip =
    .title = Leerzeichen statt des Tabulatorzeichens verwenden
options-sourceeditor-expandtab-label = Mit Leerzeichen einrücken
options-sourceeditor-tabsize-label = Tabulatorgröße
options-sourceeditor-keybinding-label = Tastenbelegung
options-sourceeditor-keybinding-default-label = Standard
options-local-mode-label = Lokaler Modus
options-local-mode-only-work-locally = Der lokale Modus funktioniert nur lokal und ist beim Debuggen externer Kontexte deaktiviert
options-local-mode-behavior = Mit dem lokalen Modus können Sie lokale Dateien ohne externe Abhängigkeit über eine https-URL laden. Die URLs können nur aus Tabs mit geöffneten Entwicklerwerkzeugen geladen werden.
options-local-mode-domain-label = Eigene Domain:
options-local-mode-origin-input =
    .placeholder = Ursprung für die lokale Zuordnung
options-local-mode-origin-conflict = Dieser Ursprung steht im Konflikt mit einer anderen vorhandenen Zuordnung
options-local-mode-origin-invalid = Dieser Ursprung ist ungültig
options-local-mode-folder-label = Lokaler Ordner:
options-local-mode-choose-folder = Durchsuchen…
    .title = Lokalen Ordner für diese Zuordnung auswählen
options-local-mode-choose-folder-picker-title = Ordner des lokalen Modus auswählen für: { $url }
options-local-mode-folder-invalid = Dieser Ordner existiert nicht oder ist ungültig.
options-local-mode-toggle =
    .title = Diese lokale Zuordnung umschalten
options-local-mode-toggle-enable = Aktivieren
options-local-mode-toggle-disable = Deaktivieren
options-local-mode-navigate-to =
    .title = URL dieser Zuordnung aufrufen
options-local-mode-confirm-deletion = Möchten Sie die Zuordnung „{ $mappingOrigin }“ entfernen?
options-local-mode-new-mapping = Neue lokale Zuordnung hinzufügen
options-context-advanced-settings = Erweiterte Einstellungen
options-disable-http-cache-label = HTTP-Cache deaktivieren (wenn die Werkzeugkiste geöffnet ist)
options-disable-http-cache-tooltip =
    .title = Wenn aktiviert, wird der HTTP-Cache für alle Tabs mit geöffneter Werkzeugkiste deaktiviert. Service Workers sind davon nicht betroffen.
options-disable-javascript-label-2 = JavaScript deaktivieren
options-disable-javascript-tooltip =
    .title = Wenn aktiviert, wird JavaScript für den aktuellen Tab deaktiviert. Beim Schließen des Tabs oder der Werkzeugkiste wird diese Einstellung verworfen.
options-enable-chrome-label = Werkzeugkisten zum Debuggen von Browser-Oberfläche und Add-ons aktivieren
options-enable-chrome-tooltip =
    .title = Wenn aktiviert, können Sie verschiedene Entwicklerwerkzeuge im Browser-Kontext verwenden (über Extras > Web-Entwickler > Browser-Werkzeugkiste) und Add-ons über die Add-ons-Verwaltung debuggen
options-enable-remote-label = Externes Debuggen aktivieren
options-enable-remote-tooltip2 =
    .title = Wenn aktiviert, kann diese Browser-Instanz extern debuggt werden
options-enable-f12-label = F12-Taste zum Öffnen oder Schließen der Entwicklerwerkzeuge verwenden
options-enable-f12-tooltip =
    .title = Wenn aktiviert, öffnet oder schließt die F12-Taste die Werkzeugkiste der Entwicklerwerkzeuge
options-enable-custom-formatters-label = Eigene Formatierer aktivieren
options-enable-custom-formatters-tooltip =
    .title = Wenn aktiviert, können Websites eigene Formatierer für DOM-Objekte definieren
options-enable-service-workers-http-label = Service Workers über HTTP aktivieren (wenn die Werkzeugkiste geöffnet ist)
options-enable-service-workers-http-tooltip =
    .title = Wenn aktiviert, werden Service Workers über HTTP für alle Tabs mit geöffneter Werkzeugkiste aktiviert.
options-source-maps-label = Source-Maps aktivieren
options-source-maps-tooltip =
    .title = Wenn aktiviert, werden Quellen in den Werkzeugen zugeordnet.
options-context-triggers-page-refresh-temporary = (nur aktuelle Sitzung, lädt die Seite neu)
options-context-triggers-page-refresh-persists = (lädt die Seite neu)
options-auto-theme-label = Automatisch
options-deprecation-notice = Veraltet. Weitere Informationen…

### en-US

### Localization for Developer Tools options

## Default Developer Tools section

# The label for the heading of the radiobox corresponding to the theme
options-select-dev-tools-theme-label = Themes

## Inspector section

## "Default Color Unit" options for the Inspector

options-default-color-unit-hex = Hex
options-default-color-unit-hsl = HSL(A)
options-default-color-unit-rgb = RGB(A)
options-default-color-unit-hwb = HWB

## Web Console section

## Style Editor section

## Screenshot section

## Editor section

## Local Mode section

## Advanced section

# This is used to add a * marker to the label for the Options Panel tool checkbox for the
# tool which is not supported for the current toolbox target.
# Variables:
#   $toolLabel (String): The name of the tool not being supported
options-tool-not-supported-marker = { $toolLabel } *
