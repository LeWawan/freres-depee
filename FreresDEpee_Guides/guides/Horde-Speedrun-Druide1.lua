if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : speedrun druide Farouche, Horde, quêtes de région et donjons, partie 1 (44 à ~49). Suites : Druide2 (50-53),
-- Druide3 (53-55), mont Hyjal (Horde-MountHyjal.lua), Druide4 (56-60). Non testé en jeu.
-- Étapes reprises des guides de région et de donjon (mêmes données QuestieDB), recalibrées pour un joueur seul dehors
-- et un groupe de 5 dedans. Pensé pour un joueur dont on ne connaît pas les quêtes : une quête déjà rendue se saute.
-- XP : 44 à 60 demande ~2,46 millions. Niveaux simulés étape par étape : XP des quêtes de QuestieDB, kills demandés
--   par les objectifs, 8 000 à 28 000 xp de monstres par instance (estimation, runs de ForeverDungeonJournal).
--   Quatre parties et mont Hyjal compris : arrivée vers 59,2.
-- Itinéraire : Strangleronce -> Marais des Chagrins -> Shen'dralas -> Tanaris -> Féralas -> Zul'Farrak ->
--   Hinterlands -> Gorge des Vents brûlants. Tanaris avant Féralas : Yeh'kinya (3520) envoie en Féralas.
-- Druide : Téléportation : Reflet-de-Lune sert de trajet et d'arrêt chez l'entraîneur (Loganaar).
-- Coupées :
--   Zul'Farrak : 3042 (~120 trolls), 2770 (marteau de Jintha'Alor), 2846 (Tabetha), 2936 et sa chaîne, 96775 (Mulgore) ;
--   Maraudon : 10 500 xp en 82 min dans nos relevés ; Bastion Krol'dok : longue chaîne préalable aux Rives Claires ;
--   Gorge : 7701 et 7722 (Maltorius, élite 50 gardé par deux élites) ; Marais : 1389, 93429, 93430 (niveau 35) ;
--   reste : voir l'en-tête de chaque guide de région.
RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde Druid
#name 44-49 Speedrun Druide
#displayname [FDP] Speedrun druide solo et donjons, partie 1
#version 1
#group Guide FDP (Horde)
#subgroup Speedrun
#next 50-53 Speedrun Druide

-- ===== Départ : règles du guide =====
step
    >>Route rapide pour un druide Farouche qui monte seul : quêtes dehors, et des donjons faits une seule fois avec leurs quêtes
    >>Quête déjà faite ? L'étape se saute seule. |cRXP_WARN_Une étape te bloque (élite, groupe, objet) ? Passe-la, la suite marche quand même|r
    >>Rives Claires pas encore faites ? Elles donnent ~179 000 xp de quêtes : commence par le guide « 37-45 Riverglades »
    +J'ai compris
step
    >>Règles de druide : |cRXP_WARN_forme de voyage pour tout trajet court, Rôder pour passer devant les camps inutiles, félin pour tuer, ours pour les élites|r
    >>Tes sorts s'apprennent chez |cRXP_FRIENDLY_Loganaar|r, par Téléportation : Reflet-de-Lune. Le guide te dit quand y aller. En donjon, inscris-toi en tank ou en soigneur
    +J'ai compris

-- ===== Strangleronce : Nesingwary et Kurzen =====
step
    .goto Stranglethorn Vale,32.54,29.35,40 >>Va à Grom'gol : vol si tu connais le point, sinon zeppelin depuis Orgrimmar ou Fossoyeuse
step
    .goto Stranglethorn Vale,32.54,29.35
    >>Parle à |cRXP_FRIENDLY_Thysta|r
    .fp Grom'gol >>Prends le point de vol de Grom'gol
    .target 1387
step
    #completewith STVNesingwary1
    .goto Stranglethorn Vale,35.66,10.81,30 >>Monte vers le nord jusqu'au camp de Nesingwary
step
    #label STVNesingwary1
    .goto Stranglethorn Vale,35.66,10.81
    >>Parle à |cRXP_FRIENDLY_Hemet Nesingwary|r
    .accept 196 >>Accepte Contrôler la population des raptors
    .target 715
    .isQuestTurnedIn 195
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Parle à |cRXP_FRIENDLY_Sire S. J. Erlgadin|r
    .turnin 192 >>Rends Maîtrise de la chasse à la panthère
    .target 718
    .isQuestComplete 192
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Parle à |cRXP_FRIENDLY_Sire S. J. Erlgadin|r
    .accept 193 >>Accepte Maîtrise de la chasse à la panthère
    .target 718
    .isQuestTurnedIn 192
step
    .goto Stranglethorn Vale,44.27,7.90
    >>Parle à |cRXP_FRIENDLY_Wendel Mathers|r, en cage dans le camp de Kurzen
    .accept 97047 >>Accepte Un cuistot en cage
    .target 218230
step
    .goto Stranglethorn Vale,46.80,6.50,25,0
    .goto Stranglethorn Vale,47.90,6.40,25,0
    .goto Stranglethorn Vale,49.30,4.10,25,0
    .goto Stranglethorn Vale,49.60,7.75
    >>Tue les |cRXP_ENEMY_Troupes d'élite|r et |cRXP_ENEMY_Lieutenants de Kurzen|r pour la |cRXP_LOOT_Clé de cage|r et ouvre la |cRXP_PICK_Caisse de fournitures de Kurzen|r pour l'|cRXP_LOOT_Uniforme|r
    >>|cRXP_WARN_Taux de la clé inconnu. Évite le Colonel Kurzen (élite) au nord-est du camp|r
    .complete 97047,1 --Clé de cage de la base
    .complete 97047,2 --Uniforme de combat de Kurzen
    .mob 939
    .mob 978
step
    .goto Stranglethorn Vale,44.27,7.90
    >>Parle à |cRXP_FRIENDLY_Wendel Mathers|r
    .turnin 97047 >>Rends Un cuistot en cage
    .accept 97048 >>Accepte Retour à bon port
    .target 218230
step
    .goto Stranglethorn Vale,47.20,28.40
    >>Tue |cRXP_ENEMY_Bhag'thera|r et prends son |cRXP_LOOT_Croc|r
    >>|cRXP_WARN_Élite 40 : en ours, garde tes soins, et passe-la si tu te sens juste, elle rôde autour de ce point|r
    .complete 193,1 --Croc de Bhag'thera
    .unitscan 728
    .isOnQuest 193
step
    .goto Stranglethorn Vale,41.30,34.80,40,0
    .goto Stranglethorn Vale,36.20,35.70,40,0
    .goto Stranglethorn Vale,38.50,38.00
    >>Si tu as encore la quête des |cRXP_ENEMY_Panthères Ombregueules|r du guide 33-36, finis-la
    .complete 192,1 --Panthère Ombregueule (10)
    .mob 684
    .isOnQuest 192
step
    .goto Stranglethorn Vale,32.56,37.21,30,0
    .goto Stranglethorn Vale,34.65,38.92,30,0
    .goto Stranglethorn Vale,28.28,46.47,30,0
    .goto Stranglethorn Vale,27.31,43.38
    >>Tue les |cRXP_ENEMY_Traqueurs de la jungle|r
    .complete 196,1 --Traqueur de la jungle (10)
    .mob 687
    .isOnQuest 196
step
    #completewith STVNesingwary2
    .goto Stranglethorn Vale,35.66,10.81,30 >>Remonte au camp de Nesingwary
step
    #label STVNesingwary2
    .goto Stranglethorn Vale,35.66,10.81
    >>Parle à |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 196 >>Rends Contrôler la population des raptors
    .accept 197 >>Accepte Contrôler la population des raptors
    .target 715
    .isQuestComplete 196
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Parle à |cRXP_FRIENDLY_Hemet Nesingwary|r
    .accept 197 >>Accepte Contrôler la population des raptors
    .target 715
    .isQuestTurnedIn 196
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Parle à |cRXP_FRIENDLY_Sire S. J. Erlgadin|r
    .turnin 192 >>Rends Maîtrise de la chasse à la panthère
    .target 718
    .isQuestComplete 192
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Parle à |cRXP_FRIENDLY_Sire S. J. Erlgadin|r
    .turnin 193 >>Rends Maîtrise de la chasse à la panthère
    .target 718
    .isQuestComplete 193
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Parle à |cRXP_FRIENDLY_Sire S. J. Erlgadin|r
    .accept 193 >>Accepte Maîtrise de la chasse à la panthère
    .target 718
    .isQuestTurnedIn 192
step
    .goto Stranglethorn Vale,31.50,41.20,30,0
    .goto Stranglethorn Vale,32.20,42.80,30,0
    .goto Stranglethorn Vale,28.74,44.85
    >>Tue |cRXP_ENEMY_Téthis|r et prends sa |cRXP_LOOT_Serre|r
    >>|cRXP_WARN_Élite 43 : en ours, garde tes soins, et passe-la si tu te sens juste, elle patrouille entre ces points|r
    .complete 197,1 --Serre de Téthis
    .unitscan 730
    .isOnQuest 197
step
    .goto Stranglethorn Vale,47.20,28.40
    >>Tue |cRXP_ENEMY_Bhag'thera|r et prends son |cRXP_LOOT_Croc|r
    >>|cRXP_WARN_Élite 40 : en ours, garde tes soins, et passe-la si tu te sens juste, elle rôde autour de ce point|r
    .complete 193,1 --Croc de Bhag'thera
    .unitscan 728
    .isOnQuest 193
step
    #completewith STVNesingwary3
    .goto Stranglethorn Vale,35.66,10.81,30 >>Remonte au camp de Nesingwary
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Parle à |cRXP_FRIENDLY_Sire S. J. Erlgadin|r
    .turnin 193 >>Rends Maîtrise de la chasse à la panthère
    .target 718
    .isQuestComplete 193
step
    #label STVNesingwary3
    .goto Stranglethorn Vale,35.66,10.81
    >>Parle à |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 197 >>Rends Contrôler la population des raptors
    .target 715
    .isQuestComplete 197
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Parle à |cRXP_FRIENDLY_Hemet Nesingwary|r
    .accept 208 >>Accepte La chasse au gros gibier
    .target 715
    .isQuestTurnedIn 188
    .isQuestTurnedIn 193
    .isQuestTurnedIn 197
step
    .goto Stranglethorn Vale,38.21,35.58
    >>Tue le |cRXP_ENEMY_Roi Bangalash|r et prends sa |cRXP_LOOT_Tête|r
    >>|cRXP_WARN_Élite 43 : en ours, garde tes soins, et passe-la si tu te sens juste, il peut appeler des renforts|r
    .complete 208,1 --Tête de Bangalash
    .unitscan 731
    .isOnQuest 208
step
    #completewith STVNesingwary4
    .goto Stranglethorn Vale,35.66,10.81,30 >>Remonte au camp de Nesingwary
    .isOnQuest 208
step
    #label STVNesingwary4
    .goto Stranglethorn Vale,35.66,10.81
    >>Parle à |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 208 >>Rends La chasse au gros gibier
    .target 715
    .isQuestComplete 208
step
    #completewith STVArriveeBaie
    .goto Stranglethorn Vale,32.54,29.35,30 >>Redescends à Grom'gol

-- ===== Baie-du-Butin et côte sud =====
step
    #label STVArriveeBaie
    .goto Stranglethorn Vale,32.54,29.35
    >>Parle à |cRXP_FRIENDLY_Thysta|r
    .fly Booty Bay >>Vole vers Baie-du-Butin. |cRXP_WARN_Sans le point de vol, suis la route vers le sud|r
    .target 1387
step
    .goto Stranglethorn Vale,27.69,76.66
    >>Parle au |cRXP_FRIENDLY_Capitaine Aransas|r
    .turnin 97048 >>Rends Retour à bon port
    .target 218229
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Parle à |cRXP_FRIENDLY_Krazek|r
    .turnin 1116 >>Rends De la Poussière de rêve dans les marécages
    .target 773
    .isQuestComplete 1116
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Parle à l'|cRXP_FRIENDLY_Amiral Seahorn|r
    .accept 604 >>Accepte Les boucaniers de la Voile sanglante
    .target 2487
    .isQuestTurnedIn 599
step
    .goto Stranglethorn Vale,26.96,82.50,20,0
    .goto Stranglethorn Vale,27.73,83.10,20,0
    .goto Stranglethorn Vale,26.53,83.51,20,0
    .goto Stranglethorn Vale,29.59,80.84
    >>Tue les |cRXP_ENEMY_Bretteurs de la Voile sanglante|r du camp au sud de Baie-du-Butin et ramasse les |cRXP_PICK_Cartes|r et les |cRXP_PICK_Ordres de la Voile sanglante|r dans le camp
    .complete 604,1 --Bretteur de la Voile sanglante (10)
    .complete 604,2 --Cartes de la Voile sanglante
    .complete 604,3 --Ordres de la Voile sanglante
    .mob 1563
    .isOnQuest 604
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Parle à l'|cRXP_FRIENDLY_Amiral Seahorn|r
    .turnin 604 >>Rends Les boucaniers de la Voile sanglante
    .accept 608 >>Accepte Les boucaniers de la Voile sanglante
    .target 2487
    .isQuestComplete 604
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Parle à l'|cRXP_FRIENDLY_Amiral Seahorn|r
    .accept 608 >>Accepte Les boucaniers de la Voile sanglante
    .target 2487
    .isQuestTurnedIn 604
step
    .goto Stranglethorn Vale,32.87,88.20,15,0
    .goto Stranglethorn Vale,29.32,88.29,15,0
    .goto Stranglethorn Vale,30.58,90.63
    >>Monte sur les trois navires et tue le |cRXP_ENEMY_Capitaine Stillwater|r, le |cRXP_ENEMY_Capitaine Keelhaul|r et l'|cRXP_ENEMY_Amiral Firallon|r
    >>|cRXP_WARN_Firallon est niveau 48, entouré de loups de mer : nettoie le pont avant, ou passe-la si tu te sens juste|r
    .complete 608,1 --Capitaine Stillwater
    .complete 608,2 --Capitaine Keelhaul
    .complete 608,3 --Amiral Firallon
    .mob 2550
    .mob 2548
    .mob 2546
    .mob 1565
    .isOnQuest 608
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Parle à l'|cRXP_FRIENDLY_Amiral Seahorn|r
    .turnin 608 >>Rends Les boucaniers de la Voile sanglante
    .target 2487
    .isQuestComplete 608
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Parle à |cRXP_FRIENDLY_MacKinley "Loup des mers"|r
    .accept 606 >>Accepte Effrayer Philippe le Chancelant
    .target 2501
step
    .goto Stranglethorn Vale,27.61,76.74
    >>Parle à |cRXP_FRIENDLY_Fin Fizracket|r
    .accept 348 >>Accepte La fièvre de Strangleronce
    >>|cRXP_WARN_Prends-la avant Valbrume : le Coeur de Mokk ne tombe que si tu as la quête|r
    .target 2486
step
    .goto Stranglethorn Vale,26.69,73.61
    >>Parle au |cRXP_FRIENDLY_Capitaine Hecklebury Smotts|r sur le quai nord
    .accept 8551 >>Accepte Le coffre du capitaine
    .target 2500
    .xp <45,1
step
    #completewith STVFinValbrume
    .goto Stranglethorn Vale,37.41,64.50,0
    >>Si tu croises une |cRXP_PICK_Bouteille à moitié ensevelie|r sur la plage, ramasse la |cRXP_LOOT_Note soigneusement pliée|r
    >>|cRXP_WARN_Utilise l'objet pour lancer la quête|r
    .collect 4098,1,594,1
    .accept 594 >>Accepte Message dans une bouteille
    .use 4098
    .xp <45,1
step
    .goto Stranglethorn Vale,35.27,60.41,10
    >>Prends maintenant la quête du |cRXP_FRIENDLY_Sorcier-docteur Unbagwa|r : les |cRXP_LOOT_Crocs de gorille|r ne tombent qu'une fois la quête acceptée
    .target 1449
    .isOnQuest 348
step
    .goto Stranglethorn Vale,34.40,62.52,30,0
    .goto Stranglethorn Vale,31.35,60.70,30,0
    .goto Stranglethorn Vale,34.99,64.44,30,0
    .goto Stranglethorn Vale,34.46,66.73
    >>Tue les |cRXP_ENEMY_Anciens gorilles de Valbrume|r pour les |cRXP_LOOT_Abats de Valbrume|r et les |cRXP_LOOT_Crocs de gorille|r
    >>|cRXP_WARN_~26 kills|r
    .complete 606,1 --Abats de Valbrume (5)
    .mob 1557
step
    .goto Stranglethorn Vale,35.27,60.41
    >>Rends au |cRXP_FRIENDLY_Sorcier-docteur Unbagwa|r les |cRXP_LOOT_Crocs de gorille|r demandés : il appelle des vagues de gorilles, puis |cRXP_ENEMY_Mokk le Sauvage|r. Tue-les et prends le |cRXP_LOOT_Coeur de Mokk|r
    >>|cRXP_WARN_La quête d'Unbagwa ne rapporte pas d'XP. Vague trop dure ? Passe l'étape|r
    .complete 348,1 --Coeur de Mokk
    .target 1449
    .mob 1511
    .mob 1516
    .mob 1514
    .isOnQuest 348
step
    #label STVFinValbrume
    .goto Stranglethorn Vale,36.95,69.73
    >>Tue |cRXP_ENEMY_Gorlash|r et prends le |cRXP_LOOT_Coffre de Smotts|r
    >>|cRXP_WARN_Élite 47 : en ours, garde tes soins, et passe-la si tu te sens juste. Soigne-toi avant de tirer|r
    .complete 8551,1 --Coffre de Smotts
    .unitscan 1492
    .isOnQuest 8551
step
    .goto Stranglethorn Vale,38.53,80.58
    >>Nage jusqu'à l'île de Jaguero et parle à la |cRXP_FRIENDLY_Princesse Poobah|r
    .turnin 594 >>Rends Message dans une bouteille
    .target 2634
    .isOnQuest 594
step
    .goto Stranglethorn Vale,26.90,73.59
    >>Parle à |cRXP_FRIENDLY_Phillippe le Chancelant|r sur le quai nord
    .turnin 606 >>Rends Effrayer Philippe le Chancelant
    .accept 607 >>Accepte De retour chez MacKinley
    .target 2502
step
    .goto Stranglethorn Vale,26.69,73.61
    >>Parle au |cRXP_FRIENDLY_Capitaine Hecklebury Smotts|r
    .turnin 8551 >>Rends Le coffre du capitaine
    .target 2500
    .isQuestComplete 8551
step
    .goto Stranglethorn Vale,27.61,76.74
    >>Parle à |cRXP_FRIENDLY_Fin Fizracket|r
    .turnin 348 >>Rends La fièvre de Strangleronce
    .target 2486
    .isQuestComplete 348
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Parle à |cRXP_FRIENDLY_MacKinley "Loup des mers"|r
    .turnin 607 >>Rends De retour chez MacKinley
    .accept 609 >>Accepte Gages vaudou
    .target 2501
step
    .goto Stranglethorn Vale,35.26,51.27,20,0
    .goto Stranglethorn Vale,34.92,51.84
    >>Tue |cRXP_ENEMY_Maury "Pied bot" Wilkins|r et |cRXP_ENEMY_Jon-Jon le Corbeau|r pour le |cRXP_LOOT_Fléau de Maury|r et la |cRXP_LOOT_Longue-vue dorée de Jon-Jon|r
    .complete 609,1 --Fléau de Maury
    .complete 609,2 --Longue-vue dorée de Jon-Jon
    .mob 2535
    .mob 2536
step
    .goto Stranglethorn Vale,40.00,58.24
    >>Tue |cRXP_ENEMY_Chucky "Dix pouces"|r pour le |cRXP_LOOT_Grand anneau de Chucky|r
    .complete 609,3 --Grand anneau de Chucky
    .mob 2537
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Retourne à Baie-du-Butin et parle à |cRXP_FRIENDLY_MacKinley "Loup des mers"|r
    .turnin 609 >>Rends Gages vaudou
    .target 2501

-- ===== Marais des Chagrins =====
step
    #completewith SOSArriveePierreche
    .goto Swamp of Sorrows,46.07,54.83,40 >>Va à Pierrêche : vole de Baie-du-Butin si tu connais le point. |cRXP_WARN_Sinon à cheval vers l'est, par le Défilé de Deuillevent|r
step
    #label SOSArriveePierreche
    .goto Swamp of Sorrows,46.07,54.83
    >>Parle à |cRXP_FRIENDLY_Breyk|r
    .fp Stonard >>Prends le point de vol de Pierrêche
    .target 6026
step
    .goto Swamp of Sorrows,45.16,56.66
    >>Parle à |cRXP_FRIENDLY_Karakul l'aubergiste|r
    .home >>Fixe ta pierre de foyer à Pierrêche
    .target 6930
step
    .goto Swamp of Sorrows,44.70,57.21
    >>Parle à |cRXP_FRIENDLY_Dar|r
    .accept 698 >>Accepte Petit bonus du soir
    .target 5591
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Parle à |cRXP_FRIENDLY_Fel'zerul|r
    .accept 1424 >>Accepte Le bassin des larmes
    .target 1443
step
    .goto Swamp of Sorrows,47.74,55.20
    >>Parle à |cRXP_FRIENDLY_Helgrum l'Agile|r
    .turnin 1420 >>Rends Le rapport à Helgrum
    .target 1442
    .isOnQuest 1420
step
    .goto Swamp of Sorrows,44.29,52.43
    >>Parle à l'|cRXP_FRIENDLY_Infiltrateur Marksen|r
    .turnin 1391 >>Rends La vérité, rien que la vérité
    .target 5416
    .isOnQuest 1391
step
    #completewith SOSFinCrocs
    >>Tue les |cRXP_ENEMY_Crocilisques Dents-de-scie|r entre Pierrêche et le sanctuaire des Friches pour leurs |cRXP_LOOT_Flancs|r
    >>|cRXP_WARN_~34 kills|r
    .complete 698,1 --Flanc de Dents-de-scie non préparé (8)
    .mob 1082
step
    #completewith SOSHavreRendus
    >>Tue |cRXP_ENEMY_Noboru le Gourdin|r s'il passe (il patrouille entre le havre Boueux et le sanctuaire) et ramasse son |cRXP_LOOT_Gourdin|r
    >>|cRXP_WARN_Utilise l'objet pour lancer la quête. S'il n'en tombe qu'un, l'autre attend le respawn ou s'en passe|r
    .collect 6196,1,1392,1
    .accept 1392 >>Accepte Noboru le Gourdin
    .use 6196
    .unitscan 5477
step
    #completewith SOSFinCrocs
    >>Si tu as |cRXP_LOOT_De la Poussière de rêve dans les marécages|r, tue les |cRXP_ENEMY_Plaiedécailles verts|r et leurs capitaines pour la |cRXP_LOOT_Poussière de rêve|r. |cRXP_WARN_À rendre à Krazek, Baie-du-Butin : peu d'XP à ton niveau, abandonne-la si tu n'y repasses pas|r
    .complete 1116,1 --Grain de poussière de rêve (10)
    .mob 744
    .mob 745
    .isOnQuest 1116
step
    .goto Swamp of Sorrows,50.50,31.00
    >>Tue les |cRXP_ENEMY_Pêcheurs Perdus|r jusqu'à récupérer l'|cRXP_LOOT_Appât porte-bonheur|r
    .complete 93430,1 --Appât porte-bonheur
    .mob 757
    .isOnQuest 93430
step
    .goto Swamp of Sorrows,61.00,24.00
    >>Au sanctuaire des Friches, tue les |cRXP_ENEMY_Perdus|r et ramasse les |cRXP_PICK_Cristaux de draenéthyste|r (aussi vers 55,29)
    .complete 93429,1 --Perdus (10)
    .complete 1389,1 --Cristal de draenéthyste (6)
    .mob 759
    .mob 760
    .mob 761
    .mob 762
    .isOnQuest 93429
step
    .goto Swamp of Sorrows,65.47,18.16
    >>Parle à |cRXP_FRIENDLY_Galen Goodward|r au nord du sanctuaire pour lancer l'escorte. |cRXP_WARN_Il part tout de suite|r
    .accept 1393 >>Accepte L'évasion de Galen
    .target 5391
step
    .goto Swamp of Sorrows,53.08,29.55
    >>Escorte |cRXP_FRIENDLY_Galen|r hors du sanctuaire. Tue ce qui l'attaque
    .complete 1393,1
step
    .goto Swamp of Sorrows,47.81,39.76
    >>Ouvre le |cRXP_PICK_Coffre de Galen|r à son camp, au sud-ouest
    .turnin 1393 >>Rends L'évasion de Galen
step
    #label SOSHavreRendus
    .goto Swamp of Sorrows,25.98,31.40
    >>Va au havre Boueux et parle à |cRXP_FRIENDLY_Magtoor|r
    .turnin -1392 >>Rends Noboru le Gourdin
    .target 1776
step
    .goto Swamp of Sorrows,25.98,31.40
    >>Parle à |cRXP_FRIENDLY_Magtoor|r
    .turnin 93678 >>Rends Résumé des notes sur la draenéthyste
    .target 1776
    .isOnQuest 93678
step
    .goto Swamp of Sorrows,26.51,30.35
    >>Parle à |cRXP_FRIENDLY_Pelluk|r
    .turnin 93430 >>Rends Récupération de l'appât
    .target 254770
    .isQuestComplete 93430
step
    .goto Swamp of Sorrows,24.72,32.64
    >>Parle à |cRXP_FRIENDLY_Karana|r
    .turnin 93429 >>Rends Le sang de mon sang
    .target 254775
    .isQuestComplete 93429
step
    .goto Swamp of Sorrows,22.87,48.19
    >>Au sud, clique sur le |cRXP_PICK_Parchemin trempé|r. |cRXP_WARN_Ne prends pas la suite : elle part au marécage d'Âprefange|r
    .turnin 624 >>Rends Devinette de Cortello
    .isOnQuest 624
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Au sud, à l'entrée des Terres foudroyées, parle au |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .accept 2784 >>Accepte Perte d'honneur
    .target 7572
    .xp <45,1
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Écoute l'histoire du |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .complete 2784,1
    .turnin 2784 >>Rends Perte d'honneur
    .accept 2621 >>Accepte Le déshonoré
    .target 7572
    .isOnQuest 2784
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Écoute l'histoire du |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .complete 2784,1
    .accept 2621 >>Accepte Le déshonoré
    .target 7572
    .isQuestTurnedIn 2784
step
    .goto Swamp of Sorrows,47.79,54.94
    >>Retourne à Pierrêche. Parle au |cRXP_FRIENDLY_Commandant d'ordonnance Ruag|r
    .turnin 2621 >>Rends Le déshonoré
    .accept 2622 >>Accepte Les ordres disparus
    .target 7623
    .isOnQuest 2621
step
    .goto Swamp of Sorrows,47.79,54.94
    >>Retourne à Pierrêche. Parle au |cRXP_FRIENDLY_Commandant d'ordonnance Ruag|r
    .accept 2622 >>Accepte Les ordres disparus
    .target 7623
    .isQuestTurnedIn 2621
step
    .goto Swamp of Sorrows,44.97,57.37
    >>Parle à |cRXP_FRIENDLY_Bengor|r
    .turnin 2622 >>Rends Les ordres disparus
    .accept 2623 >>Accepte Le Parleur des marécages
    .target 7643
    .isOnQuest 2622
step
    .goto Swamp of Sorrows,44.97,57.37
    >>Parle à |cRXP_FRIENDLY_Bengor|r
    .accept 2623 >>Accepte Le Parleur des marécages
    .target 7643
    .isQuestTurnedIn 2622
step
    #label SOSFinCrocs
    .goto Swamp of Sorrows,55.50,47.00
    >>Finis les |cRXP_ENEMY_Crocilisques Dents-de-scie|r au nord-est de Pierrêche
    >>|cRXP_WARN_~34 kills|r
    .complete 698,1 --Flanc de Dents-de-scie non préparé (8)
    .mob 1082
step
    .goto Swamp of Sorrows,70.00,52.00
    >>Ramasse les |cRXP_PICK_Artefacts atal'ai|r autour du bassin des larmes, à l'est
    .complete 1424,1 --Artefact atal'ai (10)
step
    .goto Swamp of Sorrows,81.32,80.97
    >>Va au sud-est, sur la grève. Parle à |cRXP_FRIENDLY_Tok'Kar|r
    .turnin 698 >>Rends Petit bonus du soir
    .accept 699 >>Accepte Petit bonus du soir
    .target 5592
step
    .goto Swamp of Sorrows,79.50,97.50
    >>Tue les |cRXP_ENEMY_Mordeurs Dents-de-scie|r sur la côte sud pour leurs |cRXP_LOOT_Griffes|r. S'ils manquent, remonte la côte est (85,63)
    >>|cRXP_WARN_~28 kills|r
    .complete 699,1 --Griffe de Mordeur Dents-de-scie (6)
    .mob 1087
step
    .goto Swamp of Sorrows,81.32,80.97
    >>Retourne voir |cRXP_FRIENDLY_Tok'Kar|r
    .turnin 699 >>Rends Petit bonus du soir
    .accept 1422 >>Accepte Le danger venu des flots
    .target 5592
step
    .goto Swamp of Sorrows,83.76,80.41
    >>Parle à |cRXP_FRIENDLY_Katar|r
    .turnin 1422 >>Rends Le danger venu des flots
    .accept 1426 >>Accepte Le danger venu des flots
    .target 5593
step
    .goto Swamp of Sorrows,85.50,87.00
    >>Tue les |cRXP_ENEMY_Murlocs|r et les |cRXP_ENEMY_Cracheurs des marais|r sur la grève
    .complete 1426,1 --Murloc des marais (10)
    .complete 1426,2 --Cracheur des marais (10)
    .mob 747
    .mob 750
step
    .goto Swamp of Sorrows,63.00,84.00
    >>À l'ouest, au camp murloc, tue les |cRXP_ENEMY_Dévoreurs des marais|r. |cRXP_WARN_Évite les Parleurs des marécages (niveau 50) pour l'instant|r
    .complete 1426,3 --Dévoreur des marais (10)
    .complete 1426,2 --Cracheur des marais (10)
    .mob 751
    .mob 750
step
    .goto Swamp of Sorrows,83.76,80.41
    >>Retourne voir |cRXP_FRIENDLY_Katar|r
    .turnin 1426 >>Rends Le danger venu des flots
    .accept 1427 >>Accepte Le danger venu des flots
    .target 5593
step
    .goto Swamp of Sorrows,81.32,80.97
    >>Parle à |cRXP_FRIENDLY_Tok'Kar|r
    .turnin 1427 >>Rends Le danger venu des flots
    .target 5592
step
    .goto Swamp of Sorrows,83.76,80.41
    >>Parle à |cRXP_FRIENDLY_Katar|r
    .accept 1428 >>Accepte Le danger permanent
    .target 5593
step
    .goto Swamp of Sorrows,62.50,84.00
    >>Retourne au camp murloc à l'ouest. Tue les |cRXP_ENEMY_Cracheurs|r, |cRXP_ENEMY_Dévoreurs|r et |cRXP_ENEMY_Oracles des marais|r
    .complete 1428,1 --Cracheur des marais (10)
    .complete 1428,2 --Dévoreur des marais (10)
    .complete 1428,3 --Oracle des marais (10)
    .mob 750
    .mob 751
    .mob 752
step
    .goto Swamp of Sorrows,62.50,84.00
    >>Tue un |cRXP_ENEMY_Parleur des marécages|r et prends les |cRXP_LOOT_Ordres du chef de guerre|r. |cRXP_WARN_Niveau 50 : un à la fois|r
    .complete 2623,1 --Ordres du chef de guerre
    .mob 950
    .isOnQuest 2623
step
    .goto Swamp of Sorrows,83.76,80.41
    >>Retourne voir |cRXP_FRIENDLY_Katar|r
    .turnin 1428 >>Rends Le danger permanent
    .target 5593
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Retourne à Pierrêche (pierre de foyer si elle est prête). Parle à |cRXP_FRIENDLY_Fel'zerul|r
    .turnin 1424 >>Rends Le bassin des larmes
    .accept 1429 >>Accepte L'Exilé atal'ai. |cRXP_WARN_Garde-la : elle se rend dans les Hinterlands|r
    .target 1443
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Va au sud-ouest, à l'entrée des Terres foudroyées. Parle au |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .accept 2784 >>Accepte Perte d'honneur
    .target 7572
    .xp <45,1
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Écoute l'histoire du |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .complete 2784,1
    .turnin 2784 >>Rends Perte d'honneur
    .accept 2621 >>Accepte Le déshonoré
    .target 7572
    .isOnQuest 2784
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Écoute l'histoire du |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .complete 2784,1
    .accept 2621 >>Accepte Le déshonoré
    .target 7572
    .isQuestTurnedIn 2784
step
    .goto Swamp of Sorrows,47.79,54.94
    >>Retourne à Pierrêche. Parle au |cRXP_FRIENDLY_Commandant d'ordonnance Ruag|r
    .turnin 2621 >>Rends Le déshonoré
    .accept 2622 >>Accepte Les ordres disparus
    .target 7623
    .isOnQuest 2621
step
    .goto Swamp of Sorrows,47.79,54.94
    >>Retourne à Pierrêche. Parle au |cRXP_FRIENDLY_Commandant d'ordonnance Ruag|r
    .accept 2622 >>Accepte Les ordres disparus
    .target 7623
    .isQuestTurnedIn 2621
step
    .goto Swamp of Sorrows,44.97,57.37
    >>Parle à |cRXP_FRIENDLY_Bengor|r
    .turnin 2622 >>Rends Les ordres disparus
    .accept 2623 >>Accepte Le Parleur des marécages
    .target 7643
    .isOnQuest 2622
step
    .goto Swamp of Sorrows,44.97,57.37
    >>Parle à |cRXP_FRIENDLY_Bengor|r
    .accept 2623 >>Accepte Le Parleur des marécages
    .target 7643
    .isQuestTurnedIn 2622
step
    .goto Swamp of Sorrows,62.50,84.00
    >>Va au camp murloc au sud-est de Pierrêche. Tue un |cRXP_ENEMY_Parleur des marécages|r et prends les |cRXP_LOOT_Ordres du chef de guerre|r. |cRXP_WARN_Niveau 50 : un à la fois|r
    .complete 2623,1 --Ordres du chef de guerre
    .mob 950
    .isOnQuest 2623
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Rapporte les ordres au |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .turnin 2623 >>Rends Le Parleur des marécages
    .target 7572
    .isQuestComplete 2623

-- ===== Vers la Désolace =====
step
    #completewith SHArriveeShen
    .goto Moonglade,52.53,40.57,30 >>Lance |cRXP_WARN_Téléportation : Reflet-de-Lune|r et passe chez ton entraîneur, |cRXP_FRIENDLY_Loganaar|r. Vole ensuite aux Pitons-du-Tonnerre avec |cRXP_FRIENDLY_Bunthen Plainswind|r (44.3,45.9), réservé aux druides, puis vers le village de Shadowprey, en Désolace
    .isQuestAvailable 92914

-- ===== Shen'dralas : pylônes =====
step
    #completewith SHArriveeShen
    .fly Shadowprey Village >>Vole jusqu'au village de Shadowprey (Désolace)
    .isQuestAvailable 92914
step
    #completewith SHArriveeShen
    .goto Desolace,65.41,84.21,30 >>Longe le sud de la Désolace vers l'est jusqu'à |cRXP_FRIENDLY_Orgrul|r, au sud du village magram. |cRXP_WARN_Route non vérifiée en jeu : l'entrée de la vallée des Ossements est là d'après QuestieDB|r
    .zoneskip 2652
step
    #label SHArriveeShen
    .goto 2652,35.71,12.66,30 >>Entre dans Shen'dralas par la vallée des Ossements
step
    #completewith SHCoeurCristal
    .goto 2652,34.20,15.50,0
    >>Tue les |cRXP_ENEMY_Nécromanciens magram|r sur ta route : l'un d'eux peut lâcher un |cRXP_LOOT_Journal en lambeaux|r
    >>|cRXP_WARN_Utilise l'objet pour lancer la quête. Ne farme pas|r
    .collect 260347,1,93644,1 --Journal en lambeaux
    .accept 93644 >>Accepte Le journal en lambeaux
    .use 260347
    .mob 253272
step
    .goto 2652,43.66,34.36
    >>Clique sur le |cRXP_PICK_Pylône shen'dralar|r au sud de la vallée
    .accept 92914 >>Accepte D'étranges pylônes
step
    .goto 2652,72.76,23.11,15
    >>Va à l'est trouver l'autre pylône. |cRXP_WARN_Les Nécrobis sont élites 45 : contourne-les|r
    .complete 92914,1 --Pylône de l'est trouvé
step
    .goto 2652,35.17,46.61
    >>Va au sud-ouest voir |cRXP_FRIENDLY_Mordent Ombrégale|r. |cRXP_WARN_Des Protecteurs de pylône naissants (élites 43) rôdent autour de lui|r
    .turnin 92914 >>Rends D'étranges pylônes
    .accept 96010 >>Accepte Des fragments de pylône
    .turnin -93644 >>Rends Le journal en lambeaux
    .target 253471
step
    #completewith SHFragmentMagram
    .goto 2652,35.71,12.66,30 >>Remonte au nord par la vallée des Ossements et ressors en Désolace
step
    #label SHFragmentMagram
    .goto Desolace,68.00,78.90
    >>Au village magram, ramasse le |cRXP_LOOT_Fragment de pylône|r gardé par les centaures
    .complete 96010,1 --Fragment de pylône
step
    .goto Desolace,36.20,85.60
    >>Va à l'ouest jusqu'au village gelkis et ramasse l'|cRXP_LOOT_Éclat de pylône|r gardé par les centaures
    .complete 96010,2 --Éclat de pylône
step
    .goto Desolace,65.41,84.21,30 >>Retourne à l'est jusqu'à l'entrée de la vallée des Ossements, près d'|cRXP_FRIENDLY_Orgrul|r
step
    .goto 2652,35.17,46.61
    >>Retourne voir |cRXP_FRIENDLY_Mordent Ombrégale|r
    .turnin 96010 >>Rends Des fragments de pylône
    .accept 96018 >>Accepte Alimenter les pylônes
    .turnin -93644 >>Rends Le journal en lambeaux
    .target 253471
step
    .goto 2652,47.40,76.50,20 >>Va au sud jusqu'au temple de Shen'dralas
step
    .goto 2652,47.40,76.50,0
    .goto 2652,43.66,34.36,15,0
    .goto 2652,72.76,23.11,15,0
    >>Prends le |cRXP_PICK_Tamis à mana|r dans le temple, utilise-le pour recueillir les |cRXP_PICK_Cristaux de mana anciens|r, puis charge les pylônes (43,34 et 73,23)
    >>|cRXP_WARN_Emplacements absents de QuestieDB : suis le texte de la quête et la carte du jeu|r
    .complete 96018,1
step
    .goto 2652,35.17,46.61
    >>Retourne voir |cRXP_FRIENDLY_Mordent Ombrégale|r
    .turnin 96018 >>Rends Alimenter les pylônes
    .accept 93016 >>Accepte Une courte leçon d'histoire
    .turnin 93016 >>Rends Une courte leçon d'histoire
    .accept 93394 >>Accepte Rencontre avec le magistère
    .turnin -93644 >>Rends Le journal en lambeaux
    .target 253471

-- ===== Shen'dralas : temple et jardins =====
step
    .goto 2652,47.40,76.50
    >>Dans le temple, parle au |cRXP_FRIENDLY_Magistère Kirandis|r
    .turnin 93394 >>Rends Rencontre avec le magistère
    .target 254656
step
    .goto 2652,46.00,78.22
    >>Parle à l'|cRXP_FRIENDLY_Historien Biraxas|r
    .accept 99257 >>Accepte Un cœur de cristal
    .target 255486
step
    .goto 2652,42.00,79.02
    >>Parle à |cRXP_FRIENDLY_Vindael|r
    .accept 93450 >>Accepte Problèmes fantasmatiques
    .target 254717
step
    .goto 2652,42.00,79.02
    >>Fais passer l'épée inachevée de |cRXP_FRIENDLY_Vindael|r dans le monde des esprits et récupère la |cRXP_LOOT_Lame fantasmatique|r. |cRXP_WARN_Méthode absente de QuestieDB : suis le texte de la quête|r
    .complete 93450,1 --Lame fantasmatique
step
    .goto 2652,42.00,79.02
    >>Retourne voir |cRXP_FRIENDLY_Vindael|r
    .turnin 93450 >>Rends Problèmes fantasmatiques
    .accept 93546 >>Accepte Du minerai de fer spectral
    .target 254717
step
    .goto 2652,53.32,76.02
    >>Parle à |cRXP_FRIENDLY_Mithéra|r
    .accept 93341 >>Accepte Les jardins Lugubres
    .target 254578
step
    #completewith SHMinerai
    >>Mine les |cRXP_PICK_Gisements de fer spectral|r autour du temple, avec la pioche de Vindael
    .complete 93546,1 --Minerai de fer spectral (10)
    .use 259229
step
    .goto 2652,70.21,79.71
    >>À l'est, examine le |cRXP_PICK_Piédestal|r des jardins Lugubres
    .complete 93341,1 --Piédestal examiné
step
    .goto 2652,53.32,76.02
    >>Retourne voir |cRXP_FRIENDLY_Mithéra|r au temple
    .turnin 93341 >>Rends Les jardins Lugubres
    .accept 93362 >>Accepte Ce qu'ils ont fait à mes pivoines
    .accept 93594 >>Accepte Des nouvelles du jardin
    .target 254578
step
    .goto 2652,69.66,71.78
    >>Parle à |cRXP_FRIENDLY_Astrebois|r dans les jardins. |cRXP_WARN_Ne prends pas Pourriture et regret (Maraudon)|r
    .turnin 93594 >>Rends Des nouvelles du jardin
    .target 254674
step
    .goto 2652,63.30,67.00,30,0
    .goto 2652,59.00,76.00
    >>Tue les |cRXP_ENEMY_Soucis sadiques|r au nord des jardins, puis les |cRXP_ENEMY_Roses rebelles|r et les |cRXP_ENEMY_Tulipes terribles|r à l'ouest
    .complete 93362,1 --Rose rebelle
    .complete 93362,2 --Tulipe terrible
    .complete 93362,3 --Souci sadique
    .mob 254566
    .mob 254567
    .mob 254572
step
    #label SHPivoines
    .goto 2652,53.32,76.02
    >>Retourne voir |cRXP_FRIENDLY_Mithéra|r
    .turnin 93362 >>Rends Ce qu'ils ont fait à mes pivoines
    .target 254578
step
    #label SHMinerai
    .goto 2652,45.00,70.00
    >>Finis les |cRXP_PICK_Gisements de fer spectral|r au nord et à l'ouest du temple
    .complete 93546,1 --Minerai de fer spectral (10)
    .use 259229
step
    .goto 2652,42.00,79.02
    >>Retourne voir |cRXP_FRIENDLY_Vindael|r
    .turnin 93546 >>Rends Du minerai de fer spectral
    .accept 96060 >>Accepte Calmer les attentes
    .target 254717
step
    #completewith SHLiranne
    .goto 2652,47.70,52.50,0
    >>Un |cRXP_ENEMY_Rôdeur|r peut lâcher un |cRXP_LOOT_Collier partiellement digéré|r : utilise-le pour lancer la quête
    .collect 259461,1,93568,1 --Collier partiellement digéré
    .accept 93568 >>Accepte Un collier partiellement digéré
    .use 259461
    .mob 255207
step
    .goto 2652,47.70,52.50
    >>Au nord du temple, achève 8 |cRXP_ENEMY_Rôdeurs|r avec la |cRXP_LOOT_Lame fantasmatique|r
    .complete 96060,1 --Bête achevée (8)
    .use 271992
    .mob 255207
step
    #label SHCoeurCristal
    .goto 2652,46.40,38.60
    >>Plus au nord, tue les |cRXP_ENEMY_Protecteurs de pylône décrépits|r pour un |cRXP_LOOT_Cœur de cristal épuisé|r
    .complete 99257,1 --Cœur de cristal épuisé
    .mob 252711
step
    .goto 2652,35.17,46.61
    >>Si tu as le journal, rends-le à |cRXP_FRIENDLY_Mordent Ombrégale|r
    .turnin 93644 >>Rends Le journal en lambeaux
    .target 253471
    .isOnQuest 93644
step
    #label SHLiranne
    .goto 2652,47.50,65.60
    >>Si tu as le collier, parle à |cRXP_FRIENDLY_Liranne|r en redescendant vers le temple
    .turnin 93568 >>Rends Un collier partiellement digéré
    .target 255385
    .isOnQuest 93568
step
    .goto 2652,42.00,79.02
    >>Retourne voir |cRXP_FRIENDLY_Vindael|r
    .turnin 96060 >>Rends Calmer les attentes
    .target 254717
step
    .goto 2652,46.00,78.22
    >>Parle à l'|cRXP_FRIENDLY_Historien Biraxas|r
    .turnin 99257 >>Rends Un cœur de cristal
    .accept 99258 >>Accepte Le mana et ses manies
    .target 255486
step
    .goto 2652,48.50,64.50
    >>Jette le |cRXP_LOOT_Cœur de cristal épuisé|r dans une |cRXP_PICK_Faille de mana instable|r et tue le |cRXP_ENEMY_Protecteur de pylône naissant|r qui en sort. |cRXP_WARN_Élite 43 : en ours, garde tes soins, et passe-la si tu te sens juste. Faille absente de QuestieDB : cherche-la près des protecteurs naissants|r
    .complete 99258,1 --Protecteur de pylône naissant
    .use 286648
    .mob 276401
step
    .goto 2652,46.00,78.22
    >>Retourne voir l'|cRXP_FRIENDLY_Historien Biraxas|r
    .turnin 99258 >>Rends Le mana et ses manies
    .target 255486

-- ===== Tanaris : Gadgetzan et Bat-le-désert =====
step
    #completewith TANArriveeGadgetzan
    .goto Tanaris,51.60,25.44,40 >>Va à Gadgetzan, au nord de Tanaris. |cRXP_WARN_Par la route au sud du Désert de sel (Mille pointes), ou en bateau depuis le port gobelin des Rives Claires jusqu'au port au nord-est de Tanaris|r
step
    #label TANArriveeGadgetzan
    .goto Tanaris,51.60,25.44
    >>Parle à |cRXP_FRIENDLY_Bulkrek Ragefist|r
    .fp Gadgetzan >>Prends le point de vol de Gadgetzan
    .target 7824
step
    .goto Tanaris,52.51,27.91
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Fizzgrimble|r
    .home >>Fixe ta pierre de foyer à Gadgetzan
    .target 7733
step
    .goto Tanaris,50.21,27.48
    >>Parle au |cRXP_FRIENDLY_Grand Géomètre Fizzledowser|r
    .accept 992 >>Accepte Étude des eaux de Gadgetzan
    .target 7724
step
    .goto Tanaris,51.83,27.04
    >>Lis l'|cRXP_PICK_Affiche de recherche|r
    .accept 2781 >>Accepte ON RECHERCHE : Caliph Dard-de-scorpide
    .accept 2875 >>Accepte ON RECHERCHE : André Barbe-en-feu
step
    .goto Tanaris,51.12,27.88
    >>Parle à |cRXP_FRIENDLY_Quinn|r
    .accept 97534 >>Accepte Dans le cambouis
    .target 11756
step
    .goto Tanaris,52.46,28.51
    >>Parle à l'|cRXP_FRIENDLY_Ingénieur en chef Bilgewhizzle|r
    .turnin 243 >>Rends Sur le terrain
    .target 7407
    .isOnQuest 243
step
    .goto Tanaris,52.46,28.51
    >>Parle à l'|cRXP_FRIENDLY_Ingénieur en chef Bilgewhizzle|r
    .accept 379 >>Accepte Etancher cette soif
    .target 7407
    .isQuestTurnedIn 243
step
    .goto Tanaris,52.46,28.51
    >>Parle à l'|cRXP_FRIENDLY_Ingénieur en chef Bilgewhizzle|r
    .accept 1690 >>Accepte Châtier les Bat-le-désert
    .target 7407
step
    .goto Tanaris,52.49,28.45
    >>Parle à l'|cRXP_FRIENDLY_Opérateur du robinet Luglunket|r
    .accept 1707 >>Accepte Prime de la poche à eau
    .target 7408
step
    #completewith TANRobotOOX
    >>Si un mob lâche la |cRXP_LOOT_Balise de détresse OOX-17/TN|r, utilise-la pour lancer la quête
    .collect 8623,1,351,1
    .accept 351 >>Accepte Trouver OOX-17/TN !
    .use 8623
step
    #completewith TANRetourGadgetzan
    >>Ramasse les |cRXP_PICK_Déchets gnomes|r éparpillés autour de Gadgetzan pour les |cRXP_LOOT_Débris du désert|r
    .complete 97534,1 --Débris du désert (7)
step
    .goto Tanaris,39.00,29.00
    >>Utilise la |cRXP_LOOT_Fiole de sourcier vide|r au bord de la mare du guet de Tristesable. |cRXP_WARN_Trolls Furie-des-sables élites tout près : ne t'attarde pas|r
    .complete 992,1 --Fiole de sourcier pleine
    .use 8584
step
    .goto Tanaris,50.21,27.48
    >>Retourne voir le |cRXP_FRIENDLY_Grand Géomètre Fizzledowser|r
    .turnin 992 >>Rends Étude des eaux de Gadgetzan
    .accept 82 >>Accepte Enquête au Repaire nuisible
    .target 7724
step
    #completewith TANFinBatLeDesert
    >>Ramasse les |cRXP_LOOT_Outres de Bat-le-désert|r sur les Bat-le-désert
    .complete 1707,1 --Outre de Bat-le-désert (5)
step
    .goto Tanaris,63.40,29.80
    >>Tue les |cRXP_ENEMY_Bandits|r et |cRXP_ENEMY_Larrons Bat-le-désert|r à l'est de Gadgetzan
    .complete 1690,1 --Bandit Bat-le-désert
    .complete 1690,2 --Larron Bat-le-désert
    .mob 5618
    .mob 5616
step
    .goto Tanaris,52.46,28.51
    >>Retourne voir l'|cRXP_FRIENDLY_Ingénieur en chef Bilgewhizzle|r
    .turnin 1690 >>Rends Châtier les Bat-le-désert
    .accept 1691 >>Accepte Continuer à châtier les Bat-le-désert
    .target 7407
step
    .goto Tanaris,52.49,28.45
    >>Rends déjà les 5 outres à l'|cRXP_FRIENDLY_Opérateur du robinet Luglunket|r : les deux quêtes comptent les mêmes outres, le drop s'arrête à 5
    .turnin 1707 >>Rends Prime de la poche à eau
    .target 7408
    .isQuestComplete 1707

-- ===== Tanaris : pirates et camp sud =====
step
    .goto Tanaris,67.06,23.89
    >>Va au port gobelin au nord-est et parle au |cRXP_FRIENDLY_Chef de la sécurité Bilgewhizzle|r
    .accept 8366 >>Accepte Le racket des Mers du sud
    .accept 97530 >>Accepte Collecte chez les Cognedunes
    .target 7882
step
    .goto Tanaris,67.11,23.98
    >>Parle à |cRXP_FRIENDLY_Stoley|r
    .turnin 2872 >>Rends Les dettes de Stoley
    .target 7881
    .isOnQuest 2872
step
    .goto Tanaris,67.11,23.98
    >>Parle à |cRXP_FRIENDLY_Stoley|r
    .accept 2873 >>Accepte Chargement de Stoley
    .target 7881
step
    #completewith TANFinCrique
    >>Si un pirate lâche les |cRXP_LOOT_Horaires du navire|r, utilise-les pour lancer la quête
    .collect 9250,1,2876,1
    .accept 2876 >>Accepte Horaires des bateaux
    .use 9250
step
    #completewith TANFinCrique
    >>Tue les pirates des |cRXP_ENEMY_Mers du sud|r dans la crique
    .complete 8366,1 --Pirate des Mers du sud (10)
    .complete 8366,2 --Flibustier des Mers du sud (10)
    .complete 8366,3 --Portefaix des Mers du sud (10)
    .complete 8366,4 --Bretteur des Mers du sud (10)
step
    .goto Tanaris,72.15,46.80
    >>Prends la |cRXP_PICK_Cargaison volée|r sur le quai de la crique
    .complete 2873,1 --Chargement de Stoley
step
    .goto Tanaris,73.37,47.14
    >>Tue |cRXP_ENEMY_André Barbe-en-feu|r et prends sa |cRXP_LOOT_Tête|r
    .complete 2875,1 --Tête de Barbe-en-feu
    .mob 7883
step
    #label TANFinCrique
    .goto Tanaris,73.00,46.00
    >>Finis les pirates des |cRXP_ENEMY_Mers du sud|r. |cRXP_WARN_Garde les rendus du port pour la fin du guide : tu y repasses pour Collecte chez les Cognedunes|r
    .complete 8366,1 --Pirate des Mers du sud (10)
    .complete 8366,2 --Flibustier des Mers du sud (10)
    .complete 8366,3 --Portefaix des Mers du sud (10)
    .complete 8366,4 --Bretteur des Mers du sud (10)
    .mob 7855
    .mob 7856
    .mob 7857
    .mob 7858
step
    .goto Tanaris,60.80,37.00
    >>Remonte au nord-ouest de la crique jusqu'au camp sud des Bat-le-désert. Tue les |cRXP_ENEMY_Voleuses|r, |cRXP_ENEMY_Assassins|r et |cRXP_ENEMY_Mages de l'ombre Bat-le-désert|r
    .complete 1691,1 --Voleuse Bat-le-désert (8)
    .complete 1691,2 --Assassin Bat-le-désert (6)
    .complete 1691,3 --Mage de l'ombre Bat-le-désert (10)
    .mob 5615
    .mob 5623
    .mob 5617
step
    #label TANFinBatLeDesert
    .goto Tanaris,61.77,38.17
    >>Tue |cRXP_ENEMY_Caliph Dard-de-scorpide|r et prends sa |cRXP_LOOT_Tête|r
    .complete 2781,1 --Tête de Caliph Dard-de-scorpide
    .mob 7847
step
    .goto Tanaris,61.30,36.00
    >>Finis les |cRXP_LOOT_Outres de Bat-le-désert|r si besoin
    .complete 1707,1 --Outre de Bat-le-désert (5)
    .mob 5615
    .mob 5617
    .mob 5623
step
    .goto Tanaris,61.30,36.00
    >>Ramasse 5 |cRXP_LOOT_Outres|r pour Etancher cette soif. |cRXP_WARN_Si Prime de la poche à eau n'est pas encore rendue, rends-la d'abord : les deux quêtes comptent les mêmes outres|r
    .complete 379,1 --Outre de Bat-le-désert (5)
    .mob 5615
    .mob 5617
    .mob 5623
    .isOnQuest 379
step
    #label TANRetourGadgetzan
    .goto Tanaris,55.00,27.00
    >>Finis les |cRXP_PICK_Déchets gnomes|r en rentrant à Gadgetzan
    .complete 97534,1 --Débris du désert (7)
step
    .goto Tanaris,51.12,27.88
    >>Parle à |cRXP_FRIENDLY_Quinn|r
    .turnin 97534 >>Rends Dans le cambouis
    .target 11756
step
    .goto Tanaris,52.46,28.51
    >>Parle à l'|cRXP_FRIENDLY_Ingénieur en chef Bilgewhizzle|r
    .turnin 1691 >>Rends Continuer à châtier les Bat-le-désert
    .turnin 2781 >>Rends ON RECHERCHE : Caliph Dard-de-scorpide
    .target 7407
step
    .goto Tanaris,52.46,28.51
    >>Parle à l'|cRXP_FRIENDLY_Ingénieur en chef Bilgewhizzle|r. |cRXP_WARN_Ne prends pas la suite (minuterie, rendu à Undercity)|r
    .turnin 379 >>Rends Etancher cette soif
    .target 7407
    .isQuestComplete 379
step
    .goto Tanaris,52.49,28.45
    >>Parle à l'|cRXP_FRIENDLY_Opérateur du robinet Luglunket|r
    .turnin 1707 >>Rends Prime de la poche à eau
    .target 7408
    .isQuestComplete 1707

-- ===== Tanaris : Repaire nuisible, ogres, chardonniers =====
step
    .goto Tanaris,52.82,27.40
    >>Parle à |cRXP_FRIENDLY_Andi Lynn|r
    .accept 5863 >>Accepte La base des Cognedunes
    .target 11758
step
    .goto Tanaris,51.57,26.76
    >>Parle à |cRXP_FRIENDLY_Tran'rek|r
    .accept 3362 >>Accepte La vallée des Chardonniers
    .target 7876
    .xp <45,1
step
    .goto Tanaris,51.81,28.66
    >>Parle à |cRXP_FRIENDLY_Marin Noggenfogger|r
    .accept 2605 >>Accepte Le gobelin assoiffé
    .target 7564
step
    .goto Tanaris,42.99,41.29
    >>Au sud-ouest de Gadgetzan, parle au |cRXP_FRIENDLY_Totem étrange|r au pied du grand squelette
    .accept 95753 >>Accepte Le défi du loup du désert
    .target 222856
step
    .goto Tanaris,45.75,37.73
    >>Cours le long du squelette jusqu'à l'autre |cRXP_FRIENDLY_Totem étrange|r avant la fin du temps
    .turnin 95753 >>Rends Le défi du loup du désert
    .target 222857
step
    .goto Tanaris,33.40,44.70
    >>Dans le Repaire nuisible, tue les |cRXP_ENEMY_Centipaar|r pour leurs |cRXP_LOOT_Morceaux d'insecte|r. |cRXP_WARN_~13 kills sur ces trois types|r
    .complete 82,1 --Morceaux d'insecte Centipaar (5)
    .mob 5455
    .mob 5456
    .mob 5457
step
    .goto Tanaris,50.89,26.96
    >>Rentre à Gadgetzan et parle à l'|cRXP_FRIENDLY_Alchimiste Pestlezugg|r
    .turnin 82 >>Rends Enquête au Repaire nuisible
    .target 5594
step
    .goto Tanaris,50.21,27.48
    >>Parle au |cRXP_FRIENDLY_Grand Géomètre Fizzledowser|r
    .accept 10 >>Accepte La rédemption de Scrimshank
    .target 7724
step
    #completewith TANBracelet
    >>Les ogres |cRXP_ENEMY_Cognedunes|r peuvent lâcher le |cRXP_LOOT_Bracelet brillamment poli|r
    .complete 97530,1 --Bracelet brillamment poli
step
    .goto Tanaris,40.50,55.00
    >>Au sud-ouest, tue les |cRXP_ENEMY_Brutes|r et |cRXP_ENEMY_Massacreurs Cognedunes|r
    .complete 5863,1 --Brute Cognedune (10)
    .complete 5863,2 --Massacreur Cognedune (10)
    .mob 5474
    .mob 5472
step
    .goto Tanaris,41.50,57.81
    >>Tue |cRXP_ENEMY_Gor'marok le Ravageur|r
    .complete 5863,3 --Gor'marok le Ravageur
    .mob 12046
step
    #label TANBracelet
    .goto Tanaris,41.00,56.00
    >>Finis le |cRXP_LOOT_Bracelet brillamment poli|r sur les ogres
    .complete 97530,1 --Bracelet brillamment poli
    .mob 5471
    .mob 5472
    .mob 5473
    .mob 5474
    .mob 5475
step
    #completewith TANGlande
    >>Tue les |cRXP_ENEMY_Chardonniers collecteurs de rosée|r pour une |cRXP_LOOT_Glande de rosée remplie|r
    .complete 2605,1 --Glande de rosée remplie
    .mob 5481
step
    .goto Tanaris,29.30,65.50
    >>Tue les |cRXP_ENEMY_Chardonniers noueux|r et |cRXP_ENEMY_Chardonniers taille-racine|r
    .complete 3362,1 --Chardonnier noueux (8)
    .complete 3362,2 --Chardonnier taille-racine (8)
    .mob 5490
    .mob 5485
step
    #label TANGlande
    .goto Tanaris,29.20,65.50
    >>Finis la |cRXP_LOOT_Glande de rosée remplie|r sur les |cRXP_ENEMY_Collecteurs de rosée|r (~12 %)
    .complete 2605,1 --Glande de rosée remplie
    .mob 5481
step
    .goto Tanaris,55.96,71.17
    >>À l'est, dans le Gouffre béant des |cRXP_ENEMY_Hazzali|r, ramasse l'|cRXP_PICK_Equipement d'analyse de Scrimshank|r
    .complete 10,1 --Equipement d'analyse de Scrimshank
step
    #label TANRobotOOX
    .goto Tanaris,60.23,64.72
    >>Donne la balise au |cRXP_FRIENDLY_Robot guidé OOX-17/TN|r. |cRXP_WARN_N'accepte pas l'escorte (rendu à Baie-du-Butin)|r
    .turnin 351 >>Rends Trouver OOX-17/TN !
    .target 7784
    .isOnQuest 351
step
    .hs >>Utilise ta pierre de foyer vers Gadgetzan

-- ===== Tanaris : rendus et prises de Zul'Farrak =====
step
    .goto Tanaris,52.82,27.40
    >>Parle à |cRXP_FRIENDLY_Andi Lynn|r
    .turnin 5863 >>Rends La base des Cognedunes
    .target 11758
step
    .goto Tanaris,51.81,28.66
    >>Parle à |cRXP_FRIENDLY_Marin Noggenfogger|r
    .turnin 2605 >>Rends Le gobelin assoiffé
    .accept 2606 >>Accepte De bon goût
    .target 7564
step
    .goto Tanaris,51.57,26.76
    >>Parle à |cRXP_FRIENDLY_Tran'rek|r
    .turnin 3362 >>Rends La vallée des Chardonniers
    .target 7876
step
    .goto Tanaris,51.06,26.87
    >>Parle à |cRXP_FRIENDLY_Sprinkle|r. |cRXP_WARN_N'accepte pas la suite (ingrédient dans les Hinterlands)|r
    .turnin 2606 >>Rends De bon goût
    .target 7583
step
    .goto Tanaris,50.21,27.48
    >>Parle au |cRXP_FRIENDLY_Grand Géomètre Fizzledowser|r
    .turnin 10 >>Rends La rédemption de Scrimshank
    .accept 110 >>Accepte Analyse des morceaux d'insectes
    .target 7724
step
    .goto Tanaris,50.89,26.96
    >>Parle à l'|cRXP_FRIENDLY_Alchimiste Pestlezugg|r
    .turnin 110 >>Rends Analyse des morceaux d'insectes
    .accept 113 >>Accepte Analyse des morceaux d'insectes
    .target 5594
step
    .goto Tanaris,50.21,27.48
    >>Parle au |cRXP_FRIENDLY_Grand Géomètre Fizzledowser|r. |cRXP_WARN_L'ascension des silithides se rend à Orgrimmar (Zilzibin Drumlore) : garde-la pour ton prochain passage en ville|r
    .turnin 113 >>Rends Analyse des morceaux d'insectes
    .accept 32 >>Accepte L'ascension des silithides
    .target 7724
step
    .goto Tanaris,67.06,23.89
    >>Va au port gobelin et parle au |cRXP_FRIENDLY_Chef de la sécurité Bilgewhizzle|r
    .turnin 97530 >>Rends Collecte chez les Cognedunes
    .turnin 8366 >>Rends Le racket des Mers du sud
    .turnin 2875 >>Rends ON RECHERCHE : André Barbe-en-feu
    .target 7882
step
    .goto Tanaris,67.06,23.89
    >>Parle au |cRXP_FRIENDLY_Chef de la sécurité Bilgewhizzle|r
    .turnin 2876 >>Rends Horaires des bateaux
    .target 7882
    .isOnQuest 2876
step
    .goto Tanaris,67.11,23.98
    >>Parle à |cRXP_FRIENDLY_Stoley|r. |cRXP_WARN_N'accepte pas Livraison à MacKinley (Baie-du-Butin)|r
    .turnin 2873 >>Rends Chargement de Stoley
    .target 7881
step
    .goto Tanaris,52.46,28.51
    >>Parle à l'|cRXP_FRIENDLY_Ingénieur en chef Bilgewhizzle|r
    .accept 2768 >>Accepte Le bâtonnet divino-matic
    .target 7407
step
    .goto Tanaris,51.57,26.76
    >>Parle à |cRXP_FRIENDLY_Tran'rek|r
    .accept 2865 >>Accepte Les carapaces de Scarabées
    .target 7876
step
    .goto Tanaris,66.99,22.36
    >>Va à Port-Vapeur, sur la côte nord-est, et parle à |cRXP_FRIENDLY_Yeh'kinya|r. Il te donne la |cRXP_LOOT_Ronce de Yeh'kinya|r
    .accept 3520 >>Accepte Esprits de Hurleurs
    .target 8579

-- ===== Féralas : ogres et gnolls =====
step
    #completewith FEArriveeMojache
    .goto Feralas,75.45,44.36,40 >>Va au camp Mojache, à l'est de Féralas. Si tu n'as pas encore le vol, la route part de Mille pointes vers l'ouest. |cRXP_WARN_Contourne Thalanaar (89,46), avant-poste Alliance gardé|r
    .isQuestAvailable 2975
step
    #label FEArriveeMojache
    .goto Feralas,75.45,44.36
    >>Parle à |cRXP_FRIENDLY_Shyn|r
    .fp Camp Mojache >>Prends le point de vol du camp Mojache
    .target 8020
step
    .goto Feralas,75.70,44.31
    >>Parle à |cRXP_FRIENDLY_Orwin Gizzmick|r
    .accept 2987 >>Accepte Cobalt Gordunni
    .target 8021
step
    .goto Feralas,75.80,43.58
    >>Parle à |cRXP_FRIENDLY_Rok Orhan|r
    .turnin 2981 >>Rends Menace sur Feralas
    .target 7777
    .isOnQuest 2981
step
    .goto Feralas,75.80,43.58
    >>Parle à |cRXP_FRIENDLY_Rok Orhan|r
    .accept 2975 >>Accepte Les ogres de Feralas
    .target 7777
step
    .goto Feralas,74.91,42.46
    >>Parle à |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .accept 2862 >>Accepte La guerre avec les Griffebois
    .target 7875
step
    .goto Feralas,74.43,42.91
    >>Parle à |cRXP_FRIENDLY_Jangdor Swiftstrider|r
    .accept 2822 >>Accepte La marque de la qualité
    .target 7854
step
    .goto Feralas,74.42,43.36
    >>Parle au |cRXP_FRIENDLY_Sorcier-docteur Uzer'i|r
    .turnin 95033 >>Rends De l’autre côté
    .target 8115
    .isOnQuest 95033
step
    .goto Feralas,74.91,44.02
    >>Parle à |cRXP_FRIENDLY_Blaise Montgomery|r
    .accept 92878 >>Accepte Réduit au silence
    .target 11752
step
    .goto Feralas,67.72,39.16
    >>À l'ouest du camp, tue |cRXP_ENEMY_Namida Totem-sinistre|r et prends son |cRXP_LOOT_Sabot|r. Elle se promène entre 66,38 et 69,40. |cRXP_WARN_Élite 43 : en ours, garde tes soins, et passe-la si tu te sens juste|r
    .complete 92878,1 --Sabot de Namida
    .mob 222286
    .unitscan 222286
step
    .goto Feralas,72.60,37.00
    >>Au camp Griffebois au nord, tue les |cRXP_ENEMY_Bâtards|r, |cRXP_ENEMY_Trappeurs|r et |cRXP_ENEMY_Brutes Griffebois|r pour leurs |cRXP_LOOT_Crinières|r
    >>|cRXP_WARN_~22 kills|r
    .complete 2862,1 --Crinière de gnoll Griffebois (10)
    .mob 5249
    .mob 5251
    .mob 5253
step
    #completewith FEOgresNord
    >>Tue les |cRXP_ENEMY_Ogres|r, |cRXP_ENEMY_Ogres-mages|r et |cRXP_ENEMY_Brutes Gordunni|r de l'avant-poste
    .complete 2975,1 --Ogre Gordunni (10)
    .complete 2975,2 --Ogre-mage Gordunni (10)
    .complete 2975,3 --Brute Gordunni (5)
    .mob 5229
    .mob 5237
    .mob 5232
step
    .goto Feralas,75.10,29.70
    >>Ramasse le |cRXP_PICK_Parchemin Gordunni|r au sol dans l'avant-poste (aussi en 74.5,27.9 et 80.5,34.3)
    >>|cRXP_WARN_Utilise-le pour lancer la quête|r
    .collect 9370,1,2978,1 --Parchemin Gordunni
    .accept 2978 >>Accepte Le parchemin Gordunni
    .use 9370
step
    .goto Feralas,75.50,30.50
    >>Creuse les |cRXP_PICK_Monticules de poussière de Gordunni|r avec la |cRXP_LOOT_Pelle d'Orwin|r pour le |cRXP_LOOT_Cobalt|r. |cRXP_WARN_Une douzaine de monticules : attends la réapparition s'il le faut|r
    .complete 2987,1 --Cobalt Gordunni (12)
    .use 9466
step
    #label FEOgresNord
    .goto Feralas,75.50,30.50
    >>Finis les |cRXP_ENEMY_Ogres|r, |cRXP_ENEMY_Ogres-mages|r et |cRXP_ENEMY_Brutes Gordunni|r
    .complete 2975,1 --Ogre Gordunni (10)
    .complete 2975,2 --Ogre-mage Gordunni (10)
    .complete 2975,3 --Brute Gordunni (5)
    .mob 5229
    .mob 5237
    .mob 5232
step
    .goto Feralas,74.91,42.46
    >>Retourne au camp Mojache. Parle à |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .turnin 2862 >>Rends La guerre avec les Griffebois
    .accept 2863 >>Accepte Frappe sur les Alphas
    .target 7875
step
    .goto Feralas,75.80,43.58
    >>Parle à |cRXP_FRIENDLY_Rok Orhan|r
    .turnin 2975 >>Rends Les ogres de Feralas
    .turnin 2978 >>Rends Le parchemin Gordunni
    .accept 2980 >>Accepte Les ogres de Feralas
    .accept 2979 >>Accepte Sombre cérémonie
    .target 7777
step
    .goto Feralas,75.70,44.31
    >>Parle à |cRXP_FRIENDLY_Orwin Gizzmick|r
    .turnin 2987 >>Rends Cobalt Gordunni
    .target 8021
step
    .goto Feralas,74.91,44.02
    >>Parle à |cRXP_FRIENDLY_Blaise Montgomery|r
    .turnin 92878 >>Rends Réduit au silence
    .target 11752
step
    .goto Feralas,65.70,52.60
    >>|cRXP_WARN_Chrono d'une heure : va tout de suite au sud-ouest|r. Tue les |cRXP_ENEMY_Alphas Griffebois|r dans les camps gnolls (65,52 et 69-75,55)
    .complete 2863,1 --Alpha Griffebois (5)
    .mob 5258
step
    .goto Feralas,74.91,42.46
    >>Rentre tout de suite au camp. Parle à |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .turnin 2863 >>Rends Frappe sur les Alphas
    .accept 2902 >>Accepte Enquête chez les Griffebois
    .target 7875
step
    .goto Feralas,71.60,55.90
    >>Retourne au camp gnoll du sud et lis le |cRXP_PICK_Plan de bataille des Griffebois|r
    .turnin 2902 >>Rends Enquête chez les Griffebois
    .accept 2903 >>Accepte Les plans de bataille
step
    #completewith FEOgresSud
    >>Tue les |cRXP_ENEMY_Seigneurs-mages Gordunni|r pour l'|cRXP_LOOT_Orbe Gordunni|r. |cRXP_WARN_16 % de chance : ~7 kills|r
    .complete 2979,1 --Orbe Gordunni
    .mob 5239
step
    .goto Feralas,60.50,56.50
    >>À l'ouest, dans les ruines ogres, tue les |cRXP_ENEMY_Marteleurs|r et les |cRXP_ENEMY_Démonistes Gordunni|r
    .complete 2980,3 --Marteleur Gordunni (5)
    .complete 2980,2 --Démoniste Gordunni (10)
    .mob 5234
    .mob 5240
step
    #label FEOgresSud
    .goto Feralas,60.30,68.50
    >>Plus au sud, tue les |cRXP_ENEMY_Chamans|r, finis les |cRXP_ENEMY_Démonistes|r et les |cRXP_ENEMY_Seigneurs-mages Gordunni|r pour l'|cRXP_LOOT_Orbe|r
    .complete 2980,1 --Chaman Gordunni (10)
    .complete 2980,2 --Démoniste Gordunni (10)
    .complete 2979,1 --Orbe Gordunni
    .mob 5236
    .mob 5240
    .mob 5239
step
    .goto Feralas,52.50,57.50
    >>À l'ouest, tue les |cRXP_ENEMY_Yétis Griffe farouche|r pour leurs |cRXP_LOOT_Peaux épaisses|r
    .complete 2822,1 --Peau de yéti épaisse (10)
    .mob 5292
    .mob 5293
    .mob 5295
step
    .goto Feralas,74.91,42.46
    >>Retourne au camp Mojache. Parle à |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .turnin 2903 >>Rends Les plans de bataille
    .accept 7730 >>Accepte Infestation de Zukk'ash
    .accept 7731 >>Accepte Fouet-cuisant
    .target 7875
step
    .goto Feralas,74.43,42.91
    >>Parle à |cRXP_FRIENDLY_Jangdor Swiftstrider|r
    .turnin 2822 >>Rends La marque de la qualité
    .target 7854
step
    .goto Feralas,75.80,43.58
    >>Parle à |cRXP_FRIENDLY_Rok Orhan|r
    .turnin 2980 >>Rends Les ogres de Feralas
    .turnin 2979 >>Rends Sombre cérémonie
    .target 7777
step
    #completewith FERuche
    >>Tue les |cRXP_ENEMY_Ouvrières|r et |cRXP_ENEMY_Guêpes Zukk'ash|r pour leurs |cRXP_LOOT_Carapaces|r
    >>|cRXP_WARN_~22 kills|r
    .complete 7730,1 --Carapace de Zukk'ash (20)
    .mob 5246
    .mob 5245
step
    .goto Feralas,75.58,60.85
    >>Au fond de la ruche au sud, tue |cRXP_ENEMY_Fouet-cuisant|r et prends ses |cRXP_LOOT_Glandes|r
    .complete 7731,1 --Glandes de Fouet-cuisant
    .mob 14661
    .unitscan 14661
step
    #label FERuche
    .goto Feralas,72.50,60.50
    >>Finis les |cRXP_LOOT_Carapaces de Zukk'ash|r
    .complete 7730,1 --Carapace de Zukk'ash (20)
    .mob 5246
    .mob 5245
step
    .goto Feralas,74.91,42.46
    >>Retourne au camp Mojache. Parle à |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .turnin 7730 >>Rends Infestation de Zukk'ash
    .turnin 7731 >>Rends Fouet-cuisant
    .target 7875

-- ===== Féralas : yétis et hurleurs =====
step
    .goto Feralas,74.43,42.91
    >>Parle à |cRXP_FRIENDLY_Jangdor Swiftstrider|r
    .accept 7734 >>Accepte Qualité améliorée
    .target 7854
    .isQuestTurnedIn 2822
    .xp <46,1
step
    #completewith FERetourJangdor
    >>Si un yéti lâche une |cRXP_LOOT_Peau de yéti parfaite|r, utilise-la pour lancer la quête
    .collect 18972,1,7738,1 --Peau de yéti parfaite
    .accept 7738 >>Accepte Une peau de yéti parfaite
    .use 18972
    .isOnQuest 7734
step
    .goto Feralas,53.40,31.60
    >>Au nord-ouest, tue les |cRXP_ENEMY_Yétis Griffe féroce|r pour leurs |cRXP_LOOT_Peaux|r. |cRXP_WARN_Une quinzaine de yétis seulement : attends la réapparition s'il le faut|r
    .complete 7734,1 --Peau de yéti Griffe féroce (10)
    .mob 5296
    .mob 5297
    .mob 5299
    .isOnQuest 7734
step
    .goto Feralas,43.07,36.94
    >>Dans l'ouest de Féralas, tue des |cRXP_ENEMY_Hurleurs des vallées insoumis|r, utilise la |cRXP_LOOT_Ronce de Yeh'kinya|r sur leur cadavre et capture l'|cRXP_FRIENDLY_Esprit d'Hurleur|r qui apparaît
    .complete 3520,1 --Esprit d'Hurleur capturé (3)
    .use 10699
    .mob 5308
    .target 8612
    .isOnQuest 3520
step
    #label FERetourJangdor
    .goto Feralas,74.43,42.91
    >>Retourne au camp Mojache. Parle à |cRXP_FRIENDLY_Jangdor Swiftstrider|r
    .turnin 7734 >>Rends Qualité améliorée
    .turnin -7738 >>Rends Une peau de yéti parfaite
    .target 7854
    .isQuestComplete 7734

-- ===== Zul'Farrak =====
step
    .hs >>Utilise ta pierre de foyer pour Gadgetzan
    .isOnQuest 3520
step
    .goto Tanaris,66.99,22.36
    >>Retourne voir |cRXP_FRIENDLY_Yeh'kinya|r à Port-Vapeur
    .turnin 3520 >>Rends Esprits de Hurleurs
    .accept 3527 >>Accepte La prophétie de Mosh'aru
    .target 8579
step
    #sticky
    >>Tue les |cRXP_ENEMY_Scarabées|r, nombreux autour de Theka le Martyr, pour les |cRXP_LOOT_Carapaces de scarabée intactes|r
    >>|cRXP_WARN_~50 kills|r
    .complete 2865,1 --Carapace de scarabée intacte (5)
    .mob 7269
    .isOnQuest 2865
step
    #label ZFEntreeZF
    .goto Tanaris,38.69,20.20,20 >>Va à Zul'Farrak, au nord-ouest de Tanaris, et entre dans l'instance
    .isOnQuest 2768
    >>|cRXP_WARN_Inscris-toi en tank (ours) ou en soigneur : tu trouveras un groupe bien plus vite qu'en dégâts. Rien après 15 min ? Passe les étapes de l'instance, les rendus se sautent tout seuls|r
step
    >>Tue |cRXP_ENEMY_Theka le Martyr|r pour la |cRXP_LOOT_Première tablette Mosh'aru|r
    .complete 3527,1 --Première tablette Mosh'aru
    .mob 7272
    .isOnQuest 3527
step
    >>Ramasse aussi la |cRXP_LOOT_Deuxième tablette Mosh'aru|r sur l'|cRXP_ENEMY_Hydromancienne Velratha|r
    .complete 3527,2 --Deuxième tablette Mosh'aru
    .mob 7795
    .isOnQuest 3527
step
    >>Pyramide : tue le |cRXP_ENEMY_Bourreau Sandfury|r pour la |cRXP_LOOT_Clé du bourreau|r, ouvre la cage du |cRXP_FRIENDLY_Sergent Bly|r pour lancer l'événement des marches et tiens les vagues de trolls. A la fin, |cRXP_ENEMY_Bly|r et son équipe se retournent contre toi : tue-le pour le |cRXP_LOOT_Bâtonnet divino-matic|r
    .complete 2768,1 --Bâtonnet divino-matic
    .mob 7274
    .mob 7604
    .isOnQuest 2768
step
    +Termine par |cRXP_ENEMY_Chef Ukorz Scalpessable|r et |cRXP_ENEMY_Ruuzlu|r, derrière la pyramide. Finis les carapaces avant de sortir si tu le peux. Coche pour continuer
    .mob 7267
    .mob 7797
step
    .hs >>Utilise ta pierre de foyer pour Gadgetzan
    .isOnQuest 2768

-- ===== Zul'Farrak : rendus =====
step
    .goto Tanaris,52.46,28.51
    >>Parle à l'|cRXP_FRIENDLY_Ingénieur en chef Bilgewhizzle|r
    .turnin 2768 >>Rends Le bâtonnet divino-matic
    .target 7407
    .isQuestComplete 2768
step
    .goto Tanaris,51.57,26.76
    >>Parle à |cRXP_FRIENDLY_Tran'rek|r
    .turnin 2865 >>Rends Les carapaces de Scarabées
    .target 7876
    .isQuestComplete 2865
step
    .goto Tanaris,66.99,22.36
    >>Va à Port-Vapeur et parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3527 >>Rends La prophétie de Mosh'aru
    .target 8579
    .isQuestComplete 3527
step
    +|cRXP_WARN_Groupe encore motivé ? Refais Zul'Farrak une ou deux fois : c'est le meilleur donjon à répéter de cette tranche (16 000 à 31 000 xp par run, hors quêtes, dans nos relevés)|r. Coche pour continuer

-- ===== Orgrimmar, puis les Hinterlands =====
step
    #completewith HINArriveeRevantusk
    .goto Moonglade,52.53,40.57,30 >>Lance |cRXP_WARN_Téléportation : Reflet-de-Lune|r et passe chez ton entraîneur, |cRXP_FRIENDLY_Loganaar|r. Vole ensuite aux Pitons-du-Tonnerre avec |cRXP_FRIENDLY_Bunthen Plainswind|r (44.3,45.9), réservé aux druides, puis vers Orgrimmar
    .isQuestAvailable 7828
step
    .goto Orgrimmar,56.26,46.68
    >>Parle à |cRXP_FRIENDLY_Zilzibin Drumlore|r
    .turnin 32 >>Rends L'ascension des silithides
    .target 7010
    .isOnQuest 32
step
    #completewith HINArriveeRevantusk
    .goto The Hinterlands,81.70,81.76,40 >>Prends le zeppelin pour Undercity, vole à Moulin-de-Tarren et va au village des Revantusk, sur la côte est des Hinterlands. |cRXP_WARN_Route non vérifiée : à cheval depuis Moulin-de-Tarren par l'entrée ouest (contourne le Nid-de-l'Aigle, Alliance) ou depuis le Trépas-d'Orgrim|r
    .isQuestAvailable 7828
step
    #label HINArriveeRevantusk
    .goto The Hinterlands,81.70,81.76
    >>Parle à |cRXP_FRIENDLY_Gorkas|r
    .fp Revantusk Village >>Prends le point de vol du village des Revantusk
    .target 4314
step
    .goto The Hinterlands,78.14,81.38
    >>Parle à |cRXP_FRIENDLY_Lard|r, l'aubergiste
    .home >>Fixe ta pierre de foyer au village des Revantusk
    .accept 7840 >>Accepte Lard a perdu son déjeuner !
    .target 14731
step
    .goto The Hinterlands,80.33,81.54
    >>Parle à |cRXP_FRIENDLY_Katoom le pêcheur|r, sur le ponton
    .accept 7815 >>Accepte Les Gueules d'acier, l'ami !
    .accept 7816 >>Accepte Gammerita, l'ami !
    .target 14740
step
    .goto The Hinterlands,79.20,79.40
    >>Parle à |cRXP_FRIENDLY_Veneur Markhor|r et à |cRXP_FRIENDLY_Otho Moji'ko|r juste à côté
    .accept 7828 >>Accepte Traquer les traqueurs
    .accept 7829 >>Accepte Chasser les sauvages
    .accept 7830 >>Accepte Venger les victimes
    .accept 7841 >>Accepte Un message pour les Wildhammer
    .target 14741
    .target 14738
step
    .goto The Hinterlands,77.23,80.13
    >>Parle au |cRXP_FRIENDLY_Forgeron Slagtree|r
    .accept 7839 >>Accepte Les voyous Vilebranch
    .target 14737
step
    .goto The Hinterlands,77.95,77.83
    >>Parle à |cRXP_FRIENDLY_Qujo|r
    .accept 98203 >>Accepte Féticheur Ti'ik
    .target 270780
    .xp <45,1
step
    #completewith HINOutilsSlagtree
    >>Tue les |cRXP_ENEMY_Traqueurs Crins-d'argent|r, les |cRXP_ENEMY_Chouettards sauvages|r et un |cRXP_ENEMY_Seigneur du ciel Bec-rasoir|r pour sa |cRXP_LOOT_Plume|r en chemin
    .complete 7828,1 --Traqueur Crins-d'argent (10)
    .complete 7829,1 --Chouettard sauvage (20)
    .complete 7830,1 --Plume de Seigneur du ciel
    .mob 2926
    .mob 2929
    .mob 2659
step
    .goto The Hinterlands,66.40,44.80
    >>Cherche les |cRXP_PICK_Outils perdus de Slagtree|r au temple de Shaol'watha. |cRXP_WARN_Un seul emplacement est actif : sinon regarde en 71.0,48.6, 72.6,52.9, puis à Roche-Rôdeuse (57.4,42.6) et Agol'watha (53.3,38.8)|r
    .complete 7839,1 --Outils perdus de Slagtree
step
    #label HINOutilsSlagtree
    .goto The Hinterlands,57.40,42.60,30
    >>Si les outils n'étaient pas à Shaol'watha, cherche-les à Roche-Rôdeuse puis à Agol'watha (53.3,38.8)
    .complete 7839,1 --Outils perdus de Slagtree
step
    .goto The Hinterlands,58.00,50.00
    >>Finis les |cRXP_ENEMY_Chouettards sauvages|r, les |cRXP_ENEMY_Traqueurs Crins-d'argent|r et la |cRXP_LOOT_Plume de Seigneur du ciel|r
    .complete 7828,1 --Traqueur Crins-d'argent (10)
    .complete 7829,1 --Chouettard sauvage (20)
    .complete 7830,1 --Plume de Seigneur du ciel
    .mob 2926
    .mob 2929
    .mob 2659
step
    .goto The Hinterlands,48.50,60.00
    >>Tue les |cRXP_ENEMY_Hurleurs Crins-d'argent|r, dispersés entre ici et l'ouest (41-52,46-67)
    .complete 7828,2 --Hurleur Crins-d'argent (10)
    .mob 2925
step
    .goto The Hinterlands,32.00,45.50
    >>Tue les elfes du |cRXP_ENEMY_Haut-val|r autour du pavillon de Quel'Danil. |cRXP_WARN_~60 kills|r
    .complete 7841,1 --Eclaireur du Haut-val (15)
    .complete 7841,2 --Estafette du Haut-val (15)
    .complete 7841,3 --Forestier du Haut-val (15)
    .complete 7841,4 --Tireur d'élite du Haut-val (15)
    .mob 2692
    .mob 2691
    .mob 2694
    .mob 2693
step
    .goto The Hinterlands,30.73,46.90
    >>Parle à |cRXP_FRIENDLY_Rin'ji|r, prisonnier dans le pavillon, pour lancer l'escorte
    .accept 2742 >>Accepte Rin'ji est pris au piège !
    .target 7780
step
    .goto The Hinterlands,34.58,56.33
    >>Escorte |cRXP_FRIENDLY_Rin'ji|r hors du pavillon. Tue les elfes qui l'attaquent
    .complete 2742,1
step
    .goto The Hinterlands,26.71,48.59
    >>Parle à |cRXP_FRIENDLY_Gilveradin Sunchaser|r
    .turnin 650 >>Rends La récupération de Houle
    .target 7801
    .isOnQuest 650
step
    .goto The Hinterlands,26.71,48.59
    >>Parle à |cRXP_FRIENDLY_Gilveradin Sunchaser|r
    .accept 77 >>Accepte Une situation délicate
    .target 7801
    .isQuestTurnedIn 650
step
    .goto The Hinterlands,26.00,65.50
    >>Entre dans la grotte à l'ouest de Hiri'watha. Tue le |cRXP_ENEMY_Féticheur Ti'ik|r et prends sa |cRXP_LOOT_Tête|r
    .complete 98203,1 --Tête de Ti'ik
    .mob 270772
step
    .goto The Hinterlands,33.75,75.21
    >>Parle à l'|cRXP_FRIENDLY_Exilé atal'ai|r
    .turnin 1429 >>Rends L'Exilé atal'ai
    .target 5598
    .isOnQuest 1429
step
    .hs >>Utilise ta pierre de foyer vers le village des Revantusk (sinon rentre à cheval)
step
    .goto The Hinterlands,79.20,79.40
    >>Parle au |cRXP_FRIENDLY_Veneur Markhor|r et à |cRXP_FRIENDLY_Otho Moji'ko|r
    .turnin 7828 >>Rends Traquer les traqueurs
    .turnin 7829 >>Rends Chasser les sauvages
    .turnin 7830 >>Rends Venger les victimes
    .turnin 7841 >>Rends Un message pour les Wildhammer
    .accept 7842 >>Accepte Encore un message pour les Wildhammer
    .target 14741
    .target 14738
step
    .goto The Hinterlands,77.23,80.13
    >>Parle au |cRXP_FRIENDLY_Forgeron Slagtree|r
    .turnin 7839 >>Rends Les voyous Vilebranch
    .target 14737
step
    .goto The Hinterlands,77.95,77.83
    >>Parle à |cRXP_FRIENDLY_Qujo|r
    .turnin 98203 >>Rends Féticheur Ti'ik
    .target 270780

-- ===== Hinterlands : côte et Nid-de-l'Aigle =====
step
    #completewith HINIleLard
    >>Tue les |cRXP_ENEMY_Gueules d'acier des mers|r le long de la côte
    .complete 7815,1 --Gueule d'acier des mers (15)
    .mob 2505
step
    .goto The Hinterlands,80.40,58.23
    >>Tue |cRXP_ENEMY_Gammerita|r au milieu des tortues et prends le |cRXP_LOOT_Meilleur appât de Katoom|r. |cRXP_WARN_Élite 48 : en ours, garde tes soins, et passe-la si tu te sens juste|r
    .complete 7816,1 --Le meilleur appât de Katoom
    .mob 7977
    .unitscan 7977
step
    .goto The Hinterlands,86.30,59.01
    >>Clique sur le |cRXP_PICK_Secret de Rin'ji|r, sur la falaise au bord de la mer
    .turnin 2742 >>Rends Rin'ji est pris au piège !
step
    #label HINIleLard
    .goto The Hinterlands,84.47,41.22
    >>Va sur l'île au nord et ouvre le |cRXP_PICK_Panier de pique-nique de Lard|r. |cRXP_WARN_Un Kidnappeur Vilebranch rôde à côté|r
    .complete 7840,1 --Repas de Lard
    .mob 14748
step
    .goto The Hinterlands,83.00,48.00
    >>Finis les |cRXP_ENEMY_Gueules d'acier des mers|r
    .complete 7815,1 --Gueule d'acier des mers (15)
    .mob 2505
step
    #completewith HINPlumes
    .goto The Hinterlands,58.50,41.00,0
    >>Si tu as la quête, ramasse le |cRXP_LOOT_Houle au miel|r dans les |cRXP_PICK_Caisses de ravitaillement de la Horde|r à Roche-Rôdeuse (et 46,39). |cRXP_WARN_10 caisses seulement : attends qu'elles réapparaissent|r
    .complete 77,1 --Houle au miel des Hinterlands (10)
    .isOnQuest 77
step
    #label HINPlumes
    .goto The Hinterlands,60.00,50.00
    >>Tue les |cRXP_ENEMY_Seigneurs du ciel Bec-rasoir|r pour leurs |cRXP_LOOT_Longues plumes élégantes|r. |cRXP_WARN_~28 kills|r
    .complete 7842,1 --Longue plume élégante (10)
    .mob 2659
step
    .goto The Hinterlands,58.50,41.00
    >>Finis les |cRXP_PICK_Caisses de ravitaillement de la Horde|r
    .complete 77,1 --Houle au miel des Hinterlands (10)
    .isOnQuest 77
step
    .goto The Hinterlands,80.33,81.54
    >>Retourne voir |cRXP_FRIENDLY_Katoom le pêcheur|r
    .turnin 7815 >>Rends Les Gueules d'acier, l'ami !
    .turnin 7816 >>Rends Gammerita, l'ami !
    .target 14740
step
    .goto The Hinterlands,78.14,81.38
    >>Parle à |cRXP_FRIENDLY_Lard|r
    .turnin 7840 >>Rends Lard a perdu son déjeuner !
    .target 14731
step
    .goto The Hinterlands,79.38,79.08
    >>Parle à |cRXP_FRIENDLY_Otho Moji'ko|r
    .turnin 7842 >>Rends Encore un message pour les Wildhammer
    .accept 7843 >>Accepte Le message final pour les Wildhammer
    .target 14738
step
    .goto The Hinterlands,26.71,48.59
    >>En route vers l'ouest, parle à |cRXP_FRIENDLY_Gilveradin Sunchaser|r
    .turnin 77 >>Rends Une situation délicate
    .target 7801
    .isQuestComplete 77
step
    .goto The Hinterlands,14.34,48.07
    >>Entre au Nid-de-l'Aigle et pose le |cRXP_LOOT_Message final|r près du puits au centre du village, puis ressors vite. |cRXP_WARN_Sentinelles Wildhammer niveau 55 (Alliance) : entre et sors en Rôder, par derrière les maisons|r
    .complete 7843,1
    .use 19036
step
    .hs >>Utilise ta pierre de foyer vers le village des Revantusk si elle est prête, sinon rentre à cheval
step
    .goto The Hinterlands,79.38,79.08
    >>Parle à |cRXP_FRIENDLY_Otho Moji'ko|r
    .turnin 7843 >>Rends Le message final pour les Wildhammer
    .target 14738

-- ===== Gorge des Vents brûlants : prises =====
step
    #completewith SGArriveeThorium
    .goto Searing Gorge,34.84,30.87,40 >>Va à la Halte du Thorium, au nord-ouest de la Gorge des Vents brûlants. |cRXP_WARN_Accès non vérifié en jeu : vol depuis Kargath si tu as déjà le point de vol, sinon par le Mont Rochenoire depuis les Steppes ardentes|r
    .isQuestAvailable 7728
step
    #label SGArriveeThorium
    .goto Searing Gorge,34.84,30.87
    >>Parle à |cRXP_FRIENDLY_Grisha|r
    .fp Thorium Point >>Prends le point de vol de la Halte du Thorium
    .target 3305
step
    .goto Searing Gorge,37.65,26.47
    >>Lis le |cRXP_PICK_panneau On recherche/Disparu/Trouvé & Perdu|r
    .accept 7728 >>Accepte OBJETS VOLES : Tuyère et longue-vue
    .accept 7729 >>Accepte OFFRE D'EMPLOI : Réduire la concurrence
    .xp <45,1
step
    .goto Searing Gorge,38.58,27.81
    >>Parle à |cRXP_FRIENDLY_Hansel Heavyhands|r
    .accept 7723 >>Accepte Maudits gros doigts
    .accept 7724 >>Accepte Une menace incandescente
    .accept 7727 >>Accepte Incendosaures ? N'importosaures, plutôt
    .target 14627
    .xp <45,1
step
    #completewith SGToilettes
    >>Les nains Sombrefer peuvent lâcher la |cRXP_LOOT_Clé des toilettes de Crasseboue|r : utilise-la pour lancer la quête
    .collect 11818,1,4451,1 --Clé des toilettes de Crasseboue
    .accept 4451 >>Accepte La Clé de la liberté
    .use 11818
step
    #completewith SGConcurrence
    >>Tue les |cRXP_ENEMY_Esclavagistes Sombrefer|r et |cRXP_ENEMY_Sous-chefs Sombrefer|r que tu croises
    .complete 7729,1 --Sous-chef Sombrefer (15)
    .complete 7729,2 --Esclavagiste Sombrefer (15)
    .mob 5846
    .mob 5844
step
    #completewith SGGolemsSud
    >>Tue les |cRXP_ENEMY_Golems de guerre lourds|r que tu croises
    .complete 7723,1 --Golem de guerre lourd (20)
    .mob 5854

-- ===== Gorge : Velarok et le Chaudron =====
step
    .goto Searing Gorge,39.06,38.99
    >>Parle à |cRXP_FRIENDLY_Velarok Lamevent|r, au sud de la Halte
    .accept 3441 >>Accepte Châtiment divin
    .target 8479
step
    .goto Searing Gorge,39.06,38.99
    >>Écoute l'histoire de |cRXP_FRIENDLY_Velarok Lamevent|r
    .complete 3441,1
    .target 8479
step
    .goto Searing Gorge,39.06,38.99
    >>Parle à |cRXP_FRIENDLY_Velarok Lamevent|r
    .turnin 3441 >>Rends Châtiment divin
    .accept 3442 >>Accepte La flamme parfaite
    .target 8479
step
    #label SGFlammeParfaite
    .goto Searing Gorge,38.67,41.39,40,0
    .goto Searing Gorge,41.66,41.39,40,0
    .goto Searing Gorge,45.80,41.61,40,0
    .goto Searing Gorge,48.03,49.44,40,0
    .goto Searing Gorge,52.24,50.37,40,0
    .goto Searing Gorge,55.58,46.90,40,0
    .goto Searing Gorge,51.83,45.69
    >>Tue les |cRXP_ENEMY_Golems de guerre lourds|r pour l'|cRXP_LOOT_Huile de golem|r et les |cRXP_ENEMY_Élémentaires|r pour les |cRXP_LOOT_Coeurs des flammes|r
    >>|cRXP_WARN_~20 élémentaires et ~25 golems. Les élémentaires de magma lâchent les deux|r
    .complete 3442,1 --Coeur des flammes (4)
    .complete 3442,2 --Huile de golem (4)
    .mob 5854
    .mob 5855
    .mob 5850
step
    .goto Searing Gorge,39.06,38.99
    >>Retourne voir |cRXP_FRIENDLY_Velarok Lamevent|r
    .turnin 3442 >>Rends La flamme parfaite
    .accept 3443 >>Accepte Forger le manche
    .target 8479
step
    #completewith SGDagues
    >>Tue les |cRXP_ENEMY_Esclaves ouvriers|r et les nains Sombrefer pour les |cRXP_LOOT_Dagues plaquées en thorium|r
    >>|cRXP_WARN_~35 esclaves ouvriers, ou ~75 nains. QuestieDB marque les esclaves amicaux : s'ils ne sont pas attaquables, tue les Esclavagistes et Sous-chefs|r
    .complete 3443,1 --Dague plaquée en thorium (8)
    .mob 5843
    .mob 5844
    .mob 5846
step
    .goto Searing Gorge,49.88,39.01,30,0
    .goto Searing Gorge,51.24,33.71,30,0
    .goto Searing Gorge,51.15,29.25,30,0
    .goto Searing Gorge,48.46,26.48,30,0
    .goto Searing Gorge,45.15,21.49
    >>Tue les |cRXP_ENEMY_Incendosaures|r dans les bassins de lave de la fosse
    .complete 7727,1 --Incendosaure (20)
    .mob 9318
step
    #label SGDagues
    .goto Searing Gorge,43.04,28.29,40,0
    .goto Searing Gorge,42.60,31.57,40,0
    .goto Searing Gorge,44.57,35.47,40,0
    .goto Searing Gorge,40.64,39.17,40,0
    .goto Searing Gorge,36.72,31.62
    >>Finis les |cRXP_LOOT_Dagues plaquées en thorium|r sur les |cRXP_ENEMY_Esclaves ouvriers|r et les nains autour du Chaudron
    .complete 3443,1 --Dague plaquée en thorium (8)
    .mob 5843
    .mob 5844
    .mob 5846
step
    .goto Searing Gorge,39.06,38.99
    >>Retourne voir |cRXP_FRIENDLY_Velarok Lamevent|r
    .turnin 3443 >>Rends Forger le manche
    .accept 3452 >>Accepte L'enveloppe de la flamme
    .target 8479

-- ===== Gorge : ouest, tours du sud et toilettes =====
step
    #completewith SGAraignees
    >>Tue les |cRXP_ENEMY_Araignées de lave incendiaires|r que tu croises
    .complete 7724,1 --Araignée de lave incendiaire (20)
    .mob 5858
step
    .goto Searing Gorge,23.54,39.39,30,0
    .goto Searing Gorge,19.65,38.60,30,0
    .goto Searing Gorge,21.63,36.30,30,0
    .goto Searing Gorge,24.06,34.16
    >>Tue les membres du |cRXP_ENEMY_Crépuscule|r du camp de l'ouest pour un |cRXP_LOOT_Symbole de Ragnaros|r
    >>|cRXP_WARN_Élites 47 à 50 en groupes : tire-les un par un depuis le bord, soigne-toi entre deux (~8 kills)|r
    .complete 3452,1 --Symbole de Ragnaros
    .mob 5860
    .mob 5861
    .mob 5862
step
    #label SGAraignees
    .goto Searing Gorge,27.12,37.34,40,0
    .goto Searing Gorge,29.49,43.82,40,0
    .goto Searing Gorge,27.17,48.55,40,0
    .goto Searing Gorge,26.25,51.03,40,0
    .goto Searing Gorge,29.56,56.52,40,0
    .goto Searing Gorge,31.10,61.43
    >>Finis les |cRXP_ENEMY_Araignées de lave incendiaires|r sur les plateaux de l'ouest
    .complete 7724,1 --Araignée de lave incendiaire (20)
    .mob 5858
step
    .goto Searing Gorge,39.06,38.99
    >>Retourne voir |cRXP_FRIENDLY_Velarok Lamevent|r
    .turnin 3452 >>Rends L'enveloppe de la flamme
    .accept 3453 >>Accepte La Torche de vindicte
    .target 8479
step
    .goto Searing Gorge,39.06,38.99
    >>Attends que |cRXP_FRIENDLY_Velarok Lamevent|r finisse la torche
    .complete 3453,1
    .target 8479
step
    .goto Searing Gorge,39.06,38.99
    >>Parle à |cRXP_FRIENDLY_Velarok Lamevent|r
    .turnin 3453 >>Rends La Torche de vindicte
    .accept 3454 >>Accepte La Torche de vindicte
    .target 8479
step
    .goto Searing Gorge,39.06,39.07
    >>Prends la |cRXP_PICK_Torche de vindicte|r posée à côté de lui
    .turnin 3454 >>Rends La Torche de vindicte
step
    .goto Searing Gorge,39.06,38.99
    >>Parle à |cRXP_FRIENDLY_Velarok Lamevent|r
    .accept 3462 >>Accepte L'écuyer Maltrake
    .target 8479
step
    .goto Searing Gorge,39.17,39.00
    >>Parle à l'|cRXP_FRIENDLY_Ecuyer Maltrake|r
    .turnin 3462 >>Rends L'écuyer Maltrake
    .accept 3463 >>Accepte Allumer le feu !
    .target 8509
step
    #completewith SGTours
    >>Tue les |cRXP_ENEMY_Forge-vapeurs Sombrefer|r pour la |cRXP_LOOT_Tuyère de forge|r et les |cRXP_ENEMY_Guetteurs Sombrefer|r pour la |cRXP_LOOT_Longue-vue|r
    .complete 7728,1 --Tuyère de forge
    .complete 7728,2 --Longue-vue de guetteur
    .mob 5840
    .mob 8566
step
    .goto Searing Gorge,38.15,51.36,30,0
    .goto Searing Gorge,40.01,48.33,30,0
    .goto Searing Gorge,42.98,51.68
    >>Tue les |cRXP_ENEMY_Forge-vapeurs Sombrefer|r pour la |cRXP_LOOT_Tuyère de forge|r
    >>|cRXP_WARN_~6 kills|r
    .complete 7728,1 --Tuyère de forge
    .mob 5840
step
    #label SGConcurrence
    .goto Searing Gorge,40.52,51.14,30,0
    .goto Searing Gorge,41.22,53.04,30,0
    .goto Searing Gorge,39.88,54.47
    >>Finis les |cRXP_ENEMY_Esclavagistes|r et |cRXP_ENEMY_Sous-chefs Sombrefer|r du sud
    .complete 7729,1 --Sous-chef Sombrefer (15)
    .complete 7729,2 --Esclavagiste Sombrefer (15)
    .mob 5846
    .mob 5844
step
    .goto Searing Gorge,33.30,54.48
    >>Entre dans la tour de guet et utilise la |cRXP_LOOT_Torche de vindicte|r sur le |cRXP_PICK_Brasero de sentinelle|r
    >>|cRXP_WARN_Des Sentinelles Sombrefer élites gardent les tours|r
    .complete 3463,4 --Tour nord en feu
    .use 10515
step
    .goto Searing Gorge,35.67,60.68
    >>Brûle le |cRXP_PICK_Brasero de sentinelle|r de la tour suivante
    .complete 3463,1 --Tour ouest en feu
    .use 10515
step
    #label SGGolemsSud
    .goto Searing Gorge,37.17,62.03,30,0
    .goto Searing Gorge,41.64,63.42,30,0
    .goto Searing Gorge,44.85,63.76
    >>Finis les |cRXP_ENEMY_Golems de guerre lourds|r autour des tours du sud
    .complete 7723,1 --Golem de guerre lourd (20)
    .mob 5854
step
    .goto Searing Gorge,44.03,60.91
    >>Brûle le |cRXP_PICK_Brasero de sentinelle|r de la tour sud
    .complete 3463,2 --Tour sud en feu
    .use 10515
step
    .goto Searing Gorge,50.07,54.74
    >>Brûle le |cRXP_PICK_Brasero de sentinelle|r de la tour est
    .complete 3463,3 --Tour est en feu
    .use 10515
step
    #label SGTours
    .goto Searing Gorge,49.78,55.97,30,0
    .goto Searing Gorge,52.91,58.79,30,0
    .goto Searing Gorge,42.72,62.57
    >>Finis la |cRXP_LOOT_Longue-vue de guetteur|r sur les |cRXP_ENEMY_Guetteurs Sombrefer|r
    >>|cRXP_WARN_~7 kills|r
    .complete 7728,2 --Longue-vue de guetteur
    .mob 8566
step
    #label SGToilettes
    .goto Searing Gorge,65.59,62.17
    >>Clique sur les |cRXP_PICK_Toilettes en bois|r du site de fouilles de Crasseboue
    >>|cRXP_WARN_Il faut 15 Étoffes de soie (aucun vendeur). Sans elles, saute cette quête|r
    .accept 4449 >>Accepte Piégé !
    .turnin -4451 >>Rends La Clé de la liberté
step
    .goto Searing Gorge,62.76,62.27,20,0
    .goto Searing Gorge,63.90,60.39,20,0
    .goto Searing Gorge,63.06,59.56
    >>Tue les |cRXP_ENEMY_Géologues Sombrefer|r autour du site de fouilles
    .complete 4449,1 --Géologue Sombrefer (8)
    .complete 4449,2 --Etoffe de soie (15)
    .mob 5839
    .isOnQuest 4449
step
    .goto Searing Gorge,65.59,62.17
    >>Retourne aux |cRXP_PICK_Toilettes en bois|r
    .turnin 4449 >>Rends Piégé !
    .isQuestComplete 4449

-- ===== Gorge : rendus =====
step
    .goto Searing Gorge,39.17,39.00
    >>Retourne voir l'|cRXP_FRIENDLY_Ecuyer Maltrake|r, à côté de Velarok
    .turnin 3463 >>Rends Allumer le feu !
    .target 8509
step
    .goto Searing Gorge,38.85,38.99
    >>Ouvre le |cRXP_PICK_Trésor du Vol noir|r
    .accept 3481 >>Accepte Bibelots...
    .turnin 3481 >>Rends Bibelots...
step
    .goto Searing Gorge,38.58,27.81
    >>Parle à |cRXP_FRIENDLY_Hansel Heavyhands|r
    .turnin 7723 >>Rends Maudits gros doigts
    .turnin 7724 >>Rends Une menace incandescente
    .turnin 7727 >>Rends Incendosaures ? N'importosaures, plutôt
    .target 14627
step
    .goto Searing Gorge,38.97,27.51
    >>Parle au |cRXP_FRIENDLY_Sous-chef Scrange|r
    .turnin 7728 >>Rends OBJETS VOLES : Tuyère et longue-vue
    .turnin 7729 >>Rends OFFRE D'EMPLOI : Réduire la concurrence
    .target 14626
step
    #label FinDruide1
    +|cRXP_WARN_Suite : partie 2, qui commence à Azshara. Téléportation : Reflet-de-Lune pour ton entraîneur, puis vole vers Orgrimmar et Valormok|r. Coche pour continuer
]])
