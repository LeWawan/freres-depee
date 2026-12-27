-- Test de fumée hors du jeu : charge l'addon dans une fausse API WoW et déroule le cycle du panneau
-- Quest Chain (PNJ ouvert, quête choisie, rafraîchissement, PNJ fermé).
-- Lancer depuis la racine du dépôt : lua5.1 tests/smoke.lua .

local root = arg[1] or "."

---------------------------------------------------------------- fausse API

-- Cadre factice : accepte n'importe quelle méthode, renvoie des nombres plausibles pour les mesures.
local NUMBERS = {
    GetHeight = 500, GetWidth = 500, GetEffectiveScale = 1, GetScale = 1, GetBottom = 500, GetTop = 100,
    GetLeft = 100, GetRight = 600, GetVerticalScroll = 0, GetVerticalScrollRange = 500, GetFrameLevel = 1,
    GetStringHeight = 12, GetStringWidth = 100,
}
local function Frame()
    local f = { visible = false, scripts = {} }
    function f:Show() self.visible = true end
    function f:Hide() self.visible = false end
    function f:SetShown(v) self.visible = v and true or false end
    function f:IsShown() return self.visible end
    function f:IsVisible() return self.visible end
    function f:SetScript(k, fn) self.scripts[k] = fn end
    function f:GetFrameStrata() return "MEDIUM" end
    function f:GetHitRectInsets() return 0, 0, 0, 0 end
    return setmetatable(f, { __index = function(_, k)
        if NUMBERS[k] then return function() return NUMBERS[k] end end
        return function() return Frame() end
    end })
end

local frames = {}
CreateFrame = function() local f = Frame(); frames[#frames + 1] = f; return f end

local timers = {}
C_Timer = {
    After = function(_, fn) timers[#timers + 1] = fn end,
    NewTicker = function() return { Cancel = function() end } end,
}
local function flush() while #timers > 0 do table.remove(timers, 1)() end end

-- Faux QuestieDB : une suite de deux quêtes chez un PNJ.
local QDB = {
    Quest = {
        [58] = { name = "The Night Watch", questLevel = 14, requiredLevel = 10, startedBy = { { 264 } },
                 reputationReward = { { 72, 250 } }, nextQuestInChain = 59 },
        [59] = { name = "The Night Watch II", questLevel = 16, requiredLevel = 10, startedBy = { { 264 } },
                 preQuestSingle = { 58 } },
    },
    Npc = { [264] = { name = "Commander Althea", spawns = { [10] = { { 73.6, 46.8 } } } } },
}
local function tableOf(kind)
    return { Get = function(id, field) local r = QDB[kind] and QDB[kind][id]; return r and r[field] end }
end
LibQuestieDB = { Quest = tableOf("Quest"), Npc = tableOf("Npc"), Object = tableOf("Object"), Item = tableOf("Item") }

QuestFrame = Frame()
UIParent, WorldMapFrame, GameTooltip = Frame(), Frame(), Frame()
Enum = { ItemQuality = { Poor = 0 } }
BackdropTemplateMixin, UISpecialFrames, SlashCmdList = {}, {}, {}
GetTime = function() return 100 end
GetQuestID = function() return 58 end
GetQuestDifficultyColor = function() return { r = 1, g = 1, b = 1 } end
UnitClass = function() return "Guerrier", "WARRIOR", 1 end
UnitRace = function() return "Troll", "Troll", 8 end
UnitLevel = function() return 30 end
BreakUpLargeNumbers, strtrim = tostring, function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end

-- Toute autre fonction globale ou espace C_* renvoie nil : le code doit le supporter.
local nilspace = setmetatable({}, { __index = function() return function() return nil end end })
local NIL = { FreresDEpeeDB = true, QuestieLoader = true, QuestMapFrame = true,
    QuestLogExFrame = true, ClassicQuestLog = true, QuestLogFrame = true }
setmetatable(_G, { __index = function(_, k)
    if NIL[k] then return nil end
    if k:match("^C_") then return nilspace end
    return function() return nil end
end })

---------------------------------------------------------------- chargement

-- Le noyau, puis chaque module (FreresDEpee_*) comme le jeu : ils partagent le global FreresDEpee.
-- Les fichiers dans un sous-dossier (guides/) sont sautés : RestedXP n'est pas simulé.
-- Comme le jeu : ADDON_LOADED de chaque addon juste après ses fichiers, avant le module suivant.
-- Fausse API Forever Leveling BiS (v2) pour le module Revente : la Fureur aime force et endurance,
-- toutes les autres spés l'endurance et l'intelligence.
local SPECS = { WARRIOR = { "fury" } }
ForeverLevelingBiS_API = {
    version = 4,
    GetSpecs = function(cf) return SPECS[cf] or { "main" } end,
    GetWeights = function(cf, spec) return spec == "fury" and { str = 2, sta = 2, dps = 3 } or { sta = 1, int = 1 } end,
    OnChanged = function() end,
}
local tooltipHook
TooltipDataProcessor = { AddTooltipPostCall = function(_, fn) tooltipHook = fn end }
Enum.TooltipDataType = { Item = 0 }
tContains = function(t, v) for _, x in ipairs(t) do if x == v then return true end end return false end
LOCALIZED_CLASS_NAMES_MALE, RAID_CLASS_COLORS = { WARRIOR = "Guerrier" }, {}

local ns = {}
local function fire(event, ...)
    for _, f in ipairs(frames) do
        local h = f.scripts.OnEvent
        if h then h(f, event, ...) end
    end
end
local function loadToc(dir, name)
    local toc = assert(io.open(root .. dir .. name .. ".toc")):read("*a")
    for file in toc:gmatch("\n([%w_]+%.lua)") do
        assert(loadfile(root .. dir .. file))(name, ns)
    end
    fire("ADDON_LOADED", name)
end
loadToc("/", "FreresDEpee")
for _, m in ipairs({ "FreresDEpee_Auto", "FreresDEpee_QuestChain", "FreresDEpee_Macros", "FreresDEpee_Profiles", "FreresDEpee_Guides", "FreresDEpee_Resale" }) do
    loadToc("/" .. m .. "/", m)
end
fire("PLAYER_LOGIN")

---------------------------------------------------------------- scénario

local log = {}
print = function(...) log[#log + 1] = table.concat({ ... }, " ") end
ns.debugQC = true

local function expect(step, pattern)
    local last = log[#log] or ""
    if not last:find(pattern, 1, true) then
        io.stderr:write(("ÉCHEC %s : attendu « %s », obtenu « %s »\n"):format(step, pattern, last))
        os.exit(1)
    end
    io.stdout:write("ok   ", step, "\n")
end

QuestFrame.visible = true
ns.Update(); flush()
expect("PNJ ouvert", "PNJ 58 affiché The Night Watch")

ns.Show(59); flush()
expect("quête choisie dans la liste", "choisie 59 affiché The Night Watch")

ns.Refresh()
expect("rafraîchissement", "choisie 59 affiché")

QuestFrame.visible = false
ns.Update(); flush()
expect("PNJ fermé", "rien d'ouvert")

-- Macros : un pack s'importe sans jeton restant.
local created = {}
GetMacroIndexByName = function() return 0 end
CreateMacro = function(name, _, body) created[#created + 1] = body; return 1 end
InCombatLockdown = function() return false end
C_Spell = { GetSpellName = function(id) return "Sort" .. id end }
C_Item = setmetatable({ GetItemSubClassInfo = function() return "Boucliers" end }, { __index = nilspace })
-- Texte d'essai indépendant des packs : variable avec défaut, jeton {shields}, {spell:ID}.
local SAMPLE = [[
@var tank = tank | set avec le bouclier
### Bouclier
#showtooltip {spell:72}
/cast [equipped:{shields}] {spell:72}
/equipset [noequipped:{shields}] {tank}
### Posture Def
/cast {spell:71}
/equipset {tank}
]]
ns.ImportMacros(SAMPLE, { tank = "Tank" })
expect("import d'un pack de macros", "2 créée(s)")
for _, body in ipairs(created) do
    if body:find("{", 1, true) then io.stderr:write("ÉCHEC jeton non remplacé : ", body, "\n"); os.exit(1) end
end
if not created[1]:find("/equipset [noequipped:Boucliers] Tank", 1, true) then
    io.stderr:write("ÉCHEC variable {tank} : ", created[1], "\n"); os.exit(1)
end
ns.ImportMacros("### Test\n/equipset {pvp}", {})
expect("variable sans valeur refusée", "non importée : Test ({pvp} sans valeur)")
ns.AskImportMacros(SAMPLE) -- défauts connus, rien d'écrasé : import direct
expect("import direct sans formulaire", "2 créée(s)")
if not created[#created]:find("/equipset tank", 1, true) then
    io.stderr:write("ÉCHEC défaut de {tank} : ", created[#created], "\n"); os.exit(1)
end
GetMacroIndexByName = function() return 1 end
ns.AskImportMacros(SAMPLE) -- remplace des macros : ouvre le formulaire
io.stdout:write("ok   formulaire des variables\n")
-- Chaque pack s'importe en entier : noms de 16 octets au plus, corps de 255 au plus, aucun jeton restant.
GetMacroIndexByName = function() return 0 end
local vars = { dps = "dps", tank = "tank", arme1m = "Épée", bouclier = "Bouclier", armemg = "Dague", arme2m = "Hache" }
for class, packs in pairs(ns.MacroPacks) do
    for _, p in ipairs(packs) do
        log = {}
        ns.ImportMacros(p[2], vars)
        local text = table.concat(log, "\n")
        if text:find("non importée", 1, true) then
            io.stderr:write(("ÉCHEC pack %s « %s » : %s\n"):format(class, p[1], text)); os.exit(1)
        end
    end
end
io.stdout:write("ok   tous les packs de macros s'importent\n")
-- Importer les macros : chaque nom existe dans les packs, 13 au plus pour laisser 5 places sur 18.
for class, names in pairs(ns.MacroSets) do
    created, log = {}, {}
    ns.ImportMacros(ns.PickMacros(class, names), vars)
    if #created ~= #names or #names > 13 or table.concat(log, "\n"):find("non importée", 1, true) then
        io.stderr:write(("ÉCHEC %s : %d/%d créées\n"):format(class, #created, #names)); os.exit(1)
    end
end
io.stdout:write("ok   bouton Importer les macros\n")
-- Profils : un profil fourni remplit chaque emplacement, vide ceux à false, et Annuler remet les précédents.
local bar, cursor = { [56] = { "item", 9241 }, [77] = { "spell", 402927 } }, nil
local function toCursor(kind, id) cursor = { kind, id } end
GetCursorInfo = function() return cursor end
ClearCursor = function() cursor = nil end
PlaceAction = function(slot) bar[slot] = cursor end
PickupAction = function(slot) cursor, bar[slot] = bar[slot], nil end
GetActionInfo = function(slot) if bar[slot] then return bar[slot][1], bar[slot][2] end end
GetActionText = function(slot) return bar[slot] and bar[slot][1] == "macro" and bar[slot][2] or nil end
local names = {}
GetMacroIndexByName = function(name) names[#names + 1] = name; return #names end
PickupMacro = function(i) toCursor("macro", names[i]) end
C_Spell.PickupSpell = function(s) if type(s) == "number" then toCursor("spell", s) end end
C_Item.PickupItem = function(id) toCursor("item", id) end
IsPlayerSpell, UnitName = function() return true end, function() return "Hokiwan" end
log = {}
local P = ns.BarProfiles
P.load("arms_old", true)
if bar[77][2] ~= 1310198 or bar[49][2] ~= "EUI_HealingPotion" or bar[50][2] ~= 3531 or bar[56] ~= nil
    or bar[25] == nil or bar[73][2] ~= 11585 then
    io.stderr:write("ÉCHEC profil arms_old : ", table.concat(log, " / "), "\n"); os.exit(1)
end
io.stdout:write("ok   profil fourni arms_old chargé\n")
P.undo()
if bar[56][2] ~= 9241 or bar[77][2] ~= 402927 or bar[49] ~= nil then
    io.stderr:write("ÉCHEC annuler le chargement\n"); os.exit(1)
end
expect("barres d'avant remises", "barres d'avant le chargement remises")
P.delete("arms_old")
-- Profils : créer, garde-fous de mise à jour et de chargement, charger, annuler, supprimer.
local function check(step, cond)
    if not cond then io.stderr:write("ÉCHEC ", step, " : ", table.concat(log, " / "), "\n"); os.exit(1) end
    io.stdout:write("ok   ", step, "\n")
end
check("profil fourni supprimé, pas recréé", not ns.DB().barProfiles["Hokiwan-"].profiles.arms_old)
check("profil A créé", P.create("A") and ns.DB().barProfiles["Hokiwan-"].profiles.A[56].item == 9241)
bar[56] = nil
check("profil B créé", P.create("B"))
local _, why = P.update("A")
check("maj d'un profil non chargé refusée", why == "other")
bar[1] = { "spell", 72 }
_, why = P.load("A")
check("chargement avec barres modifiées refusé", why == "dirty" and bar[56] == nil)
check("maj du profil chargé", P.update("B"))
check("chargement de A", P.load("a") and bar[56][2] == 9241 and bar[1] == nil)
check("annuler le chargement", P.undo() and bar[56] == nil and bar[1][2] == 72)
check("suppression du profil chargé", P.delete("B") and not P.update("B"))
-- Gestionnaire de recharge d'EllesmereUI : enregistré et rechargé avec le profil, sur Retail.
do
    local build, retail, spec, applied = GetBuildInfo, true, "71", 0
    GetBuildInfo = function() return "12.1.7", "0", "", retail and 120107 or 16001 end
    local names = { [163201] = "Exécution", [281000] = "Exécution" }
    local nameOf = C_Spell.GetSpellName
    C_Spell.GetSpellName = function(id) return names[id] or nameOf(id) end
    local bars = { cooldowns = { assignedSpells = { 12294, 281000, -13, 118038 } }, utility = { assignedSpells = { 100 } },
        perso = { assignedSpells = { 7384 } }, __ghost_cd = { assignedSpells = { 20589, 772 } } }
    EllesmereUIDB = { activeProfile = "X", spellAssignments = { profiles = { X = { specProfiles = { ["71"] = { barSpells = bars } } } } } }
    _ECME_AceDB = { profile = { cdmBars = { bars = { { key = "perso", barType = "cooldowns" } } } } }
    _ECME_GetCurrentSpecKey, _ECME_Apply = function() return spec end, function() applied = applied + 1 end
    local function list(bar) return table.concat(bars[bar].assignedSpells, " ") end
    P.load("armes", true)
    check("recharge : ordre du profil armes, autres sorts gardés", applied == 1
        and list("cooldowns") == "12294 281000 772 1680 260708 107574 167105 227847 -13"
        and list("utility") == ""
        and list("__ghost_cd"):match("^228920 .* 100 .* 118038 .* 20589$") and list("perso") == "7384")
    check("recharge : annulée avec les barres", P.undo() and list("cooldowns") == "12294 281000 -13 118038"
        and list("utility") == "100"
        and list("__ghost_cd") == "20589 772")
    check("recharge : enregistrée", P.create("CDM") and ns.DB().barProfiles["Hokiwan-"].profiles.CDM.cdm.cooldowns[2] == 281000)
    local before = list("cooldowns")
    spec, applied = "72", 0
    EllesmereUIDB.spellAssignments.profiles.X.specProfiles["72"] = { barSpells = bars }
    P.load("armes", true)
    check("recharge : laissée dans une autre spé", applied == 0 and list("cooldowns") == before)
    P.undo()
    retail, spec = false, "71"
    check("recharge : ignorée sur Forever", P.update("CDM", true) and not ns.DB().barProfiles["Hokiwan-"].profiles.CDM.cdm)
    P.delete("CDM")
    GetBuildInfo, C_Spell.GetSpellName = build, nameOf
    EllesmereUIDB, _ECME_AceDB, _ECME_GetCurrentSpecKey, _ECME_Apply = nil, nil, nil, nil
end
SlashCmdList.FRERESDEPEE("profil")
io.stdout:write("ok   fenêtre des profils\n")
-- Suppression : seules les macros du personnage (121, 122), celles du compte (1, 2) restent.
local deleted = {}
GetNumMacros, MAX_ACCOUNT_MACROS = function() return 2, 2 end, 120
DeleteMacro = function(i) deleted[#deleted + 1] = i end
ns.DeleteAllMacros()
if table.concat(deleted, ",") ~= "122,121" then
    io.stderr:write("ÉCHEC suppression des macros : ", table.concat(deleted, ","), "\n"); os.exit(1)
end
expect("suppression des macros du personnage", "2 macro(s) du personnage supprimée(s).")
-- Macros générales : la meilleure potion des sacs, créées dans l'onglet Général avec leur icône,
-- réécrites quand une meilleure arrive. Catalogue de la classe : état de chaque macro.
local sacs, made, edited = { [858] = 2, [118] = 5, [13446] = 1 }, {}, {}
C_Item.GetItemCount = function(id) return sacs[id] or 0 end
C_Item.GetItemInfo = function(id) return "x", "x", 1, 1, id == 13446 and 45 or 1 end -- 13446 : niveau 45
local macros = {}
GetMacroIndexByName = function(n) for i, m in ipairs(macros) do if m[1] == n then return i end end return 0 end
GetMacroInfo = function(i) return macros[i][1], nil, macros[i][2] end
CreateMacro = function(n, icon, body, perChar) macros[#macros + 1] = { n, body }; made[n] = { icon, perChar }; return #macros end
EditMacro = function(i, _, _, body) macros[i][2] = body; edited[#edited + 1] = macros[i][1] end
ns.ImportSelected("GENERAL", { "FDP Potion", "FDP Bijou 1" })
check("macros générales créées dans l'onglet Général",
    macros[1][2] == "#showtooltip item:858\n/use item:858\n/use item:118" and made["FDP Potion"][1] == "INV_Potion_54" and made["FDP Potion"][2] == nil)
sacs[929] = 1
ns.RefreshGeneralMacros()
check("potion réécrite quand une meilleure arrive",
    macros[1][2] == "#showtooltip item:929\n/use item:929\n/use item:858\n/use item:118" and #edited == 1)
local statuses = {}
for _, e in ipairs(ns.MacroCatalog("GENERAL")) do statuses[e.name] = e.status end
check("catalogue général", statuses["FDP Potion"] == "ok" and statuses["FDP Manger"] == "new")
macros[#macros + 1] = { "Intimidation", "ancien" }
statuses = {}
for _, e in ipairs(ns.MacroCatalog("WARRIOR")) do if e.name then statuses[e.name] = e.status end end
check("catalogue guerrier", statuses.Intimidation == "diff" and statuses["F Volée"] == "new" and statuses["F Charge"] == nil and statuses.Interception == "new" and statuses.Burst == nil)
SlashCmdList.FRERESDEPEE("macros")

-- Revente : qui recherche un objet lié quand équipé.
local ITEMS = { -- lien -> { infos de GetItemInfo à partir de la qualité }, stats
    mail = { { 2, 0, 30, 0, 0, 0, "INVTYPE_CHEST", 0, 0, 4, 3, 2 }, { ITEM_MOD_STRENGTH_SHORT = 10, ITEM_MOD_STAMINA_SHORT = 10 } },
    ring = { { 2, 0, 30, 0, 0, 0, "INVTYPE_FINGER", 0, 0, 4, 0, 2 }, { ITEM_MOD_STAMINA_SHORT = 10 } },
    gloves = { { 2, 0, 23, 0, 0, 0, "INVTYPE_HAND", 0, 0, 4, 2, 2 }, { ITEM_MOD_STRENGTH_SHORT = 8, ITEM_MOD_STAMINA_SHORT = 7 } },
    sword = { { 3, 0, 42, 0, 0, 0, "INVTYPE_WEAPON", 0, 0, 2, 7, 2 }, {} },
    bop = { { 2, 0, 30, 0, 0, 0, "INVTYPE_FINGER", 0, 0, 4, 0, 1 }, { ITEM_MOD_STAMINA_SHORT = 10 } },
}
C_Item.GetItemInfo = function(link) return link, link, unpack(ITEMS[link][1]) end
C_Item.GetItemStats = function(link) return ITEMS[link][2] end
local function tip(link)
    local lines = {}
    tooltipHook({ GetItem = function() return link, link end,
        AddLine = function(_, t) lines[#lines + 1] = t end,
        AddDoubleLine = function(_, l, r) lines[#lines + 1] = l .. " " .. r end })
    return table.concat(lines, "\n")
end
local function expectTip(step, link, pattern)
    local text = tip(link)
    if not text:find(pattern, 1, true) then
        io.stderr:write(("ÉCHEC %s : attendu « %s », obtenu « %s »\n"):format(step, pattern, text)); os.exit(1)
    end
    io.stdout:write("ok   ", step, "\n")
end
expectTip("revente : mailles force", "mail", "intéresse 1 classe sur 9")
expectTip("revente : la spé nommée", "mail", "Guerrier|cff8a8a96 Fureur|r 100 %")
expectTip("revente : cuir porté par un guerrier", "gloves", "Guerrier|cff8a8a96 Fureur|r")
expectTip("revente : arme sans stats", "sword", "Guerrier|cff8a8a96 Fureur|r DPS")
expectTip("revente : endurance pour tous", "ring", "intéresse toutes les classes")
if tip("bop") ~= "" then io.stderr:write("ÉCHEC objet lié quand ramassé affiché\n"); os.exit(1) end
io.stdout:write("ok   revente : rien sur un objet lié quand ramassé\n")

-- Fenêtres : /fdp (modules à gauche) et /fdp macros se construisent sans erreur.
SlashCmdList.FRERESDEPEE("")
SlashCmdList.FRERESDEPEE("macros")
io.stdout:write("ok   fenêtres /fdp et /fdp macros\n")

-- /fdp postuler : ilvl moyen des pièces portées, chemise (4) exclue, écrit dans la saisie ouverte.
local sent
ChatEdit_GetActiveWindow = function() return { Insert = function(_, t) sent = t end } end
local WORN = { [1] = 40, [4] = 1, [5] = 45, [16] = 50 }
GetInventoryItemLink = function(_, slot) return WORN[slot] and slot end
C_Item.GetItemInfo = function(slot) return "x", "x", 2, WORN[slot] end
SlashCmdList.FRERESDEPEE("postuler")
if sent ~= "Hi! Warrior DPS lvl 30, ilvl 45 avg, LF dungeon group, ready to go. Inv?" then
    io.stderr:write("ÉCHEC postuler : ", tostring(sent), "\n"); os.exit(1)
end
io.stdout:write("ok   /fdp postuler\n")

for _, l in ipairs(log) do
    if l:find("erreur", 1, true) then io.stderr:write("ÉCHEC erreur Lua : ", l, "\n"); os.exit(1) end
end
io.stdout:write("tout est bon\n")
