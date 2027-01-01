// Lunera Vault: frühere Passwörter und Papierkorb. Beides liegt in den vorhandenen verschlüsselten Datensätzen.
// Frühere Passwörter stehen im Eintrag selbst (history), der Papierkorb im Datensatz der Gruppen (trash).
// Ältere Apps kennen die Felder nicht und zeigen sie nicht an.

export const HISTORY_MAX = 5;
export const TRASH_MS = 30 * 864e5;

export function withHistory(old, next, now = Date.now()) {
  if (!old) return next;
  const before = Array.isArray(old.history) ? old.history : [];
  if (!old.password || old.password === next.password) return before.length ? { ...next, history: before } : next;
  const history = [{ password: old.password, at: now }, ...before.filter(x => x.password !== old.password)].slice(0, HISTORY_MAX);
  return { ...next, history };
}

export function liveTrash(trash, now = Date.now()) {
  return (Array.isArray(trash) ? trash : []).filter(t => t && t.id && t.data && now - t.at < TRASH_MS);
}

export function addToTrash(trash, id, data, now = Date.now()) {
  return [{ id, data, at: now }, ...liveTrash(trash, now).filter(t => t.id !== id)];
}

// Vorgeschlagene Passwörter einen Tag lang behalten, verschlüsselt mit dem Tresorschlüssel
export const GENERATED_MS = 864e5;
export function liveGenerated(list, who, now = Date.now()) {
  return (Array.isArray(list) ? list : []).filter(g => g && now - g.at < GENERATED_MS && (!who || g.who === who));
}
