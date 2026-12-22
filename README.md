# Thruster Tracker

**Språk:** 🇳🇴 Norsk | [🇬🇧 English](README_EN.md)

Thruster Tracker er en webapp som holder oversikt over hvilke thrustere som er montert i de ulike posisjonene på vaskesystemene **FNC, Stealth og Manta** om bord på en flåte med notvaskefartøy. Mannskapet kan registrere reservethrustere, loggføre bytter og fylle ut feilrapporter på mobil eller nettbrett. Kontor og teknisk avdeling kan se informasjon fra alle båtene og registrere servicenotater på thrustere som kommer inn til reparasjon.

![Design](screenshots/Design-1.png)

**Link** [Thruster tracker](https://johnnyaadland-cpu.github.io/thruster-tracker/index.html)

Appen er en statisk nettside (`index.html`) publisert med **GitHub Pages**. **Supabase** håndterer data, innlogging og tilgangskontroll.

## Funksjoner

### For hver båt

- **Båtvalg:** Velg mellom flåtens 28 båter. Sist valgte båt huskes på enheten.
- **Systemer:** Opptil to systemer per båt, eller angi at båten bare har ett system. Hvert system har navn/posisjon og et obligatorisk **systemnummer/serienummer**. Systemene kan redigeres eller fjernes.
- **Systemtyper:** FNC (Sperre, 6 thrustere), Stealth (Kystdesign/Ocein, 7 thrustere) og Manta (Mainstay, 7 thrustere).
- **Tekniske tegninger:** Nummererte thrusterposisjoner med serienummeret til thrusteren som er installert. Trykk på en posisjon for å bytte thruster.
  - **FNC:** Posisjon 1–6.
  - **Stealth:** Posisjon T1–T7, med propellretning (RH/LH) for hver posisjon.
  - **Manta:** Foreløpig bare knapper for posisjonene.
- **Thrusterserienummer:** Formatet `XX-XX`.
- **Reservedeler (Spares):** Registrer nye thrustere som reserver om bord.
- **Thrusterbytte:** Velg posisjon og reservethruster, oppgi feilårsak for thrusteren som tas ut, legg eventuelt til en merknad og bekreft. En tom posisjon kan fylles direkte fra reservedelslisten.
- **Historikk (History):** Oversikt over demonterte thrustere, søkbar byttelogg og mulighet for å flytte reparerte thrustere tilbake til reservedelslisten.

### Feilrapportering

- Feilrapporten åpnes automatisk etter et bytte og kan også åpnes via **Report** i History-fanen. Det finnes egne skjemaer for **FNC** og **Stealth**, med de samme tospråklige feltene (norsk/engelsk) som i bedriftens maler.
- Følgende fylles inn automatisk fra byttet: dato, båt, kunde, systemets serienummer, serienummeret til thrusteren som er tatt ut, posisjon og problembeskrivelse. Resten fylles ut på stedet.
- Rapporten kan **skrives ut / lagres som PDF**, **kopieres som tekst** eller sendes via **Email**, som åpner et e-postutkast til valgt mottaker. E-postutkastet legger ikke automatisk ved filer; en lagret PDF må legges ved manuelt.
- Utfylte rapportdata lagres sammen med byttet. Kontaktperson, telefon/e-post og mottakeradresse huskes på enheten.

### Flåteoversikt (kontor)

- Samlet antall installerte thrustere, tomme posisjoner, reservethrustere og demonterte thrustere.
- Filtrering etter systemtype (FNC / Stealth / Manta).
- Én oppføring per båt med systemer og serienumre, installerte/tomme posisjoner, reserver, antall demonterte thrustere og dato for siste bytte.
- Oversikt over **demonterte thrustere** i hele flåten som ennå ikke er tatt i bruk igjen, inkludert servicestatus.
- **Reservedeler per båt**.
- Søk etter et **thrusterserienummer** i hele flåten, med informasjon om båt, system, posisjon og om thrusteren er installert, reserve eller demontert.

### Servicenotater (kontor / teknisk avdeling)

- Servicenotatene følger **thrusterserienummeret**, ikke båten. Historikken følger dermed thrusteren når den flyttes mellom båter.
- Kontorbrukere kan registrere utført arbeid og velge status: *Received* (mottatt), *Under repair* (under reparasjon), *Repaired – ready for use* (reparert og klar til bruk) eller *Not repairable / scrapped* (kan ikke repareres / kassert). Dato og forfatter lagres for hvert notat.
- Når en båt registrerer en thruster som reserve, eller bruker **Back to spares**, åpnes eventuell servicehistorikk automatisk. Alle reservethrustere har også en **History**-knapp.

## Screenshots

<table>
  <tr>
    <td align="center" width="40%">
      <b>Mobile</b><br>
      <img src="screenshots/Mobil_Systems.png" width="100%">
    </td>
    <td align="center" width="60%">
      <b>Desktop</b><br>
      <img src="screenshots/PC_Systems.png" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">
      <b>Spares</b><br>
      <img src="screenshots/Spares.png" width="100%">
    </td>
    <td align="center">
      <b>History</b><br>
      <img src="screenshots/History.png" width="100%">
    </td>
    </tr>
    <tr>
    <td align="center">
      <b>Delivery and control system</b><br>
      <img src="screenshots/Delivery-and-control-system.png" width="100%">
    </td>
  </tr>
</table>

## Tilgangsroller

Alle brukere må logge inn med en konto som er opprettet i Supabase. Åpen brukerregistrering er deaktivert.

| Rolle | Tilgang gis gjennom | Rettigheter |
|---|---|---|
| **Viewer (lesetilgang)** | Alle innloggede kontoer | Lese all informasjon. |
| **Crew (mannskap)** | E-postadresse i `crew`-tabellen | Legge til og endre båtdata, systemer, reserver, bytter og rapporter. |
| **Office (kontor)** | E-postadresse i `office`-tabellen | Skrive servicenotater på thrustere. |

## Oppsett og installasjon

1. **Supabase-prosjekt:** Opprett et prosjekt i Supabase. Kjør `supabase-setup.sql` og deretter `supabase-service.sql` i **SQL Editor**.
2. **Brukere:** Opprett kontoer under **Authentication → Users**. Deaktiver nye registreringer under **Authentication → Sign In / Providers → Email**.
3. **Roller:** Legg til e-postadresser i relevante tabeller:

   ```sql
   insert into crew (email) values ('name@company.com');
   insert into office (email) values ('name@company.com');
   ```

4. **Konfigurasjon:** Åpne `config.js` og fyll inn **Project URL** og den offentlige **anon/publishable key** fra Supabase (**Project Settings → API**). Bruk aldri `service_role`-nøkkelen eller en hemmelig nøkkel i klientkoden.
5. **GitHub Pages:** Legg `index.html` og `config.js` i rotmappen til repositoriet. Under **Settings → Pages** velger du gren og rotmappe. For å oppdatere appen senere erstatter du normalt `index.html`; `config.js` beholdes.

Hvis du bruker appikoner og firmabanner fra den responsive versjonen, må også `manifest.webmanifest`, `thruster-icon-192.png`, `thruster-icon-512.png` og `nordvant-banner.jpg` publiseres sammen med appen.

## Filer i repositoriet

| Fil | Beskrivelse |
|---|---|
| `index.html` | Selve webappen, samlet i én HTML-fil. |
| `config.js` | Supabase-URL og offentlig nøkkel. |
| `supabase-setup.sql` | Tabeller, tilgangsregler og rettigheter. Kan kjøres flere ganger. |
| `supabase-service.sql` | Kontorrolle og tilgangsregler for servicenotater. |
| `README.md` | Norsk dokumentasjon (denne filen). |
| `README_EN.md` | Engelsk dokumentasjon. |
| `manifest.webmanifest` | Metadata for installasjon som webapp (hvis tatt i bruk). |
| `thruster-icon-192.png`, `thruster-icon-512.png` | Appikoner (hvis tatt i bruk). |
| `nordvant-banner.jpg` | Firmabanner (hvis tatt i bruk). |

## Datalagring

Alle data lagres i én tabell, `docs`, med kolonnene `collection`, `id` og `data` (JSON).

```text
boats/{boatId}/units/{unitId}
  name, serial, type, slots, only, order

boats/{boatId}/thrusters/{XX-XX}
  status (spare | installed | removed), unit, slot,
  addedAt, installedAt, removedAt, fromName, fromSlot,
  reason, note

boats/{boatId}/swaps/{swapId}
  date, unitId, unitName, unitType, unitSerial, slot,
  oldNo, newNo, reason, note, report

svc/{XX-XX}/{entryId}
  date, text, status, by       (servicenotater)

svc/{XX-XX}
  status, date, by             (siste status)
```

Hver thruster har til enhver tid én status på en båt: installert i en posisjon, tilgjengelig som reserve eller demontert.

## Kjente begrensninger

- Appen trenger internett for å hente og lagre data. Det finnes foreløpig ingen kø for frakoblet bruk.
- Bytteloggen registrerer ikke hvem som utførte byttet.
- Et bytte lagres i flere trinn. Hvis forbindelsen brytes underveis, kan registreringen bli ufullstendig.
- Flåteoversikten henter et øyeblikksbilde av alle båtene. Bruk **Refresh** for å hente oppdaterte data.
- Når en reparert thruster legges inn som reserve på en annen båt, blir den stående i den første båtens liste over demonterte thrustere. Flåteoversikten utelater den når den er tatt i bruk et annet sted.
- Mannskap kan teknisk sett skrive servicenotater direkte i databasen. Appen viser bare skjemaet for kontorbrukere. En valgfri regel i `supabase-service.sql` kan blokkere slik skrivetilgang fullstendig.

## Videreutvikling

- ESP32-klient med berøringsskjerm for bruk om bord, koblet til samme database og med kø for frakoblet bruk.
- Teknisk tegning for Manta-systemer.
- Registrere hvem som utførte hvert thrusterbytte.
- Flåtestatistikk, for eksempel feilårsaker per thrusterserienummer.
- Fylle ut de opprinnelige Word-malene for feilrapporter automatisk.
