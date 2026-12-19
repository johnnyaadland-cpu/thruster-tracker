# Thruster Tracker

A simple web app for keeping track of which thruster is fitted where on the cleaning systems onboard a fleet of net-cleaning boats. Crews register spares and log swaps from their phone or tablet, and the office can check any boat or the whole fleet.

## Features

**Per boat**
- Pick your boat from the fleet list (28 boats).
- Up to two systems per boat, each with a name/position and a **system number / serial number**. A boat with only one system can be marked "Only one system".
- Supported system types: **FNC** (Sperre, 6 thrusters), **Stealth** (Kystdesign/Ocein, 7 thrusters) and **Manta** (Mainstay, 7 thrusters).
- Thruster numbers use the `XX-XX` format.
- **Spares:** register new thrusters as spares onboard.
- **Swap:** tap a slot, pick a spare, give the fault reason for the thruster coming off (optional note) and confirm. The old thruster moves to *Removed* with date, system, slot and reason.
- **History:** removed thrusters and a searchable swap log. A repaired thruster can be sent back to spares.

**Fleet overview (office)**
- Totals for fitted thrusters, empty slots, spares and removed thrusters.
- One row per boat with its systems and serial numbers, fitted/empty slots, spares, removed count and date of last swap.
- Filter by system type (FNC / Stealth / Manta).
- Find a thruster number anywhere in the fleet (boat, system, slot, in spares or removed).
- Spares listed by boat.

## How it works

The app is a single self-contained file, `thruster-tracker.html`. It runs as a hosted page on claude.ai and uses that page's built-in shared storage as its database, so all users see the same live data. There is no separate server to run.

Because it depends on that shared storage, the file does **not** work if you open it locally or host it on GitHub Pages. This repository is for documentation, source and backups.

### Access

Access is set in the page's Share menu:
- **Viewers** (for example the office) can read everything.
- **Contributors** (boat crews) can add spares, swap thrusters and add or edit systems.

### Data layout

```
boats/{boatId}/units/{unitId}       name, serial, type, slots, only, order
boats/{boatId}/thrusters/{XX-XX}    status (spare | installed | removed), unit, slot,
                                    addedAt, installedAt, removedAt,
                                    fromName, fromSlot, reason, note
boats/{boatId}/swaps/{swapId}       date, unitId, unitName, slot, oldNo, newNo, reason, note
```

Each thruster is always in exactly one place: installed on a slot, in spares, or removed.

## Known limitations

- Needs an internet connection to load and save (no offline queue yet).
- Swaps do not record who made them.
- The fleet overview loads a snapshot of all boats; use **Refresh** for the latest data.
- A swap is saved in several steps, so a lost connection in the middle could leave it half-saved.

## Roadmap

- A proper backend with a REST API (`GET /fncs`, `POST /swaps`, and so on).
- ESP32 touchscreen client for onboard use, talking to the same API, with an offline queue.
- Record who performed each swap.
- Fleet statistics, for example fault reasons per thruster number.

## Repository contents

| File | Description |
|------|-------------|
| `thruster-tracker.html` | The complete app (single file) |
| `README.md` | This file |

## License

Add a license here if the repository will be shared outside the company.
