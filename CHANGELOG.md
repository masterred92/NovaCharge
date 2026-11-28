# Changelog

## 1.0.0
- First release: Searing Light free Holy Nova counter for Holy Priests on WoW: Forever.
- FREE NOVA! flash with the seconds left.
- Free and paid Nova tally, and Holy Fire casts.
- Overwritten and expired procs counted as wasted.
- Holy Nova healing share and average, plus Holy Nova and Holy Fire damage share.
- Mana-cost check when the buff is hidden.
- Detection picks itself at login and every pull: the Searing Light buff when the game lets addons read it, else the proc's own cast event or the Holy Nova's cast time or cost; `/ncharge debug` shows which one is in use.
- Auto-learn: on the first proc the addon matches the real buff or cast by name and behaviour, saves its spell ID and uses it from then on; the built-in IDs stay as fallbacks. `/ncharge relearn` forgets what it learned.
- Default box width 280 px; short labels so fight, session and meter lines fit without an ellipsis. The headline uses the addon's accent colour.
- Fight and session counts, idle fade, compact mode, click-through, right-click menu and learn mode.
