-- Nova Charge: free Novas used, paid Novas, overwritten and expired procs, healing plus damage meter lines, and the
-- mana-cost probe used when the buff is hidden.
package.path = "./tests/?.lua;" .. package.path
local M = require("mock_wow")
M.install()
require("mock_spec").install(M)
local check = M.check
M.class = "PRIEST"; M.className = "Priest"; M.trees = { { 56, "Holy", 31 } }
M.readable()
local ns = M.loadAddon(".", "NovaCharge"); local E = ns.E
M.fire("PLAYER_LOGIN")
M.combatStart()
M.cast(14914); M.buff(1284536, 1, 15)
M.cast(15237); M.unbuff(1284536); M.advance(0.5)
check(E.fight.spent == 1 and E.fight.wasted == 0 and E.fight.holyfires == 1, "free Nova used")
M.cast(15237)
check(E.fight.paid == 1, "Nova without the proc: paid")
M.buff(1284536, 1, 15); M.advance(5); M.buff(1284536, 1, 15)
check(E.fight.overwritten == 1, "new proc on an unused one: overwritten")
M.advance(15); M.unbuff(1284536); M.advance(0.5)
check(E.fight.expired == 1 and E.fight.wasted == 2, "ran out: expired")
M.combatEnd({ { 15237, 800 } }, 1000)
check(E.lastFight.groups.novaheal == 800 and E.lastFight.totals.healing == 1000 and E.lastFight.totals.damage == 1000, "healing and damage meters both read")
M.hidden(); E.EvaluateMode()
check(E.mode == "cost", "hidden buff: cost mode")
M.combatStart()
M.costs[15237] = 0; M.fire("SPELL_UPDATE_USABLE")
check(E.proc.up and E.fight.gained == 1, "Holy Nova costs 0 mana: free Nova up")
M.cast(15237); M.costs[15237] = 750; M.fire("SPELL_UPDATE_USABLE")
check(E.fight.spent == 1 and E.fight.wasted == 0, "spent, cost back up is not a waste")
M.costs[15237] = 0; M.fire("SPELL_UPDATE_USABLE"); M.advance(3); M.costs[15237] = 750; M.fire("SPELL_UPDATE_USABLE"); M.advance(0.5)
check(E.fight.expired == 1, "cost back up with no Nova: expired")
M.done("test_NovaCharge")
