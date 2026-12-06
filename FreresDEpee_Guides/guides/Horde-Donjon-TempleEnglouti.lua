if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde du temple d'Atal'Hakkar (Temple englouti, bassin des Larmes au
-- Marais des Chagrins), toutes classes.
-- Givers : Sorcier-docteur Uzer'i (camp Mojache, Féralas), Marvon Rivetseeker (Tanaris, au sud
-- de Gadgetzan), Liv Rizzlefix (Ratchet), Larion (refuge de Marshal, Un'Goro), Yeh'kinya
-- (Port-Vapeur, Tanaris), Exilé atal'ai (ouest des Hinterlands), Fel'zerul (Pierrêche),
-- Itharius (ouest du Marais des Chagrins), plus les donneurs des quêtes de classe.
-- Règle des guides de donjon : aucune quête du donjon n'est sautée, les prérequis sont inclus.
-- Données : QuestieDB Forever (tools/questiedb.py), quêtes de la zone 1417, mobs de
-- l'instance en zone 1477 (sans coordonnées : ordre des salles décrit dans le texte). XP de
-- xpDB-classic.lua. Taux de drop wowheadData : Fétiche d'Hakkar 6181 ~12-20 % sur les trolls
-- (20 fétiches, ~270 kills en duo : gardée comme l'agent durcissant de Zul'Farrak, les trolls
-- meurent pendant la run), Brume atal'ai 11318 20-40 % (5 brumes, ~40 kills en duo), Tête de
-- Jammal'an 6212 ~52 %.
-- Prérequis inclus :
--   1424 Le bassin des larmes (pour 1429 -> 1444 -> 1445), copiée de Horde-SwampOfSorrows.lua ;
--   4145 Larion et Muigin (pour 4147 -> 4146), copiée de Horde-UngoroCrater.lua, gates retirés ;
--   chaîne de Mosh'aru 3520 -> 3527 -> 4787 -> 3528 (Yeh'kinya, Féralas, Zul'Farrak,
--   Jintha'Alor), écrite depuis QuestieDB : 3527 demande une run de Zul'Farrak (Theka le
--   Martyr et l'Hydromancienne Velratha) ;
--   quêtes de classe, écrites depuis QuestieDB (aucun guide ne les avait) : chasseur
--   8151 -> 8153 -> 8231 -> 8232, voleur 8233 -> 8234 -> 8235 -> 8236, mage 8250, 8251 ->
--   8252 -> 8253, prêtre 8254 -> 8255 -> 8256 -> 8257, chaman 8410 -> 8412 -> 8413, démoniste
--   8419 -> 8421 -> 8422, guerrier 8417 -> 8423 -> 8424 -> 8425, druide 9063 -> 9052 ->
--   9051 -> 9053. 8233, 8250, 8417 et 9063 sont des quêtes d'introduction facultatives.
--   Elles demandent le niveau 50 et leurs étapes commencent à Orgrimmar, au début de l'itinéraire :
--   une étape d'attente .xp 50 les précède. Une étape par classe (step << Classe), y compris
--   dans l'instance.
-- Itinéraire : Orgrimmar (quêtes de classe) -> Azshara -> Gangrebois -> Tanaris (Yeh'kinya)
-- -> Féralas -> Un'Goro -> Tanaris -> Zul'Farrak -> Tanaris -> Ratchet -> Pierrêche et Terres
-- foudroyées -> Alterac et Maleterres de l'Ouest -> Hinterlands (Exilé, Jintha'Alor) ->
-- Azshara (voleur) -> Tanaris (Oeuf d'Hakkar, Marvon) -> Pierrêche -> Temple englouti ->
-- rendus dans les Royaumes de l'Est puis en Kalimdor, fin au refuge de Marshal.
-- L'oeuf antique (4787) doit être rendu à Tanaris avant la run pour recevoir l'Oeuf d'Hakkar
-- de 3528 : d'où le second passage en Kalimdor.
-- Chaîne de Marvon (3380 -> 3444 -> 3446 / 3447, ~19 500 xp) : 3446 et 3447 se rendent à des
-- objets de l'instance, donc les deux passages à Tanaris se font avant la run.
-- Sortante : 3512 Par les mots d'Eranikus se rend à Umbranse, à l'est de Berceau-de-l'Hiver
-- (Kalimdor) : prise chez Itharius, à garder pour le guide de Berceau-de-l'Hiver.
-- Hors guide de donjon :
--   4148 La baguette Pétale-de-sang (suite de 4146 en Un'Goro, quête de région après le donjon),
--   8733 Eranikus, le tyran du Rêve et 8785 (niveau 60),
--   5145 (travail du cuir, écailles de dragon), 6610 (cuisine) : quêtes de métier,
--   8418 Forger la pierre de pouvoir et son introduction 8415 (paladin, Alliance),
--   1475 Dans le temple d'Atal'Hakkar, 3445 Le Temple englouti, 4143 Brouillard maléfique, 5141,
--   92109 (Alliance).

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 48-55 Sunken Temple
#displayname [FDP] Temple d'Atal'Hakkar (48-55)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Orgrimmar : quêtes de classe (niveau 50) =====
step << Hunter/Rogue/Mage/Priest/Shaman/Warlock/Warrior/Druid
    .xp 50 >>|cRXP_WARN_Monte niveau 50 pour les quêtes de classe du temple|r
step << Hunter
    .goto Orgrimmar,66.05,18.53
    >>Parle à |cRXP_FRIENDLY_Ormak Grimshot|r, maître des chasseurs
    .accept 8151 >>Accepte Le charme du chasseur
    .target 3352
step << Rogue
    .goto Orgrimmar,43.90,54.63
    >>Parle à |cRXP_FRIENDLY_Ormok|r, maître des voleurs
    .accept 8233 >>Accepte Une requête toute simple
    .target 3328
step << Mage
    .goto Orgrimmar,39.16,86.27
    >>Parle à |cRXP_FRIENDLY_Uthel'nay|r, maîtresse des mages
    .accept 8250 >>Accepte L'art du mage
    .target 7311
step << Priest
    .goto Orgrimmar,35.59,87.82
    >>Parle à |cRXP_FRIENDLY_Ur'kyo|r, maître des prêtres
    .accept 8254 >>Accepte Aider le Cercle
    .target 6018
step << Shaman
    .goto Orgrimmar,38.66,35.92
    >>Parle à |cRXP_FRIENDLY_Sagorne Creststrider|r, maître des chamans
    .accept 8410 >>Accepte La maîtrise des éléments
    .target 13417
step << Warlock
    .goto Orgrimmar,48.47,45.43
    >>Parle à |cRXP_FRIENDLY_Zevrost|r, maître des démonistes
    .accept 8419 >>Accepte La demande d'un diablotin
    .target 3326
step << Warrior
    .goto Orgrimmar,80.39,32.38
    >>Parle à |cRXP_FRIENDLY_Sorek|r, maître des guerriers
    .accept 8417 >>Accepte Un esprit troublé
    .target 3354
step << Druid
    .goto Thunder Bluff,76.48,27.22
    >>Vole aux Pitons-du-Tonnerre. Parle à |cRXP_FRIENDLY_Turak Runetotem|r, sur le piton des Anciens
    .accept 9063 >>Accepte Torwa Pathfinder
    .target 3033

-- ===== Azshara : Ogtinc et Xylem (chasseur, prêtre, mage) =====
step << Hunter
    .goto Azshara,42.40,42.62
    >>Vole à Valormok, en Azshara, puis va au sommet des falaises au nord-est des ruines d'Eldarath. Parle à |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8151 >>Rends Le charme du chasseur
    .accept 8153 >>Accepte La ramure de coursier
    .target 8405
step << Priest
    .goto Azshara,42.40,42.62
    >>Vole à Valormok, en Azshara, puis va au sommet des falaises au nord-est des ruines d'Eldarath. Parle à |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8254 >>Rends Aider le Cercle
    .accept 8255 >>Accepte Courser les coursiers
    .target 8405
step << Mage
    .goto Azshara,28.11,50.09
    >>Vole à Valormok, en Azshara. Parle à |cRXP_FRIENDLY_Sanath Lim-yo|r, au pied de la tour de Xylem
    .turnin 8250 >>Rends L'art du mage
    .target 8395
    .isOnQuest 8250
step << Mage
    .goto Azshara,29.25,40.21
    >>Fais-toi monter par |cRXP_FRIENDLY_Sanath Lim-yo|r au sommet de la tour, puis parle à l'|cRXP_FRIENDLY_Archimage Xylem|r
    .accept 8251 >>Accepte La poussière magique
    .target 8379
step << Hunter
    .goto Azshara,50.74,25.64
    >>Tue les |cRXP_ENEMY_Coursiers Sabots-de-mousse|r pour la |cRXP_LOOT_Ramure de coursier parfaite|r
    .complete 8153,1 --Ramure de coursier parfaite (2)
    .mob 8761
    .isOnQuest 8153
step << Priest
    .goto Azshara,50.74,25.64
    >>Tue les |cRXP_ENEMY_Coursiers Sabots-de-mousse|r pour les |cRXP_LOOT_Glandes de coursier en bonne santé|r
    .complete 8255,1 --Glande de coursier en bonne santé (4)
    .mob 8761
    .isOnQuest 8255
step << Mage
    .goto Azshara,58.76,28.49
    >>Tue les |cRXP_ENEMY_Géomètres|r et les |cRXP_ENEMY_Vengeurs elfes de sang|r pour la |cRXP_LOOT_Poussière lumineuse|r
    .complete 8251,1 --Poussière lumineuse (10)
    .mob 6198
    .mob 6199
    .isOnQuest 8251
step << Warlock
    .goto Azshara,62.78,25.49
    >>Vole à Valormok, en Azshara, puis va au nord-est. Tue les |cRXP_ENEMY_Satyres Legashi|r pour une |cRXP_LOOT_Gangrétoffe|r
    .complete 8419,1 --Gangrétoffe
    .mob 6200
    .mob 6201
    .mob 6202
    .isOnQuest 8419
step << Hunter
    .goto Azshara,42.40,42.62
    >>Retourne voir |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8153 >>Rends La ramure de coursier
    .accept 8231 >>Accepte Vandales des flots
    .target 8405
step << Priest
    .goto Azshara,42.40,42.62
    >>Retourne voir |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8255 >>Rends Courser les coursiers
    .accept 8256 >>Accepte L'ichor de non-mort
    .target 8405
step << Mage
    .goto Azshara,29.25,40.21
    >>Retourne voir l'|cRXP_FRIENDLY_Archimage Xylem|r (passe par |cRXP_FRIENDLY_Sanath Lim-yo|r)
    .turnin 8251 >>Rends La poussière magique
    .accept 8252 >>Accepte Le corail des sirènes
    .target 8379
step << Mage
    .goto Azshara,36.07,50.11
    >>Tue les |cRXP_ENEMY_Sirènes Fouette-bile|r sur la côte pour le |cRXP_LOOT_Corail enchanté|r
    .complete 8252,1 --Corail enchanté (6)
    .mob 6195
    .isOnQuest 8252
step << Mage
    .goto Azshara,29.25,40.21
    >>Retourne voir l'|cRXP_FRIENDLY_Archimage Xylem|r
    .turnin 8252 >>Rends Le corail des sirènes
    .accept 8253 >>Accepte Détruire Morphaz
    .target 8379
step << Priest
    .goto Azshara,16.57,69.40
    >>A l'ouest, tue les |cRXP_ENEMY_Apparitions|r et les |cRXP_ENEMY_Jeunes liches bien-nées|r pour un |cRXP_LOOT_Ichor de non-mort|r
    .complete 8256,1 --Ichor de non-mort
    .mob 6116
    .mob 6117
    .isOnQuest 8256
step << Hunter
    .goto Azshara,90.25,31.08
    >>Sur la côte est, tue les |cRXP_ENEMY_Vandales des flots|r pour leurs |cRXP_LOOT_Ecailles|r
    .complete 8231,1 --Ecailles de vandale des flots (6)
    .mob 6347
    .mob 6348
    .mob 6349
    .isOnQuest 8231
step << Hunter
    .goto Azshara,42.40,42.62
    >>Retourne voir |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8231 >>Rends Vandales des flots
    .accept 8232 >>Accepte Le drake vert
    .target 8405
step << Priest
    .goto Azshara,42.40,42.62
    >>Retourne voir |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8256 >>Rends L'ichor de non-mort
    .accept 8257 >>Accepte Le sang de Morphaz
    .target 8405

-- ===== Gangrebois : Démonet (démoniste) =====
step << Warlock
    .goto Felwood,41.36,45.02
    >>Vole au poste de Vénéneuse, en Gangrebois, puis va au nord-est. Parle à |cRXP_FRIENDLY_Démonet|r
    .turnin 8419 >>Rends La demande d'un diablotin
    .accept 8421 >>Accepte L'anti-étoffe des héros
    .target 14470
step << Warlock
    .goto Felwood,42.64,47.58
    >>Tue les |cRXP_ENEMY_Limons corrompus|r pour l'|cRXP_LOOT_Essence de Vénéneuse|r
    .complete 8421,2 --Essence de Vénéneuse (4)
    .mob 7092
    .isOnQuest 8421
step << Warlock
    .goto Felwood,48.52,21.15
    >>Au nord, tue les |cRXP_ENEMY_Arbrefers|r pour le |cRXP_LOOT_Bois pourri|r
    .complete 8421,1 --Bois pourri (10)
    .mob 7138
    .mob 7139
    .isOnQuest 8421
step << Warlock
    .goto Felwood,41.36,45.02
    >>Retourne voir |cRXP_FRIENDLY_Démonet|r
    .turnin 8421 >>Rends L'anti-étoffe des héros
    .accept 8422 >>Accepte Les trolls d'un même plumage…
    .target 14470

-- ===== Tanaris : Yeh'kinya =====
step
    #completewith Yehkinya1
    .goto Tanaris,66.99,22.36,40 >>Vole à Gadgetzan puis va à l'est jusqu'à Port-Vapeur
    .isQuestAvailable 3520
step
    #label Yehkinya1
    .goto Tanaris,66.99,22.36
    >>Parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .accept 3520 >>Accepte Esprits de Hurleurs
    .target 8579

-- ===== Féralas : Uzer'i et hurleurs =====
step
    #completewith Uzeri
    .goto Feralas,74.42,43.36,40 >>Vole au camp Mojache, à l'est de Féralas
    .isQuestAvailable 3380
step
    #label Uzeri
    .goto Feralas,74.42,43.36
    >>Parle au |cRXP_FRIENDLY_Sorcier-docteur Uzer'i|r
    .accept 3380 >>Accepte Le Temple englouti
    .target 8115
step
    .goto Feralas,43.07,36.94
    >>Tue les |cRXP_ENEMY_Hurleurs des vallées insoumis|r, utilise la |cRXP_LOOT_Ronce de Yeh'kinya|r sur leur cadavre puis parle à l'|cRXP_FRIENDLY_Esprit d'Hurleur|r. |cRXP_WARN_Déroulé non vérifié en jeu|r
    .complete 3520,1 --Esprit d'Hurleur (3)
    .use 10699
    .mob 5308
    .target 8612
    .isOnQuest 3520
step << Shaman
    .goto Feralas,45.44,67.95
    >>Au sud, tue les |cRXP_ENEMY_Elémentaires marins|r et les |cRXP_ENEMY_Embruns|r pour une |cRXP_LOOT_Eau élémentaire|r
    .complete 8410,4 --Eau élémentaire
    .mob 5461
    .mob 5462
    .isOnQuest 8410

-- ===== Un'Goro : Larion et Torwa =====
step
    #completewith Larion
    .goto Un'Goro Crater,45.54,8.72,40 >>Vole au refuge de Marshal, au nord du cratère d'Un'Goro
    .isQuestAvailable 4145
step
    #label Larion
    .goto Un'Goro Crater,45.54,8.72
    >>Parle à |cRXP_FRIENDLY_Larion|r
    .accept 4145 >>Accepte Larion et Muigin
    .target 9118
step
    .goto Un'Goro Crater,74.20,50.76
    >>A l'est, tue les |cRXP_ENEMY_Flagellants|r et les |cRXP_ENEMY_Batteurs Pétale-de-sang|r
    .complete 4145,1 --Flagellant Pétale-de-sang (5)
    .complete 4145,4 --Batteur Pétale-de-sang (5)
    .mob 6509
    .mob 6511
    .isOnQuest 4145
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Au sud-est, parle à |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 9063 >>Rends Torwa Pathfinder
    .target 9619
    .isOnQuest 9063
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Parle à |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 9052 >>Accepte Le poison de Pétale-de-sang
    .target 9619
step << Druid
    .goto Un'Goro Crater,68.70,74.93
    >>Ramasse les |cRXP_PICK_Pousses de Pétale-de-sang|r autour de Torwa pour les |cRXP_LOOT_Chapeaux de sang|r
    .complete 9052,2 --Chapeau de sang (8)
    .isOnQuest 9052
step << Druid
    .goto Un'Goro Crater,51.46,75.44
    >>A la ruche Gorishi, tue les |cRXP_ENEMY_Guêpes|r et les |cRXP_ENEMY_Dards Gorishi|r pour les |cRXP_LOOT_Dards de Gorishi|r
    .complete 9052,1 --Dard de Gorishi (8)
    .mob 6551
    .mob 6554
    .isOnQuest 9052
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Retourne voir |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 9052 >>Rends Le poison de Pétale-de-sang
    .accept 9051 >>Accepte Test de toxicité
    .target 9619
step << Druid
    .goto Un'Goro Crater,50.13,60.71
    >>Trouve un |cRXP_ENEMY_Diablosaure|r et utilise l'|cRXP_LOOT_Aiguillon de diablosaure|r sur lui. |cRXP_WARN_Ils patrouillent : regarde aussi en 57.3,23.7 et 34.6,22.4|r
    .complete 9051,1 --Diablosaure piqué
    .use 22432
    .mob 6498
    .mob 6499
    .mob 6500
    .isOnQuest 9051
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Retourne voir |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 9051 >>Rends Test de toxicité
    .accept 9053 >>Accepte Un meilleur ingrédient
    .target 9619
step
    .goto Un'Goro Crater,52.76,64.45
    >>Au centre-sud, tue les |cRXP_ENEMY_Ecorcheurs Pétale-de-sang|r
    .complete 4145,3 --Ecorcheur Pétale-de-sang (5)
    .mob 6510
    .isOnQuest 4145
step << Shaman
    .goto Un'Goro Crater,45.13,48.46
    >>Autour du volcan, tue les |cRXP_ENEMY_Brasiers vivants|r et les |cRXP_ENEMY_Elémentaires de brûlure|r pour un |cRXP_LOOT_Feu élémentaire|r
    .complete 8410,2 --Feu élémentaire
    .mob 6520
    .mob 6521
    .isOnQuest 8410
step
    .goto Un'Goro Crater,29.45,57.01
    >>A l'ouest, tue les |cRXP_ENEMY_Trappeurs Pétale-de-sang|r
    .complete 4145,2 --Trappeur Pétale-de-sang (5)
    .mob 6512
    .isOnQuest 4145
step
    .goto Un'Goro Crater,45.54,8.72
    >>Retourne voir |cRXP_FRIENDLY_Larion|r au refuge de Marshal
    .turnin 4145 >>Rends Larion et Muigin
    .target 9118
    .isOnQuest 4145
step
    .goto Un'Goro Crater,45.54,8.72
    >>Parle à |cRXP_FRIENDLY_Larion|r
    .accept 4147 >>Accepte Atelier de Marvon
    .target 9118

-- ===== Tanaris : Yeh'kinya, Marvon et Zul'Farrak =====
step
    #completewith Yehkinya2
    .goto Tanaris,66.99,22.36,40 >>Vole à Gadgetzan puis va à Port-Vapeur
    .isOnQuest 3520
step
    #label Yehkinya2
    .goto Tanaris,66.99,22.36
    >>Parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3520 >>Rends Esprits de Hurleurs
    .accept 3527 >>Accepte La prophétie de Mosh'aru
    .target 8579
step << Shaman
    .goto Tanaris,50.03,30.57
    >>Tue les |cRXP_ENEMY_Marteleurs terrestres|r pour une |cRXP_LOOT_Terre élémentaire|r
    .complete 8410,3 --Terre élémentaire
    .mob 9396
    .isOnQuest 8410
step
    #completewith Marvon1
    .goto Tanaris,52.71,45.92,40 >>Descends au sud de Gadgetzan jusqu'à |cRXP_FRIENDLY_Marvon Rivetseeker|r, au Pilier brisé
    .isOnQuest 3380
step
    #label Marvon1
    .goto Tanaris,52.71,45.92
    >>Parle à |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin 3380 >>Rends Le Temple englouti
    .accept 3444 >>Accepte Le Cercle de pierres
    .target 7771
step << Shaman
    .goto Tanaris,38.59,42.50
    >>A l'ouest, tue les |cRXP_ENEMY_Vortex violents|r pour un |cRXP_LOOT_Air élémentaire|r
    .complete 8410,1 --Air élémentaire
    .mob 8667
    .isOnQuest 8410
step
    #label EntreeZF
    .goto Tanaris,38.69,20.20,20 >>Va à Zul'Farrak, au nord-ouest de Tanaris, et entre dans l'instance
    .isOnQuest 3527
step
    >>Dans Zul'Farrak, tue |cRXP_ENEMY_Theka le Martyr|r, entouré de scarabées, pour la |cRXP_LOOT_Première tablette Mosh'aru|r
    .complete 3527,1 --Première tablette Mosh'aru
    .mob 7272
    .isOnQuest 3527
step
    >>Au bassin sacré, tue l'|cRXP_ENEMY_Hydromancienne Velratha|r pour la |cRXP_LOOT_Deuxième tablette Mosh'Aru|r
    .complete 3527,2 --Deuxième tablette Mosh'Aru
    .mob 7795
    .isOnQuest 3527
step
    #completewith Yehkinya3
    .goto Tanaris,66.99,22.36,40 >>Sors de l'instance et retourne à Port-Vapeur
    .isOnQuest 3527
step
    #label Yehkinya3
    .goto Tanaris,66.99,22.36
    >>Parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3527 >>Rends La prophétie de Mosh'aru
    .accept 4787 >>Accepte L'oeuf antique. |cRXP_WARN_L'oeuf est à Jintha'Alor, dans les Hinterlands|r
    .target 8579

-- ===== Ratchet : atelier de Marvon =====
step
    #completewith Coffre
    .goto The Barrens,62.50,38.54,40 >>Vole à Ratchet, dans les Tarides
    .isOnQuest 3444
step
    #label Coffre
    .goto The Barrens,62.50,38.54
    >>Ouvre le |cRXP_PICK_Coffre de Marvon|r dans son atelier pour prendre le |cRXP_LOOT_Cercle de pierres|r
    .complete 3444,1 --Cercle de pierres
    .isOnQuest 3444
step
    .goto The Barrens,62.45,38.73
    >>Parle à |cRXP_FRIENDLY_Liv Rizzlefix|r, devant l'atelier
    .turnin 4147 >>Rends Atelier de Marvon
    .target 8496
    .isOnQuest 4147
step
    .goto The Barrens,62.45,38.73
    >>Parle à |cRXP_FRIENDLY_Liv Rizzlefix|r
    .accept 4146 >>Accepte Carburant de baguette
    .target 8496

-- ===== Marais des Chagrins : Fel'zerul et le bassin des larmes =====
step
    #completewith Felzerul1
    .goto Swamp of Sorrows,47.93,54.78,40 >>Prends le zeppelin d'Orgrimmar pour Undercity, puis vole à Pierrêche
    .isQuestAvailable 1424
step
    #label Felzerul1
    .goto Swamp of Sorrows,47.93,54.78
    >>Parle à |cRXP_FRIENDLY_Fel'zerul|r
    .accept 1424 >>Accepte Le bassin des larmes
    .target 1443
step
    .goto Swamp of Sorrows,70.00,52.00
    >>Ramasse les |cRXP_PICK_Artefacts atal'ai|r autour du bassin des larmes, à l'est
    .complete 1424,1 --Artefact atal'ai (10)
    .isOnQuest 1424
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Retourne à Pierrêche. Parle à |cRXP_FRIENDLY_Fel'zerul|r
    .turnin 1424 >>Rends Le bassin des larmes
    .accept 1429 >>Accepte L'Exilé atal'ai. |cRXP_WARN_Garde-la : elle se rend dans les Hinterlands|r
    .target 1443

-- ===== Héros déchu et Terres foudroyées (guerrier) =====
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>A l'ouest de Pierrêche, à l'entrée des Terres foudroyées, parle au |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .turnin 8417 >>Rends Un esprit troublé
    .target 7572
    .isOnQuest 8417
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Parle au |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .accept 8423 >>Accepte Fraternité entre guerriers
    .target 7572
step << Warrior
    .goto Blasted Lands,44.40,33.40
    >>Descends dans les Terres foudroyées. Tue les |cRXP_ENEMY_Sangliers infernaux|r
    .complete 8423,1 --Sanglier infernal (7)
    .mob 5993
    .isOnQuest 8423
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Retourne voir le |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .turnin 8423 >>Rends Fraternité entre guerriers
    .accept 8424 >>Accepte La guerre contre les liges d'ombre
    .target 7572
step << Warrior
    .goto Blasted Lands,64.48,33.27
    >>Au nord-est des Terres foudroyées, tue les |cRXP_ENEMY_Sectateurs|r, |cRXP_ENEMY_Nervis|r et |cRXP_ENEMY_Adeptes liges d'ombre|r
    .complete 8424,1 --Adepte lige d'ombre
    .complete 8424,2 --Sectateur lige d'ombre
    .complete 8424,3 --Nervi lige d'ombre
    .mob 6004
    .mob 6005
    .mob 6006
    .isOnQuest 8424
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Retourne voir le |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .turnin 8424 >>Rends La guerre contre les liges d'ombre
    .accept 8425 >>Accepte Plumes vaudou
    .target 7572

-- ===== Alterac et Maleterres de l'Ouest (voleur, chaman) =====
step << Rogue
    .goto Alterac Mountains,86.02,78.88
    >>Vole de Pierrêche à Moulin-de-Tarren. A l'est, monte au manoir de Ravenholdt. Parle au |cRXP_FRIENDLY_Seigneur Jorach Ravenholdt|r
    .turnin 8233 >>Rends Une requête toute simple
    .target 6768
    .isOnQuest 8233
step << Rogue
    .goto Alterac Mountains,86.02,78.88
    >>Parle au |cRXP_FRIENDLY_Seigneur Jorach Ravenholdt|r
    .accept 8234 >>Accepte Sac azur scellé
    .target 6768
step << Shaman
    .goto Alterac Mountains,80.50,66.92
    >>Vole de Pierrêche à Moulin-de-Tarren. Au nord-est, parle à |cRXP_FRIENDLY_Bath'rah la Vigie des vents|r
    .turnin 8410 >>Rends La maîtrise des éléments
    .accept 8412 >>Accepte Le totem des esprits
    .target 6176
step << Shaman
    .goto Western Plaguelands,33.42,61.43
    >>Monte dans les Maleterres de l'Ouest. Tue les |cRXP_ENEMY_Rôdeuses venimeuses des brumes|r et les |cRXP_ENEMY_Ours noirs malades|r
    .complete 8412,1 --Oeil d'araignée injecté de sang
    .complete 8412,2 --Griffe noire épaisse
    .mob 1822
    .mob 1815
    .isOnQuest 8412
step << Shaman
    .goto Alterac Mountains,80.50,66.92
    >>Retourne voir |cRXP_FRIENDLY_Bath'rah la Vigie des vents|r
    .turnin 8412 >>Rends Le totem des esprits
    .accept 8413 >>Accepte Vaudou !
    .target 6176

-- ===== Hinterlands : Exilé atal'ai et Jintha'Alor =====
step
    #completewith Exile
    .goto The Hinterlands,33.75,75.21,40 >>Depuis Moulin-de-Tarren (vol depuis Pierrêche), entre à cheval dans les Hinterlands par l'ouest. |cRXP_WARN_Route non vérifiée : contourne le Nid-de-l'Aigle (Alliance)|r
    .isOnQuest 1429
step
    .goto The Hinterlands,33.75,75.21
    >>Parle à l'|cRXP_FRIENDLY_Exilé atal'ai|r
    .turnin 1429 >>Rends L'Exilé atal'ai
    .target 5598
    .isOnQuest 1429
step
    .goto The Hinterlands,33.75,75.21
    >>Parle à l'|cRXP_FRIENDLY_Exilé atal'ai|r
    .accept 1444 >>Accepte De retour vers Fel’Zerul
    .target 5598
step
    #label Exile
    .goto The Hinterlands,33.75,75.21
    >>Parle à l'|cRXP_FRIENDLY_Exilé atal'ai|r
    .accept 1446 >>Accepte Jammal'an le Prophète
    .target 5598
step
    .goto The Hinterlands,57.58,86.79
    >>Va à Jintha'Alor, au sud des Hinterlands (zone élite), et ramasse l'|cRXP_PICK_Oeuf antique|r
    .complete 4787,1 --Oeuf antique
    .isOnQuest 4787

-- ===== Retour en Kalimdor : voleur en Azshara, Oeuf d'Hakkar à Tanaris =====
step << Rogue
    #completewith Grumegueule
    .goto Azshara,41.31,20.16,40 >>Rentre à Orgrimmar (zeppelin d'Undercity), puis vole à Valormok, en Azshara
    .isOnQuest 8234
step << Rogue
    #label Grumegueule
    .goto Azshara,41.31,20.16
    >>Tue les |cRXP_ENEMY_Chamans Grumegueule|r pour le |cRXP_LOOT_Sac azur scellé|r
    .complete 8234,1 --Sac azur scellé
    .mob 6188
    .isOnQuest 8234
step << Rogue
    .goto Azshara,29.25,40.21
    >>Va à la tour de l'|cRXP_FRIENDLY_Archimage Xylem|r et parle-lui au sommet. |cRXP_WARN_Accès non vérifié : demande à Sanath Lim-yo (28.1,50.1), au pied de la tour, de te faire monter|r
    .turnin 8234 >>Rends Sac azur scellé
    .accept 8235 >>Accepte Les fragments codés
    .target 8379
step << Rogue
    .goto Azshara,66.42,25.55
    >>A l'est, tue les |cRXP_ENEMY_Limons forestiers|r pour les |cRXP_LOOT_Fragments codés|r
    .complete 8235,1 --Fragment codé (10)
    .mob 8766
    .isOnQuest 8235
step << Rogue
    .goto Azshara,29.25,40.21
    >>Retourne voir l'|cRXP_FRIENDLY_Archimage Xylem|r
    .turnin 8235 >>Rends Les fragments codés
    .accept 8236 >>Accepte La clé d’azur
    .target 8379
step
    #completewith Yehkinya4
    .goto Tanaris,66.99,22.36,40 >>Rentre en Kalimdor (zeppelin d'Undercity ou de Grom'gol pour Orgrimmar), vole à Gadgetzan puis va à Port-Vapeur
    .isOnQuest 4787
step
    #label Yehkinya4
    .goto Tanaris,66.99,22.36
    >>Parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 4787 >>Rends L'oeuf antique
    .accept 3528 >>Accepte Le dieu Hakkar
    .target 8579
step
    #completewith Marvon2
    .goto Tanaris,52.71,45.92,40 >>Retourne voir |cRXP_FRIENDLY_Marvon Rivetseeker|r, au sud de Gadgetzan
    .isOnQuest 3444
step
    #label Marvon2
    .goto Tanaris,52.71,45.92
    >>Parle à |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin 3444 >>Rends Le Cercle de pierres
    .accept 3446 >>Accepte Dans les profondeurs
    .accept 3447 >>Accepte Le secret du cercle
    .target 7771

-- ===== Marais des Chagrins : Pierrêche =====
step
    #completewith Karakul
    .goto Swamp of Sorrows,45.16,56.66,40 >>Retourne à Pierrêche (zeppelin d'Orgrimmar pour Undercity ou Grom'gol, puis vol)
    .isOnQuest 1444
step
    #label Karakul
    .goto Swamp of Sorrows,45.16,56.66
    >>Parle à |cRXP_FRIENDLY_Karakul l'aubergiste|r : tu reviendras ici par la pierre de foyer après l'instance
    .home >>Fixe ta pierre de foyer à Pierrêche
    .target 6930
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Parle à |cRXP_FRIENDLY_Fel'zerul|r
    .turnin 1444 >>Rends De retour vers Fel’Zerul
    .target 1443
    .isOnQuest 1444
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Parle à |cRXP_FRIENDLY_Fel'zerul|r
    .accept 1445 >>Accepte Le temple d'Atal'Hakkar
    .target 1443

-- ===== Temple englouti =====
step
    #sticky
    >>Tue les trolls |cRXP_ENEMY_Atal'ai|r pendant toute l'instance pour les |cRXP_LOOT_Fétiches d'Hakkar|r
    >>|cRXP_WARN_Farm long en duo (~270 kills) : chacun doit looter ses objets. Rends-la seulement si elle est finie|r
    .complete 1445,1 --Fétiche d'Hakkar (20)
    .isOnQuest 1445
step
    #sticky
    >>Dans l'eau du niveau inférieur, tue les |cRXP_ENEMY_Vers des boues|r, |cRXP_ENEMY_Limons saturés|r et |cRXP_ENEMY_Rôdeurs des Abysses|r pour la |cRXP_LOOT_Brume atal'ai|r
    .complete 4146,1 --Brume atal'ai (5)
    .mob 5226
    .mob 5228
    .mob 8384
    .isOnQuest 4146
step
    #label EntreeTemple
    .goto Swamp of Sorrows,69.80,53.80,20 >>Va au bassin des Larmes, à l'est du Marais des Chagrins, plonge vers le temple englouti et entre dans l'instance
    .isOnQuest 1445
step
    >>Descends au niveau inférieur, au cercle des statues. Active les |cRXP_PICK_Statues atal'ai|r dans l'ordre sud, nord, sud-ouest, sud-est, nord-ouest, nord-est, tue |cRXP_ENEMY_Atal'alarion|r puis clique sur l'|cRXP_PICK_Idole d'Hakkar|r
    >>|cRXP_WARN_Ordre des statues non vérifié en jeu|r
    .turnin 3447 >>Rends Le secret du cercle
    .mob 8580
    .isOnQuest 3447
step << Druid
    >>Ramasse la |cRXP_LOOT_Liane putride|r sur |cRXP_ENEMY_Atal'alarion|r
    .complete 9053,1 --Liane putride
    .mob 8580
    .isOnQuest 9053
step
    >>Trouve l'|cRXP_PICK_Autel d'Hakkar|r au niveau inférieur, au centre du temple, et clique dessus. |cRXP_WARN_Emplacement non vérifié en jeu|r
    .turnin 3446 >>Rends Dans les profondeurs
    .isOnQuest 3446
step << Shaman
    >>Remonte au niveau supérieur et tue les six trolls des balcons (|cRXP_ENEMY_Zolo|r, |cRXP_ENEMY_Balafreur|r, |cRXP_ENEMY_Loro|r, |cRXP_ENEMY_Hukku|r, |cRXP_ENEMY_Zul'Lor|r, |cRXP_ENEMY_Mijan|r) pour les |cRXP_LOOT_Plumes vaudou|r
    .complete 8413,1 --Plume vaudou ambre
    .complete 8413,2 --Plume vaudou bleue
    .complete 8413,3 --Plume vaudou verte
    .mob 5712
    .mob 5713
    .mob 5714
    .mob 5715
    .mob 5716
    .mob 5717
    .isOnQuest 8413
step << Warlock
    >>Remonte au niveau supérieur et tue les six trolls des balcons (|cRXP_ENEMY_Zolo|r, |cRXP_ENEMY_Balafreur|r, |cRXP_ENEMY_Loro|r, |cRXP_ENEMY_Hukku|r, |cRXP_ENEMY_Zul'Lor|r, |cRXP_ENEMY_Mijan|r) pour les |cRXP_LOOT_Plumes vaudou|r
    .complete 8422,1 --Plume vaudou ambre
    .complete 8422,2 --Plume vaudou bleue
    .complete 8422,3 --Plume vaudou verte
    .mob 5712
    .mob 5713
    .mob 5714
    .mob 5715
    .mob 5716
    .mob 5717
    .isOnQuest 8422
step << Warrior
    >>Remonte au niveau supérieur et tue les six trolls des balcons (|cRXP_ENEMY_Zolo|r, |cRXP_ENEMY_Balafreur|r, |cRXP_ENEMY_Loro|r, |cRXP_ENEMY_Hukku|r, |cRXP_ENEMY_Zul'Lor|r, |cRXP_ENEMY_Mijan|r) pour les |cRXP_LOOT_Plumes vaudou|r
    .complete 8425,1 --Plume vaudou ambre
    .complete 8425,2 --Plume vaudou bleue
    .complete 8425,3 --Plume vaudou verte
    .mob 5712
    .mob 5713
    .mob 5714
    .mob 5715
    .mob 5716
    .mob 5717
    .isOnQuest 8425
step
    >>Remonte au niveau supérieur et tue les six trolls des balcons : leur mort ouvre l'accès à |cRXP_ENEMY_Jammal'an le prophète|r et |cRXP_ENEMY_Ogom le Misérable|r. Tue Jammal'an pour sa |cRXP_LOOT_Tête|r
    .complete 1446,1 --Tête de Jammal'an
    .mob 5710
    .mob 5711
    .isOnQuest 1446
step
    >>Remplis l'|cRXP_LOOT_Oeuf d'Hakkar|r auprès des |cRXP_ENEMY_Gardes de sang Hakkar'i|r pour invoquer l'|cRXP_ENEMY_Avatar d'Hakkar|r, puis tue-le. |cRXP_WARN_Déroulé non vérifié en jeu (note de ForeverDungeonJournal)|r
    .complete 3528,1 --Oeuf d'Hakkar rempli
    .use 10465
    .mob 8438
    .mob 8443
    .isOnQuest 3528
step << Hunter
    >>Passe les dragons verts et tue |cRXP_ENEMY_Morphaz|r pour la |cRXP_LOOT_Dent de Morphaz|r
    .complete 8232,1 --Dent de Morphaz
    .mob 5719
    .isOnQuest 8232
step << Rogue
    >>Passe les dragons verts et tue |cRXP_ENEMY_Morphaz|r pour la |cRXP_LOOT_Clé azur|r
    .complete 8236,1 --Clé azur
    .mob 5719
    .isOnQuest 8236
step << Mage
    >>Passe les dragons verts et tue |cRXP_ENEMY_Morphaz|r pour le |cRXP_LOOT_Fragment d'arcane|r
    .complete 8253,1 --Fragment d'arcane
    .mob 5719
    .isOnQuest 8253
step << Priest
    >>Passe les dragons verts et tue |cRXP_ENEMY_Morphaz|r pour le |cRXP_LOOT_Sang de Morphaz|r
    .complete 8257,1 --Sang de Morphaz
    .mob 5719
    .isOnQuest 8257
step
    >>Passe les dragons verts et tue l'|cRXP_ENEMY_Ombre d'Eranikus|r au fond de son antre. Ramasse l'|cRXP_LOOT_Essence d'Eranikus|r et utilise-la pour lancer la quête
    .collect 10454,1,3373,1
    .accept 3373 >>Accepte L'Essence d'Eranikus
    .use 10454
    .mob 5709
step
    >>Place l'essence dans le |cRXP_PICK_Réceptacle d'essence|r de l'antre. Si un objet te propose une quête, accepte-la
    .turnin 3373 >>Rends L'Essence d'Eranikus
    .isOnQuest 3373
step
    >>Finis les fétiches et la brume avant de sortir si tu le peux
    .complete 1445,1 --Fétiche d'Hakkar (20)
    .complete 4146,1 --Brume atal'ai (5)
    .isOnQuest 1445
step
    .hs >>Utilise ta pierre de foyer pour Pierrêche

-- ===== Rendus : Marais des Chagrins =====
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Parle à |cRXP_FRIENDLY_Fel'zerul|r. |cRXP_WARN_Fétiches pas finis : refais une run du temple sur les trolls, puis reviens|r
    .turnin 1445 >>Rends Le temple d'Atal'Hakkar
    .target 1443
    .isOnQuest 1445
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Parle au |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .turnin 8425 >>Rends Plumes vaudou
    .target 7572
    .isOnQuest 8425
step
    #completewith Itharius
    .goto Swamp of Sorrows,13.67,71.72,40 >>Va voir |cRXP_FRIENDLY_Itharius|r, à l'extrême ouest du Marais des Chagrins
    .isQuestTurnedIn 3373
step
    #label Itharius
    .goto Swamp of Sorrows,13.67,71.72
    >>Parle à |cRXP_FRIENDLY_Itharius|r. |cRXP_WARN_QuestieDB fait venir de lui l'objet qui lance cette quête : prends-la ici si tu ne l'as pas déjà|r
    .accept 3374 >>Accepte L'Essence d'Eranikus
    .turnin 3374 >>Rends L'Essence d'Eranikus
    .target 5353
    .isQuestTurnedIn 3373
step
    .goto Swamp of Sorrows,13.67,71.72
    >>Parle à |cRXP_FRIENDLY_Itharius|r
    .accept 3512 >>Accepte Par les mots d'Eranikus. |cRXP_WARN_Garde-la : elle se rend à Berceau-de-l'Hiver, en Kalimdor|r
    .target 5353
    .isQuestTurnedIn 3374

-- ===== Rendus : Alterac et Hinterlands =====
step << Shaman
    .goto Alterac Mountains,80.50,66.92
    >>Vole à Moulin-de-Tarren puis va voir |cRXP_FRIENDLY_Bath'rah la Vigie des vents|r
    .turnin 8413 >>Rends Vaudou !
    .target 6176
    .isOnQuest 8413
step << Rogue
    .goto Alterac Mountains,86.02,78.88
    >>Vole à Moulin-de-Tarren puis monte au manoir de Ravenholdt. Parle au |cRXP_FRIENDLY_Seigneur Jorach Ravenholdt|r
    .turnin 8236 >>Rends La clé d’azur
    .target 6768
    .isOnQuest 8236
step
    #completewith RenduExile
    .goto The Hinterlands,33.75,75.21,40 >>Retourne voir l'|cRXP_FRIENDLY_Exilé atal'ai|r (vol de Pierrêche à Moulin-de-Tarren, puis à cheval vers l'est)
    .isQuestComplete 1446
step
    #label RenduExile
    .goto The Hinterlands,33.75,75.21
    >>Parle à l'|cRXP_FRIENDLY_Exilé atal'ai|r
    .turnin 1446 >>Rends Jammal'an le Prophète
    .target 5598
    .isQuestComplete 1446

-- ===== Rendus : Kalimdor =====
step << Hunter
    .goto Azshara,42.40,42.62
    >>Rentre à Orgrimmar (zeppelin d'Undercity) et vole en Azshara. Parle à |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8232 >>Rends Le drake vert
    .target 8405
    .isOnQuest 8232
step << Mage
    .goto Azshara,29.25,40.21
    >>Rentre à Orgrimmar (zeppelin d'Undercity) et vole en Azshara. Parle à l'|cRXP_FRIENDLY_Archimage Xylem|r
    .turnin 8253 >>Rends Détruire Morphaz
    .target 8379
    .isOnQuest 8253
step << Warlock
    .goto Felwood,41.36,45.02
    >>Rentre à Orgrimmar (zeppelin d'Undercity) et vole au poste de Vénéneuse, en Gangrebois. Parle à |cRXP_FRIENDLY_Démonet|r
    .turnin 8422 >>Rends Les trolls d'un même plumage…
    .target 14470
    .isOnQuest 8422
step << Priest
    .goto Felwood,51.21,82.11
    >>Rentre à Orgrimmar (zeppelin d'Undercity) et vole au sanctuaire d'Emeraude, au sud du Gangrebois. Parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 8257 >>Rends Le sang de Morphaz
    .target 10922
    .isOnQuest 8257
step
    #completewith Yehkinya5
    .goto Tanaris,66.99,22.36,40 >>Va à Port-Vapeur, à Tanaris (zeppelin d'Undercity pour Orgrimmar si tu es encore dans les Royaumes de l'Est)
    .isOnQuest 3528
step
    #label Yehkinya5
    .goto Tanaris,66.99,22.36
    >>Parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3528 >>Rends Le dieu Hakkar
    .target 8579
    .isOnQuest 3528
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Vole au refuge de Marshal et descends au sud-est d'Un'Goro. Parle à |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 9053 >>Rends Un meilleur ingrédient
    .target 9619
    .isOnQuest 9053
step
    #completewith FinTempleEnglouti
    .goto Un'Goro Crater,45.54,8.72,40 >>Retourne voir |cRXP_FRIENDLY_Larion|r au refuge de Marshal
    .isQuestComplete 4146
step
    #label FinTempleEnglouti
    .goto Un'Goro Crater,45.54,8.72
    >>Parle à |cRXP_FRIENDLY_Larion|r
    .turnin 4146 >>Rends Carburant de baguette
    .target 9118
    .isQuestComplete 4146
]])
