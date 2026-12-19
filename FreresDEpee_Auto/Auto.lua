-- Frères d'Épée - Auto : vend les gris, répare, accepte quêtes et résurrections, garde la
-- recherche de métier active, appel « Suivez-moi ».
-- Maintenir Maj (Shift) suspend toutes les automatisations le temps de l'interaction.

local ns = FreresDEpee

local follow, callGroup, makeFollowMacros, showFollowButton, sizeLabel, nextSize -- plus bas, section Suivre
local trackLabel, nextTrack -- plus bas, section Recherche

local db = ns.Register("FreresDEpee_Auto", {
    defaults = {
        sellJunk = true, repair = true, guildRepair = false, summary = true,
        questAccept = false, questTurnIn = false, acceptRes = true, followCalls = true,
        followButton = true, followSize = "medium", trackKeep = true, trackSpell = 0,
    },
    commands = { -- alias au choix
        suivre = function() follow() end, follow = function() follow() end, train = function() follow() end,
        suivezmoi = function() callGroup() end, appel = function() callGroup() end,
    },
    rows = {
        { "sellJunk", "Vendre les objets gris" },
        { "repair", "Réparer l'équipement" },
        { "guildRepair", "Avec la banque de guilde", indent = true },
        { "acceptRes", "Accepter les résurrections hors combat" },
        { "summary", "Bilan dans le chat" },
        { "questAccept", "Accepter les quêtes" },
        { "questTurnIn", "Rendre les quêtes terminées" },
        { note = "Maj (Shift) enfoncé : rien d'automatique" },
        { "trackKeep", "Garder une recherche de métier active" },
        { button = function() return trackLabel() end, run = function() nextTrack() end },
        { "followCalls", "Répondre aux appels « Suivez-moi » du groupe" },
        { "followButton", "Bouton « Suivre » à l'écran", indent = true },
        { button = function() return sizeLabel() end, run = function() nextSize() end },
        { button = "Afficher le bouton pour le placer", run = function() showFollowButton() end },
        { button = "Créer les macros Suivez-moi et Suivre", run = function() makeFollowMacros() end },
    },
})

local function say(msg) if db.summary then print("|cffffd100Frères d'Épée|r " .. msg) end end
local function money(c) return C_CurrencyInfo.GetCoinText(c) end
local function paused() return IsShiftKeyDown() end

-- Marchand ----------------------------------------------------------------

local sellTicker

local function stopSelling()
    if sellTicker then sellTicker:Cancel(); sellTicker = nil end
end

local function sellJunk()
    local items, total = {}, 0
    for bag = 0, NUM_BAG_SLOTS do
        for slot = 1, C_Container.GetContainerNumSlots(bag) do
            local info = C_Container.GetContainerItemInfo(bag, slot)
            if info and info.quality == Enum.ItemQuality.Poor and not info.hasNoValue then
                local price = select(11, C_Item.GetItemInfo(info.itemID)) or 0
                if price > 0 then
                    items[#items + 1] = { bag, slot }
                    total = total + price * info.stackCount
                end
            end
        end
    end
    if #items == 0 then return end
    -- Un objet tous les 0,1 s : vendre tout d'un coup en fait sauter une partie.
    local i = 0
    sellTicker = C_Timer.NewTicker(0.1, function()
        i = i + 1
        if not MerchantFrame:IsShown() then return stopSelling() end
        -- l'emplacement a pu changer depuis la liste (objet déplacé) : on ne vend que s'il est encore gris
        local info = C_Container.GetContainerItemInfo(items[i][1], items[i][2])
        if info and info.quality == Enum.ItemQuality.Poor then C_Container.UseContainerItem(items[i][1], items[i][2]) end
        if i == #items then
            sellTicker = nil
            say("Gris vendus pour " .. money(total) .. ".")
        end
    end, #items)
end

local function repair()
    if not CanMerchantRepair() then return end
    local cost, canRepair = GetRepairAllCost()
    if not canRepair or cost == 0 then return end
    if db.guildRepair and IsInGuild() and CanGuildBankRepair() then
        RepairAllItems(true) -- fonds de guilde, puis le reste sur l'or perso si la limite est atteinte
    end
    RepairAllItems()
    say("Réparé pour " .. money(cost) .. ".")
end

-- Quêtes ------------------------------------------------------------------

local function onQuestEvent(event, arg1)
    if event == "QUEST_DETAIL" and db.questAccept then
        if QuestGetAutoAccept() then CloseQuest() else AcceptQuest() end
    elseif event == "QUEST_ACCEPT_CONFIRM" and db.questAccept then
        ConfirmAcceptQuest()
        StaticPopup_Hide("QUEST_ACCEPT")
    elseif event == "QUEST_PROGRESS" and db.questTurnIn then
        if IsQuestCompletable() and not QuestRequiresGold() then CompleteQuest() end
    elseif event == "QUEST_COMPLETE" and db.questTurnIn then
        if GetNumQuestChoices() <= 1 then GetQuestReward(GetNumQuestChoices()) end
    elseif event == "QUEST_GREETING" then
        if db.questTurnIn then
            for i = 1, GetNumActiveQuests() do
                if select(2, GetActiveTitle(i)) then return SelectActiveQuest(i) end
            end
        end
        if db.questAccept and GetNumAvailableQuests() > 0 then SelectAvailableQuest(1) end
    elseif event == "GOSSIP_SHOW" then
        if db.questTurnIn then
            for _, q in ipairs(C_GossipInfo.GetActiveQuests()) do
                if q.isComplete then return C_GossipInfo.SelectActiveQuest(q.questID) end
            end
        end
        if db.questAccept then
            local q = C_GossipInfo.GetAvailableQuests()[1]
            if q then C_GossipInfo.SelectAvailableQuest(q.questID) end
        end
    end
end

-- Suivre ------------------------------------------------------------------
-- Deux macros : « Suivez-moi » (/fdp suivezmoi) envoie l'appel aux membres qui ont l'addon.
-- Chez eux, un bouton « Suivre <nom> » s'affiche 30 s : un clic dessus, ou la macro « Suivre »
-- (/click sur ce bouton), suit celui qui a appelé. Le bouton se déplace en le glissant.
-- Le jeu bloque FollowUnit appelé par un addon : le bouton est sécurisé et lance « /follow partyN »,
-- une commande du jeu. Ses attributs ne changent que hors combat.

local PREFIX, CALL_TTL = "FDPSuivre", 30
local SIZES = { -- ordre du cycle dans les options
    { key = "small", label = "petit", w = 140, h = 22, font = "GameFontNormalSmall" },
    { key = "medium", label = "moyen", w = 180, h = 28, font = "GameFontNormal" },
    { key = "large", label = "gros", w = 240, h = 38, font = "GameFontNormalLarge" },
}
local caller, calledAt, button
C_ChatInfo.RegisterAddonMessagePrefix(PREFIX)

-- Nom sans royaume : l'expéditeur arrive parfois en « Nom-Royaume » ou « Nom Royaume », UnitName
-- donne « Nom ». Un nom de personnage n'a que des lettres (accents compris) : on coupe au reste.
local function short(name) return name and name:match("^[%a\128-\255]+") end

local function groupUnit(name)
    local raid = IsInRaid()
    for i = 1, raid and GetNumGroupMembers() or GetNumSubgroupMembers() do
        local unit = (raid and "raid" or "party") .. i
        if short(UnitName(unit)) == name then return unit end
    end
end

local function size()
    for _, s in ipairs(SIZES) do if s.key == db.followSize then return s end end
    return SIZES[2]
end

function sizeLabel() return "Taille du bouton : " .. size().label end

local function applySize()
    if not button then return end
    local s = size()
    button:SetSize(s.w, s.h); button.label:SetFontObject(s.font)
end

function nextSize()
    for i, s in ipairs(SIZES) do
        if s.key == size().key then db.followSize = SIZES[i % #SIZES + 1].key; break end
    end
    applySize()
end

local function fresh() return caller and GetTime() - calledAt < CALL_TTL end

-- Ce que le bouton sécurisé lance au prochain clic : /follow sur l'appelant, ou rien.
local function arm()
    if InCombatLockdown() then return end
    local unit = fresh() and groupUnit(caller)
    button:SetAttribute("macrotext", unit and ("/follow " .. unit) or "")
end

local function hideButton()
    if InCombatLockdown() then return end -- un cadre sécurisé ne se cache pas en combat
    button:Hide(); button.shownAt = nil
    arm()
end

-- Dit pourquoi l'appelant n'est pas suivi.
local function whyNoFollow()
    if not fresh() then return "Appel de " .. caller .. " expiré (" .. CALL_TTL .. " s)." end
    return caller .. " n'est plus dans le groupe."
end

-- Le jeu bloque le suivi lancé par une commande d'addon : seuls le bouton et la macro /click marchent.
function follow()
    say("Le suivi passe par le bouton « Suivre » ou la macro « FDP Suivre » (recrée-la depuis /fdp).")
end

function callGroup()
    if not IsInGroup() then return say("Pas de groupe à appeler.") end
    C_ChatInfo.SendAddonMessage(PREFIX, "call", IsInRaid() and "RAID" or "PARTY")
    say("Appel « Suivez-moi » envoyé au groupe.")
end

-- Créé dès le chargement : la macro /click doit le trouver même caché.
local function getButton()
    if button then return button end
    button = ns.Button(UIParent, "", 180, nil, "FreresDEpeeFollow", true)
    button:Hide()
    button:SetAttribute("type", "macro")
    -- Touche relâchée ou enfoncée selon l'option du jeu : les deux. Un clic souris en donne deux.
    button:RegisterForClicks("AnyUp", "AnyDown")
    button:SetScript("PostClick", function(self) -- le /follow sécurisé est déjà parti
        if self.moving or GetTime() - (self.clickedAt or -1) < 0.5 then return end
        self.clickedAt = GetTime()
        if not caller then
            if self:IsShown() then hideButton() else say("Personne n'a appelé « Suivez-moi ».") end
        elseif self:GetAttribute("macrotext") == "" then say(whyNoFollow())
        else caller = nil; hideButton() end
    end)
    button:SetFrameStrata("HIGH")
    button:SetMovable(true); button:SetClampedToScreen(true); button:RegisterForDrag("LeftButton")
    button:SetScript("OnDragStart", function(self) self.moving = true; self:StartMoving() end)
    button:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, rel, x, y = self:GetPoint()
        db.followPos = { point, rel, x, y }
        C_Timer.After(0, function() self.moving = nil end)
    end)
    local p = db.followPos or { "TOP", "TOP", 0, -180 }
    button:SetPoint(p[1], UIParent, p[2], p[3], p[4])
    applySize()
    return button
end

-- Affiche le bouton 30 s. Sans nom : aperçu depuis les options, pour le placer.
function showFollowButton(name)
    if InCombatLockdown() then return end
    local b = getButton()
    b.label:SetText(name and ("Suivre " .. name) or "Suivre (aperçu, glisse-moi)")
    b:Show()
    local shownAt = GetTime()
    b.shownAt = shownAt
    C_Timer.After(CALL_TTL, function() if b.shownAt == shownAt then hideButton() end end)
end

local FOLLOW_MACROS = {
    { "FDP Suivez-moi", "Ability_Warrior_BattleShout", "/fdp suivezmoi" },
    { "FDP Suivre", "Ability_Rogue_Sprint", "/click FreresDEpeeFollow" },
}

function makeFollowMacros()
    if InCombatLockdown() then return say("Impossible en combat.") end
    for _, m in ipairs(FOLLOW_MACROS) do
        local name, i = m[1], GetMacroIndexByName(m[1])
        if i > 0 and select(3, GetMacroInfo(i)) ~= m[3] then
            EditMacro(i, nil, nil, m[3]); say("Macro « " .. name .. " » mise à jour.")
        elseif i > 0 then say("La macro « " .. name .. " » existe déjà.")
        elseif not CreateMacro(name, m[2], m[3]) then return say("Plus de place pour une macro générale.")
        else say("Macro « " .. name .. " » créée (onglet Général) : glisse-la dans ta barre.") end
    end
end

getButton()
local followFrame = CreateFrame("Frame")
followFrame:RegisterEvent("CHAT_MSG_ADDON")
followFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
followFrame:SetScript("OnEvent", function(_, event, prefix, msg, _, sender)
    if event == "PLAYER_REGEN_ENABLED" then -- rattrape ce que le combat a bloqué
        if button.shownAt and GetTime() - button.shownAt >= CALL_TTL then hideButton() else arm() end
        if fresh() and db.followButton and not button:IsShown() then showFollowButton(caller) end
        return
    end
    if prefix ~= PREFIX or msg ~= "call" or not db.followCalls then return end
    local name = short(sender)
    if name == short(UnitName("player")) then return end
    caller, calledAt = name, GetTime()
    arm()
    if db.followButton then showFollowButton(name) end
    PlaySound(SOUNDKIT.RAID_WARNING)
    RaidNotice_AddMessage(RaidWarningFrame, name .. " : suivez-moi !", ChatTypeInfo.RAID_WARNING)
end)

-- Recherche ---------------------------------------------------------------
-- Garde une recherche de métier active (gisements, herbes...) : à la connexion, après une mort,
-- après un combat, quand un métier est appris. Le jeu n'en garde qu'une à la fois : on n'agit que
-- si aucune recherche n'est active, pour ne jamais remplacer un pistage choisi à la main. Une
-- recherche coupée à la main reste coupée jusqu'à la prochaine mort ou connexion.

local TRACKERS = { -- ordre du choix automatique : la première apprise
    { spell = 2580, label = "Gisements" },
    { spell = 2383, label = "Herbes" },
    { spell = 43308, label = "Poissons" },
    { spell = 2481, label = "Trésors" },
}
local tried, warned

local function spellName(id)
    local info = C_Spell and C_Spell.GetSpellInfo and C_Spell.GetSpellInfo(id)
    return info and info.name or (GetSpellInfo and GetSpellInfo(id))
end

-- Index du pistage d'un sort dans le menu de la minicarte, et s'il est actif.
local function trackingIndex(spell)
    local name = spellName(spell)
    for i = 1, C_Minimap.GetNumTrackingTypes() or 0 do
        local info = C_Minimap.GetTrackingInfo(i)
        if info and (info.spellID == spell or name and info.name == name) then return i, info.active end
    end
end

local function anySpellActive()
    for i = 1, C_Minimap.GetNumTrackingTypes() or 0 do
        local info = C_Minimap.GetTrackingInfo(i)
        if info and info.active and info.type == "spell" then return true end
    end
end

local function candidates()
    local list = db.trackSpell ~= 0 and { db.trackSpell } or {}
    for _, t in ipairs(TRACKERS) do list[#list + 1] = t.spell end
    return list
end

local function keepTracking()
    if not db.trackKeep or tried or InCombatLockdown() or UnitIsDeadOrGhost("player") then return end
    if anySpellActive() then tried = true; return end -- déjà là : la couper à la main restera respecté
    for _, spell in ipairs(candidates()) do
        local i = trackingIndex(spell)
        if i then
            tried = true
            C_Minimap.SetTracking(i, true)
            C_Timer.After(1, function() -- le jeu peut refuser hors clic : on le dit une fois
                if not warned and not select(2, trackingIndex(spell)) then
                    warned = true
                    say("Le jeu n'a pas laissé activer la recherche « " .. (spellName(spell) or spell) .. " » : active-la à la main.")
                end
            end)
            return
        end
    end
end

function trackLabel()
    for _, t in ipairs(TRACKERS) do
        if t.spell == db.trackSpell then return "Recherche : " .. t.label end
    end
    return "Recherche : la première apprise"
end

-- Passe au choix suivant et l'active tout de suite s'il est appris.
function nextTrack()
    local order = { 0 }
    for _, t in ipairs(TRACKERS) do order[#order + 1] = t.spell end
    for i, s in ipairs(order) do
        if s == db.trackSpell then db.trackSpell = order[i % #order + 1]; break end
    end
    local i, active = trackingIndex(db.trackSpell)
    if db.trackKeep and i and not active and not InCombatLockdown() then C_Minimap.SetTracking(i, true) end
end

local trackFrame = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_ENTERING_WORLD", "PLAYER_ALIVE", "PLAYER_UNGHOST", "PLAYER_REGEN_ENABLED",
    "MINIMAP_UPDATE_TRACKING", "LEARNED_SPELL_IN_TAB" }) do
    trackFrame:RegisterEvent(e)
end
-- Nouvelle chance après une mort, une connexion ou un sort appris ; pas à chaque changement de zone.
-- À la connexion le menu de pistage n'est pas encore prêt : on bloque les essais quelques secondes.
trackFrame:SetScript("OnEvent", function(_, event, login, reload)
    if event == "PLAYER_ENTERING_WORLD" and (login or reload) then
        tried = true
        return C_Timer.After(5, function() tried = nil; keepTracking() end)
    end
    if event == "PLAYER_ALIVE" or event == "PLAYER_UNGHOST" or event == "LEARNED_SPELL_IN_TAB" then
        tried = nil
    end
    keepTracking()
end)

-- Événements --------------------------------------------------------------

local f = CreateFrame("Frame")
for _, e in ipairs({ "MERCHANT_SHOW", "MERCHANT_CLOSED", "RESURRECT_REQUEST",
    "QUEST_DETAIL", "QUEST_ACCEPT_CONFIRM", "QUEST_PROGRESS", "QUEST_COMPLETE", "QUEST_GREETING", "GOSSIP_SHOW" }) do
    f:RegisterEvent(e)
end

f:SetScript("OnEvent", function(_, event, arg1)
    if event == "MERCHANT_CLOSED" then
        stopSelling()
    elseif paused() then
        return
    elseif event == "MERCHANT_SHOW" then
        if db.sellJunk then sellJunk() end
        if db.repair then repair() end
    elseif event == "RESURRECT_REQUEST" then
        if db.acceptRes and not UnitAffectingCombat(arg1) then
            AcceptResurrect()
            StaticPopup_Hide("RESURRECT_NO_TIMER")
        end
    else
        onQuestEvent(event, arg1)
    end
end)
