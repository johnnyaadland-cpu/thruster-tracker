# Thruster Tracker

**Language:** [🇳🇴 Norsk](README.md) | 🇬🇧 English


A web app for keeping track of which thruster is fitted where on the cleaning systems (FNC, Stealth and Manta) onboard a fleet of net-cleaning boats. Crews register spares, log swaps and send failure reports from their phone or tablet. The office and technical department can see every boat and write service notes on thrusters they receive for repair.

![Design](screenshots/Design-1.png)

The app is a static site (`index.html`) hosted on **GitHub Pages**. Data, sign-in and access control run on **Supabase**.

## Features

### Per boat
- **Boat selector** with the fleet's 28 boats. The last chosen boat is remembered on the device.
- **Systems:** up to two per boat, or mark a boat as "Only one system". Each system has a name/position and a required **system number / serial number**. Systems can be edited or removed.
- **System types:** FNC (Sperre, 6 thrusters), Stealth (Kystdesign/Ocein, 7 thrusters) and Manta (Mainstay, 7 thrusters).
- **Technical drawings** with numbered thruster positions and the installed thruster number at each position. Tap a thruster to swap it.
  - FNC: positions 1-6.
  - Stealth: positions T1-T7, with the propeller handedness (RH/LH) shown for each.
  - Manta: slot buttons only for now.
- **Thruster numbers** use the format `XX-XX`.
- **Spares:** register new thrusters as spares onboard.
- **Swap:** pick a position, pick a spare, give the fault reason for the thruster coming off, add an optional note and confirm. An empty position can be filled directly from spares.
- **History:** removed thrusters, a searchable swap log, and "Back to spares" for repaired thrusters.

### Failure reports
- Opens automatically after a swap and from **Report** in the History tab. One version for **FNC** and one for **Stealth**, with the same bilingual (English/Norwegian) fields as the company's templates.
- Filled in from the swap: date, boat, customer, system serial number, removed thruster number, position and problem description. The rest is filled in on the spot.
- **Print / Save as PDF**, **Copy text**, or **Email** (opens a draft to the recipient). Email drafts cannot carry attachments, so attach the saved PDF yourself.
- What was entered is saved with the swap. Contact person, phone/email and recipient are remembered on the device.

### Fleet overview (office)
- Totals for fitted thrusters, empty slots, spares and removed thrusters.
- Filter by system type (FNC / Stealth / Manta).
- One row per boat with its systems and serial numbers, fitted/empty positions, spares, removed count and date of the last swap.
- **Removed thrusters** across the fleet that are not yet back in use, with their service status.
- **Spares by boat**.
- **Find a thruster number** anywhere in the fleet (boat, system, position, in spares or removed).

### Service notes (office / technical department)
- Notes follow the **thruster number**, not the boat, so they stay with the thruster when it moves to another boat.
- Office users record what has been done and set a status: *Received*, *Under repair*, *Repaired - ready for use* or *Not repairable / scrapped*. Each note stores the date and who wrote it.
- When a boat adds the thruster to its spares (or uses "Back to spares"), its service history opens automatically. Every spare also has a **History** button.

## Access roles

Everyone must sign in with an account created in Supabase (public sign-up is turned off).

| Role | How | Can do |
|------|-----|--------|
| Viewer | Any signed-in account | Read everything |
| Crew | Email listed in the `crew` table | Add and change boat data (systems, spares, swaps, reports) |
| Office | Email listed in the `office` table | Write service notes on thrusters |

## Setup

1. **Supabase project:** create a free project at supabase.com. In **SQL Editor**, run `supabase-setup.sql`, then `supabase-service.sql`.
2. **Users:** under **Authentication -> Users**, create an account for each person. Under **Authentication -> Sign In / Providers -> Email**, turn off new sign-ups.
3. **Roles:** add emails with
   `insert into crew (email) values ('name@company.com');` and
   `insert into office (email) values ('name@company.com');`
4. **Config:** open `config.js` and fill in your Supabase **Project URL** and the **anon / publishable** key (Project Settings -> API). Never use the `service_role` / secret key.
5. **GitHub Pages:** keep `index.html` and `config.js` in the root of the repo. Under **Settings -> Pages**, choose the branch and the root folder.

To update the app later, replace `index.html`. `config.js` stays as it is.

## Repository contents

| File | Description |
|------|-------------|
| `index.html` | The complete app (single file) |
| `config.js` | Supabase URL and public key, filled in once |
| `supabase-setup.sql` | Tables, access rules and permissions. Safe to run more than once |
| `supabase-service.sql` | Office role and access rules for service notes |
| `README.md` | This file |

## Data layout

All data is stored in one table, `docs`, with columns `collection`, `id` and `data` (JSON).

```
boats/{boatId}/units/{unitId}       name, serial, type, slots, only, order
boats/{boatId}/thrusters/{XX-XX}    status (spare | installed | removed), unit, slot,
                                    addedAt, installedAt, removedAt, fromName, fromSlot,
                                    reason, note
boats/{boatId}/swaps/{swapId}       date, unitId, unitName, unitType, unitSerial, slot,
                                    oldNo, newNo, reason, note, report
svc/{XX-XX}/{entryId}               date, text, status, by      (service notes)
svc/{XX-XX}                         status, date, by            (latest status)
```

Each thruster is always in exactly one place on a boat: installed in a position, in spares, or removed.

## Known limitations

- Needs an internet connection to load and save (no offline queue yet).
- Swaps do not record who made them.
- A swap is saved in several steps, so a lost connection in the middle could leave it half-saved.
- The fleet overview loads a snapshot of all boats; use **Refresh** for the latest data.
- When a repaired thruster is added as a spare on another boat, it stays in the first boat's removed list. The fleet list leaves it out once it is in use somewhere.
- Boat crews can technically write service notes in the database. The app only shows the form to office users (an optional rule in `supabase-service.sql` blocks it completely).

## Roadmap

- ESP32 touchscreen client for onboard use, talking to the same database, with an offline queue.
- Technical drawing for Manta systems.
- Record who performed each swap.
- Fleet statistics, for example fault reasons per thruster number.
- Fill in the original Word templates for the failure reports.
