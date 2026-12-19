-- Frères d'Épée - Macros : import et export de macros en texte (/fdp macros).
-- Format décrit en tête de Packs.lua. Les variables {nom} sont libres : à l'import, un formulaire
-- demande leur valeur (pré-remplie avec la dernière utilisée, sinon celle du @var) et la retient.
-- Il ne s'ouvre que s'il manque une valeur ou si l'import remplace des macros existantes.
-- Une macro du même nom est réécrite (elle reste où elle est et garde son icône), sinon elle est
-- créée dans l'onglet du personnage.

local ns = FreresDEpee
local BUILTIN = { shields = true } -- {nom} réservés, traduits par l'addon

local function say(msg) print("|cffffd100Frères d'Épée|r " .. msg) end

local function saved()
    local db = ns.DB()
    db.macroVars = db.macroVars or {}
    return db.macroVars
end

local function spellName(id)
    if not id then return end
    if C_Spell and C_Spell.GetSpellName then return C_Spell.GetSpellName(id) end
    return GetSpellInfo and (GetSpellInfo(id))
end

local function shields() -- Armure (4) / Boucliers (6), traduit par le client
    local get = (C_Item and C_Item.GetItemSubClassInfo) or GetItemSubClassInfo
    return get and get(4, 6)
end

-- Remplace les jetons ; ceux qu'on ne sait pas traduire restent et sont listés dans missing.
local function expand(body, values, missing)
    return (body:gsub("{(%w+)(:?)(%w*)}", function(name, colon, arg)
        local v
        if colon == ":" then
            if name == "spell" then v = spellName(tonumber(arg)) end
        elseif name == "shields" then v = shields()
        else v = values[name] end
        if v and v ~= "" then return v end
        missing[#missing + 1] = "{" .. name .. colon .. arg .. "}"
    end))
end

-- Renvoie les macros { name, body } et les variables déclarées { name, default, desc }.
local function parse(text)
    local list, decl, cur = {}, {}, nil
    for line in (text .. "\n"):gmatch("(.-)\r?\n") do
        local name = line:match("^###%s*(.-)%s*$")
        local var, rest = line:match("^@var%s+(%w+)%s*=%s*(.-)%s*$")
        if name then
            cur = { name = name, lines = {} }; list[#list + 1] = cur
        elseif var then
            local def, desc = rest:match("^(.-)%s*|%s*(.-)$")
            decl[#decl + 1] = { name = var, default = def or rest, desc = desc }
        elseif cur and not line:match("^%s*%-%-") then
            cur.lines[#cur.lines + 1] = line
        end
    end
    for _, m in ipairs(list) do
        while m.lines[1] and m.lines[1]:match("^%s*$") do table.remove(m.lines, 1) end
        while #m.lines > 0 and m.lines[#m.lines]:match("^%s*$") do table.remove(m.lines) end
        m.body = table.concat(m.lines, "\n")
    end
    return list, decl
end

-- Variables utilisées par les macros, dans l'ordre d'apparition, avec leur déclaration s'il y en a une.
local function used(list, decl)
    local byName, seen, out = {}, {}, {}
    for _, d in ipairs(decl) do byName[d.name] = d end
    for _, m in ipairs(list) do
        for name in m.body:gmatch("{(%w+)}") do
            if not BUILTIN[name] and not seen[name] then
                seen[name] = true
                out[#out + 1] = byName[name] or { name = name }
            end
        end
    end
    return out
end

-- account : onglet Général (compte) au lieu de celui du personnage. icons : nom -> icône.
local function import(text, values, account, icons)
    if InCombatLockdown() then return say("import impossible en combat.") end
    local made, updated, failed = 0, 0, {}
    for _, m in ipairs((parse(text))) do
        local missing = {}
        local body = expand(m.body, values or {}, missing)
        local why
        if #missing > 0 then why = table.concat(missing, ", ") .. " sans valeur"
        elseif m.name == "" or #m.name > 16 then why = "nom vide ou trop long (16 max)"
        elseif #body > 255 then why = "plus de 255 caractères" end
        if not why then
            local i = GetMacroIndexByName(m.name)
            if i > 0 then
                EditMacro(i, nil, nil, body); updated = updated + 1
            elseif pcall(CreateMacro, m.name, icons and icons[m.name] or "INV_MISC_QUESTIONMARK", body, not account or nil) then
                made = made + 1
            else
                why = "plus de place"
            end
        end
        if why then failed[#failed + 1] = m.name .. " (" .. why .. ")" end
    end
    say(("macros : %d créée(s), %d mise(s) à jour."):format(made, updated))
    for _, f in ipairs(failed) do say("non importée : " .. f) end
end
ns.ImportMacros = import -- pour tests/smoke.lua

local function export(perChar)
    local global, char = GetNumMacros()
    local first = perChar and (MAX_ACCOUNT_MACROS or 120) + 1 or 1
    local out = {}
    for i = first, first + (perChar and char or global) - 1 do
        local name, _, body = GetMacroInfo(i)
        if name then out[#out + 1] = "### " .. name .. "\n" .. (body or ""):gsub("%s+$", "") end
    end
    return table.concat(out, "\n\n")
end

-- Formulaire des variables --------------------------------------------------
-- Un champ par variable ; les sets d'équipement du personnage sont proposés en boutons.

local form, rows = nil, {}
local FW, RH, PAD = 440, 52, 12

local function equipmentSets()
    local E, out = C_EquipmentSet, {}
    if not (E and E.GetEquipmentSetIDs) then return out end
    for _, id in ipairs(E.GetEquipmentSetIDs() or {}) do
        local name = E.GetEquipmentSetInfo(id)
        if name then out[#out + 1] = name end
    end
    return out
end

local function buildForm()
    local C = ns.C
    form = CreateFrame("Frame", "FreresDEpeeMacroVars", UIParent, "BackdropTemplate")
    form:SetWidth(FW); form:SetPoint("CENTER"); form:SetFrameStrata("FULLSCREEN_DIALOG")
    form:SetClampedToScreen(true); form:SetMovable(true); form:EnableMouse(true)
    form:RegisterForDrag("LeftButton")
    form:SetScript("OnDragStart", form.StartMoving)
    form:SetScript("OnDragStop", form.StopMovingOrSizing)
    ns.flatFrame(form, C.bg, C.border)
    tinsert(UISpecialFrames, "FreresDEpeeMacroVars")
    form.title = form:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
    form.title:SetPoint("TOPLEFT", PAD, -PAD)
    form.note = form:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    form.note:SetWidth(FW - 2 * PAD); form.note:SetJustifyH("LEFT")
    form.ok = ns.Button(form, "", 120, nil); form.ok:SetPoint("BOTTOMLEFT", PAD, PAD)
    ns.Button(form, "Annuler", 90, function() form:Hide() end):SetPoint("BOTTOMLEFT", PAD + 128, PAD)
end

local function row(i)
    if rows[i] then return rows[i] end
    local r = CreateFrame("Frame", nil, form)
    r:SetSize(FW - 2 * PAD, RH)
    r.label = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    r.label:SetPoint("TOPLEFT"); r.label:SetPoint("RIGHT"); r.label:SetJustifyH("LEFT")
    r.edit = CreateFrame("EditBox", nil, r, "BackdropTemplate")
    r.edit:SetSize(150, 20); r.edit:SetPoint("TOPLEFT", 0, -18)
    ns.flatFrame(r.edit, { 0, 0, 0, 0.5 }, ns.C.border)
    r.edit:SetFontObject("GameFontHighlightSmall"); r.edit:SetTextInsets(6, 6, 0, 0); r.edit:SetAutoFocus(false)
    r.edit:SetScript("OnEnterPressed", r.edit.ClearFocus)
    r.edit:SetScript("OnEscapePressed", r.edit.ClearFocus)
    r.sets = {}
    rows[i] = r
    return r
end

-- fields : { name, default, desc } ; onOk reçoit { nom = valeur }.
local function showForm(title, fields, note, okLabel, onOk)
    if not form then buildForm() end
    local sets = equipmentSets()
    form.title:SetText(title)
    for i, f in ipairs(fields) do
        local r = row(i)
        r:SetPoint("TOPLEFT", PAD, -44 - (i - 1) * RH); r:Show()
        r.label:SetText(f.name .. (f.desc and ("  |cff8a8a96" .. f.desc .. "|r") or ""))
        r.edit:SetText(saved()[f.name] or f.default or "")
        local x = 158
        for j, name in ipairs(sets) do
            local b = r.sets[j] or ns.Button(r, "", 80, nil)
            r.sets[j] = b
            b:ClearAllPoints(); b:SetPoint("TOPLEFT", x, -17)
            b.label:SetText(name)
            b:SetScript("OnClick", function() r.edit:SetText(name) end)
            b:SetShown(x + 80 <= FW - 2 * PAD)
            x = x + 86
        end
        for j = #sets + 1, #r.sets do r.sets[j]:Hide() end
    end
    for i = #fields + 1, #rows do rows[i]:Hide() end
    local y = -44 - #fields * RH
    form.note:SetPoint("TOPLEFT", PAD, y - 4); form.note:SetText(note or "")
    form:SetHeight(-y + (note and 40 or 8) + 40)
    form.ok.label:SetText(okLabel)
    form.ok:SetScript("OnClick", function()
        local values = {}
        for i, f in ipairs(fields) do values[f.name] = strtrim(rows[i].edit:GetText()) end
        form:Hide()
        onOk(values)
    end)
    form:Show()
end

-- Importer : demande les variables et liste les macros remplacées avant d'écrire quoi que ce soit.
local function askImport(text, account, icons)
    local list, decl = parse(text)
    if #list == 0 then return say("aucune macro trouvée, chaque macro commence par ### Nom.") end
    local fields, replaced = used(list, decl), {}
    for _, m in ipairs(list) do
        if GetMacroIndexByName(m.name) > 0 then replaced[#replaced + 1] = m.name end
    end
    -- tout est connu (valeur retenue ou défaut du pack) et rien n'est écrasé : pas de formulaire
    local known = {}
    for _, f in ipairs(fields) do
        local v = saved()[f.name] or f.default
        if v and v ~= "" then known[f.name] = v end
    end
    local complete = true
    for _, f in ipairs(fields) do if not known[f.name] then complete = false end end
    if complete and #replaced == 0 then
        for name, v in pairs(known) do saved()[name] = v end
        return import(text, known, account, icons)
    end
    local note = #replaced > 0 and ("Remplacera : " .. table.concat(replaced, ", ")) or nil
    showForm(("Importer %d macro(s)"):format(#list), fields, note, "Importer", function(values)
        for name, v in pairs(values) do saved()[name] = v ~= "" and v or nil end
        import(text, values, account, icons)
    end)
end
ns.AskImportMacros = askImport -- pour tests/smoke.lua

-- Supprime les macros du personnage (celles du compte restent), en partant de la fin pour garder les index.
local function deleteAll()
    if InCombatLockdown() then return say("suppression impossible en combat.") end
    local _, char = GetNumMacros()
    local first = (MAX_ACCOUNT_MACROS or 120) + 1
    for i = first + char - 1, first, -1 do DeleteMacro(i) end
    say(("%d macro(s) du personnage supprimée(s)."):format(char))
end
ns.DeleteAllMacros = deleteAll -- pour tests/smoke.lua

local function askDeleteAll()
    StaticPopupDialogs.FRERESDEPEE_DELETE_MACROS = StaticPopupDialogs.FRERESDEPEE_DELETE_MACROS or {
        text = "Supprimer toutes les macros de ce personnage ?\nCelles du compte restent. Les macros supprimées disparaissent aussi de tes barres.",
        button1 = YES, button2 = NO, OnAccept = deleteAll,
        timeout = 0, whileDead = true, hideOnEscape = true, showAlert = true,
    }
    StaticPopup_Show("FRERESDEPEE_DELETE_MACROS")
end


-- Fenêtre d'import/export ---------------------------------------------------

local frame, edit

local function build()
    local C = ns.C
    frame = CreateFrame("Frame", "FreresDEpeeMacrosFrame", UIParent, "BackdropTemplate")
    frame:SetSize(480, 420); frame:SetPoint("CENTER"); frame:SetFrameStrata("DIALOG")
    frame:SetClampedToScreen(true); frame:SetMovable(true); frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
    ns.flatFrame(frame, C.bg, C.border)
    tinsert(UISpecialFrames, "FreresDEpeeMacrosFrame")

    local title = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
    title:SetPoint("TOPLEFT", PAD, -PAD); title:SetText("Macros : importer / exporter")
    local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", 1, 1); close:SetScale(0.8)

    local area = CreateFrame("Frame", nil, frame, "BackdropTemplate")
    area:SetPoint("TOPLEFT", PAD, -40); area:SetPoint("BOTTOMRIGHT", -PAD, 44)
    ns.flatFrame(area, { 0, 0, 0, 0.5 }, C.border)
    local scroll = CreateFrame("ScrollFrame", nil, area, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 6, -6); scroll:SetPoint("BOTTOMRIGHT", -26, 6)
    edit = CreateFrame("EditBox", nil, scroll)
    edit:SetMultiLine(true); edit:SetAutoFocus(false); edit:SetFontObject("ChatFontNormal")
    edit:SetWidth(420); edit:SetScript("OnEscapePressed", edit.ClearFocus)
    scroll:SetScrollChild(edit)
    area:EnableMouse(true); area:SetScript("OnMouseDown", function() edit:SetFocus() end)

    local x = PAD
    for _, b in ipairs({
        { "Importer", 100, function() askImport(edit:GetText()) end },
        { "Exporter perso", 110, function() edit:SetText(export(true)) end },
        { "Exporter compte", 115, function() edit:SetText(export(false)) end },
        { "Vider", 70, function() edit:SetText("") end },
    }) do
        local btn = ns.Button(frame, b[1], b[2], b[3]); btn:SetPoint("BOTTOMLEFT", x, 12)
        x = x + b[2] + 8
    end
end

local function open(text)
    if not frame then build() end
    if text then edit:SetText(text) end
    frame:Show()
end

-- Texte d'import des macros nommées, prises dans tous les packs de la classe (avec leurs @var).
local function pick(class, names)
    local keep, out, on = {}, {}, false
    for _, n in ipairs(names) do keep[n] = true end
    for _, p in ipairs(ns.MacroPacks[class] or {}) do
        for line in (p[2] .. "\n"):gmatch("(.-)\r?\n") do
            local name = line:match("^###%s*(.-)%s*$")
            if name then on = keep[name]; keep[name] = nil end -- un nom pris une seule fois
            if on or line:match("^@var") then out[#out + 1] = line end
        end
    end
    return table.concat(out, "\n")
end
ns.PickMacros = pick -- pour tests/smoke.lua

-- /fdp postuler : écrit classe, niveau et ilvl moyen de l'équipement (chemise exclue) dans la
-- zone de saisie ouverte (clic sur un nom dans le chat : chuchotement), sinon en ouvre une.
local function apply()
    local sum, n = 0, 0
    for slot = 1, 18 do
        local link = slot ~= 4 and GetInventoryItemLink("player", slot)
        local ilvl = link and select(4, C_Item.GetItemInfo(link))
        if ilvl then sum, n = sum + ilvl, n + 1 end
    end
    local _, token = UnitClass("player")
    local msg = ("Hi! %s DPS lvl %d"):format(token:sub(1, 1) .. token:sub(2):lower(), UnitLevel("player"))
    if n > 0 then msg = msg .. (", ilvl %d avg"):format(math.floor(sum / n + 0.5)) end
    msg = msg .. ", LF dungeon group, ready to go. Inv?"
    local box = ChatEdit_GetActiveWindow()
    if box then box:Insert(msg) else ChatFrame_OpenChat(msg) end
end


-- Catalogue : macros proposées par onglet (GENERAL ou la classe), avec leur état ---------

local GENERAL = "GENERAL"

local function spellIcon(id)
    if C_Spell and C_Spell.GetSpellTexture then return C_Spell.GetSpellTexture(id) end
    return GetSpellTexture and GetSpellTexture(id)
end

local function current(name)
    local i = GetMacroIndexByName(name)
    if i > 0 then return (select(3, GetMacroInfo(i)) or ""):gsub("%s+$", "") end
end

-- Entrées : { header = titre } ou { name, label, icon, body, desc, status, account }.
-- status : new (à créer), ok (identique), diff (sera remplacée), vars (variable à remplir).
local function catalog(source)
    local out = {}
    if source == GENERAL then
        for _, e in ipairs(ns.MacroGeneral or {}) do
            local body = type(e.body) == "function" and e.body() or e.body
            local now = current(e.name)
            out[#out + 1] = { name = e.name, label = e.label, desc = e.desc, account = true, body = body,
                icon = "Interface\\Icons\\" .. e.icon, status = not now and "new" or now == body and "ok" or "diff" }
        end
        return out
    end
    for _, p in ipairs(ns.MacroPacks[source] or {}) do
        local list, decl = parse(p[2])
        local defaults = {}
        for _, d in ipairs(decl) do defaults[d.name] = d.default end
        local values = setmetatable({}, { __index = function(_, k) return saved()[k] or defaults[k] end })
        out[#out + 1] = { header = p[1]:gsub("^[^:]*:%s*", "") }
        for _, m in ipairs(list) do
            local missing = {}
            local body = expand(m.body, values, missing)
            local now, spell = current(m.name), tonumber(m.body:match("{spell:(%d+)}"))
            out[#out + 1] = { name = m.name, label = m.name, body = body,
                icon = spell and spellIcon(spell) or "Interface\\Icons\\INV_Misc_QuestionMark",
                status = #missing > 0 and "vars" or not now and "new" or now == body and "ok" or "diff" }
        end
    end
    return out
end
ns.MacroCatalog = catalog -- pour tests/smoke.lua

-- Cochées par onglet, retenues. Par défaut : la sélection conseillée de la classe (ns.MacroSets).
local function selection(source)
    local db = ns.DB()
    db.macroPick = db.macroPick or {}
    if not db.macroPick[source] then
        db.macroPick[source] = {}
        for _, n in ipairs(ns.MacroSets[source] or {}) do db.macroPick[source][n] = true end
    end
    return db.macroPick[source]
end

local function importSelected(source, names)
    if not names then
        names = {}
        local sel = selection(source)
        for _, e in ipairs(catalog(source)) do if e.name and sel[e.name] then names[#names + 1] = e.name end end
    end
    if #names == 0 then return say("coche d'abord les macros à importer.") end
    if source ~= GENERAL then return askImport(pick(source, names)) end
    local want, text, icons = {}, {}, {}
    for _, n in ipairs(names) do want[n] = true end
    for _, e in ipairs(ns.MacroGeneral) do
        if want[e.name] then
            text[#text + 1] = "### " .. e.name .. "\n" .. (type(e.body) == "function" and e.body() or e.body)
            icons[e.name] = e.icon
        end
    end
    askImport(table.concat(text, "\n"), true, icons)
end
ns.ImportSelected = importSelected -- pour tests/smoke.lua

-- Page /fdp > Macros -------------------------------------------------------------------
-- Onglets Général | classe, grille d'icônes à cocher (survol : aperçu, glisser : sur une barre),
-- puis Tout / Aucune / Conseillées et Importer (N).

local SIZE, TW, TH, HH = 14, 62, 60, 20 -- lignes de page ; tuile ; titre de groupe
local STATUS = {
    new = { "|cff66dd66nouvelle|r" }, ok = { "|cff8a8a96déjà là, identique|r", "Interface\\RaidFrame\\ReadyCheck-Ready" },
    diff = { "|cffff9933déjà là, sera remplacée|r", "Interface\\RaidFrame\\ReadyCheck-Waiting" },
    vars = { "|cffff9933variable à remplir à l'import|r" },
}

local page, tab, refresh = nil, nil, nil
local className, class = UnitClass("player")

local function tile(parent)
    local C = ns.C
    local t = CreateFrame("Button", nil, parent, "BackdropTemplate")
    t:SetSize(TW - 4, TH - 4)
    ns.flatFrame(t, { 0, 0, 0, 0 }, { 0, 0, 0, 0 })
    t.icon = t:CreateTexture(nil, "ARTWORK"); t.icon:SetSize(34, 34); t.icon:SetPoint("TOP", 0, -4)
    t.badge = t:CreateTexture(nil, "OVERLAY"); t.badge:SetSize(14, 14); t.badge:SetPoint("TOPRIGHT", t.icon, 5, 5)
    t.label = t:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    t.label:SetPoint("BOTTOM", 0, 3); t.label:SetWidth(TW - 6); t.label:SetWordWrap(false)
    t.hl = ns.tex(t, "BACKGROUND", { 1, 1, 1 }, 0.07); t.hl:SetAllPoints(); t.hl:Hide()
    t:RegisterForDrag("LeftButton")
    t:SetScript("OnClick", function()
        local sel = selection(tab)
        sel[t.e.name] = not sel[t.e.name] or nil
        refresh()
    end)
    t:SetScript("OnDragStart", function()
        local i = GetMacroIndexByName(t.e.name)
        if i > 0 then PickupMacro(i) else say("importe d'abord « " .. t.e.label .. " » pour la poser sur une barre.") end
    end)
    t:SetScript("OnEnter", function()
        local e = t.e
        t.hl:Show()
        GameTooltip:SetOwner(t, "ANCHOR_RIGHT")
        GameTooltip:SetText(e.label)
        if e.label ~= e.name then GameTooltip:AddLine(e.name, 0.54, 0.54, 0.59) end
        GameTooltip:AddLine(STATUS[e.status][1])
        if e.desc then GameTooltip:AddLine(e.desc, 1, 1, 1, true) end
        GameTooltip:AddLine(" ")
        for line in (e.body .. "\n"):gmatch("(.-)\n") do GameTooltip:AddLine(line:gsub("|", "||"), 0.8, 0.8, 0.8) end
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("Clic : cocher. Glisser : poser sur une barre.", C.muted[1], C.muted[2], C.muted[3])
        GameTooltip:Show()
    end)
    t:SetScript("OnLeave", function() t.hl:Hide(); GameTooltip:Hide() end)
    return t
end

local function build(p)
    page = p
    local C = ns.C
    local tiles, heads, tabs = {}, {}, {}
    tab = ns.DB().macroTab or GENERAL

    -- onglets
    local sources = { { GENERAL, "Général" }, { class, className or class } }
    for i, s in ipairs(sources) do
        local b = ns.Button(page, s[2], 110, function() tab = s[1]; ns.DB().macroTab = tab; refresh() end)
        b:SetPoint("TOPLEFT", 6 + (i - 1) * 114, -2)
        b.key = s[1]; tabs[i] = b
        b:SetScript("OnLeave", function() b:SetBackdropColor(1, 0.82, 0.2, b.key == tab and 0.25 or 0.04) end)
    end
    local count = page:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    count:SetPoint("TOPRIGHT", -6, -8)
    local info = page:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    info:SetPoint("TOPLEFT", 6, -30); info:SetPoint("RIGHT", -6, 0); info:SetJustifyH("LEFT")

    -- grille
    local area = CreateFrame("Frame", nil, page, "BackdropTemplate")
    area:SetPoint("TOPLEFT", 4, -46); area:SetPoint("BOTTOMRIGHT", -4, 56)
    ns.flatFrame(area, { 0, 0, 0, 0.35 }, { C.border[1], C.border[2], C.border[3], 0.3 })
    local scroll = CreateFrame("ScrollFrame", nil, area, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 4, -4); scroll:SetPoint("BOTTOMRIGHT", -24, 4)
    local grid = CreateFrame("Frame", nil, scroll)
    grid:SetSize(6 * TW, 10); scroll:SetScrollChild(grid)
    local empty = area:CreateFontString(nil, "OVERLAY", "GameFontDisable")
    empty:SetPoint("CENTER")

    -- barre du bas
    local x = 6
    local tools = {}
    for _, b in ipairs({
        { "Tout", 50, function(list, sel) for _, e in ipairs(list) do if e.name then sel[e.name] = true end end end },
        { "Aucune", 60, function(_, sel) for k in pairs(sel) do sel[k] = nil end end },
        { "Conseillées", 90, function(_, sel)
            for k in pairs(sel) do sel[k] = nil end
            for _, n in ipairs(ns.MacroSets[tab] or {}) do sel[n] = true end
        end },
    }) do
        local fn = b[3]
        tools[#tools + 1] = ns.Button(page, b[1], b[2], function() fn(catalog(tab), selection(tab)); refresh() end)
        tools[#tools]:SetPoint("BOTTOMLEFT", x, 30); x = x + b[2] + 6
    end
    local go = ns.Button(page, "", 130, function() importSelected(tab) end)
    go:SetPoint("BOTTOMRIGHT", -6, 30)
    ns.Button(page, "Import / export texte...", 170, function() open() end):SetPoint("BOTTOMLEFT", 6, 2)
    ns.Button(page, "Supprimer les macros du perso", 190, askDeleteAll):SetPoint("BOTTOMRIGHT", -6, 2)

    refresh = function()
        if not page:IsVisible() then return end
        local list, sel = catalog(tab), selection(tab)
        for _, b in ipairs(tabs) do
            local on = b.key == tab
            b:SetBackdropColor(1, 0.82, 0.2, on and 0.25 or 0.04)
            b.label:SetTextColor(unpack(on and C.accent or C.muted))
        end
        tools[3]:SetShown(ns.MacroSets[tab] ~= nil)

        -- tuiles et titres de groupe, en flux : un titre repart à la ligne ; colonnes selon la largeur
        local cols = math.max(1, math.floor(scroll:GetWidth() / TW))
        grid:SetWidth(cols * TW)
        local nt, nh, col, y = 0, 0, 0, 0
        for _, e in ipairs(list) do
            if e.header then
                if col > 0 then y = y - TH; col = 0 end
                nh = nh + 1
                local h = heads[nh] or grid:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                heads[nh] = h
                h:ClearAllPoints(); h:SetPoint("TOPLEFT", 4, y - 4); h:SetText(e.header:upper())
                h:SetTextColor(unpack(C.kicker)); h:Show()
                y = y - HH
            else
                nt = nt + 1
                local t = tiles[nt] or tile(grid)
                tiles[nt] = t
                t.e = e
                t:ClearAllPoints(); t:SetPoint("TOPLEFT", col * TW + 2, y - 2)
                t.icon:SetTexture(e.icon); t.label:SetText(e.label)
                local st = STATUS[e.status]
                t.badge:SetShown(st[2] ~= nil); if st[2] then t.badge:SetTexture(st[2]) end
                local on = sel[e.name]
                t:SetBackdropColor(1, 0.82, 0.2, on and 0.16 or 0)
                t:SetBackdropBorderColor(C.accent[1], C.accent[2], C.accent[3], on and 0.9 or 0)
                t.icon:SetDesaturated(not on); t.icon:SetAlpha(on and 1 or 0.6)
                t.label:SetTextColor(unpack(on and C.text or C.muted))
                t:Show()
                col = col + 1
                if col == cols then col = 0; y = y - TH end
            end
        end
        if col > 0 then y = y - TH end
        for i = nt + 1, #tiles do tiles[i]:Hide() end
        for i = nh + 1, #heads do heads[i]:Hide() end
        grid:SetHeight(math.max(-y, 10))
        empty:SetText(nt == 0 and ("Aucune macro de classe pour " .. (className or class)) or "")

        -- compte, place libre et bouton Importer
        local n, new = 0, 0
        for _, e in ipairs(list) do
            if e.name and sel[e.name] then n = n + 1; if e.status ~= "ok" and e.status ~= "diff" then new = new + 1 end end
        end
        local global, char = GetNumMacros()
        local used, max = char or 0, MAX_CHARACTER_MACROS or 18
        if tab == GENERAL then used, max = global or 0, MAX_ACCOUNT_MACROS or 120 end
        count:SetText(("%s : %d / %d"):format(tab == GENERAL and "Onglet Général" or "Onglet perso", used, max))
        local text = tab == GENERAL and "Consommables : visent le meilleur objet de tes sacs, mis à jour tout seuls."
            or "Macros de ta classe, dans l'onglet du personnage. Réimporter les met à jour."
        if new > max - used then
            text = ("|cffff9933%d nouvelle(s) pour %d place(s) libre(s) : décoche-en.|r"):format(new, max - used)
        end
        info:SetText(text)
        go.label:SetText(("Importer (%d)"):format(n))
        go:SetEnabled(n > 0); go:SetAlpha(n > 0 and 1 or 0.45)
    end

    local pending
    page:RegisterEvent("UPDATE_MACROS")
    page:SetScript("OnEvent", function()
        if pending then return end
        pending = true
        C_Timer.After(0, function() pending = false; refresh() end)
    end)
    page:SetScript("OnShow", function() refresh() end)
    page:SetScript("OnSizeChanged", function() refresh() end) -- fenêtre agrandie : plus de colonnes
    refresh()
end

local db = ns.Register("FreresDEpee_Macros", {
    build = build, size = SIZE,
    commands = { macros = function() ns.ShowModule("FreresDEpee_Macros") end, postuler = apply },
})

-- anciens champs fixes {set:dps} / {set:tank} : deviennent les variables dps et tank
for old, name in pairs({ macroSetDps = "dps", macroSetTank = "tank" }) do
    if db[old] then saved()[name] = saved()[name] or db[old]; db[old] = nil end
end
