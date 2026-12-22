// Plattform der Gecko-Oberflaeche; ausserhalb von Gecko (Vorschau) gilt Windows.
export const PLATFORM = (() => {
  try {
    return ChromeUtils.importESModule('resource://gre/modules/AppConstants.sys.mjs').AppConstants.platform;
  } catch {
    return 'win';
  }
})();
export const IS_WIN = PLATFORM === 'win';
export const IS_MAC = PLATFORM === 'macosx';
const KEYS = IS_MAC ? ChromeUtils.importESModule('chrome://browser/content/LuneraKeys.sys.mjs').LuneraKeys.KEYS : {};

// macOS: Tastenkuerzel mit Zeichen in der ueblichen Reihenfolge (⌃⌥⇧⌘), ohne Pluszeichen
const MAC_MOD = { Ctrl: '⌘', Strg: '⌘', Cmd: '⌘', Control: '⌃', Shift: '⇧', Umschalt: '⇧', Maj: '⇧', 'Mayús': '⇧', Alt: '⌥', Option: '⌥' };
const MAC_KEY = { Left: '←', Right: '→', Up: '↑', Down: '↓', Plus: '+', Minus: '-', Comma: ',', Period: '.', PageUp: '⇞', PageDown: '⇟', 'Bild↑': '⇞', 'Bild↓': '⇟', Home: '↖', Pos1: '↖', End: '↘', Ende: '↘', Delete: '⌫', Entf: '⌫', Del: '⌫', Suppr: '⌫', Supr: '⌫', Backspace: '⌫', Enter: '↩', Eingabe: '↩', Tab: '⇥', Space: '␣', Escape: '⎋', Esc: '⎋' };
export function macCombo(combo, labels = {}) {
  const parts = combo.split('+');
  const key = parts.pop() || '+';
  const mods = [...new Set(parts.map(p => MAC_MOD[p] || p))].sort((a, b) => '⌃⌥⇧⌘'.indexOf(a) - '⌃⌥⇧⌘'.indexOf(b));
  return mods.join('') + (labels[key] || MAC_KEY[key] || key);
}
// Fliesstext: „Strg+Umschalt+P“ wird „⇧⌘P“, „dieser PC“ wird „dieser Mac“
export function macText(s) {
  return s
    .replace(/\b(?:Strg|Ctrl)\+Q\b/g, () => macCombo(KEYS.spotlight))
    .replace(/\b(?:Strg|Ctrl)\+Alt\+(?=\d)/g, () => macCombo(KEYS.space).replace('{n}', ''))
    .replace(/\b(?:Strg|Ctrl|Alt)(?:\+(?:Strg|Ctrl|Umschalt|Shift|Maj|Mayús|Alt))*\+[^\s)+,;]+/g, m => macCombo(m))
    .replace(/\b(Strg|Ctrl) (oder|or) Alt\b/g, '⌘ $2 ⌥')
    .replace(/\b(diesem|dieser|Diesem|Dieser|this|This|ce|Ce|este|Este) PC\b/g, '$1 Mac')
    .replace(/\b(deze|Deze) pc\b/g, '$1 Mac')
    .replace(/(この) ?PC/g, '$1 Mac')
    .replace(/此电脑/g, '这台 Mac');
}
