# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webconsole-commands-usage-trace3 =
    :trace
    
    Schakelt de JavaScript-tracer in of uit.
    
    De tracer toont alle functies die door je pagina worden aangeroepen.
    
      De volgende argumenten worden ondersteund:
        --logMethod, in te stellen op ‘console’ om naar de webconsole te loggen (standaard), of ‘stdout’ om naar de standaarduitvoer te loggen.
    
        --return Optionele vlag om ook te loggen wanneer functies terugkeren.
    
        --values Optionele vlag om argumenten van functieaanroepen en geretourneerde waarden te loggen (als terugkerende frames zijn ingeschakeld).
    
        --on-next-interaction Optionele vlag; indien ingesteld, start de tracer pas bij de volgende mousedown- of keydown-gebeurtenis.
    
        --dom-mutations Optionele vlag; indien ingesteld, logt de tracer alle DOM-mutaties.
                        Als je een waarde meegeeft, kun je met een door komma’s gescheiden lijst beperken tot een bepaald type mutatie:
                         - ‘add’ volgt alleen toegevoegde DOM-knooppunten,
                         - ‘attributes’ volgt alleen DOM-knooppunten waarvan attributen zijn gewijzigd,
                         - ‘remove’ volgt alleen verwijderde DOM-knooppunten.
    
        --max-depth Optionele vlag die het loggen beperkt tot de als argument opgegeven diepte.
    
        --max-records Optionele vlag die de tracer automatisch stopt nadat het opgegeven aantal frames op het hoogste niveau is gelogd.
    
        --prefix Optionele tekenreeks die voor alle traceerlogs wordt geplaatst.
    
        --help of --usage om dit bericht te tonen.

### en-US

# These strings aren't translated and are meant to be used for experimental commands
# which may frequently update their documentations
