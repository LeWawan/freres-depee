-- Profils fournis au guerrier : créés une fois par personnage, comme s'il les avait enregistrés.
-- Barres : right (25), bottomright (49), bottomleft (61), stance1 à stance3 (73, 85, 97).
-- Valeurs : nombre = sort, texte = macro, { item = id } = objet, false = vidé, absent = laissé tel quel.
-- Touches : 1 2 3 4 Q E R F Z X C V sur la barre principale (une page par posture),
-- Shift = bottomleft, Ctrl = bottomright. right = Shift+molette haut, Shift+molette bas, F1.
-- stance1 = Combat, stance2 = Défensive, stance3 = Berserker.

local ns = FreresDEpee
ns.BarPresets = ns.BarPresets or {}

ns.BarPresets.WARRIOR = {
    arms_old = {
        stance1 = { 11585 --[[Fulgurance]], 12294 --[[Frappe mortelle]], 11572 --[[Pourfendre]], 1310222 --[[Frappe transperçante]], 1310198 --[[Heurtoir]], 11578 --[[Charge]], "Brise-genou", 8205 --[[Coup de tonnerre]], "Rage", 11550 --[[Cri de guerre]], 20554 --[[Berserker]], "Intimidation" },
        stance3 = { 11585 --[[Fulgurance]], 12294 --[[Frappe mortelle]], 7369 --[[Enchaînement]], 1310222 --[[Frappe transperçante]], 1310198 --[[Heurtoir]], 11578 --[[Charge]], "Brise-genou", 1680 --[[Tourbillon]], "Rage", 11550 --[[Cri de guerre]], 20554 --[[Berserker]], "Intimidation" },
        stance2 = { 11564 --[[Frappe héroïque]], 11596 --[[Fracasser armure]], 7379 --[[Vengeance]], 7369 --[[Enchaînement]], 1671 --[[Coup de bouclier]], 355 --[[Provocation]], 2565 --[[Maîtrise du blocage]], 676 --[[Désarmement]], 2687 --[[Rage sanguinaire]], 871 --[[Mur protecteur]], false, 11550 --[[Cri de guerre]] },
        bottomleft = { 12292 --[[Attaques circulaires]], 11564 --[[Frappe héroïque]], 20660 --[[Exécution]], 6554 --[[Volée de coups]], 402927 --[[Ivresse de la victoire]], 20616 --[[Interception]], 11596 --[[Fracasser armure]], 11555 --[[Cri démoralisant]], "Mur protecteur", 20230 --[[Représailles]], 676 --[[Désarmement]], 2480 --[[Tir à l'arc]] },
        bottomright = { "EUI_HealingPotion", { item = 3531 } --[[Bandage épais en laine]], { item = 216619 } --[[Mélange étudiant]], { item = 4539 } --[[Pomme dorette]], { item = 9241 } --[[Maillet sacré]], { item = 279960 } --[[Magnétite]], "RXPFollow", false, { item = 280612 } --[[Torche du guetteur de nuit]], { item = 277844 } --[[Miroir du mirage]], { item = 275009 } --[[Emblème du claquement]], 1260270 --[[Régénération rapide]] },
        right = { "Combat 2M", "Berserk 2M", "Def 1M" },
    },
    fureur_old = {
        stance1 = { 23881 --[[Sanguinaire]], 11585 --[[Fulgurance]], 7369 --[[Enchaînement]], 11564 --[[Frappe héroïque]], 402927 --[[Ivresse de la victoire]], 11578 --[[Charge]], "Brise-genou", 11572 --[[Pourfendre]], "Rage", 11550 --[[Cri de guerre]], 20554 --[[Berserker]], "Intimidation" },
        stance3 = { 23881 --[[Sanguinaire]], 11585 --[[Fulgurance]], 7369 --[[Enchaînement]], 11564 --[[Frappe héroïque]], 402927 --[[Ivresse de la victoire]], 11578 --[[Charge]], "Brise-genou", 1680 --[[Tourbillon]], "Rage", 11550 --[[Cri de guerre]], 20554 --[[Berserker]], "Intimidation" },
        stance2 = { 11564 --[[Frappe héroïque]], 11596 --[[Fracasser armure]], 7379 --[[Vengeance]], 7369 --[[Enchaînement]], 1671 --[[Coup de bouclier]], 355 --[[Provocation]], 2565 --[[Maîtrise du blocage]], 676 --[[Désarmement]], 2687 --[[Rage sanguinaire]], 871 --[[Mur protecteur]], false, 11550 --[[Cri de guerre]] },
        bottomleft = { 1329555 --[[Frappes téméraires]], 12328 --[[Souhait mortel]], 20660 --[[Exécution]], 6554 --[[Volée de coups]], 2687 --[[Rage sanguinaire]], 20616 --[[Interception]], 11596 --[[Fracasser armure]], 11555 --[[Cri démoralisant]], "Mur protecteur", 20230 --[[Représailles]], 676 --[[Désarmement]], 2764 --[[Lancer]] },
        bottomright = { "EUI_HealingPotion", { item = 3531 } --[[Bandage épais en laine]], { item = 216619 } --[[Mélange étudiant]], { item = 4539 } --[[Pomme dorette]], { item = 9241 } --[[Maillet sacré]], { item = 279960 } --[[Magnétite]], "RXPFollow", false, { item = 280612 } --[[Torche du guetteur de nuit]], { item = 277844 } --[[Miroir du mirage]], { item = 275009 } --[[Emblème du claquement]], 1260270 --[[Régénération rapide]] },
        right = { "Berserk 2M", "Combat 2M", "Def 1M" },
    },
}

-- Retail (Midnight, patch 12.1) : pas de page par posture, chaque spécialisation a ses propres barres.
-- Placement calqué sur les profils Armes de Forever, « PVP » d'abord (page Combat). Rotation Armes
-- d'après Method (12.1.7) et Maxroll (décembre 2026).
-- Barre principale : 1-4 rotation, Q Brise-genou, E Charge, R sort entretenu, F Intimidation,
-- Z multicible, X gros sort multicible, C Bond héroïque, V focus.
-- Shift : 1 Cri de guerre, 2 Avatar (ex-Rage sanguinaire), 3 burst (ex-Berserker), 4 et Q propres
-- à la spé, E Ivresse, R Volée sur le focus, F défensif (ex-Représailles), Z Hurlement perçant
-- (ex-Cri démoralisant), X Renvoi de sort, C Cri de ralliement (ex-Mur protecteur), V Lancer héroïque.
-- Ctrl : consommables (macros EllesmereUI). Shift+molette : postures, F1 : Rage de berserker.
-- Sort non appris (talent) : signalé, emplacement laissé.
-- version par spé : la monter remplace le profil du joueur, même s'il l'a modifié.
local function bars(spec)
    return {
        retail = true, version = spec.version, cdm = spec.cdm,
        main = { spec[1], spec[2], spec[3], spec[4], 1715 --[[Brise-genou]], 100 --[[Charge]], spec.r,
            5246 --[[Cri d'intimidation]], spec.z, spec.x, 6544 --[[Bond héroïque]], "EUI_Focus" },
        bottomleft = { 6673 --[[Cri de guerre]], 107574 --[[Avatar]], spec.burst, spec.s4, spec.sq,
            34428 --[[Ivresse de la victoire]], "EUI_Pummel", spec.def, 12323 --[[Hurlement perçant]],
            23920 --[[Renvoi de sort]], 97462 --[[Cri de ralliement]], 57755 --[[Lancer héroïque]] },
        bottomright = { "EUI_Health", "EUI_Potion", "EUI_Food", { item = 6948 } --[[Pierre de foyer]],
            "EUI_Trinket1", "EUI_Trinket2", [12] = 1231411 --[[Récupération]] },
        right = { spec.stance, 386208 --[[Posture défensive]], 18499 --[[Rage de berserker]] },
    }
end

-- Fureur : Saccager entretient l'Enrager ; Sanguinaire, Coup déchaîné, Exécution génèrent la rage ;
-- Tourbillon garde le buff de cleave en multicible ; Thane : Coup de tonnerre à la place.
ns.BarPresets.WARRIOR.fureur = bars({ version = 3, 23881 --[[Sanguinaire]], 85288 --[[Coup déchaîné]], 5308 --[[Exécution]],
    184367 --[[Saccager]], r = 190411 --[[Tourbillon]], z = 6343 --[[Coup de tonnerre]], x = 385059 --[[Fureur d'Odyn]],
    burst = 1719 --[[Témérité]], s4 = 227847 --[[Tempête de lames]], sq = 376079 --[[Lance du champion]],
    def = 184364 --[[Régénération enragée]], stance = 386196 --[[Posture berserker]] })

-- Armes : le burst se lit de gauche à droite sur Shift+2-3-4 (Avatar, Frappe du colosse, Tempête de
-- lames). Heurtoir devient Frappe héroïque sur proc : une seule touche, 4. Multicible : Attaques
-- circulaires (X) puis Enchaînement (Z), qui pose aussi Pourfendre avec le talent.
ns.BarPresets.WARRIOR.armes = bars({ version = 4, 7384 --[[Fulgurance]], 12294 --[[Frappe mortelle]], 163201 --[[Exécution]],
    1464 --[[Heurtoir]], r = 772 --[[Pourfendre]], z = 845 --[[Enchaînement]], x = 260708 --[[Attaques circulaires]],
    burst = 167105 --[[Frappe du colosse]], s4 = 227847 --[[Tempête de lames]], sq = 107570 --[[Éclair de tempête]],
    def = 118038 --[[Par le fil de l'épée]], stance = 386164 --[[Posture de combat]],
    -- Gestionnaire de recharge : seulement la rotation Slayer, mono et multicible, dans l'ordre des
    -- touches. Tout le reste est masqué.
    cdm = { spec = "71", version = 3,
        cooldowns = { 7384 --[[Fulgurance]], 12294 --[[Frappe mortelle]], 163201 --[[Exécution]], 772 --[[Pourfendre]],
            1680 --[[Tourbillon, ou Enchaînement]], 260708 --[[Attaques circulaires]], 107574 --[[Avatar]],
            167105 --[[Frappe du colosse]], 227847 --[[Tempête de lames]] },
        __ghost_cd = { 228920 --[[Ravageur]], 436358 --[[Démolition]], 376079 --[[Lance du champion]],
            6343 --[[Coup de tonnerre]], 100 --[[Charge]], 6552 --[[Volée de coups]], 5246 --[[Cri d'intimidation]],
            6544 --[[Bond héroïque]], 107570 --[[Éclair de tempête]], 46968 --[[Onde de choc]],
            34428 --[[Ivresse de la victoire]], 118038 --[[Par le fil de l'épée]], 12323 --[[Hurlement perçant]],
            23920 --[[Renvoi de sort]], 97462 --[[Cri de ralliement]], 18499 --[[Rage de berserker]],
            3411 --[[Intervention]], 1244088 --[[Interposition]], 236077 --[[Désarmement]], 236273 --[[Duel]],
            64382 --[[Lancer fracassant]], 384110 --[[Lancer démolisseur]], 1277297 } } })
