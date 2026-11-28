-- Nova Charge: Searing Light / free Holy Nova counter for Holy Priests on WoW: Forever. Written from scratch (MIT).
--
-- Forever's talent (wowforeverbuilder, client text): Searing Light gives Holy Fire's periodic damage a 5/10% chance per
-- tick to make your next Holy Nova cost no mana (and +2/5% Holy damage). Client data (wago.tools db2, build
-- 1.60.1.71037): Searing Light 14909 triggers buff 1284536, which the client names "Holy Purpose": 10 sec, one charge, -100% mana cost. Holy Nova ranks 15237, 15430, 15431, 23455, 23458, 23459, 27799-27801, 27803-27805 (heal and
-- damage parts); Holy Fire 14914, 15261-15267.
--
-- What it counts: free Novas gained, free Novas used, and free Novas lost (ran out, or a new proc landed on one you
-- hadn't used). After combat: Holy Nova's share of your healing and of your damage, and Holy Fire's share of damage.
-- When the buff is hidden in combat, Holy Nova's mana cost is checked instead: a cost of 0 means the free Nova is up
-- ("cost" mode).
local _, ns = ...
local L = ns.Core.L
local S = {}
ns.SPEC = S

S.id, S.title, S.class, S.specSkillLine = "NovaCharge", "Nova Charge", "PRIEST", 56
S.global, S.db = "KennyNovaCharge", "KennyNovaChargeDB"
S.slash = { "/ncharge", "/novacharge" }
S.frameIcon = "Interface\\Icons\\Spell_Holy_HolyNova"
S.NOVA = { 15237, 15430, 15431, 23455, 23458, 23459, 27799, 27800, 27801, 27803, 27804, 27805 }
S.HOLY_FIRE = { 14914, 15261, 15262, 15263, 15264, 15265, 15266, 15267 }
S.proc = { auras = { 1284536 }, auraNames = { ["Holy Purpose"] = true }, max = 1, seconds = 10, overwrite = true }
S.speedMode = "cost"
S.costEvents = { "SPELL_UPDATE_USABLE", "ACTIONBAR_UPDATE_USABLE" }
S.counters = { "novas", "paid", "holyfires" }
S.meter = { type = "healing", main = "novaheal", avgOf = "novas", mainName = L["Holy Nova"],
  groups = { { key = "novaheal", label = L["Holy Nova"], ids = S.NOVA },
             { key = "novadmg", label = L["dmg"], ids = S.NOVA, type = "damage", show = true },
             { key = "holyfire", label = L["Fire"], ids = S.HOLY_FIRE, type = "damage", show = true } } }
S.text = { up = L["FREE NOVA!"], spent = L["NOVA ON THE HOUSE!"], wasted = L["FREE NOVA LOST"], wastedShort = L["LOST"], waiting = L["Waiting for Searing Light..."],
  gainedL = L["free"], spentL = L["used"], classOnly = L["this box only shows on a Priest."],
  noLine = L["No Holy Nova meter line: counting procs only."] }
S.sounds = { heal = 569570, holy = 569211, ward = 569408 }
S.theme = { frame = "D8D8D8", title = "FFFFFF", accent = "FFF0B0", bg = { 0.06, 0.05, 0.03 }, sound = 569570, order = { 613, 56, 78 },
  trees = { [613] = { accent = "D8E8FF", sound = 569408 }, [56] = { accent = "FFF4C2", sound = 569570 },
            [78] = { accent = "8A4FD8", sound = 569040 } } }

local NOVA, HF = {}, {}
for _, id in ipairs(S.NOVA) do NOVA[id] = true end
for _, id in ipairs(S.HOLY_FIRE) do HF[id] = true end
local function isNova(E, id) return NOVA[id] or E.Like(id, 15237) end
local function isHF(E, id) return HF[id] or E.Like(id, 14914) end

-- Holy Nova's mana cost right now: 0 = free, a number = paid, nil = can't be read.
function S.NovaCost(E)
  if not (C_Spell and C_Spell.GetSpellPowerCost) then return nil end
  local costs = E.Call(C_Spell.GetSpellPowerCost, 15237)
  if type(costs) ~= "table" then return nil end
  local first = costs[1]
  if first == nil then return 0 end
  local ok, c = pcall(function() return first.cost end)
  return ok and ns.Compat.SafeNumber(c) or nil
end

-- "cost" mode: the free Nova shows up as a zero mana cost; when it goes back up without a Nova, the proc ran out.
function S.OnEvent(E)
  if E.mode ~= "cost" then return end
  local c = S.NovaCost(E)
  if c == nil then return end
  if c == 0 then
    S._costJudge = nil
    if not E.proc.up then E.Gain(1, "cost") end
  elseif c > 0 and E.proc.up then
    local spent = E.LastSpend()
    if spent and ns.Compat.Clock() - spent < 1 then return end
    local dropT = ns.Compat.Clock()
    S._costJudge = dropT
    -- wait: UNIT_SPELLCAST_SUCCEEDED can land after the cost flips back to paid
    C_Timer.After(0.4, function()
      if S._costJudge ~= dropT or not E.proc.up then return end
      local spent2 = E.LastSpend()
      if spent2 and ns.Compat.Clock() - spent2 < 1 then return end
      local now = S.NovaCost(E)
      if now and now > 0 then
        E.proc.up = false; E.Waste("expired", 1); if ns.UI then ns.UI.OnProc(false) end
      end
    end)
  end
end

function S.OnCast(E, spellID)
  if isHF(E, spellID) then E.Bump("holyfires") return end
  if not isNova(E, spellID) then return end
  E.Bump("novas")
  if E.proc.up then E.Spend(1) else E.Bump("paid") end
end

function S.FightLine(_, f)
  return ("|cffffd100%s:|r %d %s, %d %s  |cffffd100%s:|r %d"):format(L["Novas"], (f.novas or 0) - (f.paid or 0), L["free"],
    f.paid or 0, L["paid"], L["Holy Fires"], f.holyfires or 0)
end
function S.StateLines(E) return { "Holy Nova mana cost now: " .. tostring(S.NovaCost(E)) } end
