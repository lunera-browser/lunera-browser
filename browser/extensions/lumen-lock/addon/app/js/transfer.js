// Im Browser gespeicherte Passwörter in den Tresor übernehmen: dieselbe Abfrage in Lunera Vault und in den
// Einstellungen des Browsers. Übernehmen, prüfen und entfernen macht LumenAccounts.takeLogins.
// [Titel für 1, Titel für mehrere, Erklärung, Kästchen, Übernehmen, Nicht jetzt, läuft, Übernommen, Schon im Tresor,
//  Im Browser entfernt, Weiter im Browser, Grund, Fertig, Fehler, Programm offen]
const T = {
  de: ['1 gespeichertes Passwort übernehmen?', '# gespeicherte Passwörter übernehmen?', 'Bisher liegt die Anmeldung nur im Browser. Im Tresor schützt sie dein Master Passwort.', 'Danach aus dem Browser entfernen', 'Übernehmen', 'Nicht jetzt', 'Wird übernommen …', 'Übernommen', 'Schon im Tresor', 'Im Browser entfernt', 'Weiter im Browser', 'Anmeldefenster von Servern kann nur der Browser ausfüllen. Diese Passwörter bleiben deshalb auch dort.', 'Fertig', 'Das hat nicht geklappt. Deine Passwörter liegen weiter im Browser.', 'Schließe zuerst das Programm Lunera Vault. Deine Passwörter liegen weiter im Browser.'],
  en: ['Move 1 saved password to the vault?', 'Move # saved passwords to the vault?', 'So far your sign-ins are only stored in the browser. In the vault, your master password protects them.', 'Then remove from the browser', 'Move', 'Not now', 'Moving …', 'Moved', 'Already in the vault', 'Removed from the browser', 'Still in the browser', 'Only the browser can fill in server sign-in windows. These passwords therefore stay there too.', 'Done', 'That did not work. Your passwords are still in the browser.', 'Close the Lunera Vault program first. Your passwords are still in the browser.'],
  es: ['¿Pasar 1 contraseña guardada al Vault?', '¿Pasar # contraseñas guardadas al Vault?', 'Hasta ahora tus datos de acceso solo están en el navegador. En la bóveda los protege tu contraseña maestra.', 'Quitar después del navegador', 'Pasar', 'Ahora no', 'Pasando …', 'Pasadas', 'Ya en la bóveda', 'Quitadas del navegador', 'Siguen en el navegador', 'Solo el navegador puede rellenar las ventanas de acceso de servidores. Por eso estas contraseñas también se quedan allí.', 'Listo', 'No ha funcionado. Tus contraseñas siguen en el navegador.', 'Cierra primero el programa Lunera Vault. Tus contraseñas siguen en el navegador.'],
  fr: ['Transférer 1 mot de passe enregistré ?', 'Transférer # mots de passe enregistrés ?', 'Pour l’instant, tes identifiants sont seulement dans le navigateur. Dans le coffre, ton mot de passe principal les protège.', 'Les supprimer ensuite du navigateur', 'Transférer', 'Pas maintenant', 'Transfert …', 'Transférés', 'Déjà dans le coffre', 'Supprimés du navigateur', 'Toujours dans le navigateur', 'Seul le navigateur peut remplir les fenêtres de connexion des serveurs. Ces mots de passe y restent donc aussi.', 'Terminé', 'Cela n’a pas fonctionné. Tes mots de passe sont toujours dans le navigateur.', 'Ferme d’abord le programme Lunera Vault. Tes mots de passe sont toujours dans le navigateur.'],
  it: ['Trasferire 1 password salvata?', 'Trasferire # password salvate?', 'Finora i tuoi accessi sono solo nel browser. Nella cassaforte li protegge la tua password principale.', 'Poi rimuovi dal browser', 'Trasferisci', 'Non ora', 'Trasferimento …', 'Trasferite', 'Già nella cassaforte', 'Rimosse dal browser', 'Ancora nel browser', 'Solo il browser può compilare le finestre di accesso dei server. Queste password restano quindi anche lì.', 'Fine', 'Non ha funzionato. Le tue password sono ancora nel browser.', 'Chiudi prima il programma Lunera Vault. Le tue password sono ancora nel browser.'],
  pt: ['Transferir 1 palavra-passe guardada?', 'Transferir # palavras-passe guardadas?', 'Até agora os teus acessos estão só no navegador. No cofre, a tua palavra-passe mestra protege-os.', 'Remover depois do navegador', 'Transferir', 'Agora não', 'A transferir …', 'Transferidas', 'Já no cofre', 'Removidas do navegador', 'Ainda no navegador', 'Só o navegador pode preencher janelas de acesso de servidores. Por isso, estas palavras-passe também ficam lá.', 'Concluído', 'Não funcionou. As tuas palavras-passe continuam no navegador.', 'Fecha primeiro o programa Lunera Vault. As tuas palavras-passe continuam no navegador.'],
  tr: ['Kayıtlı 1 parola aktarılsın mı?', 'Kayıtlı # parola aktarılsın mı?', 'Giriş bilgilerin şimdilik yalnızca tarayıcıda. Kasada onları ana parolan korur.', 'Ardından tarayıcıdan kaldır', 'Aktar', 'Şimdi değil', 'Aktarılıyor …', 'Aktarılan', 'Zaten kasada', 'Tarayıcıdan kaldırılan', 'Hâlâ tarayıcıda', 'Sunucu giriş pencerelerini yalnızca tarayıcı doldurabilir. Bu parolalar bu yüzden orada da kalır.', 'Bitti', 'Olmadı. Parolaların hâlâ tarayıcıda.', 'Önce Lunera Vault programını kapat. Parolaların hâlâ tarayıcıda.'],
  pl: ['Przenieść zapisane hasło (1)?', 'Przenieść zapisane hasła (#)?', 'Na razie dane logowania są tylko w przeglądarce. W sejfie chroni je hasło główne.', 'Potem usuń z przeglądarki', 'Przenieś', 'Nie teraz', 'Przenoszenie …', 'Przeniesione', 'Już w sejfie', 'Usunięte z przeglądarki', 'Nadal w przeglądarce', 'Okna logowania serwerów wypełnia tylko przeglądarka. Dlatego te hasła zostają też w niej.', 'Gotowe', 'Nie udało się. Hasła są nadal w przeglądarce.', 'Najpierw zamknij program Lunera Vault. Hasła są nadal w przeglądarce.'],
  ru: ['Перенести сохранённый пароль (1)?', 'Перенести сохранённые пароли (#)?', 'Пока данные для входа есть только в браузере. В хранилище их защищает мастер-пароль.', 'Затем удалить из браузера', 'Перенести', 'Не сейчас', 'Перенос …', 'Перенесено', 'Уже в хранилище', 'Удалено из браузера', 'Остаётся в браузере', 'Окна входа на серверы заполняет только браузер. Поэтому эти пароли остаются и в нём.', 'Готово', 'Не получилось. Ваши пароли по-прежнему в браузере.', 'Сначала закройте программу Lunera Vault. Ваши пароли по-прежнему в браузере.'],
  zh: ['转移 1 个已保存的密码？', '转移 # 个已保存的密码？', '目前登录信息只保存在浏览器中。在保险库中，它们受主密码保护。', '之后从浏览器中移除', '转移', '以后再说', '正在转移…', '已转移', '已在保险库中', '已从浏览器移除', '仍在浏览器中', '服务器登录窗口只能由浏览器填写，因此这些密码也会保留在浏览器中。', '完成', '操作未成功。你的密码仍在浏览器中。', '请先关闭 Lunera Vault 程序。你的密码仍在浏览器中。'],
  nl: ['1 opgeslagen wachtwoord overnemen?', '# opgeslagen wachtwoorden overnemen?', 'Tot nu toe staan je inloggegevens alleen in de browser. In de kluis beschermt je hoofdwachtwoord ze.', 'Daarna uit de browser verwijderen', 'Overnemen', 'Niet nu', 'Wordt overgenomen …', 'Overgenomen', 'Al in de kluis', 'Uit de browser verwijderd', 'Nog in de browser', 'Alleen de browser kan inlogvensters van servers invullen. Deze wachtwoorden blijven daarom ook daar.', 'Klaar', 'Dat is niet gelukt. Je wachtwoorden staan nog in de browser.', 'Sluit eerst het programma Lunera Vault. Je wachtwoorden staan nog in de browser.'],
  ja: ['保存済みのパスワード1件を移しますか？', '保存済みのパスワード#件を移しますか？', '今のところ、ログイン情報はブラウザーにだけあります。保管庫ではマスターパスワードが保護します。', 'その後ブラウザーから削除する', '移す', '今はしない', '移しています…', '移した件数', 'すでに保管庫にある件数', 'ブラウザーから削除した件数', 'ブラウザーに残る件数', 'サーバーのログイン画面に入力できるのはブラウザーだけです。そのため、これらのパスワードはブラウザーにも残ります。', '完了', 'うまくいきませんでした。パスワードはブラウザーに残っています。', '先にLunera Vaultのプログラムを閉じてください。パスワードはブラウザーに残っています。'],
  cs: ['Převzít uložené heslo (1)?', 'Převzít uložená hesla (#)?', 'Přihlašovací údaje jsou zatím jen v prohlížeči. V trezoru je chrání hlavní heslo.', 'Potom odebrat z prohlížeče', 'Převzít', 'Teď ne', 'Přebírání …', 'Převzato', 'Už v trezoru', 'Odebráno z prohlížeče', 'Zůstává v prohlížeči', 'Přihlašovací okna serverů umí vyplnit jen prohlížeč. Tato hesla proto zůstanou i v něm.', 'Hotovo', 'Nepodařilo se to. Hesla jsou stále v prohlížeči.', 'Nejdřív zavři program Lunera Vault. Hesla jsou stále v prohlížeči.']
};

export const transferTitle = (n, lang) => { const t = T[lang] || T.en; return n === 1 ? t[0] : t[1].replace('#', n.toLocaleString(lang)); };

// take(remove) → { taken, there, removed, kept, failed } oder { error }. close(changed) beim Schließen.
// buttonSize: Klasse für die Knopfgröße der jeweiligen Seite
export function transferBox(doc, count, lang, take, close, buttonSize = '') {
  const t = T[lang] || T.en;
  const el = (tag, cls, ...kids) => { const e = doc.createElement(tag); if (cls) e.className = cls; e.append(...kids); return e; };
  const button = (label, cls, run) => { const b = el('button', ('btn ' + cls + ' ' + buttonSize).trim(), label); b.type = 'button'; b.addEventListener('click', run); return b; };
  const box = el('div', 'vault-transfer');
  box.setAttribute('translate', 'no');
  const check = el('input'); check.type = 'checkbox'; check.name = 'transfer-remove';
  const err = el('p', 'error'); err.setAttribute('role', 'alert');
  const skip = button(t[5], '', () => close(false));
  const go = button(t[4], 'btn-primary', async () => {
    go.disabled = skip.disabled = check.disabled = true;
    go.textContent = t[6];
    err.textContent = '';
    let r;
    try { r = await take(check.checked); } catch { r = null; }
    if (!r || r.error || (!r.taken && !r.there)) {
      go.disabled = skip.disabled = check.disabled = false;
      go.textContent = t[4];
      err.textContent = r && r.error === 'program' ? t[14] : t[13];
      return;
    }
    const line = (label, n) => (n ? [el('div', '', el('span', '', label), el('b', '', n.toLocaleString(lang)))] : []);
    const left = r.kept + r.failed;
    box.replaceChildren(el('div', 'vault-transfer-sum', ...line(t[7], r.taken), ...line(t[8], r.there), ...line(t[9], r.removed), ...line(t[10], left)));
    if (r.server && check.checked) box.append(el('p', 'muted', t[11]));
    const done = button(t[12], 'btn-primary', () => close(true));
    box.append(el('div', 'actions', done));
    done.focus();
  });
  box.append(el('h2', '', transferTitle(count, lang)), el('p', 'muted', t[2]),
    el('label', 'vault-transfer-check', check, el('span', '', t[3])), err, el('div', 'actions', skip, go));
  return box;
}
