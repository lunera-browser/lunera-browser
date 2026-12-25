# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

create-profile-window2 =
    .title = Wizard Profiel aanmaken
    .style = min-width: 45em; min-height: 32em;
create-profile-first-page-header2 =
    { PLATFORM() ->
        [macos] Inleiding
       *[other] { create-profile-window2.title }
    }
profile-creation-explanation-1 = { -brand-short-name } bewaart informatie over uw instellingen en voorkeuren in uw persoonlijke profiel.
profile-creation-explanation-2 = Als u deze installatie van { -brand-short-name } deelt met andere gebruikers, kunt u profielen gebruiken om ieders informatie gescheiden te houden. Elke gebruiker maakt daarvoor een eigen profiel aan.
profile-creation-explanation-3 = Als u de enige bent die deze installatie van { -brand-short-name } gebruikt, moet u ten minste één profiel hebben. U kunt ook meerdere profielen voor uzelf aanmaken om verschillende sets instellingen en voorkeuren te bewaren, bijvoorbeeld aparte profielen voor zakelijk en persoonlijk gebruik.
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] Klik op Doorgaan om te beginnen met het aanmaken van uw profiel.
       *[other] Klik op Volgende om te beginnen met het aanmaken van uw profiel.
    }
create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] Afronding
       *[other] { create-profile-window2.title } voltooien
    }
profile-creation-intro = Als u meerdere profielen aanmaakt, kunt u ze onderscheiden aan de profielnaam. U kunt de voorgestelde naam gebruiken of zelf een naam kiezen.
profile-prompt = Voer een nieuwe profielnaam in:
    .accesskey = V
profile-default-name =
    .value = Standaardgebruiker
profile-directory-explanation = Uw gebruikersinstellingen, voorkeuren en andere gebruikersgegevens worden opgeslagen in:
create-profile-choose-folder =
    .label = Map kiezen…
    .accesskey = k
create-profile-use-default =
    .label = Standaardmap gebruiken
    .accesskey = S

### en-US

## First wizard page

## Second wizard page
