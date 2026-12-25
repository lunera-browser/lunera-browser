// Texte der Abfragen auf Webseiten, je Sprache der Oberfläche. {0} ist ein Platzhalter.
const KEYS = ['suggestTitle', 'fillTitle', 'one', 'many', 'none', 'entry', 'noUserShort', 'suggest', 'generated', 'again', 'use',
  'filled', 'fillFailed', 'askUpdate', 'askSave', 'noUser', 'replaces', 'later', 'update', 'save', 'updated', 'saved', 'saveFailed',
  'notSignedIn', 'mismatch', 'late'];
const ROWS = {
  de: ['Lunera Vault: starkes Passwort vorschlagen', 'Lunera Vault: Anmeldung ausfüllen', '1 Anmeldung', '{0} Anmeldungen', 'Für diese Seite ist nichts gespeichert.', 'Eintrag', '(kein Benutzername)', 'Starkes Passwort vorschlagen', 'Lunera Vault hat ein sicheres Passwort erzeugt:', 'Neu', 'Verwenden',
    'Starkes Passwort eingetragen. Nach dem Absenden kannst du es in Lunera Vault speichern.', 'Ausfüllen hat nicht geklappt', 'Passwort in Lunera Vault aktualisieren?', 'Passwort in Lunera Vault speichern?', 'Kein Benutzername', ', ersetzt das gespeicherte Passwort von „{0}“.', 'Nicht jetzt', 'Aktualisieren', 'Speichern', 'Passwort in Lunera Vault aktualisiert', 'In Lunera Vault gespeichert', 'Speichern hat nicht geklappt',
    'Nicht angemeldet', 'Der Eintrag passt nicht zu dieser Seite', 'Zu spät, bitte melde dich noch einmal an.'],
  en: ['Lunera Vault: suggest a strong password', 'Lunera Vault: fill in sign-in', '1 sign-in', '{0} sign-ins', 'Nothing is saved for this page.', 'Entry', '(no username)', 'Suggest a strong password', 'Lunera Vault generated a secure password:', 'New', 'Use',
    'Strong password filled in. After submitting you can save it in Lunera Vault.', 'Could not fill in', 'Update password in Lunera Vault?', 'Save password in Lunera Vault?', 'No username', ', replaces the saved password of “{0}”.', 'Not now', 'Update', 'Save', 'Password updated in Lunera Vault', 'Saved in Lunera Vault', 'Could not save',
    'Not signed in', 'Entry does not match this page', 'Too late, please sign in again.'],
  nl: ['Lunera Vault: sterk wachtwoord voorstellen', 'Lunera Vault: aanmelding invullen', '1 aanmelding', '{0} aanmeldingen', 'Voor deze pagina is niets opgeslagen.', 'Item', '(geen gebruikersnaam)', 'Sterk wachtwoord voorstellen', 'Lunera Vault heeft een veilig wachtwoord gemaakt:', 'Nieuw', 'Gebruiken',
    'Sterk wachtwoord ingevuld. Na het verzenden kun je het opslaan in Lunera Vault.', 'Invullen is niet gelukt', 'Wachtwoord bijwerken in Lunera Vault?', 'Wachtwoord opslaan in Lunera Vault?', 'Geen gebruikersnaam', ', vervangt het opgeslagen wachtwoord van ‘{0}’.', 'Niet nu', 'Bijwerken', 'Opslaan', 'Wachtwoord bijgewerkt in Lunera Vault', 'Opgeslagen in Lunera Vault', 'Opslaan is niet gelukt',
    'Niet aangemeld', 'Het item past niet bij deze pagina', 'Te laat, meld je opnieuw aan.'],
  fr: ['Lunera Vault : proposer un mot de passe fort', 'Lunera Vault : remplir l’identifiant', '1 identifiant', '{0} identifiants', 'Rien n’est enregistré pour cette page.', 'Entrée', '(aucun nom d’utilisateur)', 'Proposer un mot de passe fort', 'Lunera Vault a créé un mot de passe sûr :', 'Nouveau', 'Utiliser',
    'Mot de passe fort saisi. Après l’envoi, tu pourras l’enregistrer dans Lunera Vault.', 'Le remplissage a échoué', 'Mettre à jour le mot de passe dans Lunera Vault ?', 'Enregistrer le mot de passe dans Lunera Vault ?', 'Aucun nom d’utilisateur', ', remplace le mot de passe enregistré de « {0} ».', 'Pas maintenant', 'Mettre à jour', 'Enregistrer', 'Mot de passe mis à jour dans Lunera Vault', 'Enregistré dans Lunera Vault', 'L’enregistrement a échoué',
    'Non connecté', 'L’entrée ne correspond pas à cette page', 'Trop tard, reconnecte-toi.'],
  es: ['Lunera Vault: sugerir una contraseña segura', 'Lunera Vault: rellenar inicio de sesión', '1 inicio de sesión', '{0} inicios de sesión', 'No hay nada guardado para esta página.', 'Entrada', '(sin nombre de usuario)', 'Sugerir una contraseña segura', 'Lunera Vault ha creado una contraseña segura:', 'Nueva', 'Usar',
    'Contraseña segura rellenada. Después de enviarla puedes guardarla en Lunera Vault.', 'No se pudo rellenar', '¿Actualizar la contraseña en Lunera Vault?', '¿Guardar la contraseña en Lunera Vault?', 'Sin nombre de usuario', ', sustituye la contraseña guardada de «{0}».', 'Ahora no', 'Actualizar', 'Guardar', 'Contraseña actualizada en Lunera Vault', 'Guardada en Lunera Vault', 'No se pudo guardar',
    'Sin sesión iniciada', 'La entrada no corresponde a esta página', 'Demasiado tarde, vuelve a iniciar sesión.'],
  ja: ['Lunera Vault: 強力なパスワードを提案', 'Lunera Vault: ログイン情報を入力', 'ログイン情報 1 件', 'ログイン情報 {0} 件', 'このページには何も保存されていません。', '項目', '（ユーザー名なし）', '強力なパスワードを提案', 'Lunera Vault が安全なパスワードを生成しました:', '別の候補', '使用',
    '強力なパスワードを入力しました。送信後に Lunera Vault に保存できます。', '入力できませんでした', 'Lunera Vault のパスワードを更新しますか？', 'パスワードを Lunera Vault に保存しますか？', 'ユーザー名なし', '（「{0}」の保存済みパスワードを置き換えます）', '後で', '更新', '保存', 'Lunera Vault のパスワードを更新しました', 'Lunera Vault に保存しました', '保存できませんでした',
    'サインインしていません', 'この項目はこのページに対応していません', '時間切れです。もう一度サインインしてください。'],
  pl: ['Lunera Vault: zaproponuj silne hasło', 'Lunera Vault: wypełnij dane logowania', 'Dane logowania: 1', 'Dane logowania: {0}', 'Dla tej strony nic nie zapisano.', 'Wpis', '(brak nazwy użytkownika)', 'Zaproponuj silne hasło', 'Lunera Vault utworzył bezpieczne hasło:', 'Nowe', 'Użyj',
    'Wpisano silne hasło. Po wysłaniu możesz je zapisać w Lunera Vault.', 'Nie udało się wypełnić', 'Zaktualizować hasło w Lunera Vault?', 'Zapisać hasło w Lunera Vault?', 'Brak nazwy użytkownika', ', zastępuje zapisane hasło wpisu „{0}”.', 'Nie teraz', 'Aktualizuj', 'Zapisz', 'Zaktualizowano hasło w Lunera Vault', 'Zapisano w Lunera Vault', 'Nie udało się zapisać',
    'Nie zalogowano', 'Wpis nie pasuje do tej strony', 'Za późno, zaloguj się ponownie.'],
  zh: ['Lunera Vault：建议强密码', 'Lunera Vault：填写登录信息', '1 个登录信息', '{0} 个登录信息', '此页面没有已保存的内容。', '条目', '（无用户名）', '建议强密码', 'Lunera Vault 已生成安全密码：', '换一个', '使用',
    '已填入强密码。提交后可将其保存到 Lunera Vault。', '无法填写', '更新 Lunera Vault 中的密码？', '将密码保存到 Lunera Vault？', '无用户名', '，将替换“{0}”已保存的密码。', '暂不', '更新', '保存', '已更新 Lunera Vault 中的密码', '已保存到 Lunera Vault', '无法保存',
    '未登录', '该条目与此页面不匹配', '已超时，请重新登录。'],
  cs: ['Lunera Vault: navrhnout silné heslo', 'Lunera Vault: vyplnit přihlášení', 'Přihlášení: 1', 'Přihlášení: {0}', 'Pro tuto stránku není nic uloženo.', 'Položka', '(bez uživatelského jména)', 'Navrhnout silné heslo', 'Lunera Vault vytvořil bezpečné heslo:', 'Nové', 'Použít',
    'Silné heslo je vyplněné. Po odeslání ho můžeš uložit do Lunera Vault.', 'Vyplnění se nezdařilo', 'Aktualizovat heslo v Lunera Vault?', 'Uložit heslo do Lunera Vault?', 'Bez uživatelského jména', ', nahradí uložené heslo položky „{0}“.', 'Teď ne', 'Aktualizovat', 'Uložit', 'Heslo v Lunera Vault aktualizováno', 'Uloženo v Lunera Vault', 'Uložení se nezdařilo',
    'Nepřihlášeno', 'Položka neodpovídá této stránce', 'Příliš pozdě, přihlas se znovu.'],
};

export function pickLang(...wanted) {
  return wanted.map(l => String(l || '').toLowerCase().split('-')[0]).find(l => Object.hasOwn(ROWS, l)) || 'en';
}
export function pageTexts(lang) {
  const row = ROWS[lang] || ROWS.en;
  return Object.fromEntries(KEYS.map((k, i) => [k, row[i]]));
}
