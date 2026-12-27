-- Frères d'Épée - Profils : enregistre les barres d'action en profils nommés, par personnage
-- (/fdp > Profils, /fdp profil). Un profil = les emplacements 1 à 120, vides compris, et sur
-- Retail l'ordre des icônes du gestionnaire de recharge d'EllesmereUI (champ cdm).
-- Chaque classe peut fournir des profils de départ (Warrior.lua), créés une fois par personnage.
-- Gardes-fous, par personnage et par jeu de talents :
--  - « chargé » = dernier profil créé, mis à jour ou chargé. La mise à jour d'un autre profil
--    demande confirmation : on écraserait X avec des barres venues d'ailleurs.
--  - « référence » = les barres juste après cette opération (pas le profil : un sort au rang
--    supérieur ou introuvable les fait différer). Charger alors que les barres ont changé depuis
--    demande confirmation. Avant chaque chargement les barres sont gardées : Annuler les remet.

local ns = FreresDEpee
local SLOTS = 120

local function say(msg) print("|cffffd100Frères d'Épée|r " .. msg) end

-- Lire et poser des emplacements --------------------------------------------
-- Valeurs : nombre = sort, texte = macro, { item = id } = objet, false = emplacement vidé.
-- Hors combat seulement.

local function spellName(id)
    if C_Spell and C_Spell.GetSpellName then return C_Spell.GetSpellName(id) end
    return GetSpellInfo and (GetSpellInfo(id))
end

local function isItem(v) return type(v) == "table" and v.item end

local function label(v)
    if type(v) == "string" then return v end
    if isItem(v) then return "objet " .. v.item end
    return spellName(v) or tostring(v)
end

-- Sort par son nom dans le grimoire, rang le plus haut : couvre les sorts que Forever remplace
-- (Heurtoir 1310198), que PickupSpell ne prend ni par nom ni par ID.
local function pickFromBook(name)
    if not name then return end
    local B, bank = C_SpellBook, Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player
    local nameOf = B and B.GetSpellBookItemName and function(i) return B.GetSpellBookItemName(i, bank) end
        or GetSpellBookItemName and function(i) return GetSpellBookItemName(i, "spell") end
    local pick = B and B.PickupSpellBookItem and function(i) B.PickupSpellBookItem(i, bank) end
        or PickupSpellBookItem and function(i) PickupSpellBookItem(i, "spell") end
    if not (nameOf and pick) then return end
    local last
    for i = 1, 400 do
        local ok, n = pcall(nameOf, i)
        if ok and n == name then last = i end
    end
    if last then pcall(pick, last) end
end

local function pickup(c)
    if type(c) == "string" then
        local i = GetMacroIndexByName(c)
        if i > 0 then PickupMacro(i) end
    elseif isItem(c) then
        pcall(C_Item and C_Item.PickupItem or PickupItem, c.item)
    else
        local get = C_Spell and C_Spell.PickupSpell or PickupSpell
        pcall(get, spellName(c) or c) -- par nom : le rang le plus haut connu
        if not GetCursorInfo() then pcall(get, c) end
        if not GetCursorInfo() then pickFromBook(spellName(c)) end
    end
    return GetCursorInfo() ~= nil
end

-- Ce qu'il y a dans l'emplacement (false = vide). nil = type qu'on ne sait pas reposer.
-- Pour une macro, GetActionInfo rend le sort affiché sur ce client : le nom vient de GetActionText.
local function capture(slot)
    local kind, id = GetActionInfo(slot)
    if not kind then return false end
    if kind == "spell" then return id end
    if kind == "item" then return { item = id } end
    if kind == "macro" then return GetActionText(slot) end
end

-- Pose map (slot -> valeur). Renvoie le nombre posé et les introuvables.
local function place(map)
    local placed, missing = 0, {}
    for slot, v in pairs(map) do
        ClearCursor()
        if v == false then
            if GetActionInfo(slot) then PickupAction(slot) end
        elseif pickup(v) then PlaceAction(slot); placed = placed + 1
        else missing[#missing + 1] = label(v) end
        ClearCursor()
    end
    return placed, missing
end

-- Gestionnaire de recharge (Retail, EllesmereUI) ------------------------------
-- Un profil garde l'ordre des sorts de ses barres, pour la spé où il a été enregistré :
-- cdm = { spec = "71", cooldowns = { ids }, utility = { ids }, __ghost_cd = { ids masqués } }.

local CDM_BARS = { "cooldowns", "utility", "__ghost_cd" }

local function isRetail() return GetBuildInfo and (select(4, GetBuildInfo()) or 0) >= 120000 or false end

-- Barres de la spé active dans la base d'EllesmereUI, et sa clé. nil sans EllesmereUI.
local function cdmBars()
    if not (isRetail() and EllesmereUIDB and _ECME_Apply and _ECME_GetCurrentSpecKey) then return end
    local spec, sa = _ECME_GetCurrentSpecKey(), EllesmereUIDB.spellAssignments
    local layout = sa and sa.profiles and sa.profiles[EllesmereUIDB.activeProfile or "Default"]
    local prof = spec and layout and layout.specProfiles and layout.specProfiles[spec]
    if prof and prof.barSpells and not prof._importGhostMode then return prof.barSpells, spec end
end

local function cdmCapture()
    local bars, spec = cdmBars()
    if not bars then return end
    local out = { spec = spec }
    for _, bar in ipairs(CDM_BARS) do
        out[bar] = {}
        for i, id in ipairs(bars[bar] and bars[bar].assignedSpells or {}) do out[bar][i] = id end
    end
    return out
end

-- Un sort peut avoir plusieurs ID (Exécution) : comparé par nom. Négatif = bijou, objet, amélioration.
local function cdmKey(id) return id > 0 and spellName(id) or id end

-- Range les sorts de cdm dans l'ordre. Ordre fourni (version) : ceux qu'il ne cite pas restent sur
-- leur barre, à la fin. Ordre enregistré : remis à l'identique. Une barre personnalisée garde les siens.
local function cdmApply(cdm)
    if not cdm then return end
    local bars, spec = cdmBars()
    if not bars then return end
    if cdm.spec ~= spec then return say("gestionnaire de recharge laissé tel quel : profil d'une autre spécialisation.") end
    local have, done, new = {}, {}, {}
    local db = _ECME_AceDB and _ECME_AceDB.profile and _ECME_AceDB.profile.cdmBars
    for _, b in ipairs(db and db.bars or {}) do
        if (b.barType == "cooldowns" or b.barType == "utility") and not b.isGhostBar
            and b.key ~= "cooldowns" and b.key ~= "utility" then
            for _, id in ipairs(bars[b.key] and bars[b.key].assignedSpells or {}) do done[cdmKey(id)] = true end
        end
    end
    for _, bar in ipairs(CDM_BARS) do
        for _, id in ipairs(bars[bar] and bars[bar].assignedSpells or {}) do have[cdmKey(id)] = id end
    end
    local function add(bar, id)
        local k = cdmKey(id)
        if not done[k] then done[k] = true; table.insert(new[bar], have[k] or id) end
    end
    for _, bar in ipairs(CDM_BARS) do
        new[bar] = {}
        for _, id in ipairs(cdm[bar] or {}) do add(bar, id) end
    end
    for _, bar in ipairs(CDM_BARS) do
        for _, id in ipairs(cdm.version and bars[bar] and bars[bar].assignedSpells or {}) do add(bar, id) end
    end
    for _, bar in ipairs(CDM_BARS) do
        bars[bar] = bars[bar] or {}
        bars[bar].assignedSpells = new[bar]
    end
    pcall(_ECME_Apply)
end

local FIRST = { main = 1, right = 25, right2 = 37, bottomright = 49, bottomleft = 61,
    stance1 = 73, stance2 = 85, stance3 = 97, stance4 = 109 }

-- Profil fourni (Warrior.lua...) : { barre = { 12 valeurs } } -> slot -> valeur.
local function slots(preset)
    local out = {}
    for bar, first in pairs(FIRST) do
        for i = 1, 12 do
            local v = preset[bar] and preset[bar][i]
            if v ~= nil then out[first + i - 1] = v end
        end
    end
    return out
end

local function store()
    local db = ns.DB()
    db.barProfiles = db.barProfiles or {}
    local key = UnitName("player") .. "-" .. (GetRealmName() or "")
    local s = db.barProfiles[key] or { profiles = {}, state = {} }
    db.barProfiles[key] = s
    -- Une fois par version de profil fourni : supprimé, il ne revient qu'à la version suivante,
    -- qui remplace aussi l'ancienne. retail = true : Retail seulement ; sinon Forever seulement.
    s.versions = s.versions or {}
    local _, class = UnitClass("player")
    local retail = isRetail()
    for name, preset in pairs(ns.BarPresets and ns.BarPresets[class] or {}) do
        local v = preset.version or 1
        if (preset.retail or false) == retail and (s.versions[name] or (s.seeded and 1 or 0)) < v then
            s.profiles[name] = (v > 1 or not s.profiles[name]) and slots(preset) or s.profiles[name]
            s.versions[name] = v
        end
        -- L'ordre des icônes a sa propre version : il change sans toucher aux barres enregistrées.
        local p, cdm = (preset.retail or false) == retail and s.profiles[name], preset.cdm
        if p and cdm and s.versions[name .. " cdm"] ~= cdm.version then
            p.cdm, s.versions[name .. " cdm"] = cdm, cdm.version
        end
    end
    s.seeded = true
    return s
end

-- État du jeu de talents actif (double spé : chacun a ses barres) : active, baseline, undo.
local function state()
    local s = store().state
    -- Retail : une barre par spécialisation, pas de double spé.
    local group = GetActiveTalentGroup and GetActiveTalentGroup() or GetSpecialization and GetSpecialization() or 1
    s[group] = s[group] or {}
    return s[group]
end

local function snapshot()
    local map = {}
    for slot = 1, SLOTS do map[slot] = capture(slot) end
    map.cdm = cdmCapture()
    return map
end

local function same(a, b)
    if type(a) == "table" and type(b) == "table" then return a.item == b.item end
    return a == b
end

-- Emplacements de map qui diffèrent des barres actuelles (nil = laissé tel quel).
local function diff(map, now)
    local out, n = {}, 0
    for slot = 1, SLOTS do
        local v = map[slot]
        if v ~= nil and now[slot] ~= nil and not same(v, now[slot]) then out[slot] = v; n = n + 1 end
    end
    return out, n
end

local function dirty()
    local st = state()
    if not st.baseline then return true end
    local _, n = diff(st.baseline, snapshot())
    return n > 0
end

local function names()
    local out = {}
    for k in pairs(store().profiles) do out[#out + 1] = k end
    table.sort(out)
    return out
end

local function find(name)
    name = strtrim(name or "")
    local p = store().profiles
    if p[name] then return name end
    for k in pairs(p) do if k:lower() == name:lower() then return k end end
end

local function mark(name)
    local st = state()
    st.active, st.baseline = name, snapshot()
end

-- Opérations. Renvoient false, raison quand un garde-fou bloque : force = true passe outre.
local P = {}
ns.BarProfiles = P -- pour tests/smoke.lua

function P.create(name)
    name = strtrim(name or "")
    if name == "" then return say("donne un nom au profil.") end
    if find(name) then return say("le profil « " .. find(name) .. " » existe déjà : mets-le à jour.") end
    store().profiles[name] = snapshot()
    mark(name)
    say("profil « " .. name .. " » créé depuis tes barres.")
    return true
end

function P.update(name, force)
    local key = find(name)
    if not key then return say("aucun profil « " .. tostring(name) .. " ».") end
    if not force and state().active ~= key then return false, "other" end
    store().profiles[key] = snapshot()
    mark(key)
    say("profil « " .. key .. " » mis à jour depuis tes barres.")
    return true
end

function P.load(name, force)
    local key = find(name)
    if not key then return say("aucun profil « " .. tostring(name) .. " ».") end
    if InCombatLockdown() then return say("barres impossibles en combat.") end
    if not force and dirty() then return false, "dirty" end
    local st, now = state(), snapshot()
    st.undo = { slots = now, active = st.active }
    local map = diff(store().profiles[key], now)
    local placed, missing = place(map)
    cdmApply(store().profiles[key].cdm)
    mark(key)
    say(("profil « %s » chargé : %d emplacement(s) changé(s)."):format(key, placed))
    if #missing > 0 then say("introuvable(s), laissé(s) tel(s) quel(s) : " .. table.concat(missing, ", ")) end
    return true
end

function P.delete(name)
    local key = find(name)
    if not key then return say("aucun profil « " .. tostring(name) .. " ».") end
    store().profiles[key] = nil
    for _, st in pairs(store().state) do
        if st.active == key then st.active, st.baseline = nil, nil end
    end
    say("profil « " .. key .. " » supprimé.")
    return true
end

function P.undo()
    local st = state()
    if not st.undo then return say("rien à annuler.") end
    if InCombatLockdown() then return say("barres impossibles en combat.") end
    local placed = place((diff(st.undo.slots, snapshot())))
    cdmApply(st.undo.slots.cdm)
    local prev = st.undo.active
    st.undo = nil
    st.active, st.baseline = prev, snapshot()
    say(("barres d'avant le chargement remises : %d emplacement(s)."):format(placed))
    return true
end

-- Confirmations ------------------------------------------------------------

local refresh -- de la fenêtre, défini plus bas

local function ask(text, run)
    StaticPopupDialogs.FRERESDEPEE_PROFILE = StaticPopupDialogs.FRERESDEPEE_PROFILE or {
        button1 = YES, button2 = NO, timeout = 0, whileDead = true, hideOnEscape = true,
        OnAccept = function(self) self.data(); refresh() end,
    }
    StaticPopupDialogs.FRERESDEPEE_PROFILE.text = text
    StaticPopup_Show("FRERESDEPEE_PROFILE", nil, nil, run)
end

local function loaded() return state().active and ("« " .. state().active .. " »") or "aucun" end

local function update(name)
    local _, why = P.update(name)
    if why == "other" then
        local key = find(name)
        ask(("Le profil chargé est %s, pas « %s ».\nÉcraser « %s » avec tes barres actuelles ?"):format(loaded(), key, key),
            function() P.update(key, true) end)
    end
end

local function load(name)
    local _, why = P.load(name)
    if why == "dirty" then
        local key = find(name)
        ask(("Tes barres ont changé depuis le profil chargé (%s) et ne sont enregistrées nulle part.\n"
            .. "Charger « %s » quand même ? « Annuler le chargement » les remet."):format(loaded(), key),
            function() P.load(key, true) end)
    end
end

local function delete(name)
    local key = find(name)
    if not key then return P.delete(name) end
    ask(("Supprimer le profil « %s » ?"):format(key), function() P.delete(key) end)
end

-- Page /fdp > Profils : nom + Créer, état, une ligne par profil (Charger, Màj, Suppr), Annuler.

local SIZE, ROW = 14, 26 -- lignes de la page, hauteur d'une ligne
local page, status, more, rows = nil, nil, nil, {}

local function act(fn) return function(...) fn(...); refresh() end end

local function row(i)
    if rows[i] then return rows[i] end
    local r = CreateFrame("Frame", nil, page)
    r:SetPoint("TOPLEFT", 0, -(i + 1) * ROW); r:SetPoint("RIGHT"); r:SetHeight(ROW - 2)
    ns.tex(r, "BACKGROUND", { 1, 1, 1 }, i % 2 == 0 and 0.03 or 0.06):SetAllPoints()
    r.label = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    r.label:SetPoint("LEFT", 8, 0); r.label:SetPoint("RIGHT", -200, 0); r.label:SetJustifyH("LEFT")
    local x = -4
    for _, b in ipairs({ { "Suppr", 54, delete }, { "Màj", 50, update }, { "Charger", 76, load } }) do
        local fn = b[3]
        ns.Button(r, b[1], b[2], act(function() fn(r.name) end)):SetPoint("RIGHT", x, 0)
        x = x - b[2] - 6
    end
    rows[i] = r
    return r
end

refresh = function()
    if not (page and page:IsVisible()) then return end
    local st, list = state(), names()
    -- profils affichés : ce qui tient entre l'état et Annuler, selon la hauteur de la fenêtre
    local MAX = math.max(1, math.floor(page:GetHeight() / ROW) - 4)
    local text = "Chargé : " .. loaded()
    if dirty() then text = text .. "  |cffff9933barres modifiées, non enregistrées|r" end
    status:SetText(text)
    for i = 1, math.min(#list, MAX) do
        local r, n = row(i), list[i]
        r.name = n
        r.label:SetText(n == st.active and ("|cffffd100" .. n .. "|r  |cff8a8a96chargé|r") or n)
        r:Show()
    end
    for i = math.min(#list, MAX) + 1, #rows do rows[i]:Hide() end
    if #list == 0 then more:SetText("Aucun profil : tape un nom et crée-le depuis tes barres.")
    elseif #list > MAX then more:SetText(("+ %d autre(s) : /fdp profil charger <nom>"):format(#list - MAX))
    else more:SetText("") end
    more:SetPoint("TOPLEFT", 8, -(math.min(#list, MAX) + 2) * ROW - 6) -- sous le dernier profil affiché
end

local function build(p)
    page = p
    local C = ns.C
    local nameBox = CreateFrame("EditBox", nil, page, "BackdropTemplate")
    nameBox:SetPoint("TOPLEFT", 6, -2); nameBox:SetPoint("RIGHT", -176, 0); nameBox:SetHeight(ROW - 6)
    ns.flatFrame(nameBox, { 0, 0, 0, 0.5 }, C.border)
    nameBox:SetFontObject("GameFontHighlightSmall"); nameBox:SetTextInsets(6, 6, 0, 0); nameBox:SetAutoFocus(false)
    nameBox:SetScript("OnEscapePressed", nameBox.ClearFocus)
    local create = act(function()
        if P.create(nameBox:GetText()) then nameBox:SetText(""); nameBox:ClearFocus() end
    end)
    nameBox:SetScript("OnEnterPressed", create)
    ns.Button(page, "Créer depuis mes barres", 166, create):SetPoint("TOPRIGHT", -4, -2)

    status = page:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    status:SetPoint("TOPLEFT", 6, -ROW - 6); status:SetPoint("RIGHT", -6, 0); status:SetJustifyH("LEFT")
    more = page:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")

    ns.Button(page, "Annuler le dernier chargement", 200, act(P.undo)):SetPoint("BOTTOMLEFT", 6, 0)

    -- État à jour quand les barres changent, une fois par image.
    local pending
    page:RegisterEvent("ACTIONBAR_SLOT_CHANGED")
    for _, e in ipairs({ "ACTIVE_TALENT_GROUP_CHANGED", "ACTIVE_PLAYER_SPECIALIZATION_CHANGED" }) do
        pcall(page.RegisterEvent, page, e)
    end
    page:SetScript("OnEvent", function()
        if pending then return end
        pending = true
        C_Timer.After(0, function() pending = false; refresh() end)
    end)
    page:SetScript("OnShow", refresh)
    page:SetScript("OnSizeChanged", refresh)
    refresh()
end

local function open() ns.ShowModule("FreresDEpee_Profiles") end

ns.Register("FreresDEpee_Profiles", {
    build = build, size = SIZE,
    commands = { profil = function(arg)
        local word, name = strtrim(arg or ""):match("^(%S*)%s*(.-)$")
        word = word:lower()
        if word == "" then return open() end
        if word == "creer" or word == "créer" then P.create(name)
        elseif word == "charger" then load(name)
        elseif word == "maj" then update(name)
        elseif word == "suppr" then delete(name)
        elseif word == "annuler" then P.undo()
        else
            return say("/fdp profil [creer|charger|maj|suppr <nom> | annuler]. Chargé : " .. loaded()
                .. ". Profils : " .. (#names() > 0 and table.concat(names(), ", ") or "aucun"))
        end
        refresh()
    end },
})
