-- Test hors du jeu de FreresDEpee_Auto : charge le noyau et Auto dans une fausse API WoW, puis rejoue
-- l'appel « Suivez-moi » (appel, bouton, macro, glisser, taille, expiration).
-- Lancer depuis la racine du dépôt : lua5.1 tests/auto.lua .

local root = arg[1] or "."

---------------------------------------------------------------- fausse API

local function Frame()
    local f = { visible = false, scripts = {}, text = "", point = {}, events = {} }
    function f:Show() self.visible = true end
    function f:Hide() self.visible = false end
    function f:SetShown(v) self.visible = v and true or false end
    function f:IsShown() return self.visible end
    function f:SetScript(k, fn) self.scripts[k] = fn end
    function f:GetScript(k) return self.scripts[k] end
    function f:SetText(t) self.text = t end
    function f:GetText() return self.text end
    function f:SetSize(w, h) self.w, self.h = w, h end
    function f:SetFontObject(o) self.font = o end
    function f:SetPoint(...) self.point = { ... } end
    function f:GetPoint() return "CENTER", UIParent, "CENTER", 12, 34 end
    function f:CreateFontString() return Frame() end
    function f:RegisterEvent(e) self.events[e] = true end
    f.attrs = {}
    function f:SetAttribute(k, v) self.attrs[k] = v end
    function f:GetAttribute(k) return self.attrs[k] end
    -- méthodes du jeu (Majuscule) : factices ; champs posés par l'addon (minuscule) : nil, comme en jeu
    return setmetatable(f, { __index = function(_, k)
        if k:match("^%u") then return function() return Frame() end end
    end })
end

local frames = {}
CreateFrame = function() local f = Frame(); frames[#frames + 1] = f; return f end
UIParent = Frame()

local timers, now = {}, 100
GetTime = function() return now end
C_Timer = { After = function(d, fn) timers[#timers + 1] = { at = now + d, fn = fn } end }
local function advance(s)
    now = now + s
    for i = #timers, 1, -1 do
        if timers[i].at <= now then table.remove(timers, i).fn() end
    end
end

local sent, followed = {}, {} -- sent : les appels ; acks et sounds : accusés et sons
local acks, sounds = {}, {}
C_ChatInfo = {
    RegisterAddonMessagePrefix = function() end,
    SendAddonMessage = function(prefix, msg, channel)
        local t = msg == "ok" and acks or sent
        t[#t + 1] = { prefix, msg, channel }
    end,
}
FollowUnit = function() error("FollowUnit est bloqué par le jeu pour les addons") end

local group = { party = { "Pote" }, raid = false, me = "Moi" }
IsInGroup = function() return #group.party > 0 end
IsInRaid = function() return group.raid end
GetNumSubgroupMembers = function() return #group.party end
GetNumGroupMembers = function() return #group.party + 1 end
UnitName = function(unit)
    if unit == "player" then return group.me end
    return group.party[tonumber(unit:match("%d+"))], nil
end

local combat = false

local macros, macroNames = {}, {}
GetMacroIndexByName = function(n)
    for i, m in ipairs(macroNames) do if m == n then return i end end
    return 0
end
GetMacroInfo = function(i) return macroNames[i], nil, macros[macroNames[i]] end
CreateMacro = function(n, _, body) macros[n] = body; macroNames[#macroNames + 1] = n; return #macroNames end
EditMacro = function(i, _, _, body) macros[macroNames[i]] = body end
InCombatLockdown = function() return combat end

SOUNDKIT, ChatTypeInfo, RaidWarningFrame = { RAID_WARNING = 1, IG_QUEST_LIST_COMPLETE = 2 }, { RAID_WARNING = {} }, Frame()
PlaySound, RaidNotice_AddMessage = function(id) sounds[#sounds + 1] = id end, function() end
BackdropTemplateMixin, UISpecialFrames, SlashCmdList, Enum = {}, {}, {}, { ItemQuality = { Poor = 0 } }
Mixin = function(t) return t end
strtrim = function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end

-- Toute autre fonction globale renvoie nil, comme dans tests/smoke.lua.
setmetatable(_G, { __index = function(_, k)
    if k == "FreresDEpeeDB" then return nil end
    return function() return nil end
end })

local log = {}
print = function(...) log[#log + 1] = table.concat({ ... }, " ") end

---------------------------------------------------------------- chargement

local ns, spec = {}, nil
assert(loadfile(root .. "/Core.lua"))("FreresDEpee", ns)
local register = ns.Register
ns.Register = function(addon, s) if addon == "FreresDEpee_Auto" then spec = s end return register(addon, s) end
assert(loadfile(root .. "/FreresDEpee_Auto/Auto.lua"))("FreresDEpee_Auto", ns)
local db = FreresDEpeeDB

local listener
for _, f in ipairs(frames) do
    if f.events.CHAT_MSG_ADDON then listener = f end
end
assert(listener, "pas de cadre à l'écoute de CHAT_MSG_ADDON")

---------------------------------------------------------------- outils

local fails = 0
local function check(name, ok)
    io.stdout:write(ok and "ok   " or "ÉCHEC ", name, "\n")
    if not ok then fails = fails + 1 end
end
local function reset()
    advance(60) -- vide les minuteurs et périme tout appel en cours
    sent, followed, log, acks, sounds = {}, {}, {}, {}, {}
end
local function call(sender) listener.scripts.OnEvent(listener, "CHAT_MSG_ADDON", "FDPSuivre", "call", "PARTY", sender) end
local function macro(word) SlashCmdList.FRERESDEPEE(word or "suivre") end
local function theButton()
    for _, f in ipairs(frames) do if f.scripts.OnDragStart then return f end end
end
-- Clic sur le bouton sécurisé (souris ou /click) : le jeu lance sa macro, puis la PostClick.
local function click(b)
    local unit = (b:GetAttribute("macrotext") or ""):match("^/follow (%S+)$")
    if unit then followed[#followed + 1] = unit end
    b.scripts.PostClick(b, "LeftButton")
end
local function followMacro() click(theButton()) end
local function row(pattern)
    for _, r in ipairs(spec.rows) do
        local label = type(r.button) == "function" and r.button() or r.button
        if type(label) == "string" and label:find(pattern, 1, true) then return r end
    end
end

---------------------------------------------------------------- scénarios

-- 1. « Suivez-moi » envoie l'appel au groupe ; « Suivre » sans appel ne fait que le dire.
reset(); macro("suivezmoi")
check("suivez-moi : envoie « call » au groupe", #sent == 1 and sent[1][2] == "call" and sent[1][3] == "PARTY")
check("suivez-moi : ne suit personne", #followed == 0)
reset(); macro("appel")
check("suivez-moi (alias appel) : envoie l'appel", #sent == 1)
reset(); followMacro()
check("suivre sans appel : ni appel ni suivi", #sent == 0 and #followed == 0)
check("suivre sans appel : le dit", (log[#log] or ""):find("Personne n'a appelé", 1, true) ~= nil)
reset(); call("Pote"); macro("suivre")
check("/fdp suivre : ne suit pas (bloqué par le jeu), renvoie au bouton", #followed == 0 and (log[#log] or ""):find("FDP Suivre", 1, true) ~= nil)

-- 1a. Accusé de réception : le destinataire répond, l'appelant entend un son, un seul par appel.
local function ack(sender) listener.scripts.OnEvent(listener, "CHAT_MSG_ADDON", "FDPSuivre", "ok", "PARTY", sender) end
reset(); call("Pote")
check("appel reçu : répond « ok » au groupe", #acks == 1 and acks[1][3] == "PARTY")
reset(); call("Moi")
check("son propre appel : pas d'accusé", #acks == 0)
reset(); macro("suivezmoi")
check("suivez-moi : pas de son avant une réponse", #sounds == 0)
ack("Moi"); check("son propre accusé : pas de son", #sounds == 0)
ack("Pote-Royaume")
check("accusé reçu : un son et le nom", #sounds == 1 and sounds[1] == 2 and (log[#log] or ""):find("reçu par Pote.", 1, true) ~= nil)
ack("Autre"); check("second accusé : pas de second son", #sounds == 1)
reset(); ack("Pote"); check("accusé sans appel : pas de son", #sounds == 0)
reset(); macro("suivezmoi"); advance(31); ack("Pote")
check("accusé trop tardif : pas de son", #sounds == 0)

-- 1b. Royaume séparé par une espace (« Pote ito ») : suit quand même party1.
reset(); call("Pote ito"); followMacro()
check("royaume après une espace : suit party1", followed[1] == "party1")

-- 2. Appel d'un autre royaume (« Pote-Royaume ») : le bouton affiche le nom court, le clic suit party1.
reset(); call("Pote-Royaume")
local b = theButton()
check("appel reçu : bouton affiché", b and b:IsShown())
check("appel reçu : libellé sans le royaume", b.label:GetText() == "Suivre Pote")
click(b)
check("clic : suit party1", followed[1] == "party1")
check("clic : n'envoie pas d'appel", #sent == 0)
check("clic : cache le bouton", not b:IsShown())

-- 3. Même royaume : le clic suit aussi.
reset(); call("Pote"); click(b)
check("appel du même royaume : suit party1", followed[1] == "party1" and #sent == 0)

-- 4. « Suivre » dans les 30 s suit l'appelant, une seule fois.
reset(); call("Pote-Royaume"); followMacro()
check("macro après appel : suit", followed[1] == "party1" and #sent == 0)
check("macro après appel : cache le bouton", not b:IsShown())
advance(1); followMacro()
check("macro rejouée ensuite : ni rappel ni second suivi", #sent == 0 and #followed == 1)

-- 5. Expiration : le bouton disparaît à 30 s ; le clic ne rappelle jamais.
reset(); call("Pote-Royaume")
advance(29)
check("29 s : bouton encore là", b:IsShown())
advance(2)
check("31 s : bouton caché", not b:IsShown())
b:Show(); click(b)
check("clic après expiration : ne suit pas", #followed == 0)
check("clic après expiration : n'envoie pas d'appel", #sent == 0)
check("clic après expiration : le dit dans le chat", (log[#log] or ""):find("expiré", 1, true) ~= nil)

-- 6. Un second appel n'est pas caché par le minuteur du premier.
reset(); call("Pote"); advance(20); call("Pote"); advance(15)
check("second appel : bouton encore là 35 s après le premier", b:IsShown())
advance(20)
check("second appel : caché 30 s après lui", not b:IsShown())

-- 7. Son propre appel (renvoyé par le jeu à l'expéditeur) est ignoré.
reset(); b:Hide(); call("Moi-Royaume")
check("son propre appel : pas de bouton", not b:IsShown())
followMacro()
check("son propre appel : la macro ne se suit pas", #followed == 0 and #sent == 0)

-- 8. Appelant qui a quitté le groupe : pas de suivi, pas d'appel au clic.
reset(); call("Autre-Royaume"); click(b)
check("appelant hors groupe : ne suit pas, n'appelle pas", #followed == 0 and #sent == 0)

-- 9. Raid : l'unité est raidN et l'appel part sur RAID.
reset(); group.raid = true; call("Pote-Royaume"); click(b)
check("raid : suit raid1", followed[1] == "raid1")
reset(); macro("suivezmoi")
check("raid : appel sur RAID", sent[1] and sent[1][3] == "RAID")
group.raid = false

-- 10. Hors groupe : « Suivez-moi » ne fait rien d'autre que le dire.
reset(); local party = group.party; group.party = {}; macro("suivezmoi")
check("hors groupe : pas d'appel", #sent == 0)
check("hors groupe : le dit dans le chat", (log[#log] or ""):find("Pas de groupe", 1, true) ~= nil)
group.party = party

-- 11. Bouton désactivé : pas de bouton, mais la macro suit.
reset(); b:Hide(); db.followButton = false; call("Pote-Royaume")
check("bouton désactivé : pas de bouton", not b:IsShown())
followMacro()
check("bouton désactivé : la macro suit", followed[1] == "party1")
db.followButton = true

-- 12. Réception désactivée : rien du tout.
reset(); db.followCalls = false; call("Pote-Royaume"); followMacro()
check("réception coupée : pas de bouton, la macro ne suit pas", not b:IsShown() and #followed == 0 and #sent == 0)
check("réception coupée : pas d'accusé", #acks == 0)
db.followCalls = true

-- 13. Glisser : la fin du glisser ne cache pas le bouton, position enregistrée, le clic suivant marche.
-- (Le /follow sécurisé part à l'appui : glisser pendant un appel suit aussi, c'est voulu.)
reset(); call("Pote-Royaume")
b.scripts.OnDragStart(b); b.scripts.OnDragStop(b); b.scripts.PostClick(b, "LeftButton")
check("glisser : bouton toujours là", #followed == 0 and b:IsShown())
check("glisser : position enregistrée", db.followPos and db.followPos[1] == "CENTER" and db.followPos[3] == 12 and db.followPos[4] == 34)
advance(0); click(b)
check("après le glisser : le clic suit", followed[1] == "party1")

-- 14. Taille : moyen par défaut, puis gros, petit, moyen ; appliquée au bouton.
local sizeRow = row("Taille du bouton")
check("taille : moyen par défaut", sizeRow.button() == "Taille du bouton : moyen" and b.w == 180)
sizeRow.run()
check("taille : gros", sizeRow.button() == "Taille du bouton : gros" and b.w == 240 and b.label.font == "GameFontNormalLarge")
sizeRow.run()
check("taille : petit", sizeRow.button() == "Taille du bouton : petit" and b.w == 140)
sizeRow.run()
check("taille : retour à moyen", db.followSize == "medium" and b.w == 180)

-- 15. Aperçu depuis les options : affiché, son clic cache sans suivre ni appeler.
reset(); row("Afficher le bouton").run()
check("aperçu : affiché", b:IsShown() and b.label:GetText():find("aperçu", 1, true) ~= nil)
click(b)
check("aperçu : le clic cache sans suivre ni appeler", not b:IsShown() and #followed == 0 and #sent == 0)

-- 16. Les deux macros créées une seule fois.
row("Créer les macros").run(); row("Créer les macros").run()
check("macro Suivez-moi créée", macros["FDP Suivez-moi"] == "/fdp suivezmoi")
check("macro Suivre créée", macros["FDP Suivre"] == "/click FreresDEpeeFollow")
check("macro existante : le dit", (log[#log] or ""):find("existe déjà", 1, true) ~= nil)

-- 16b. Ancienne macro « FDP Suivre » (/fdp suivre) : réécrite en /click.
macros["FDP Suivre"] = "/fdp suivre"; row("Créer les macros").run()
check("ancienne macro Suivre réécrite", macros["FDP Suivre"] == "/click FreresDEpeeFollow")


if fails > 0 then io.stderr:write(fails, " échec(s)\n"); os.exit(1) end
io.stdout:write("tout est bon\n")
