# Testlisten fuer alle Ablaeufe, wird mit "." eingelesen. Das Wichtigste zuerst: Bei knapper Zeit faellt das Ende weg.
# Ein Schritt dauert im Simulator auf dem M2 rund 8 s, deshalb hat jeder Test nur etwa 10 Schritte.
iphone_zuerst=(testLeiste testTabUebersicht)
iphone_dann=(testSucheTastatur testNeueVerknuepfung testStartKacheln testGlasUeberall testGlasRegler testTabWischen testTabVerlauf testPrivatSchalter testWerbeblockerPrivat testWerbeblockerFenster testChatseite testChatseiteDunkel testEingabe testFuss testEingabeDunkel testCover testCoverOhne testCoverFeld testCoverLang testCoverBleibt testCoverDunkel testLeisteDunkel testLeisteWahl testKnoepfe testVieleSpaces testLeisteWechsel testLeisteErzwungen testGlas testTourDeHell testSurfen testFenster testKnoepfeDunkel testGlasDunkel testGlasUeberallDunkel testTabUebersichtDunkel testSucheTastaturDunkel testNeueVerknuepfungDunkel)
klein_alle=(testKlein testLeiste testStartKacheln testLeisteWahl testKnoepfe testVieleSpaces)
ipad_zuerst=(testPadLeiste testPadEcke)
ipad_dann=(testPadBisUnten testPadChatseite testPadChatseiteDunkel testPadEingabe testFuss testPadEingabeDunkel testPadCover testPadCoverOhne testCoverFeld testCoverLang testCoverBleibt testPadUeberall testPadRegler testPadVerlauf testPadWischen testPadWechsel testPadErzwungen testPadBreit testPadSuchfeld testPadStart testPadKarten testPadPfeile testPadUeberallDunkel testPadLeisteDunkel testPadSeite testPadDrehen testPadEckeHoch testPadEckeDunkel testPadVoll testPadTastatur testPadEsc)
# nur <Test>...: Argumente fuer xcodebuild, eines je Zeile
nur() { printf -- '-only-testing:LuneraUITests/AppTests/%s\n' "$@"; }
