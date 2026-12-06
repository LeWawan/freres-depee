-- Frères d'Épée - Revente : au survol d'un objet lié quand équipé, quelles classes le recherchent,
-- pour savoir s'il se vend cher. S'appuie sur l'API publique de Forever Leveling BiS
-- (ForeverLevelingBiS_API.GetWeights) : les poids de stats de chaque classe et spé au niveau requis.
-- C'est une affinité (les stats de l'objet vont-elles à cette spé ?), pas un rang BiS : l'API ne
-- classe les objets que pour les spés du joueur.

local ns = FreresDEpee

local db = ns.Register("FreresDEpee_Resale", {
    defaults = { resaleTooltip = true },
    rows = {
        { "resaleTooltip", "Infobulle de revente" },
        { note = "Objets liés quand équipés, d'après Forever Leveling BiS." },
        { note = "Affinité des stats avec chaque spé, pas un rang BiS." },
    },
})

local FIT = 0.6 -- part de l'objet qu'une spé valorise pour la compter comme intéressée

local CLASSES = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }

local SPEC_NAMES = {
    arms = "Armes", fury = "Fureur", protection = "Protection", holy = "Sacré", retribution = "Vindicte",
    beastmastery = "Bêtes", marksmanship = "Précision", survival = "Survie", survivalmelee = "Survie mêlée",
    assassination = "Assassinat", combat = "Combat", subtlety = "Finesse", discipline = "Discipline",
    shadow = "Ombre", elemental = "Élémentaire", enhancement = "Amélioration", restoration = "Restauration",
    arcane = "Arcanes", fire = "Feu", frost = "Givre", affliction = "Affliction", demonology = "Démonologie",
    destruction = "Destruction", balance = "Équilibre", feral = "Félin", bear = "Ours",
}

-- Stats du jeu (GetItemStats) -> clés de poids de l'API. Un nombre = stat en pourcentage que le jeu
-- donne en score : points par 1 %, au taux du niveau 60.
local STATS = {
    ITEM_MOD_STRENGTH_SHORT = "str", ITEM_MOD_AGILITY_SHORT = "agi", ITEM_MOD_STAMINA_SHORT = "sta",
    ITEM_MOD_INTELLECT_SHORT = "int", ITEM_MOD_SPIRIT_SHORT = "spi",
    ITEM_MOD_ATTACK_POWER_SHORT = "atkpwr", ITEM_MOD_RANGED_ATTACK_POWER_SHORT = "rgdatkpwr",
    ITEM_MOD_FERAL_ATTACK_POWER_SHORT = "feratkpwr", ITEM_MOD_MELEE_ATTACK_POWER_SHORT = "feratkpwr",
    ITEM_MOD_SPELL_POWER_SHORT = "splpwr", ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = "spldmg",
    ITEM_MOD_SPELL_HEALING_DONE_SHORT = "splheal", ITEM_MOD_SPELL_PENETRATION_SHORT = "splpen",
    ITEM_MOD_ARCANE_DAMAGE_DONE_SHORT = "arcsplpwr", ITEM_MOD_FIRE_DAMAGE_DONE_SHORT = "firsplpwr",
    ITEM_MOD_FROST_DAMAGE_DONE_SHORT = "frosplpwr", ITEM_MOD_HOLY_DAMAGE_DONE_SHORT = "holsplpwr",
    ITEM_MOD_NATURE_DAMAGE_DONE_SHORT = "natsplpwr", ITEM_MOD_SHADOW_DAMAGE_DONE_SHORT = "shasplpwr",
    ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = "defrtng", ITEM_MOD_BLOCK_VALUE_SHORT = "block",
    ITEM_MOD_MANA_REGENERATION_SHORT = "manargn", ITEM_MOD_POWER_REGEN0_SHORT = "manargn",
    ITEM_MOD_HEALTH_REGEN_SHORT = "healthrgn",
    ITEM_MOD_HIT_RATING_SHORT = { "hitPct", 10 }, ITEM_MOD_CRIT_RATING_SHORT = { "critPct", 14 },
    ITEM_MOD_DODGE_RATING_SHORT = { "dodgePct", 12 }, ITEM_MOD_PARRY_RATING_SHORT = { "parryPct", 15 },
    ITEM_MOD_BLOCK_RATING_SHORT = { "blockPct", 5 },
}
-- Stats « au point », pour ramener les poids de chaque spé à 1 sur sa meilleure.
local POINT = { str = 1, agi = 1, sta = 1, int = 1, spi = 1, atkpwr = 1, rgdatkpwr = 1, feratkpwr = 1,
    splpwr = 1, spldmg = 1, splheal = 1 }

-- Qui porte quoi (classID 2 arme, 4 armure ; sous-classes du jeu).
local WEAPONS = {
    WARRIOR = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 13, 15, 16, 18 }, PALADIN = { 0, 1, 4, 5, 6, 7, 8 },
    HUNTER = { 0, 1, 2, 3, 6, 7, 8, 10, 13, 15, 16, 18 }, ROGUE = { 0, 2, 3, 4, 7, 13, 15, 16, 18 },
    PRIEST = { 4, 10, 15, 19 }, SHAMAN = { 0, 1, 4, 5, 10, 13, 15 }, MAGE = { 7, 10, 15, 19 },
    WARLOCK = { 7, 10, 15, 19 }, DRUID = { 4, 5, 10, 13, 15 },
}
-- Armure la plus lourde : avant 40, puis à partir de 40 (mailles et plaques s'apprennent au 40).
local ARMOR = {
    WARRIOR = { 3, 4 }, PALADIN = { 3, 4 }, HUNTER = { 2, 3 }, SHAMAN = { 2, 3 },
    ROGUE = { 2, 2 }, DRUID = { 2, 2 }, PRIEST = { 1, 1 }, MAGE = { 1, 1 }, WARLOCK = { 1, 1 },
}
local SPECIAL = { [6] = { WARRIOR = 1, PALADIN = 1, SHAMAN = 1 }, -- boucliers
    [7] = { PALADIN = 1 }, [8] = { DRUID = 1 }, [9] = { SHAMAN = 1 } } -- librams, idoles, totems

local function wears(cf, classID, sub, equipLoc, level)
    if classID == 2 then return tContains(WEAPONS[cf], sub) end
    if equipLoc == "INVTYPE_CLOAK" or sub == 0 then return true end
    if SPECIAL[sub] then return SPECIAL[sub][cf] ~= nil end
    return sub <= ARMOR[cf][level >= 40 and 2 or 1] -- une armure plus légère se porte aussi
end
local RANGED = { INVTYPE_RANGED = true, INVTYPE_RANGEDRIGHT = true, INVTYPE_THROWN = true }

local function api()
    local FLB = _G.ForeverLevelingBiS_API
    if type(FLB) == "table" and FLB.GetWeights and (FLB.version or 1) >= 2 then return FLB end
end

local function readStats(link)
    local raw = (C_Item.GetItemStats or GetItemStats)(link)
    if not raw then return nil end
    local s, any = {}, false
    for k, v in pairs(raw) do
        local key = STATS[k]
        if type(key) == "table" then v, key = v / key[2], key[1] end
        if key then s[key] = (s[key] or 0) + v; any = true end
    end
    return any and s or nil
end

-- Poids d'une spé ramenés à 1 sur sa meilleure stat au point.
local function normWeights(FLB, cf, spec, level)
    local w = FLB.GetWeights(cf, spec, level)
    if not w then return nil end
    local top = 0
    for k, v in pairs(w) do if POINT[k] and v > top then top = v end end
    if top <= 0 then return nil end
    local out = {}
    for k, v in pairs(w) do if type(v) == "number" then out[k] = v / top end end
    return out
end

-- Pour l'objet `link` : { wearers = n, classes = { { cf, fit, specs = { {spec, fit} } } } }, classes
-- intéressées seulement, la plus intéressée d'abord. nil si l'objet ne se juge pas (pas chargé,
-- pas d'équipement, pas lié quand équipé, sans stats, Forever Leveling BiS absent). Une arme sans
-- stats va aux classes dont une spé compte le DPS de l'arme, sans pourcentage (fit nil).
local cache = {}
function ns.ResaleFit(link)
    if cache[link] then return cache[link] end
    local FLB = api()
    if not FLB then return nil end
    local _, _, quality, _, reqLevel, _, _, _, equipLoc, _, _, classID, sub, bindType = C_Item.GetItemInfo(link)
    if not quality or bindType ~= 2 or (classID ~= 2 and classID ~= 4) or equipLoc == "" then return nil end
    local stats = readStats(link)
    if not stats and classID ~= 2 then return nil end
    local level = math.max(reqLevel or 1, 1)

    -- Chaque stat vaut au mieux ce qu'en donne la spé qui l'aime le plus : c'est le dénominateur.
    local specs, best = {}, {}
    for _, cf in ipairs(CLASSES) do
        if wears(cf, classID, sub, equipLoc, level) then
            for _, spec in ipairs(FLB.GetSpecs(cf) or {}) do
                local w = normWeights(FLB, cf, spec, level)
                if w then
                    specs[#specs + 1] = { cf, spec, w }
                    for k in pairs(stats or {}) do best[k] = math.max(best[k] or 0, w[k] or 0) end
                end
            end
        end
    end
    local budget, dpsKey = 0, RANGED[equipLoc] and "rangedDps" or "dps"
    for k, v in pairs(stats or {}) do budget = budget + v * best[k] end
    if #specs == 0 or (stats and budget <= 0) then return nil end

    local byClass, wearers = {}, {}
    for _, e in ipairs(specs) do
        local cf, score, fit = e[1], 0, nil
        wearers[cf] = true
        for k, v in pairs(stats or {}) do score = score + v * (e[3][k] or 0) end
        if stats then fit = score / budget end
        if (fit and fit >= FIT) or (not stats and (e[3][dpsKey] or 0) > 0) then
            local c = byClass[cf] or { cf, 0, specs = {} }
            byClass[cf] = c
            c.specs[#c.specs + 1] = { e[2], fit or 0 }
            c[2] = math.max(c[2], fit or 0)
            c.noFit = not fit
        end
    end
    local out, n = { classes = {} }, 0
    for _ in pairs(wearers) do n = n + 1 end
    out.wearers = n
    for _, c in pairs(byClass) do
        table.sort(c.specs, function(a, b) return a[2] > b[2] end)
        out.classes[#out.classes + 1] = c
    end
    table.sort(out.classes, function(a, b) return a[2] > b[2] end)
    cache[link] = out
    return out
end

local GOLD, GREY = "|cffffd100", "|cff8a8a96"

local function className(cf)
    local name = (LOCALIZED_CLASS_NAMES_MALE or {})[cf] or cf
    local c = (RAID_CLASS_COLORS or {})[cf]
    return c and c.colorStr and ("|c" .. c.colorStr .. name .. "|r") or name
end

-- Exemplaire déjà lié (porté, ou lié depuis) : il ne se vend plus.
local function soulbound(tooltip)
    local name = tooltip.GetName and tooltip:GetName()
    if not (name and ITEM_SOULBOUND) then return false end
    for i = 2, math.min(tooltip:NumLines() or 0, 6) do
        local line = _G[name .. "TextLeft" .. i]
        if line and line.GetText and line:GetText() == ITEM_SOULBOUND then return true end
    end
    return false
end

local function addLines(tooltip, link)
    if not db.resaleTooltip or not link or soulbound(tooltip) then return end
    local r = ns.ResaleFit(link)
    if not r then return end
    local n = #r.classes
    if n == 0 then
        tooltip:AddLine(GOLD .. "Revente :|r " .. GREY .. "aucune classe ne le recherche|r")
    elseif n == #CLASSES then
        tooltip:AddLine(GOLD .. "Revente : intéresse toutes les classes|r")
    else
        tooltip:AddLine(GOLD .. ("Revente : intéresse %d classe%s sur %d|r"):format(n, n > 1 and "s" or "", #CLASSES))
    end
    for _, c in ipairs(r.classes) do
        local names = {}
        for _, s in ipairs(c.specs) do names[#names + 1] = SPEC_NAMES[s[1]] or s[1] end
        tooltip:AddDoubleLine("  " .. className(c[1]) .. GREY .. " " .. table.concat(names, ", ") .. "|r",
            c.noFit and "DPS" or ("%d %%"):format(c[2] * 100 + 0.5), 1, 1, 1, 0.6, 0.8, 1)
    end
    if n > 0 and r.wearers < #CLASSES then
        tooltip:AddLine(GREY .. ("  %d classe%s ne peu%s pas le porter|r"):format(#CLASSES - r.wearers,
            #CLASSES - r.wearers > 1 and "s" or "", #CLASSES - r.wearers > 1 and "vent" or "t"))
    end
end

local function onItem(tooltip)
    if not (tooltip and tooltip.GetItem) then return end
    local _, link = tooltip:GetItem()
    addLines(tooltip, link)
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:SetScript("OnEvent", function()
    if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
        TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, onItem)
    else
        for _, tt in ipairs({ GameTooltip, ItemRefTooltip }) do
            if tt and tt.HookScript then tt:HookScript("OnTooltipSetItem", onItem) end
        end
    end
    -- poids d'un profil du joueur changés : on recalcule
    local FLB = api()
    if FLB and FLB.OnChanged then FLB.OnChanged(function() cache = {} end) end
end)
