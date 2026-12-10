# Nova Charge: store text (CurseForge / Wago)

## Summary (under 100 characters)
Searing Light counter for Holy Priests: free Holy Novas used, lost, and their share.

## Description
**Nova Charge** is a small Searing Light counter for Holy Priests on WoW: Forever.

Searing Light counter for Holy Priests: flashes FREE NOVA! when Holy Fire's ticks make your next Holy Nova free, counts free Novas used, overwritten or expired, then Holy Nova's healing and damage share from the game's own meter.

### How the numbers work
- With Searing Light, every Holy Fire damage tick has a 5/10% chance to make your next Holy Nova cost no mana.
- Every Holy Nova is counted as **free** (cast on the proc) or **paid**; Holy Fire casts are counted too.
- **Wasted** free Novas: a new proc landing on one you hadn't used (overwritten), and procs that run out.
- After combat: Holy Nova's share of your healing and its average, plus Holy Nova's and Holy Fire's share of your damage, from Blizzard's own meter.
- When the client hides the buff in combat, Nova Charge checks Holy Nova's mana cost instead: 0 mana means the free Nova is up.

Nothing is guessed: damage and healing come from Blizzard's own meter after the fight, because the game keeps them secret during it.

### Features
- FREE NOVA! flash with the seconds left
- Free and paid Nova tally, and Holy Fire casts
- Overwritten and expired procs counted as wasted
- Holy Nova healing share and average, plus Holy Nova and Holy Fire damage share
- Mana-cost check when the buff is hidden
- Fight and session counts that survive a reload
- Finds its own spell IDs on the first proc (by name and behaviour) and remembers them, nothing to set up
- Idle fade, compact strip, click-through and a right-click quick menu
- The box icon is original art made for this addon by Kenny's team. Sounds and the in-game frame textures are Blizzard's. No libraries to install.

### Slash commands
- `/ncharge` (or `/novacharge`): help
- `/ncharge test`: 10-second preview of the proc look
- `/ncharge lock` / `unlock`, `resetpos`, `scale 0.5-2`, `size [w] [h]`, `show` / `hide`
- `/ncharge sound every|spend|record|off`, `/ncharge soundfile theme|<name>`
- `/ncharge fade`, `compact`, `clickthrough`, `menu` (right-click the box for the same menu)
- `/ncharge meter`: what the damage meter shows for your last fight
- `/ncharge relearn`: forget the spell IDs the addon learned by itself (it finds them again on the next proc)
- `/ncharge learn`, `learn show`, `learn clear`: learn mode, records spell IDs, buffs and meter lines
- `/ncharge theme`, `debug`, `report`, `reset` (clears the session)
