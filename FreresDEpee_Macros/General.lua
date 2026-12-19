-- Macros générales, pour toutes les classes (onglet Général de /fdp > Macros).
-- Comme le Macro Factory d'EllesmereUI : une macro de consommable vise le meilleur objet de tes
-- sacs, et se réécrit toute seule quand tes sacs ou ton niveau changent (hors combat).
-- Créées dans l'onglet Général du jeu (compte), d'où le préfixe FDP : on ne réécrit jamais une
-- macro qui n'est pas à nous.

local ns = FreresDEpee

-- Listes reprises d'EllesmereUI (EUI_MacroFactory.lua, version Forever) : du meilleur au moins bon.
local FOOD = {
    22895, 8076, 8075, 1487, 1114, 1113, 5349, -- invoquée
    8950, 8952, 8932, 8953, 8948, 8957,        -- marchand, niveau 45
    21552, 4601, 4599, 3927, 4602, 4608, 17408, -- 35
    4594, 4544, 3771, 1707, 4539, 4607, 17407,  -- 25
    4593, 4542, 3770, 422, 4538, 4606,          -- 15
    4592, 4541, 2287, 414, 4537, 4605, 17406,   -- 5
    787, 4540, 117, 2070, 4536, 4604,           -- 1
    13724,                                      -- Biscuit de manne enrichi
}
local DRINK = {
    8079, 8078, 8077, 3772, 2136, 2288, 5350, -- invoquée
    8766, 287964, 1645, 1708, 17405, 1205, 1179, 17404, 159, 13724,
}
local HEALTHSTONES = { 9421, 19012, 19013, 5510, 19010, 19011, 5509, 19008, 19009, 5511, 19006, 19007, 19004, 19005, 5512 }
local HEAL_POTIONS = { 13446, 3928, 1710, 929, 858, 118 }
local MANA_POTIONS = { 13444, 13443, 6149, 3827, 3385, 2455 }

local level -- PLAYER_LEVEL_UP donne le nouveau niveau avant UnitLevel

-- Possédé et utilisable à ton niveau. Objet pas encore en cache : compté utilisable.
local function usable(id)
    if ((C_Item and C_Item.GetItemCount or GetItemCount)(id, false) or 0) == 0 then return false end
    local minLevel = select(5, (C_Item and C_Item.GetItemInfo or GetItemInfo)(id))
    return not minLevel or minLevel <= math.max(level or 0, UnitLevel("player") or 0)
end

-- #showtooltip sur le premier objet possédé, puis un /use par objet possédé, dans l'ordre de la
-- liste (max lignes, 255 caractères). Rien dans les sacs : le meilleur de la liste, grisé.
local function use(list, max)
    return function()
        local ids = {}
        for _, id in ipairs(list) do if usable(id) then ids[#ids + 1] = id end end
        if #ids == 0 then ids[1] = list[1] end
        local head, lines = "#showtooltip item:" .. ids[1] .. "\n", {}
        local size = #head
        for _, id in ipairs(ids) do
            local line = "/use item:" .. id
            size = size + #line + 1
            if size > 255 or #lines == (max or 99) then break end
            lines[#lines + 1] = line
        end
        return head .. table.concat(lines, "\n")
    end
end

-- name : nom de la macro (16 octets au plus). body : texte, ou fonction pour les consommables.
ns.MacroGeneral = {
    { name = "FDP Manger", label = "Nourriture", icon = "INV_Misc_Food_73CinnamonRoll", body = use(FOOD, 1) },
    { name = "FDP Boire", label = "Boisson", icon = "INV_Drink_18", body = use(DRINK, 1) },
    { name = "FDP Pierre", label = "Pierre de soins", icon = "INV_Stone_04", body = use(HEALTHSTONES) },
    { name = "FDP Potion", label = "Potion de soins", icon = "INV_Potion_54", body = use(HEAL_POTIONS) },
    { name = "FDP Mana", label = "Potion de mana", icon = "INV_Potion_76", body = use(MANA_POTIONS) },
    { name = "FDP Bijou 1", label = "Bijou 1", icon = "INV_Jewelry_TrinketPVP_01", body = "#showtooltip 13\n/use 13" },
    { name = "FDP Bijou 2", label = "Bijou 2", icon = "INV_Jewelry_TrinketPVP_02", body = "#showtooltip 14\n/use 14" },
    { name = "FDP Focus", label = "Focus", icon = "Ability_Hunter_SniperShot", body = "/focus [@mouseover,exists,nodead] []",
      desc = "Focalise ce qui est sous la souris, sinon ta cible." },
    { name = "FDP Foyer", label = "Pierre de foyer", icon = "INV_Misc_Rune_01", body = "#showtooltip item:6948\n/use item:6948" },
    { name = "FDP Crâne", label = "Crâne", icon = "INV_Misc_Bone_HumanSkull_01", body = '/run SetRaidTarget("target", 8)',
      desc = "Pose le crâne sur ta cible." },
    { name = "FDP Recharger", label = "Recharger", icon = "INV_Misc_Gear_01", body = "/reload",
      desc = "Recharge l'interface." },
    { name = "FDP Postuler", label = "Postuler", icon = "INV_Letter_15", body = "/fdp postuler",
      desc = "Écrit classe, niveau, ilvl moyen et « cherche un donjon » dans le chat ouvert." },
    { name = "FDP Suivez-moi", label = "Suivez-moi", icon = "Ability_Warrior_BattleShout", body = "/fdp suivezmoi",
      desc = "Appelle le groupe à te suivre (module Auto)." },
    { name = "FDP Suivre", label = "Suivre", icon = "Ability_Rogue_Sprint", body = "/click FreresDEpeeFollow",
      desc = "Suit celui qui a appelé « Suivez-moi » (module Auto)." },
}

-- Réécrit les consommables déjà créés quand le meilleur objet change. Hors combat seulement.
local function refresh()
    if InCombatLockdown() then return end
    for _, e in ipairs(ns.MacroGeneral) do
        local i = type(e.body) == "function" and GetMacroIndexByName(e.name) or 0
        if i > 0 then
            local body = e.body()
            if select(3, GetMacroInfo(i)) ~= body then EditMacro(i, nil, nil, body) end
        end
    end
end
ns.RefreshGeneralMacros = refresh -- pour tests/smoke.lua

local pending
local f = CreateFrame("Frame")
for _, ev in ipairs({ "PLAYER_ENTERING_WORLD", "BAG_UPDATE_DELAYED", "PLAYER_REGEN_ENABLED", "PLAYER_LEVEL_UP" }) do
    f:RegisterEvent(ev)
end
f:SetScript("OnEvent", function(_, event, arg)
    if event == "PLAYER_LEVEL_UP" then level = arg end
    if pending then return end
    pending = true
    C_Timer.After(0.5, function() pending = false; refresh() end)
end)
