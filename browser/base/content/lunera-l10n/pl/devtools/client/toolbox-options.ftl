# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

options-select-default-tools-label = Domyślne narzędzia dla programistów
options-tool-not-supported-label = * Nieobsługiwane dla bieżącego celu narzędzi
options-select-additional-tools-label = Narzędzia dla programistów zainstalowane przez dodatki
options-select-enabled-toolbox-buttons-label = Dostępne przyciski narzędzi
options-select-dev-tools-theme-label = Motywy
options-context-inspector = Inspektor
options-show-user-agent-styles-label = Style przeglądarki
options-show-user-agent-styles-tooltip =
    .title = Włączenie tej opcji spowoduje wyświetlanie domyślnych stylów wczytywanych przez przeglądarkę.
options-show-user-agent-shadow-dom-label = Shadow DOM przeglądarki
options-show-user-agent-shadow-dom-tooltip =
    .title = Włączenie tej opcji spowoduje wyświetlanie elementów Shadow DOM obsługiwanych przez przeglądarkę.
options-collapse-attrs-label = Skracanie atrybutów DOM
options-collapse-attrs-tooltip =
    .title = Skracaj długie atrybuty w inspektorze
options-show-comments-label = Komentarze
options-show-comments-tooltip =
    .title = Wyświetlaj węzły komentarzy w inspektorze
options-inspector-draggable-properties-label = Edycja rozmiarów przez przeciąganie
options-inspector-draggable-properties-tooltip =
    .title = Klikaj i przeciągaj, aby edytować wartości rozmiarów w widoku reguł inspektora.
options-inspector-simplified-highlighters-label = Prostsze wyróżnienia przy prefers-reduced-motion
options-inspector-simplified-highlighters-tooltip =
    .title = Włącza uproszczone wyróżnienia przy włączonej opcji prefers-reduced-motion. Rysuje linie zamiast wypełnionych prostokątów wokół wyróżnianych elementów, aby uniknąć migania.
options-inspector-rules-focus-next-on-enter-label = Przechodzenie do następnego pola po <kbd>Enter</kbd>
options-inspector-rules-focus-next-on-enter-tooltip =
    .title = Po włączeniu naciśnięcie klawisza Enter podczas edycji selektora, nazwy lub wartości właściwości przenosi do następnego pola.
options-default-color-unit-label = Domyślna jednostka koloru
options-default-color-unit-authored = Zgodnie z oryginałem
options-default-color-unit-name = Nazwy kolorów
options-webconsole-label = Konsola internetowa
options-webconsole-split-console-label = Włącz podzieloną konsolę
options-webconsole-split-console-tooltip =
    .title = Otwórz podzieloną konsolę klawiszem Escape
options-styleeditor-label = Edytor stylów
options-stylesheet-autocompletion-label = Autouzupełnianie CSS
options-stylesheet-autocompletion-tooltip =
    .title = Uzupełniaj właściwości, wartości i selektory CSS w edytorze stylów podczas pisania
options-screenshot-label = Zrzuty ekranu
options-screenshot-clipboard-only-label = Zrzut ekranu tylko do schowka
options-screenshot-clipboard-tooltip2 =
    .title = Zapisuje zrzut ekranu bezpośrednio do schowka
options-screenshot-audio-label = Dźwięk migawki aparatu
options-screenshot-audio-tooltip =
    .title = Włącza dźwięk aparatu podczas wykonywania zrzutu ekranu
options-sourceeditor-label = Preferencje edytora
options-sourceeditor-detectindentation-tooltip =
    .title = Rozpoznawaj wcięcia na podstawie treści źródła
options-sourceeditor-detectindentation-label = Wykrywanie wcięć
options-sourceeditor-autoclosebrackets-tooltip =
    .title = Automatycznie wstawiaj nawiasy zamykające
options-sourceeditor-autoclosebrackets-label = Automatyczne zamykanie nawiasów
options-sourceeditor-expandtab-tooltip =
    .title = Używaj spacji zamiast znaku tabulacji
options-sourceeditor-expandtab-label = Wcięcia spacjami
options-sourceeditor-tabsize-label = Szerokość tabulacji
options-sourceeditor-keybinding-label = Skróty klawiszowe
options-sourceeditor-keybinding-default-label = Domyślne
options-local-mode-label = Tryb lokalny
options-local-mode-only-work-locally = Tryb lokalny działa tylko lokalnie i jest wyłączony podczas debugowania zdalnych kontekstów
options-local-mode-behavior = Tryb lokalny umożliwia wczytywanie lokalnych plików przez adres URL https bez zewnętrznych zależności. Adresy te można wczytać tylko w kartach z otwartymi narzędziami dla programistów.
options-local-mode-domain-label = Własna domena:
options-local-mode-origin-input =
    .placeholder = Źródło dla mapowania lokalnego
options-local-mode-origin-conflict = To źródło jest w konflikcie z innym istniejącym mapowaniem
options-local-mode-origin-invalid = To źródło jest nieprawidłowe
options-local-mode-folder-label = Folder lokalny:
options-local-mode-choose-folder = Przeglądaj…
    .title = Wybierz folder lokalny udostępniany przez to mapowanie
options-local-mode-choose-folder-picker-title = Wybierz folder trybu lokalnego dla: { $url }
options-local-mode-folder-invalid = Ten folder nie istnieje lub jest nieprawidłowy.
options-local-mode-toggle =
    .title = Przełącz to mapowanie lokalne
options-local-mode-toggle-enable = Włącz
options-local-mode-toggle-disable = Wyłącz
options-local-mode-navigate-to =
    .title = Przejdź pod adres URL tego mapowania
options-local-mode-confirm-deletion = Czy usunąć mapowanie „{ $mappingOrigin }”?
options-local-mode-new-mapping = Dodaj nowe mapowanie lokalne
options-context-advanced-settings = Ustawienia zaawansowane
options-disable-http-cache-label = Wyłącz pamięć podręczną HTTP (gdy narzędzia są otwarte)
options-disable-http-cache-tooltip =
    .title = Włączenie tej opcji spowoduje wyłączenie pamięci podręcznej HTTP we wszystkich kartach z otwartymi narzędziami. Ta opcja nie wpływa na service workery.
options-disable-javascript-label-2 = Wyłącz JavaScript
options-disable-javascript-tooltip =
    .title = Włączenie tej opcji spowoduje wyłączenie obsługi JavaScriptu w bieżącej karcie. Po zamknięciu karty lub narzędzi to ustawienie zostanie zapomniane.
options-enable-chrome-label = Narzędzia do debugowania interfejsu przeglądarki i dodatków
options-enable-chrome-tooltip =
    .title = Włączenie tej opcji pozwoli używać różnych narzędzi dla programistów w kontekście przeglądarki (przez Narzędzia > Narzędzia dla programistów > Narzędzia przeglądarki) i debugować dodatki z menedżera dodatków
options-enable-remote-label = Włącz zdalne debugowanie
options-enable-remote-tooltip2 =
    .title = Włączenie tej opcji pozwoli zdalnie debugować tę instancję przeglądarki
options-enable-f12-label = Otwieranie i zamykanie narzędzi klawiszem F12
options-enable-f12-tooltip =
    .title = Włączenie tej opcji przypisze klawisz F12 do otwierania i zamykania narzędzi dla programistów
options-enable-custom-formatters-label = Włącz własne formatery
options-enable-custom-formatters-tooltip =
    .title = Włączenie tej opcji pozwoli witrynom definiować własne formatery obiektów DOM
options-enable-service-workers-http-label = Włącz service workery przez HTTP (gdy narzędzia są otwarte)
options-enable-service-workers-http-tooltip =
    .title = Włączenie tej opcji spowoduje włączenie service workerów przez HTTP we wszystkich kartach z otwartymi narzędziami.
options-source-maps-label = Włącz mapy źródeł
options-source-maps-tooltip =
    .title = Po włączeniu tej opcji źródła będą mapowane w narzędziach.
options-context-triggers-page-refresh-temporary = (tylko bieżąca sesja, ponownie wczytuje stronę)
options-context-triggers-page-refresh-persists = (ponownie wczytuje stronę)
options-auto-theme-label = Automatyczny
options-deprecation-notice = Przestarzałe. Więcej informacji…

### en-US

### Localization for Developer Tools options

## Default Developer Tools section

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
