# Nova Charge

`/ncharge history` shows recent observed proc and meter history. Unavailable readings remain unknown.

[![MasterRed](https://img.shields.io/badge/MasterRed-Play%20smarter%20%7C%20Know%20more-DB353A?labelColor=141416)](https://github.com/masterred92) ![WoW: Forever](https://img.shields.io/badge/WoW%3A%20Forever-Interface%2016001-C8A165?labelColor=141416) ![Independent developer](https://img.shields.io/badge/Independent-Developer-E7E7EA?labelColor=141416)

**Track free Holy Novas and their healing contribution.**

[Download on CurseForge](https://www.curseforge.com/wow/addons/nova-charge) · [Explore MasterRed addons](https://github.com/masterred92)

## Quick start

1. Install the WoW: Forever version from CurseForge.
2. Enable the addon at character selection and enter the game on the appropriate class.
3. Type `/ncharge test` to preview the alert; see the slash commands below for configuration.

## Overview

Searing Light counter for Holy Priests: flashes FREE NOVA! when Holy Fire's ticks make your next Holy Nova free, counts free Novas used, overwritten or expired, then Holy Nova's healing and damage share from the game's own meter.

Made for **WoW: Forever** (client 1.60.1, Interface 16001). It only shows for a Priest; the colours and alert sound follow the talent tree you have the most points in.

## How the numbers work
- With Searing Light, every Holy Fire damage tick has a 5/10% chance to make your next Holy Nova cost no mana.
- Every Holy Nova is counted as **free** (cast on the proc) or **paid**; Holy Fire casts are counted too.
- **Wasted** free Novas: a new proc landing on one you hadn't used (overwritten), and procs that run out.
- After combat: Holy Nova's share of your healing and its average, plus Holy Nova's and Holy Fire's share of your damage, from Blizzard's own meter.
- When the client hides the buff in combat, Nova Charge checks Holy Nova's mana cost instead: 0 mana means the free Nova is up.

Damage and healing numbers are never guessed: in combat the game keeps them secret from addons, so they are read from Blizzard's own meter once the fight ends. If a number can't be read, the box says so.

## Features
- FREE NOVA! flash with the seconds left
- Free and paid Nova tally, and Holy Fire casts
- Overwritten and expired procs counted as wasted
- Holy Nova healing share and average, plus Holy Nova and Holy Fire damage share
- Mana-cost check when the buff is hidden
- Fight and session counts, saved between sessions (`KennyNovaChargeDB`)
- Finds its own spell IDs: on the first proc it matches the real buff or cast by name and behaviour and saves it, so nothing needs setting up
- Idle fade, compact strip, click-through when locked, right-click quick menu
- The box icon is original art made for this addon by Kenny's team. Sounds and the in-game frame textures are Blizzard's.

## Slash commands
- `/ncharge` (or `/novacharge`): help
- `/ncharge test`: 10-second preview of the proc look
- `/ncharge lock` / `unlock`, `resetpos`, `scale 0.5-2`, `size [w] [h]`, `show` / `hide`
- `/ncharge sound every|spend|record|off`, `/ncharge soundfile theme|<name>`
- `/ncharge fade`, `compact`, `clickthrough`, `menu` (right-click the box for the same menu)
- `/ncharge meter`: what the damage meter shows for your last fight
- `/ncharge relearn`: forget the spell IDs the addon learned by itself (it finds them again on the next proc)
- `/ncharge learn`, `learn show`, `learn clear`: learn mode, records spell IDs, buffs and meter lines
- `/ncharge theme`, `debug`, `report`, `reset` (clears the session)

## Development
`tests/run.sh <path to wow-ui-source, forever branch>` runs `luac -p`, luacheck, the locale check, the mock-client tests and the checks against Blizzard's Forever API docs.

## License
MIT, see [LICENSE](LICENSE).

## More from MasterRed

- [Speed of Light](https://github.com/masterred92/LightSpeed)
- [Shadow Count](https://github.com/masterred92/ShadowCount)
- [Complete addon collection](https://github.com/masterred92)

Independent project; not affiliated with Blizzard Entertainment.
