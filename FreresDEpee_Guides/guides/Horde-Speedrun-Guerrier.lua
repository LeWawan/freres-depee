if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : route speedrun 51-55 en solo, Horde, guerrier Armes.
-- Assemblé à partir des guides de région Azshara, Un'Goro, Gangrebois, Maleterres de l'ouest
-- et Berceau-de-l'Hiver (mêmes étapes, mêmes données QuestieDB), recalibré pour un guerrier
-- seul. Fin au sanctuaire d'Émeraude (sud du Gangrebois), début du guide Mont Hyjal en duo.
-- - XP Forever par niveau (Warcraft Tavern) : 153 900 au 51, 160 400, 167 100, 173 900,
--   180 800 au 55, soit ~802 000 du milieu du 51 au 56.
-- - XP de quêtes gardée : ~492 000. Kills : ~20 % de l'XP de quêtes au niveau 50 du
--   personnage (en duo, donjons à part), plus en solo : arrivée vers 55.
-- - Les quêtes du mont Hyjal demandent presque toutes le niveau 54 (78 sur 94).
-- - Un seul passage aux Royaumes de l'Est (Maleterres de l'ouest, zeppelin Orgrimmar -
--   Undercity, mobs 52-57 sans élite). Coupés : Steppes ardentes (~29 000 xp, trajet par
--   Kargath) et Terres foudroyées (~56 000 xp, Kirith élite, longs farms).
-- - Ordre : Azshara d'abord (quêtes de niveau 47-48 à pleine XP jusqu'au niveau 52-53).
-- - Nombre de kills des farms divisé par deux (les guides de région comptent en duo).
-- - Coupées en solo (élites ou mobs 57-60) : 5054 Ursius (élite 56) et sa suite 5055
--   Brumeran (élite 58), 97490 Gare à la grêle (Vexegrêle, élite 60), 969 Que la chance
--   soit avec vous (éclats au milieu des géants élites 59-60), 97264, 97403, 97404 (camp de
--   Sarna : Anciens Crocs acérés 57-58, Ravageurs Noroît 57-59, Kuroma et Kamuro 59),
--   5235, 5236, 5238 (Seigneur du Chaudron Irâme, niveau 58, fin de la chaîne des chaudrons).
-- - Azshara : 86752 (suite noiregueule) demande 86746 rendue, 86812 demande 86927 et 86926
--   demande 86925. D'où l'aller-retour Ursolan puis forteresse legashi en fin de zone :
--   ~17 700 xp de quêtes plus ~13 mobs 53-54 pour ~5 min de trajet en plus, gardé.
-- - Quêtes noiregueules d'Azshara (86752, 86791, 86777, 86792, 86796, 86797, 86799, 86804,
--   86925, 86926, 86927, 86812, 86813) : réputation Grumegueule Neutre exigée (faction 576),
--   vérifié en jeu. Étapes sautées en dessous, soit ~44 600 xp de moins que le total ci-dessus.
--   86746 n'a pas cette condition : gardée.
RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde Warrior
#name 51-55 Speedrun Guerrier
#displayname [FDP] Speedrun guerrier solo (51-55)
#version 1
#group Guide FDP (Horde)
#subgroup Speedrun
#next 56-60 Mount Hyjal

-- ===== Valormok =====
step
    #completewith ArriveeValormok
    .goto Azshara,21.96,49.62,40 >>Va à Valormok, à l'ouest d'Azshara. |cRXP_WARN_Tu n'as pas ce point de vol : vole d'Orgrimmar au poste de Bois-brisé (Ashenvale), puis suis la route vers l'est jusqu'à Azshara|r
step
    #label ArriveeValormok
    .goto Azshara,21.96,49.62
    >>Parle à |cRXP_FRIENDLY_Kroum|r
    .fp Valormok >>Prends le point de vol de Valormok
    .target 8610
step
    .goto Azshara,22.56,51.42
    >>Parle à |cRXP_FRIENDLY_Jediga|r
    .turnin 91734 >>Rends Contact éloigné
    .target 8587
    .isOnQuest 91734
step
    .goto Azshara,22.56,51.42
    >>Parle à |cRXP_FRIENDLY_Jediga|r
    .turnin 91735 >>Rends Contact éloigné
    .target 8587
    .isOnQuest 91735
step
    .goto Azshara,22.56,51.42
    >>Parle à |cRXP_FRIENDLY_Jediga|r
    .turnin 91737 >>Rends Contact éloigné
    .target 8587
    .isOnQuest 91737
step
    .goto Azshara,22.56,51.42
    >>Parle à |cRXP_FRIENDLY_Jediga|r
    .accept 3517 >>Accepte L'art du vol
    .target 8587
step
    .goto Azshara,21.82,52.10
    >>Parle à |cRXP_FRIENDLY_Kurll|r
    .accept 91488 >>Accepte Foyer en chantier
    .target 3621
step
    .goto Azshara,22.53,51.84
    >>Parle à |cRXP_FRIENDLY_Izvi Buldor|r
    .accept 91568 >>Accepte Longues balades sur la plage
    .accept 91569 >>Accepte L'or bleu
    .target 247473

-- ===== Sud-ouest : Loh'atu =====
step
    #completewith FinPeaux
    >>Tue les |cRXP_ENEMY_Coureurs Sabots-de-mousse|r que tu croises pour leurs |cRXP_LOOT_Peaux|r
    .complete 91488,1 --Peau de sabot-de-mousse (5)
    .mob 8759
step
    .goto Azshara,11.37,78.17
    >>Parle à |cRXP_FRIENDLY_Loh'atu|r, à la frontière d'Ashenvale
    .accept 5535 >>Accepte Agitation spirituelle
    .accept 5536 >>Accepte Un pays plein de haine
    .target 11548
step
    .goto Azshara,16.30,70.50
    >>Tue les |cRXP_ENEMY_Apparitions bien-nées|r et les |cRXP_ENEMY_Jeunes liches bien-nées|r
    .complete 5535,1 --Apparition bien-née (6)
    .complete 5535,2 --Jeune liche bien-née (6)
    .mob 6116
    .mob 6117
step
    .goto Azshara,20.20,61.80
    >>Tue les satyres |cRXP_ENEMY_Haldarr|r
    .complete 5536,1 --Satyre Haldarr (6)
    .complete 5536,2 --Entourloupeur Haldarr (2)
    .complete 5536,3 --Lige de la corruption Haldarr (2)
    .mob 6125
    .mob 6126
    .mob 6127
step
    .goto Azshara,11.37,78.17
    >>Retourne voir |cRXP_FRIENDLY_Loh'atu|r
    .turnin 5535 >>Rends Agitation spirituelle
    .turnin 5536 >>Rends Un pays plein de haine
    .target 11548
step
    #label FinPeaux
    .goto Azshara,20.40,59.10
    >>Finis les |cRXP_ENEMY_Coureurs Sabots-de-mousse|r pour leurs |cRXP_LOOT_Peaux|r. |cRXP_WARN_~15 kills|r
    .complete 91488,1 --Peau de sabot-de-mousse (5)
    .mob 8759
step
    .goto Azshara,21.82,52.10
    >>Retourne voir |cRXP_FRIENDLY_Kurll|r à Valormok
    .turnin 91488 >>Rends Foyer en chantier
    .accept 91608 >>Accepte En faire son miel
    .target 3621
step
    .goto Azshara,19.30,54.70
    >>Tire sur les |cRXP_ENEMY_Guêpes à miel|r avec le |cRXP_LOOT_Fusil à plombs|r et ramasse le |cRXP_LOOT_Miel sauvage|r
    .complete 91608,1 --Miel sauvage (5)
    .use 238501
    .mob 236028
step
    .goto Azshara,21.82,52.10
    >>Retourne voir |cRXP_FRIENDLY_Kurll|r
    .turnin 91608 >>Rends En faire son miel
    .target 3621

-- ===== Ruines d'Eldarath : tablettes et sable =====
step
    #completewith Tablettes
    .goto Azshara,46.80,53.60,0
    >>Fouille le |cRXP_PICK_Sable meuble|r avec la |cRXP_LOOT_Truelle à trésor 3000|r. Les |cRXP_ENEMY_Fouisseurs makrinnis|r en donnent aussi
    .complete 91568,1 --Fragment de trésor de Bien-né (10)
    .use 246683
    .mob 247470
step
    #label Tablettes
    .goto Azshara,37.00,56.00
    >>Ramasse les quatre |cRXP_PICK_Tablettes|r dans les ruines d'Eldarath
    .complete 3517,1 --Tablette de Beth'Amara
    .complete 3517,2 --Tablette de Jin'yael
    .complete 3517,3 --Tablette de Markri
    .complete 3517,4 --Tablette de Sael'hai
step
    .goto Azshara,46.80,53.60
    >>Finis le |cRXP_PICK_Sable meuble|r avec la |cRXP_LOOT_Truelle à trésor 3000|r
    .complete 91568,1 --Fragment de trésor de Bien-né (10)
    .use 246683
    .mob 247470
step
    .goto Azshara,22.53,51.84
    >>Retourne à Valormok et parle à |cRXP_FRIENDLY_Izvi Buldor|r
    .turnin 91568 >>Rends Longues balades sur la plage
    .target 247473
step
    .goto Azshara,22.56,51.42
    >>Parle à |cRXP_FRIENDLY_Jediga|r. |cRXP_WARN_Ne prends que les livraisons pour Jes'rimon et Xylem|r
    .turnin 3517 >>Rends L'art du vol
    .accept 3541 >>Accepte Livraison pour Jes'rimon
    .accept 3561 >>Accepte Livraison à l'archimage Xylem
    .target 8587

-- ===== Aller-retour à Orgrimmar =====
step
    .goto Azshara,21.96,49.62
    >>Parle à |cRXP_FRIENDLY_Kroum|r
    .fly Orgrimmar >>Vole vers Orgrimmar
    .target 8610
step
    .goto Orgrimmar,55.52,34.08
    >>Parle à |cRXP_FRIENDLY_Jes'rimon|r
    .turnin 3541 >>Rends Livraison pour Jes'rimon
    .accept 3563 >>Accepte Le Paiement de Jes'rimon à Jediga
    .target 8659
step
    #completewith next
    .goto Orgrimmar,75.23,34.24
    >>Parle à |cRXP_FRIENDLY_Belgrom Rockmaul|r. |cRXP_WARN_S'il ne propose rien, passe à la suite|r
    .accept 3504 >>Accepte Trahison
    .target 4485
step
    .goto Orgrimmar,45.12,63.89
    >>Parle à |cRXP_FRIENDLY_Doras|r
    .fly Valormok >>Retourne à Valormok
    .target 3310
step
    .goto Azshara,22.56,51.42
    >>Parle à |cRXP_FRIENDLY_Jediga|r
    .turnin 3563 >>Rends Le Paiement de Jes'rimon à Jediga
    .target 8587
step
    .goto Azshara,22.26,51.48
    >>Parle à |cRXP_FRIENDLY_Ag'tor Bloodfist|r
    .turnin 3504 >>Rends Trahison
    .target 8576
    .isOnQuest 3504
step
    .goto Azshara,22.26,51.48
    >>Parle à |cRXP_FRIENDLY_Ag'tor Bloodfist|r
    .accept 3505 >>Accepte Trahison
    .target 8576
    .isQuestTurnedIn 3504

-- ===== Nord-ouest : Xylem, Ekkal, Ursolan =====
step
    .goto Azshara,29.25,40.21
    >>Monte à la tour de l'|cRXP_FRIENDLY_Archimage Xylem|r
    .turnin 3561 >>Rends Livraison à l'archimage Xylem
    .accept 3565 >>Accepte Le Paiement de Xylem à Jediga
    .target 8379
step
    .goto Azshara,42.00,38.88
    >>Parle à |cRXP_FRIENDLY_Ekkal|r
    .accept 86746 >>Accepte La menace legashi
    .target 235903
step
    .reputation 576,neutral,<0,1
    .goto Azshara,45.29,22.34
    >>Parle à |cRXP_FRIENDLY_Fourze|r
    .accept 86799 >>Accepte Corruption envahissante
    .target 235909
step
    .reputation 576,neutral,<0,1
    .goto Azshara,41.67,19.54
    >>Parle à l'|cRXP_FRIENDLY_Ancienne Claqueronces|r
    .turnin 86799 >>Rends Corruption envahissante
    .accept 86804 >>Accepte Une source improbable
    .target 235906

-- ===== Nord-est : camp legashi =====
step
    .goto Azshara,53.45,21.82
    >>Parle à |cRXP_FRIENDLY_Kim'jael|r
    .accept 3601 >>Accepte Kim'jael évidemment !
    .target 8420
step
    .reputation 576,neutral,<0,1
    .goto Azshara,57.70,21.02
    >>Examine le |cRXP_PICK_Chaudron legashi|r
    .turnin 86804 >>Rends Une source improbable
    .accept 86925 >>Accepte Peine et trouble
step
    .goto Azshara,61.00,20.50
    >>Tue les |cRXP_ENEMY_Satyres|r, |cRXP_ENEMY_Voleurs|r et |cRXP_ENEMY_Prêtres noirs Legashi|r.
    .complete 86746,1 --Satyre Legashi (5)
    .complete 86746,2 --Voleur Legashi (5)
    .complete 86746,3 --Prêtre noir Legashi (5)
    .mob 6200
    .mob 6201
    .mob 6202
step
    .reputation 576,neutral,<0,1
    .goto Azshara,61.00,20.50
    >>Continue sur les satyres jusqu'à la |cRXP_LOOT_Recette d'eau-de-feu|r
    .complete 86925,1 --Recette d'eau-de-feu des Legashi
    .mob 6200
    .mob 6201
    .mob 6202
step
    .reputation 576,neutral,<0,1
    .goto Azshara,57.70,21.02
    >>Retourne au |cRXP_PICK_Chaudron legashi|r
    .turnin 86925 >>Rends Peine et trouble
    .accept 86926 >>Accepte Gangrefeu, brûle et chaudron, bouillonne
step
    .reputation 576,neutral,<0,1
    .goto Azshara,59.40,22.80
    >>Ramasse la |cRXP_PICK_Satyrienne|r sur les ronces et le |cRXP_PICK_Gangregranule|r (61.5,25.1)
    .complete 86926,1 --Satyrienne (5)
    .complete 86926,2 --Gangregranule
step
    .reputation 576,neutral,<0,1
    .goto Azshara,57.70,21.02
    >>Retourne au |cRXP_PICK_Chaudron legashi|r
    .turnin 86926 >>Rends Gangrefeu, brûle et chaudron, bouillonne
    .accept 86927 >>Accepte Course à l'eau-de-feu

-- ===== Camp thalassien : Kim'jael et Rimtori =====
step
    #completewith TomeKaldorei
    .goto Azshara,57.80,27.90,0
    >>Ramasse l'|cRXP_PICK_Équipement de Kim'jael|r dans le camp
    .complete 3601,1 --Boussole de Kim'Jael
    .complete 3601,2 --Lunette de Kim'Jael
    .complete 3601,3 --Poulet farci de Kim'Jael
    .complete 3601,4 --Wizzlegoober de Kim'Jael
step
    .goto Azshara,57.10,28.40
    >>Tue les |cRXP_ENEMY_Vengeurs|r et |cRXP_ENEMY_Géomètres elfes de sang|r
    .complete 3505,1 --Vengeur elfe de sang (10)
    .complete 3505,2 --Géomètre elfe de sang (10)
    .mob 6199
    .mob 6198
    .isOnQuest 3505
step
    #label TomeKaldorei
    .goto Azshara,57.80,27.90
    >>Finis l'|cRXP_PICK_Équipement de Kim'jael|r
    .complete 3601,1 --Boussole de Kim'Jael
    .complete 3601,2 --Lunette de Kim'Jael
    .complete 3601,3 --Poulet farci de Kim'Jael
    .complete 3601,4 --Wizzlegoober de Kim'Jael
step
    .goto Azshara,59.51,31.30
    >>Examine le |cRXP_PICK_Tome d'invocation kaldorei|r au camp de Rimtori
    .turnin 3505 >>Rends Trahison
    .isOnQuest 3505
step
    .goto Azshara,59.53,31.24
    >>Parle au |cRXP_FRIENDLY_Tome d'invocation sin'dorei|r
    .accept 91497 >>Accepte Les sceaux des Sin'dorei
    .target 247449
    .isQuestTurnedIn 3505
step
    .goto Azshara,56.90,27.90
    >>Tue la |cRXP_ENEMY_Magistrice Falcoiffe|r pour le |cRXP_LOOT_Sceau des guerriers|r
    .complete 91497,2 --Sceau des guerriers
    .mob 246991
    .isOnQuest 91497
step
    .goto Azshara,67.10,27.70
    >>Tue le |cRXP_ENEMY_Lieutenant Solcrête|r pour le |cRXP_LOOT_Sceau des gardiens|r
    .complete 91497,1 --Sceau des gardiens
    .mob 247006
    .isOnQuest 91497
step
    .goto Azshara,68.50,28.50
    >>Tue les |cRXP_ENEMY_Arcanistes elfes de sang|r pour une |cRXP_LOOT_Baguette de siphonnage de mana|r
    .complete 91569,1 --Baguette de siphonnage de mana
    .mob 246920
step
    .goto Azshara,70.30,29.90
    >>Tue la |cRXP_ENEMY_Forestière Lydrea|r pour le |cRXP_LOOT_Sceau des Forestiers|r
    .complete 91497,3 --Sceau des Forestiers
    .mob 247013
    .isOnQuest 91497
step
    .goto Azshara,59.53,31.24
    >>Retourne au |cRXP_FRIENDLY_Tome d'invocation sin'dorei|r
    .turnin 91497 >>Rends Les sceaux des Sin'dorei
    .accept 91500 >>Accepte Un stratagème explosif
    .accept 91538 >>Accepte Le tome d'invocation sin'dorei
    .target 247449
    .isOnQuest 91497
step
    .goto Azshara,59.51,31.37
    >>Brise les sceaux, puis tue le |cRXP_ENEMY_Magus Rimtori|r et prends sa |cRXP_LOOT_Tête|r. |cRXP_WARN_Niveau 55 non élite : tire-le seul, garde Représailles et une potion|r
    .complete 91500,1 --Tête du magus Rimtori
    .mob 8578
    .isOnQuest 91500
step
    #label FinCampThalassien
    .goto Azshara,53.45,21.82
    >>Retourne voir |cRXP_FRIENDLY_Kim'jael|r
    .turnin 3601 >>Rends Kim'jael évidemment !
    .target 8420

-- ===== Ekkal puis Ursolan =====
step
    .goto Azshara,42.00,38.88
    >>Parle à |cRXP_FRIENDLY_Ekkal|r
    .turnin 86746 >>Rends La menace legashi
    .target 235903
step
    .reputation 576,neutral,<0,1
    .goto Azshara,42.00,38.88
    >>Parle encore à |cRXP_FRIENDLY_Ekkal|r
    .accept 86752 >>Accepte Rapport à Hurlerage
    .target 235903
step
    .reputation 576,neutral,<0,1
    .goto Azshara,42.28,20.13
    >>Parle au |cRXP_FRIENDLY_Portier Hurlerage|r à Ursolan
    .turnin 86752 >>Rends Rapport à Hurlerage
    .accept 86791 >>Accepte Des éclaireurs noiregueules manquent à l'appel
    .target 236573
step
    .reputation 576,neutral,<0,1
    .goto Azshara,41.67,19.54
    >>Parle à l'|cRXP_FRIENDLY_Ancienne Claqueronces|r
    .turnin 86927 >>Rends Course à l'eau-de-feu
    .accept 86812 >>Accepte Teinture transmutée
    .target 235906
step
    .reputation 576,neutral,<0,1
    .goto Azshara,47.00,20.00
    >>Affaiblis des |cRXP_ENEMY_Tempêtueux Tête-tonnerre|r ou des |cRXP_ENEMY_Coursiers Sabots-de-mousse|r puis utilise la |cRXP_LOOT_Teinture|r sur eux
    .complete 86812,1
    .use 235509
    .mob 6378
    .mob 8761
step
    .reputation 576,neutral,<0,1
    .goto Azshara,41.67,19.54
    >>Retourne voir l'|cRXP_FRIENDLY_Ancienne Claqueronces|r
    .turnin 86812 >>Rends Teinture transmutée
    .accept 86813 >>Accepte Potentielle panacée
    .target 235906
step
    .reputation 576,neutral,<0,1
    .goto Azshara,45.29,22.34
    >>Donne la |cRXP_LOOT_Panacée|r à |cRXP_FRIENDLY_Fourze|r
    .complete 86813,1
    .use 235510
    .target 235909
step
    .reputation 576,neutral,<0,1
    .goto Azshara,41.67,19.54
    >>Retourne voir l'|cRXP_FRIENDLY_Ancienne Claqueronces|r
    .turnin 86813 >>Rends Potentielle panacée
    .target 235906

-- ===== Forteresse legashi : Korsa =====
step
    .reputation 576,neutral,<0,1
    .goto Azshara,63.01,21.43
    >>Parle à |cRXP_FRIENDLY_Korsa|r
    .turnin 86791 >>Rends Des éclaireurs noiregueules manquent à l'appel
    .accept 86777 >>Accepte Le maître Trouilleffroi
    .accept 86792 >>Accepte Décimer leurs troupes
    .target 236770
step
    .reputation 576,neutral,<0,1
    .goto Azshara,61.70,24.80
    >>Tue le |cRXP_ENEMY_Maître Trouilleffroi|r et prends son |cRXP_LOOT_Amulette|r
    .complete 86777,1 --Amulette de Trouilleffroi
    .mob 236496
step
    .reputation 576,neutral,<0,1
    .goto Azshara,65.50,18.50
    >>Tue les |cRXP_ENEMY_Agitateurs|r, |cRXP_ENEMY_Voleurs d'âmes|r et |cRXP_ENEMY_Canailles legashi|r dans la forteresse
    .complete 86792,1 --Agitateur legashi (6)
    .complete 86792,2 --Voleur d'âmes legashi (4)
    .complete 86792,3 --Canaille legashi (2)
    .mob 236874
    .mob 236867
    .mob 236876
step
    .reputation 576,neutral,<0,1
    .goto Azshara,66.58,14.56
    >>Parle à |cRXP_FRIENDLY_Graal|r au fond de la forteresse
    .accept 86796 >>Accepte Je me tire, Satyre
    .target 237007
step
    .reputation 576,neutral,<0,1
    .goto Azshara,63.01,21.43
    >>Aide |cRXP_FRIENDLY_Graal|r à sortir de la forteresse. Tue ce qui l'attaque. |cRXP_WARN_Point d'arrivée non vérifié : suis-le jusqu'à Korsa|r
    .complete 86796,1
step
    .reputation 576,neutral,<0,1
    .goto Azshara,63.01,21.43
    >>Retourne voir |cRXP_FRIENDLY_Korsa|r
    .turnin 86777 >>Rends Le maître Trouilleffroi
    .turnin 86792 >>Rends Décimer leurs troupes
    .turnin 86796 >>Rends Je me tire, Satyre
    .accept 86797 >>Accepte Retour auprès de Hurlerage
    .target 236770
step
    .reputation 576,neutral,<0,1
    .goto Azshara,42.28,20.13
    >>Retourne voir le |cRXP_FRIENDLY_Portier Hurlerage|r
    .turnin 86797 >>Rends Retour auprès de Hurlerage
    .target 236573

-- ===== Valormok puis Orgrimmar =====
step
    .goto Azshara,22.26,51.48
    >>Parle à |cRXP_FRIENDLY_Ag'tor Bloodfist|r
    .turnin 91500 >>Rends Un stratagème explosif
    .accept 91531 >>Accepte Vengeance accomplie
    .target 8576
    .isOnQuest 91500
step
    .goto Azshara,22.56,51.42
    >>Parle à |cRXP_FRIENDLY_Jediga|r
    .turnin 3565 >>Rends Le Paiement de Xylem à Jediga
    .target 8587
step
    .goto Azshara,22.56,51.42
    >>Parle à |cRXP_FRIENDLY_Jediga|r. |cRXP_WARN_Ne prends pas la suite pour Zevrost (Terres foudroyées)|r
    .turnin 91538 >>Rends Le tome d'invocation sin'dorei
    .target 8587
    .isOnQuest 91538
step
    .goto Azshara,22.53,51.84
    >>Parle à |cRXP_FRIENDLY_Izvi Buldor|r
    .turnin 91569 >>Rends L'or bleu
    .target 247473
step
    .goto Azshara,21.96,49.62
    >>Parle à |cRXP_FRIENDLY_Kroum|r
    .fly Orgrimmar >>Vole vers Orgrimmar
    .target 8610
step
    .goto Orgrimmar,75.23,34.24
    >>Parle à |cRXP_FRIENDLY_Belgrom Rockmaul|r
    .turnin 91531 >>Rends Vengeance accomplie
    .target 4485
    .isOnQuest 91531
step
    #label FinAzshara
    +|cRXP_WARN_Azshara finie. À Orgrimmar, vole vers Gadgetzan (Tanaris) pour Un'Goro|r. Coche pour continuer

-- ===== Arrivée : Torwa et le sud-est =====
step
    #completewith ArriveeTorwa
    .goto Un'Goro Crater,71.64,75.96,40 >>Depuis Gadgetzan, va au sud-ouest de Tanaris et descends la rampe dans le cratère. |cRXP_FRIENDLY_Torwa Pathfinder|r campe en bas, au sud-est. |cRXP_WARN_Rampe non vérifiée en jeu. Attention aux diablosaures élites qui patrouillent|r
step
    #label ArriveeTorwa
    .goto Un'Goro Crater,71.64,75.96
    >>Parle à |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 4290 >>Accepte La nourriture de Lar'korwi
    .accept 87492 >>Accepte Cristal insolite
    .accept 4289 >>Accepte Les gorilles d'Un'Goro
    .target 9619
step
    .goto Un'Goro Crater,71.64,75.96
    >>Parle encore à |cRXP_FRIENDLY_Torwa Pathfinder|r. |cRXP_WARN_Quête Forever : si elle n'est pas proposée, passe l'étape|r
    .accept 87494 >>Accepte Contamination microcristalline
    .target 9619
step
    #completewith Glandes
    >>Tue les |cRXP_ENEMY_Ravasaures|r croisés en route pour une |cRXP_LOOT_Écaille imprégnée de cristaux|r
    .complete 87494,1 --Écaille imprégnée de cristaux
    .mob 6505
    .mob 6506
    .isOnQuest 87494
step
    .goto Un'Goro Crater,66.20,75.10
    >>Ramasse le |cRXP_PICK_Cristal bleu abîmé|r
    .complete 87492,1 --Cristal bleu abîmé
step
    .goto Un'Goro Crater,63.02,68.60
    >>Fouille l'|cRXP_PICK_Épave de radeau|r dans la mare
    .accept 3844 >>Accepte C'est un Secret pour tout le monde
step
    .goto Un'Goro Crater,63.11,69.06
    >>Ouvre le |cRXP_PICK_Petit paquet|r juste à côté
    .turnin 3844 >>Rends C'est un Secret pour tout le monde
    .accept 3845 >>Accepte C'est un secret pour tout le monde
step
    .goto Un'Goro Crater,68.70,56.70
    >>Prends un |cRXP_LOOT_Morceau de carcasse|r sur la |cRXP_PICK_Carcasse fraîche de battrodon|r
    .complete 4290,1 --Morceau de carcasse d'un battrodon
step
    .goto Un'Goro Crater,71.64,75.96
    >>Retourne voir |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 4290 >>Rends La nourriture de Lar'korwi
    .turnin 87492 >>Rends Cristal insolite
    .accept 4291 >>Accepte Un parfum pour Lar'korwi
    .target 9619
step
    #label Glandes
    .goto Un'Goro Crater,64.90,68.20
    >>Tue les |cRXP_ENEMY_Compagnes de Lar'korwi|r pour leurs |cRXP_LOOT_Glandes de phéromone|r
    .complete 4291,1 --Glande de phéromone de ravasaure (2)
    .mob 9683
step
    .goto Un'Goro Crater,63.10,72.40
    >>Finis l'|cRXP_LOOT_Écaille imprégnée de cristaux|r sur les |cRXP_ENEMY_Ravasaures|r
    .complete 87494,1 --Écaille imprégnée de cristaux
    .mob 6505
    .mob 6506
    .isOnQuest 87494
step
    .goto Un'Goro Crater,71.64,75.96
    >>Retourne voir |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 4291 >>Rends Un parfum pour Lar'korwi
    .turnin -87494 >>Rends Contamination microcristalline
    .accept 4292 >>Accepte Un appât pour Lar'korwi
    .target 9619

-- ===== Refuge de l'Ornithologue =====
step
    #completewith ArriveeRefuge
    .goto Un'Goro Crater,45.22,5.84,40 >>Remonte au nord par l'est jusqu'au Refuge de l'Ornithologue. |cRXP_WARN_Garde Lar'korwi pour plus tard : il se fait près du pylône est|r
step
    #label ArriveeRefuge
    .goto Un'Goro Crater,45.22,5.84
    >>Parle à |cRXP_FRIENDLY_Gryfe|r
    .fp Marshal's Refuge >>Prends le point de vol du Refuge de l'Ornithologue
    .target 10583
step
    .goto Un'Goro Crater,44.66,8.10
    >>Parle à |cRXP_FRIENDLY_Linken|r
    .turnin 3845 >>Rends C'est un secret pour tout le monde
    .target 8737
step
    .goto Un'Goro Crater,43.62,8.50
    >>Parle à |cRXP_FRIENDLY_Spraggle Frock|r
    .accept 4492 >>Accepte Perdu !
    .target 9997
step
    .goto Un'Goro Crater,43.53,8.44
    >>Lis l'affiche |cRXP_PICK_Attention aux pterreurdactyles|r à côté
    .accept 4501 >>Accepte Attention aux pterreurdactyles
step
    .goto Un'Goro Crater,43.95,7.14
    >>Parle à |cRXP_FRIENDLY_Williden Marshal|r, |cRXP_FRIENDLY_Hol'anyee Marshal|r et |cRXP_FRIENDLY_Spark Nilminer|r
    .accept 3881 >>Accepte Le sauvetage de l'expédition
    .target 9270
    .accept 3883 >>Accepte Ecologie étrangère
    .target 9271
    .accept 3882 >>Accepte Faites rouler les os
    .target 9272
step
    .goto Un'Goro Crater,45.54,8.72
    >>Parle à |cRXP_FRIENDLY_Larion|r
    .accept 4145 >>Accepte Larion et Muigin
    .target 9118
step
    .goto Un'Goro Crater,41.92,2.70
    >>Entre dans la grotte au nord du Refuge et parle à |cRXP_FRIENDLY_J.D. Collie|r
    .accept 4284 >>Accepte Cristaux de puissance
    .target 9117
step
    .goto Un'Goro Crater,46.38,13.44
    >>Parle à |cRXP_FRIENDLY_Karna Remtravel|r, au sud du Refuge
    .accept 4243 >>Accepte À la poursuite d'A-mi 01
    .target 9618

-- ===== Tâches de fond sur toute la boucle =====
step
    #completewith RetourRefuge
    >>Ramasse les |cRXP_PICK_Cristaux de puissance|r partout sur la route (amas de cristaux colorés au sol). |cRXP_WARN_~28 cristaux, à ramasser au fil de la boucle|r
    .complete 4284,1 --Cristal de puissance rouge (7)
    .complete 4284,2 --Cristal de puissance jaune (7)
    .complete 4284,3 --Cristal de puissance vert (7)
    .complete 4284,4 --Cristal de puissance bleu (7)
step
    #completewith FinUngoro
    >>Si un mob lâche un |cRXP_LOOT_Journal abîmé|r, utilise-le pour lancer la quête
    .collect 11116,1,3884,1
    .accept 3884 >>Accepte Le journal de Williden
    .use 11116
    .isQuestAvailable 3884

-- ===== Nord-est : A-mi 01 =====
step
    #completewith AMi
    .goto Un'Goro Crater,54.00,14.00,0
    >>Tue les |cRXP_ENEMY_Pterreurdactyles|r et les |cRXP_ENEMY_Ecorcheurs Pétale-de-sang|r croisés au nord
    .complete 4501,1 --Pterreurdactyle (10)
    .complete 4145,3 --Ecorcheur Pétale-de-sang (5)
    .mob 9166
    .mob 6510
step
    .goto Un'Goro Crater,67.66,16.76
    >>Trouve |cRXP_FRIENDLY_A-mi 01|r parmi les gorilles, au nord-est
    .turnin 4243 >>Rends À la poursuite d'A-mi 01
    .target 9623
step
    #label AMi
    .goto Un'Goro Crater,66.10,16.10
    >>Tue les |cRXP_ENEMY_Gorilles|r, |cRXP_ENEMY_Marteleurs|r et |cRXP_ENEMY_Foudroyeurs d'Un'Goro|r pour leurs |cRXP_LOOT_Peaux|r. |cRXP_WARN_~30 kills. Laisse U'cha dans la grotte pour plus tard|r
    .complete 4289,1 --Peau de gorille d'Un'Goro (2)
    .complete 4289,2 --Peau de Marteleur d'Un'Goro (2)
    .complete 4289,3 --Peau de Foudroyeur d'Un'Goro (2)
    .mob 6514
    .mob 6513
    .mob 6516

-- ===== Est : caisse et pétales-de-sang =====
step
    #completewith Caisse
    .goto Un'Goro Crater,64.00,30.00,0
    >>En descendant vers le sud, tue les |cRXP_ENEMY_Flagellants|r et les |cRXP_ENEMY_Batteurs Pétale-de-sang|r
    .complete 4145,1 --Flagellant Pétale-de-sang (5)
    .complete 4145,4 --Batteur Pétale-de-sang (5)
    .mob 6509
    .mob 6511
step
    #label Caisse
    .goto Un'Goro Crater,68.50,36.50
    >>Ramasse la |cRXP_PICK_Caisse de nourriture|r
    .complete 3881,1 --Caisse de nourriture
step
    .goto Un'Goro Crater,64.00,30.00
    >>Finis les |cRXP_ENEMY_Flagellants|r et les |cRXP_ENEMY_Batteurs Pétale-de-sang|r
    .complete 4145,1 --Flagellant Pétale-de-sang (5)
    .complete 4145,4 --Batteur Pétale-de-sang (5)
    .mob 6509
    .mob 6511

-- ===== Sud : ruche Gorishi =====
step
    #completewith Ruche
    .goto Un'Goro Crater,55.00,65.00,0
    >>En route vers le sud, finis les |cRXP_ENEMY_Ecorcheurs Pétale-de-sang|r et les |cRXP_ENEMY_Pterreurdactyles|r
    .complete 4145,3 --Ecorcheur Pétale-de-sang (5)
    .complete 4501,1 --Pterreurdactyle (10)
    .mob 6510
    .mob 9166
step
    #label Ruche
    .goto Un'Goro Crater,48.70,85.30
    >>Entre dans la ruche Gorishi (le Repli sinueux) et utilise la |cRXP_LOOT_Fiole de raclage|r dans la salle aux larves suspendues
    .complete 3883,1 --Echantillon de paroi de la ruche
    .use 11132
step
    .goto Un'Goro Crater,50.00,82.00
    >>Si besoin, finis les |cRXP_ENEMY_Pterreurdactyles|r autour de la ruche
    .complete 4501,1 --Pterreurdactyle (10)
    .mob 9166

-- ===== Sud-ouest : équipement et os =====
step
    .goto Un'Goro Crater,38.50,66.10
    >>Ramasse l'|cRXP_PICK_Equipement de recherches|r
    .complete 3881,2 --Equipement de recherche
step
    .goto Un'Goro Crater,33.30,73.20
    >>Ramasse les |cRXP_PICK_Os de dinosaure|r au sol. Les |cRXP_ENEMY_Stégodons|r en lâchent aussi. |cRXP_WARN_Stégodons élites : ne les tire pas, ramasse les os au sol|r
    .complete 3882,1 --Os de dinosaure (8)
    .mob 6501
    .mob 6502

-- ===== Ouest : Krakle et pterreurdactyles frénétiques =====
step
    #completewith Krakle
    .goto Un'Goro Crater,32.00,46.00,0
    >>Tue les |cRXP_ENEMY_Pterreurdactyles frénétiques|r et les |cRXP_ENEMY_Trappeurs Pétale-de-sang|r de l'ouest
    .complete 4501,2 --Pterreurdactyle frénétique (15)
    .complete 4145,2 --Trappeur Pétale-de-sang (5)
    .mob 9167
    .mob 6512
step
    #label Krakle
    .goto Un'Goro Crater,30.93,50.44
    >>Parle à |cRXP_FRIENDLY_Krakle|r, aux sources chaudes de Golakka
    .accept 974 >>Accepte À la recherche de la source
    .target 10302
    .xp <51,1
step
    .goto Un'Goro Crater,32.00,46.00
    >>Finis les |cRXP_ENEMY_Pterreurdactyles frénétiques|r et les |cRXP_ENEMY_Trappeurs Pétale-de-sang|r
    .complete 4501,2 --Pterreurdactyle frénétique (15)
    .complete 4145,2 --Trappeur Pétale-de-sang (5)
    .mob 9167
    .mob 6512

-- ===== Crête de la Fournaise : point chaud et Ringo =====
step
    .goto Un'Goro Crater,49.69,45.64
    >>Monte sur la crête de la Fournaise et utilise le |cRXP_LOOT_Thermomètre|r au point le plus chaud
    .complete 974,1 --Point chaud
    .use 12472
    .isOnQuest 974
step
    .goto Un'Goro Crater,51.90,49.85
    >>Trouve |cRXP_FRIENDLY_Ringo|r sur le flanc de la crête
    .turnin 4492 >>Rends Perdu !
    .target 9999
step
    .goto Un'Goro Crater,51.90,49.85
    >>Parle à |cRXP_FRIENDLY_Ringo|r pour lancer l'escorte
    .accept 4491 >>Accepte Un peu d'aide de mes amis
    .target 9999
step
    #label RetourRefuge
    .goto Un'Goro Crater,43.71,8.29
    >>Escorte |cRXP_FRIENDLY_Ringo|r jusqu'à Spraggle au Refuge. |cRXP_WARN_S'il s'évanouit, utilise la Gourde de Spraggle sur lui|r
    .complete 4491,1
    .use 11804

-- ===== Refuge : rendus =====
step
    .goto Un'Goro Crater,43.62,8.50
    >>Parle à |cRXP_FRIENDLY_Spraggle Frock|r
    .turnin 4491 >>Rends Un peu d'aide de mes amis
    .turnin 4501 >>Rends Attention aux pterreurdactyles
    .target 9997
step
    .goto Un'Goro Crater,43.95,7.14
    >>Parle à |cRXP_FRIENDLY_Williden Marshal|r, |cRXP_FRIENDLY_Hol'anyee Marshal|r et |cRXP_FRIENDLY_Spark Nilminer|r
    .turnin 3881 >>Rends Le sauvetage de l'expédition
    .target 9270
    .turnin 3883 >>Rends Ecologie étrangère
    .target 9271
    .turnin 3882 >>Rends Faites rouler les os
    .target 9272
step
    .goto Un'Goro Crater,45.54,8.72
    >>Parle à |cRXP_FRIENDLY_Larion|r
    .turnin 4145 >>Rends Larion et Muigin
    .target 9118
step
    .goto Un'Goro Crater,41.92,2.70
    >>Retourne voir |cRXP_FRIENDLY_J.D. Collie|r dans la grotte. |cRXP_WARN_S'il manque des cristaux, finis-les autour du Refuge|r
    .turnin 4284 >>Rends Cristaux de puissance
    .accept 4285 >>Accepte Le Pylône nord
    .accept 4287 >>Accepte Le Pylône est
    .accept 4288 >>Accepte Le Pylône ouest
    .target 9117

-- ===== Tournée des pylônes =====
step
    .goto Un'Goro Crater,23.86,59.19
    >>Traverse le cratère au sud-ouest jusqu'au |cRXP_PICK_Pylône de cristal ouest|r
    .complete 4288,1 --Pylône ouest découvert
step
    .goto Un'Goro Crater,30.93,50.44
    >>Retourne voir |cRXP_FRIENDLY_Krakle|r
    .turnin 974 >>Rends À la recherche de la source
    .target 10302
    .isOnQuest 974
step
    .goto Un'Goro Crater,77.16,49.98
    >>Contourne la crête de la Fournaise jusqu'au |cRXP_PICK_Pylône de cristal est|r
    .complete 4287,1 --Pylône est découvert
step
    .goto Un'Goro Crater,79.92,49.90
    >>Ouvre la |cRXP_LOOT_Sacoche de Torwa|r. Pose la viande sur le |cRXP_PICK_Rocher plat|r et les phéromones sur la carcasse : |cRXP_ENEMY_Lar'korwi|r arrive. Tue-le et prends sa |cRXP_LOOT_Tête|r. |cRXP_WARN_Niveau 56 non élite : vide les mobs autour avant, puis Témérité, Représailles et une potion. Passe-le si tu es sous 53|r
    .complete 4292,1 --Tête de Lar'korwi
    .use 11568
    .mob 9684
step
    .goto Un'Goro Crater,71.64,75.96
    >>Descends voir |cRXP_FRIENDLY_Torwa Pathfinder|r au sud
    .turnin 4292 >>Rends Un appât pour Lar'korwi
    .turnin 4289 >>Rends Les gorilles d'Un'Goro
    .accept 4301 >>Accepte Le puissant U'cha
    .target 9619
step
    .goto Un'Goro Crater,68.14,12.56
    >>Remonte au nord-est. Dans la grotte des gorilles, tue |cRXP_ENEMY_U'cha|r et prends sa |cRXP_LOOT_Peau|r. |cRXP_WARN_Niveau 55 non élite : nettoie les gorilles autour avant de le tirer. Uhk'loc, rare, peut traîner là aussi|r
    .complete 4301,1 --Peau d'U'cha
    .mob 9622
step
    .goto Un'Goro Crater,56.52,12.54
    >>Va au |cRXP_PICK_Pylône de cristal nord|r, à l'ouest
    .complete 4285,1 --Pylône nord découvert
step
    .goto Un'Goro Crater,41.92,2.70
    >>Retourne au Refuge et parle à |cRXP_FRIENDLY_J.D. Collie|r dans la grotte. |cRXP_WARN_Ceci explique cela : attends quelques secondes qu'il finisse avant de la rendre|r
    .turnin 4285 >>Rends Le Pylône nord
    .turnin 4287 >>Rends Le Pylône est
    .turnin 4288 >>Rends Le Pylône ouest
    .accept 4321 >>Accepte Ceci explique cela
    .turnin 4321 >>Rends Ceci explique cela
    .target 9117
step
    .goto Un'Goro Crater,43.95,7.14
    >>Rends le journal à |cRXP_FRIENDLY_Williden Marshal|r
    .turnin 3884 >>Rends Le journal de Williden
    .target 9270
    .isOnQuest 3884
step
    .goto Un'Goro Crater,71.64,75.96
    >>Redescends voir |cRXP_FRIENDLY_Torwa Pathfinder|r au sud-est, en bas de la rampe de Tanaris
    .turnin 4301 >>Rends Le puissant U'cha
    .target 9619
step
    #label FinUngoro
    +|cRXP_WARN_Un'Goro fini. Au Refuge des Marshal, vole vers le poste de Bois-brisé (Ashenvale) et monte au nord vers le Gangrebois|r. Coche pour continuer

-- ===== Arrivée par le sud et Mort-bois =====
step
    #completewith ArriveeGrifleur
    .goto Felwood,50.93,85.01,40 >>Depuis le poste de Bois-brisé (Ashenvale), prends la route du nord jusqu'au sud de Gangrebois
step
    #label ArriveeGrifleur
    .goto Felwood,50.93,85.01
    >>Parle à |cRXP_FRIENDLY_Grifleur|r, le furbolg au bord de la route
    .accept 8460 >>Accepte Allié des Grumegueules
    .target 11554
step
    .goto Felwood,48.30,90.50
    >>Tue les |cRXP_ENEMY_Guerriers|r, |cRXP_ENEMY_Guides|r et |cRXP_ENEMY_Jardiniers Mort-bois|r au sud-ouest de Grifleur
    .complete 8460,1 --Guerrier Mort-bois (6)
    .complete 8460,2 --Guide Mort-bois (6)
    .complete 8460,3 --Jardinier Mort-bois (6)
    .mob 7153
    .mob 7155
    .mob 7154
step
    .goto Felwood,50.93,85.01
    >>Retourne voir |cRXP_FRIENDLY_Grifleur|r
    .turnin 8460 >>Rends Allié des Grumegueules
    .accept 8462 >>Accepte Parler à Nafien
    .target 11554

-- ===== Sanctuaire d'Émeraude =====
step
    .goto Felwood,51.21,82.11
    >>Dans le sanctuaire d'Émeraude, parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 5155 >>Accepte Les forces de Jaedenar
    .target 10922
step
    .goto Felwood,50.89,81.62
    >>Parle à |cRXP_FRIENDLY_Taronn Redfeather|r
    .accept 5156 >>Accepte Enquête sur la corruption
    .target 10921
step
    .goto Felwood,51.35,81.51
    >>Parle à |cRXP_FRIENDLY_Eridan Bluewind|r
    .turnin 3942 >>Rends Les souvenirs de Linken
    .target 9116
    .isOnQuest 3942
step
    .goto Felwood,46.75,83.13
    >>Parle à |cRXP_FRIENDLY_Maybess Riverbreeze|r, à l'ouest du sanctuaire
    .accept 4102 >>Accepte Purifie Gangrebois
    .target 9529

-- ===== Poste de la Vénéneuse =====
step
    #completewith ArriveeVeneneuse
    .goto Felwood,34.44,53.96,40 >>Suis la route vers le nord-ouest jusqu'au poste de la Vénéneuse
step
    #label ArriveeVeneneuse
    .goto Felwood,34.44,53.96
    >>Parle à |cRXP_FRIENDLY_Brakkar|r
    .fp Bloodvenom Post >>Prends le point de vol du poste de la Vénéneuse
    .target 11900
step
    .goto Felwood,34.21,52.34
    >>Parle à |cRXP_FRIENDLY_Winna Hazzard|r
    .turnin 6605 >>Rends Une étrange personne
    .target 9996
    .isOnQuest 6605
step
    .goto Felwood,34.21,52.34
    >>Parle à |cRXP_FRIENDLY_Winna Hazzard|r
    .accept 4505 >>Accepte Puits de la corruption
    .target 9996
step
    .goto Felwood,34.80,52.73
    >>Parle à |cRXP_FRIENDLY_Dreka'Sur|r
    .accept 6162 >>Accepte La dernière bataille d'un mari
    .target 9620

-- ===== Jaedenar et puits des Jadefeu =====
step
    .goto Felwood,38.00,61.50
    >>Au sud du poste, tue les |cRXP_ENEMY_Molosses|r, |cRXP_ENEMY_Gardiennes|r, |cRXP_ENEMY_Adeptes|r et |cRXP_ENEMY_Sectateurs de Jaedenar|r. |cRXP_WARN_N'entre pas encore dans la grotte de Shadow Hold|r
    .complete 5155,1 --Molosse de Jaedenar (4)
    .complete 5155,2 --Gardienne de Jaedenar (4)
    .complete 5155,3 --Adepte de Jaedenar (6)
    .complete 5155,4 --Sectateur de Jaedenar (6)
    .mob 7125
    .mob 7113
    .mob 7115
    .mob 7112
step
    .goto Felwood,32.32,66.56
    >>Va au puits de lune corrompu des satyres Jadefeu, au sud-ouest, et utilise le |cRXP_LOOT_Flacon renforcé|r dessus
    .complete 4505,1 --Flacon rempli
    .use 12566
step
    .goto Felwood,34.21,52.34
    >>Retourne voir |cRXP_FRIENDLY_Winna Hazzard|r
    .turnin 4505 >>Rends Puits de la corruption
    .accept 4506 >>Accepte Sabres corrompus
    .target 9996
step
    .goto Felwood,32.32,66.56,10
    >>Retourne au puits de lune corrompu et utilise le |cRXP_LOOT_Panier à chaton de Winna|r pour libérer le chaton
    .use 12565
step
    .goto Felwood,34.21,52.34
    >>Le |cRXP_FRIENDLY_Sabre corrompu|r te suit : ramène-le à |cRXP_FRIENDLY_Winna Hazzard|r. Si ce n'est pas fait, utilise le panier au bord du puits
    .complete 4506,1
    .turnin 4506 >>Rends Sabres corrompus
    .use 12565
    .target 9996

-- ===== Statue de Malorne et val de la Balafre =====
step
    .goto Felwood,42.06,47.31
    >>À l'est du poste, clique sur la |cRXP_PICK_Statue de Malorne|r
    .accept 86612 >>Accepte Le colifichet du seigneur cerf
step
    .goto Felwood,44.20,40.90
    >>Dans le val de la Balafre, tue les |cRXP_ENEMY_Bêtes|r et les |cRXP_ENEMY_Horreurs d'entropie|r
    .complete 5156,1 --Bête d'entropie (2)
    .complete 5156,2 --Horreur d'entropie (2)
    .mob 9878
    .mob 9879
step
    .goto Felwood,41.03,41.96
    >>Explore les cratères du val de la Balafre
    .complete 5156,3 --Explorer les cratères

-- ===== Nord : bois d'Arbrefer et Mort-bois du nord =====
step
    .goto Felwood,57.80,22.20
    >>Au nord, tue les |cRXP_ENEMY_Ecorcheurs|r et |cRXP_ENEMY_Déchireurs Crochebois|r pour leur |cRXP_LOOT_Ambre de sang|r
    >>|cRXP_WARN_~19 kills|r
    .complete 4102,1 --Ambre de sang (15)
    .mob 7100
    .mob 7101
step
    #completewith ArriveeNafien
    .goto Felwood,64.77,8.13,30 >>Suis la route vers le nord jusqu'à l'entrée du repaire des Grumegueules
step
    #label ArriveeNafien
    .goto Felwood,64.77,8.13
    >>Parle à |cRXP_FRIENDLY_Nafien|r devant le tunnel
    .turnin 8462 >>Rends Parler à Nafien
    .accept 8461 >>Accepte Les Mort-bois du nord
    .target 15395
step
    .goto Felwood,62.50,7.50
    >>Dans le village Mort-bois à l'ouest, tue les |cRXP_ENEMY_Protecteurs|r, |cRXP_ENEMY_Vengeurs|r et |cRXP_ENEMY_Chamans Mort-bois|r
    .complete 8461,1 --Protecteur Mort-bois (6)
    .complete 8461,2 --Vengeur Mort-bois (6)
    .complete 8461,3 --Chaman Mort-bois (6)
    .mob 7156
    .mob 7157
    .mob 7158
step
    .goto Felwood,64.77,8.13
    >>Retourne voir |cRXP_FRIENDLY_Nafien|r
    .turnin 8461 >>Rends Les Mort-bois du nord
    .target 15395

-- ===== Retour au sanctuaire et Seigneur Ror =====
step
    #completewith RetourGreta
    .goto Felwood,51.21,82.11,40 >>Redescends la route jusqu'au sanctuaire d'Émeraude, tout au sud
step
    #label RetourGreta
    .goto Felwood,51.21,82.11
    >>Parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5155 >>Rends Les forces de Jaedenar
    .accept 5157 >>Accepte Recueillir de l'eau souillée
    .target 10922
step
    .goto Felwood,50.89,81.62
    >>Parle à |cRXP_FRIENDLY_Taronn Redfeather|r
    .turnin 5156 >>Rends Enquête sur la corruption
    .target 10921
step
    .goto Felwood,46.75,83.13
    >>Parle à |cRXP_FRIENDLY_Maybess Riverbreeze|r
    .turnin 4102 >>Rends Purifie Gangrebois
    .target 9529
step
    .goto Felwood,48.23,94.28
    >>Au sud, tue le |cRXP_ENEMY_Seigneur Ror|r et prends sa |cRXP_LOOT_Griffe|r. |cRXP_WARN_Un seul Ror, attends sa réapparition si quelqu'un l'a tué|r
    .complete 6162,1 --Griffe du Seigneur Ror
    .mob 9464
    .unitscan 9464

-- ===== Puits de Jaedenar et voyage dans les Tarides =====
step
    .goto Felwood,35.17,59.79
    >>Au centre de Jaedenar, utilise la |cRXP_LOOT_Gourde vide|r sur le puits de lune corrompu
    .complete 5157,1 --Eau de Puits de lune corrompue
    .use 12922
step
    .goto Felwood,51.21,82.11
    >>Retourne voir |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5157 >>Rends Recueillir de l'eau souillée
    .accept 5158 >>Accepte À la recherche de soutien spirituel
    .target 10922
step
    .goto Felwood,34.80,52.73
    >>Au poste de la Vénéneuse, parle à |cRXP_FRIENDLY_Dreka'Sur|r
    .turnin 6162 >>Rends La dernière bataille d'un mari
    .target 9620
step
    .goto Felwood,34.21,52.34
    >>Parle à |cRXP_FRIENDLY_Winna Hazzard|r
    .turnin 86612 >>Rends Le colifichet du seigneur cerf
    .target 9996
step
    .goto Felwood,34.44,53.96
    >>Parle à |cRXP_FRIENDLY_Brakkar|r
    .fly Ratchet >>Vole vers Cabestan. |cRXP_WARN_Profites-en pour passer chez ton entraîneur à Orgrimmar si besoin|r
    .target 11900
step
    .goto The Barrens,65.83,43.78
    >>Au sud de Cabestan, sur la côte, parle à |cRXP_FRIENDLY_Islen Waterseer|r
    .turnin 5158 >>Rends À la recherche de soutien spirituel
    .accept 5159 >>Accepte L'eau purifiée retourne à Gangrebois
    .target 5901
step
    .goto The Barrens,63.08,37.16
    >>Parle à |cRXP_FRIENDLY_Bragok|r
    .fly Bloodvenom Post >>Vole vers le poste de la Vénéneuse
    .target 16227
step
    .goto Felwood,51.21,82.11
    >>Rejoins le sanctuaire d'Émeraude et parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5159 >>Rends L'eau purifiée retourne à Gangrebois
    .accept 5165 >>Accepte En calmant les flammes de protection
    .target 10922

-- ===== Shadow Hold, premier passage : braseros et clé rouge =====
step
    #completewith FinGangrebois
    >>Les |cRXP_ENEMY_Massacreurs|r, |cRXP_ENEMY_Tisseuses d'ombre|r, |cRXP_ENEMY_Démonistes|r et |cRXP_ENEMY_Légionnaires de Jaedenar|r peuvent lâcher une |cRXP_LOOT_Clé rouge sang|r. Utilise-la pour lancer la quête
    .collect 13140,1,5202,1
    .accept 5202 >>Accepte Une étrange clé rouge
    .use 13140
    .mob 7114
    .mob 7118
    .mob 7120
    .mob 9862
step
    .goto Felwood,36.48,55.19
    >>Entre dans la grotte de Shadow Hold, à Jaedenar, et utilise l'|cRXP_LOOT_Eau de Puits de lune purifiée|r sur les quatre braseros. Tue les gardes autour : c'est ici que tombe la |cRXP_LOOT_Clé rouge sang|r
    .complete 5165,1 --Brasero de la Douleur (36.3,56.3)
    .complete 5165,4 --Brasero de la Haine (36.5,55.2)
    .complete 5165,3 --Brasero de la Souffrance (36.7,53.3)
    .complete 5165,2 --Brasero de la Malice (37.7,52.7)
    .use 12906
step
    .goto Felwood,36.21,55.47
    >>Parle à |cRXP_FRIENDLY_Arko'narin capturée|r, près du Brasero de la Douleur
    .turnin 5202 >>Rends Une étrange clé rouge
    .accept 5203 >>Accepte Sauvetage à Jaedenar
    .target 11016
    .isOnQuest 5202
step
    .goto Felwood,36.21,55.47
    >>Escorte |cRXP_FRIENDLY_Arko'narin|r jusqu'à son équipement puis hors de Shadow Hold. Protège-la, elle est fragile. |cRXP_WARN_Point d'arrivée non vérifié en jeu|r
    .complete 5203,1
    .isOnQuest 5203
step
    .goto Felwood,51.21,82.11
    >>Retourne au sanctuaire et parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5165 >>Rends En calmant les flammes de protection
    .target 10922
step
    .goto Felwood,51.21,82.11
    >>Parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 5242 >>Accepte Un coup final
    .target 10922
    .xp <53,1
step
    .goto Felwood,51.35,82.01
    >>Parle à |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5203 >>Rends Sauvetage à Jaedenar
    .target 11019
    .isOnQuest 5203
step
    .goto Felwood,51.35,82.01
    >>Parle à |cRXP_FRIENDLY_Jessir Moonbow|r
    .accept 5204 >>Accepte Le châtiment de la Lumière
    .target 11019
    .isQuestTurnedIn 5203
    .xp <53,1

-- ===== Shadow Hold, second passage : Rakaiah et Fel'dan =====
step
    .goto Felwood,38.30,50.50
    >>Retourne dans Shadow Hold et tue la succube |cRXP_ENEMY_Rakaiah|r
    .complete 5204,1 --Rakaiah
    .mob 9518
    .isOnQuest 5204
step
    .goto Felwood,38.50,50.41
    >>Fouille le |cRXP_FRIENDLY_Cadavre de Trey Lightforge|r, juste à côté
    .turnin 5204 >>Rends Le châtiment de la Lumière
    .accept 5385 >>Accepte Les restes de Trey Lightforge
    .target 11020
    .isOnQuest 5204
step
    .goto Felwood,38.80,46.80
    >>Au fond de la grotte, tue |cRXP_ENEMY_Moora|r, |cRXP_ENEMY_Salia|r et le |cRXP_ENEMY_Seigneur des ténèbres Fel'dan|r, et prends sa |cRXP_LOOT_Tête|r. |cRXP_WARN_Niveaux 52 à 57 : tire-les un par un, garde Représailles pour Fel'dan (57)|r
    .complete 5242,1 --Moora
    .complete 5242,2 --Salia
    .complete 5242,3 --Tête du Seigneur des ténèbres Fel'dan
    .mob 9861
    .mob 9860
    .mob 9517
    .isOnQuest 5242
step
    .goto Felwood,36.21,55.47
    >>Sur le chemin de la sortie, parle à |cRXP_FRIENDLY_Arko'narin capturée|r
    .turnin 5202 >>Rends Une étrange clé rouge
    .accept 5203 >>Accepte Sauvetage à Jaedenar
    .target 11016
    .isOnQuest 5202
step
    .goto Felwood,36.21,55.47
    >>Escorte |cRXP_FRIENDLY_Arko'narin|r jusqu'à son équipement puis hors de Shadow Hold. |cRXP_WARN_Point d'arrivée non vérifié en jeu|r
    .complete 5203,1
    .isOnQuest 5203
step
    .goto Felwood,51.21,82.11
    >>Retourne au sanctuaire et parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5242 >>Rends Un coup final
    .target 10922
    .isOnQuest 5242
step
    .goto Felwood,51.35,82.01
    >>Parle à |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5385 >>Rends Les restes de Trey Lightforge
    .target 11019
    .isOnQuest 5385
step
    .goto Felwood,51.35,82.01
    >>Parle à |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5203 >>Rends Sauvetage à Jaedenar
    .target 11019
    .isOnQuest 5203
step
    #label FinGangrebois
    +|cRXP_WARN_Gangrebois fini. Vole vers Orgrimmar et prends le zeppelin pour Undercity|r. Coche pour continuer
step
    .xp 53 >>|cRXP_WARN_Niveau 53 avant les Maleterres (Une question de temps le demande). S'il manque un peu, tue des satyres de Jaedenar avant de partir|r

-- ===== Undercity et la Barricade =====
step
    .goto Undercity,63.90,44.08
    >>À Undercity (zeppelin depuis Orgrimmar ou Grom'gol), parle au |cRXP_FRIENDLY_Messager Balthazad|r
    .accept 5094 >>Accepte Un appel aux armes : les Maleterres
    .target 10879
    .isQuestAvailable 5093
    .isQuestAvailable 5095
    .isNotOnQuest 5093
    .isNotOnQuest 5095
step
    #completewith Barricade
    .goto Tirisfal Glades,83.10,69.50,30 >>Sors d'Undercity et suis la route à l'est jusqu'à la Barricade
step
    .goto Tirisfal Glades,83.13,68.94
    >>Parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5094 >>Rends Un appel aux armes : les Maleterres
    .target 10837
    .isOnQuest 5094
step
    .goto Tirisfal Glades,83.13,68.94
    >>Parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5093 >>Rends Un appel aux armes : les Maleterres
    .target 10837
    .isOnQuest 5093
step
    .goto Tirisfal Glades,83.13,68.94
    >>Parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5095 >>Rends Un appel aux armes : les Maleterres
    .target 10837
    .isOnQuest 5095
step
    #label Barricade
    .goto Tirisfal Glades,83.13,68.94
    >>Parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .accept 5096 >>Accepte Diversions écarlates
    .target 10837
step
    .goto Tirisfal Glades,83.17,69.09
    >>Prends des |cRXP_LOOT_Flammes en bouteille|r dans la |cRXP_PICK_Boîte d'inflammables|r à côté de Derrington
    .collect 12814,1

-- ===== Ferme de Felstone et camp écarlate =====
step
    .goto Western Plaguelands,38.40,54.05
    >>Entre dans les Maleterres et parle à |cRXP_FRIENDLY_Janice Felstone|r, à la ferme de Felstone
    .accept 5021 >>Accepte Mieux vaut tard que jamais
    .target 10778
step
    .goto Western Plaguelands,38.73,55.24
    >>Ouvre le |cRXP_PICK_Colis de Janice|r dans l'écurie
    .turnin 5021 >>Rends Mieux vaut tard que jamais
    .accept 5023 >>Accepte Mieux vaut tard que jamais
step
    .goto Western Plaguelands,40.72,52.04
    >>Au camp avancé écarlate, au nord-est de la ferme, mets le feu à la |cRXP_PICK_Tente de commandement|r puis plante la |cRXP_LOOT_Bannière du Fléau|r
    .complete 5096,1
    .use 12807
    .mob 10605
    .mob 1831

-- ===== Barricade et Undercity =====
step
    .goto Tirisfal Glades,83.13,68.94
    >>Retourne à la Barricade et parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5096 >>Rends Diversions écarlates
    .accept 5098 >>Accepte Tout au long des tours de guet
    .accept 5228 >>Accepte Les chaudrons du Fléau
    .target 10837
step
    .goto Tirisfal Glades,83.04,71.91
    >>Parle à la |cRXP_FRIENDLY_Prêtresse des ombres Vandis|r
    .turnin 5228 >>Rends Les chaudrons du Fléau
    .accept 5229 >>Accepte Cible : le Champ de Felstone
    .target 11055
step
    .goto Undercity,69.79,43.16
    >>Retourne à Undercity par la route de l'ouest et parle au |cRXP_FRIENDLY_Surveillant royal Bauhaus|r, près du registre des guildes
    .turnin 5023 >>Rends Mieux vaut tard que jamais
    .accept 5049 >>Accepte Le blues de Jeremiah
    .target 10781
step
    .goto Undercity,67.60,44.16
    >>Parle à |cRXP_FRIENDLY_Jeremiah Payson|r, sous l'escalier
    .turnin 5049 >>Rends Le blues de Jeremiah
    .accept 5050 >>Accepte Charme porte-bonheur
    .target 8403

-- ===== Champ de Felstone =====
step
    .goto Western Plaguelands,38.40,54.05
    >>Retourne voir |cRXP_FRIENDLY_Janice Felstone|r
    .turnin 5050 >>Rends Charme porte-bonheur
    .accept 5051 >>Accepte Deux moitiés deviennent Une
    .target 10778
step
    .goto Western Plaguelands,37.60,56.30
    >>Tue les |cRXP_ENEMY_Goules jacassantes|r du champ pour l'|cRXP_LOOT_Autre demi-charme|r, puis utilise le |cRXP_LOOT_Demi-charme|r pour les assembler
    .complete 5051,1 --Charme porte-bonheur
    .use 12721
    .use 12722
    .mob 10801
step
    .goto Western Plaguelands,36.93,57.41
    >>Tue le |cRXP_ENEMY_Seigneur du Chaudron Bilegueule|r et prends sa |cRXP_LOOT_Clé|r. |cRXP_WARN_Unique : attendez sa réapparition si un seul joueur a la clé|r
    .complete 5229,1 --Clé du chaudron du Champ de Felstone
    .mob 11075
step
    .goto Western Plaguelands,37.25,56.78
    >>Ouvre le |cRXP_PICK_Chaudron du Fléau|r
    .turnin 5229 >>Rends Cible : le Champ de Felstone
    .accept 5230 >>Accepte Retour à la Barricade
step
    .goto Western Plaguelands,38.40,54.05
    >>Rends le charme à |cRXP_FRIENDLY_Janice Felstone|r
    .turnin 5051 >>Rends Deux moitiés deviennent Une
    .target 10778

-- ===== Andorhal : Chromie et les tours =====
step
    .goto Western Plaguelands,39.46,66.76
    >>Parle à |cRXP_FRIENDLY_Chromie|r, dans l'auberge d'Andorhal
    .accept 4971 >>Accepte Une question de temps
    .target 10667
step
    .goto Western Plaguelands,42.33,66.24
    >>Marque la |cRXP_PICK_Tour deux|r en te tenant dans l'entrée
    .complete 5098,2
step
    .goto Western Plaguelands,44.30,63.25
    >>Marque la |cRXP_PICK_Tour trois|r
    .complete 5098,3
step
    .goto Western Plaguelands,46.40,62.50
    >>Utilise le |cRXP_LOOT_Déplaceur temporel|r près des silos et tue les |cRXP_ENEMY_Parasites temporels|r qui sortent
    .complete 4971,1 --Parasite temporel (10)
    .use 12627
    .mob 10717
step
    .goto Western Plaguelands,46.62,71.05
    >>Marque la |cRXP_PICK_Tour quatre|r
    .complete 5098,4
step
    .goto Western Plaguelands,40.05,71.60
    >>Marque la |cRXP_PICK_Tour un|r
    .complete 5098,1
step
    .goto Western Plaguelands,39.46,66.76
    >>Retourne voir |cRXP_FRIENDLY_Chromie|r
    .turnin 4971 >>Rends Une question de temps
    .accept 4972 >>Accepte Arrêt du temps
    .target 10667
step
    .goto Western Plaguelands,42.00,69.50
    >>Ouvre les |cRXP_PICK_Petits coffrets|r dans les décombres d'Andorhal pour les |cRXP_LOOT_Montres|r
    .complete 4972,1 --Montre d'Andorhal (5)
step
    .goto Western Plaguelands,39.46,66.76
    >>Retourne voir |cRXP_FRIENDLY_Chromie|r
    .turnin 4972 >>Rends Arrêt du temps
    .target 10667

-- ===== Barricade =====
step
    .goto Tirisfal Glades,83.13,68.94
    >>Retourne à la Barricade et parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5098 >>Rends Tout au long des tours de guet
    .target 10837
step
    .goto Tirisfal Glades,83.04,71.91
    >>Parle à la |cRXP_FRIENDLY_Prêtresse des ombres Vandis|r
    .turnin 5230 >>Rends Retour à la Barricade
    .accept 5231 >>Accepte Cible : les Larmes de Dalson
    .target 11055

-- ===== Larmes de Dalson =====
step
    .goto Western Plaguelands,46.11,52.61
    >>Tue le |cRXP_ENEMY_Seigneur du Chaudron Malvinious|r et prends sa |cRXP_LOOT_Clé|r
    .complete 5231,1 --Clé du chaudron des Larmes de Dalson
    .mob 11077
step
    .goto Western Plaguelands,46.18,51.90
    >>Ouvre le |cRXP_PICK_Chaudron du Fléau|r
    .turnin 5231 >>Rends Cible : les Larmes de Dalson
    .accept 5232 >>Accepte Retour à la Barricade
step
    .goto Western Plaguelands,47.71,49.87
    >>Tue le |cRXP_ENEMY_Squelette errant|r autour de la ferme et prends la |cRXP_LOOT_Clé des toilettes|r
    .collect 12738,1
    .mob 10816
step
    .goto Western Plaguelands,48.23,49.67
    >>Ouvre les |cRXP_PICK_Toilettes|r derrière la ferme avec la clé (accepte et rends Enfermé), le |cRXP_ENEMY_Fermier Dalson|r en sort. Tue-le |cRXP_ENEMY_Fermier Dalson|r et prends la |cRXP_LOOT_Clé du cabinet|r. |cRXP_WARN_Si un seul joueur l'a, refaites squelette et toilettes|r
    .collect 12739,1
    .mob 10836
step
    .goto Western Plaguelands,47.35,49.63
    >>Ouvre le |cRXP_PICK_Cabinet verrouillé|r à l'étage de la ferme
    .accept 5060 >>Accepte Enfermé
    .turnin 5060 >>Rends Enfermé

-- ===== Nord : Kirsta Deepshadow =====
step
    .goto Western Plaguelands,51.92,28.06
    >>Monte au nord et parle à |cRXP_FRIENDLY_Kirsta Deepshadow|r, sur la colline à l'est de l'Âtreval
    .accept 6004 >>Accepte Un travail inachevé
    .target 11610
step
    .goto Western Plaguelands,51.70,44.40
    >>Au sud de la scierie de la Pinède, tue 2 |cRXP_ENEMY_Médecins|r et 2 |cRXP_ENEMY_Chasseresses écarlates|r
    .complete 6004,1 --Médecin écarlate (2)
    .complete 6004,2 --Chasseresse écarlate (2)
    .mob 10605
    .mob 1831
step
    .goto Western Plaguelands,52.80,37.50
    >>À la scierie de la Pinède, tue 2 |cRXP_ENEMY_Mages|r et 2 |cRXP_ENEMY_Chevaliers écarlates|r
    .complete 6004,3 --Mage écarlate (2)
    .complete 6004,4 --Chevalier écarlate (2)
    .mob 1826
    .mob 1833
step
    .goto Western Plaguelands,51.92,28.06
    >>Retourne voir |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .turnin 6004 >>Rends Un travail inachevé
    .accept 6023 >>Accepte Un travail inachevé
    .target 11610
step
    .goto Western Plaguelands,57.83,36.10
    >>Tue le |cRXP_ENEMY_Veneur Radley|r, à l'est de la scierie
    .complete 6023,1 --Veneur Radley
    .mob 11613
step
    .goto Western Plaguelands,55.15,23.62
    >>Tue le |cRXP_ENEMY_Cavalier Durgen|r, en haut de la tour de Mardenholde
    .complete 6023,2 --Cavalier Durgen
    .mob 11611
step
    .goto Western Plaguelands,51.92,28.06
    >>Retourne voir |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .turnin 6023 >>Rends Un travail inachevé
    .target 11610
step
    .goto Western Plaguelands,51.92,28.06
    >>Parle à |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .accept 6025 >>Accepte Un travail inachevé
    .target 11610
    .xp <55,1
step
    .goto Western Plaguelands,45.81,18.25
    >>Entre dans l'Âtreval et monte sur un point haut pour observer la ville. |cRXP_WARN_Écarlates de niveau 58 à 60 : évite les groupes|r
    .complete 6025,1
    .isOnQuest 6025
step
    .goto Western Plaguelands,51.92,28.06
    >>Retourne voir |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .turnin 6025 >>Rends Un travail inachevé
    .target 11610
    .isOnQuest 6025

-- ===== Barricade =====
step
    .goto Tirisfal Glades,83.04,71.91
    >>Retourne à la Barricade et parle à la |cRXP_FRIENDLY_Prêtresse des ombres Vandis|r
    .turnin 5232 >>Rends Retour à la Barricade
    .accept 5233 >>Accepte Cible : le Repaire putride
    .target 11055

-- ===== Repaire putride : Mulgris =====
step
    .goto Western Plaguelands,53.73,64.66
    >>Parle à |cRXP_FRIENDLY_Mulgris Deepriver|r, au Repaire putride
    .accept 4984 >>Accepte La faune et la flore souffrent aussi
    .target 10739
step
    .goto Western Plaguelands,52.88,66.08
    >>Tue le |cRXP_ENEMY_Seigneur du Chaudron Razarch|r et prends sa |cRXP_LOOT_Clé|r
    .complete 5233,1 --Clé du chaudron du Repaire putride
    .mob 11076
step
    .goto Western Plaguelands,53.02,65.61
    >>Ouvre le |cRXP_PICK_Chaudron du Fléau|r
    .turnin 5233 >>Rends Cible : le Repaire putride
    .accept 5234 >>Accepte Retour à la Barricade
step
    .goto Western Plaguelands,47.00,59.50
    >>Tue les |cRXP_ENEMY_Loups malades|r à l'ouest, entre le Repaire et Andorhal. S'il en manque, remonte vers le nord (46,46), où ils sont plus nombreux
    .complete 4984,1 --Loup malade (8)
    .mob 1817
step
    .goto Western Plaguelands,53.73,64.66
    >>Retourne voir |cRXP_FRIENDLY_Mulgris Deepriver|r
    .turnin 4984 >>Rends La faune et la flore souffrent aussi
    .accept 4985 >>Accepte La faune et la flore en souffrent aussi
    .target 10739
step
    .goto Western Plaguelands,55.80,60.50
    >>Tue les |cRXP_ENEMY_Grizzlys malades|r autour du Repaire
    .complete 4985,1 --Grizzly malade (8)
    .mob 1816
step
    .goto Western Plaguelands,53.73,64.66
    >>Retourne voir |cRXP_FRIENDLY_Mulgris Deepriver|r
    .turnin 4985 >>Rends La faune et la flore en souffrent aussi
    .target 10739

-- ===== Barricade =====
step
    .goto Tirisfal Glades,83.04,71.91
    >>Retourne à la Barricade et parle à la |cRXP_FRIENDLY_Prêtresse des ombres Vandis|r
    .turnin 5234 >>Rends Retour à la Barricade
    .target 11055
step
    .xp 54 >>|cRXP_WARN_Niveau 54 avant le Berceau-de-l'Hiver (mobs 54-58). S'il manque un peu, tue des loups et des grizzlys malades dans les Maleterres avant de partir|r
step
    #label FinMaleterresOuest
    +|cRXP_WARN_Maleterres finies. Zeppelin d'Undercity vers Orgrimmar, puis vol vers le poste de la Vénéneuse (Gangrebois) et monte au nord jusqu'au tunnel des Grumegueules|r. Coche pour continuer

-- ===== Arrivée par le tunnel des Grumegueules =====
step
    #completewith ArriveeTunnel
    .goto Felwood,64.77,8.13,30 >>Va au nord du Gangrebois, à l'entrée du repaire des Grumegueules (vol vers le poste de la Vénéneuse si besoin)
step
    #label ArriveeTunnel
    .goto Winterspring,27.73,34.50,30 >>Traverse le tunnel jusqu'au Berceau-de-l'Hiver. |cRXP_WARN_Sous Neutre avec les Grumegueules, les furbolgs du tunnel peuvent t'attaquer : traverse sur ta monture sans t'arrêter|r
step
    .goto Winterspring,27.73,34.50
    >>Parle à |cRXP_FRIENDLY_Salfa|r à la sortie du tunnel
    .accept 8464 >>Accepte Les Tombe-hiver s'agitent
    .target 11556
    .isQuestTurnedIn 8461

-- ===== Donova Snowden et les camps de l'ouest =====
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r près des sources chaudes
    .turnin 3908 >>Rends C'est un Secret pour tout le monde
    .target 9298
    .isOnQuest 3908
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 980 >>Rends Les nouvelles sources
    .target 9298
    .isOnQuest 980
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r
    .accept 4842 >>Accepte Sources étranges
    .target 9298
    .isQuestTurnedIn 980
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5082 >>Accepte La menace des Tombe-hiver
    .target 9298
step
    #completewith FinCampsOuest
    >>Ramasse le |cRXP_LOOT_Flacon d'eau de feu vide|r s'il tombe d'un furbolg Tombe-hiver
    >>|cRXP_WARN_Utilise l'objet pour lancer la quête|r
    .collect 12771,1,5083,1
    .accept 5083 >>Accepte L'eau de feu de Tombe-hiver
    .use 12771
step
    .goto Winterspring,31.80,36.30
    >>Au nord de Donova, tue les |cRXP_ENEMY_Guides|r, |cRXP_ENEMY_Protecteurs|r et |cRXP_ENEMY_Totémiques Tombe-hiver|r
    .complete 5082,1 --Guide Tombe-hiver (8)
    .complete 5082,2 --Protecteur Tombe-hiver (8)
    .complete 5082,3 --Totémique Tombe-hiver (8)
    .mob 7442
    .mob 7440
    .mob 7441
step
    #label FinCampsOuest
    .goto Winterspring,40.60,43.40
    >>Finis au camp à l'est de Donova. |cRXP_WARN_Peu de protecteurs à l'ouest : attends leur réapparition ou finis-les au village Tombe-hiver (67,35)|r
    .complete 5082,1 --Guide Tombe-hiver (8)
    .complete 5082,2 --Protecteur Tombe-hiver (8)
    .complete 5082,3 --Totémique Tombe-hiver (8)
    .mob 7442
    .mob 7440
    .mob 7441
step
    .goto Winterspring,31.27,45.16
    >>Retourne voir |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5082 >>Rends La menace des Tombe-hiver
    .turnin -5083 >>Rends L'eau de feu de Tombe-hiver
    .target 9298
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5084 >>Accepte Corrompu
    .target 9298
    .isQuestTurnedIn 5083
step
    .goto Felwood,60.20,5.84
    >>Repasse le tunnel et fouille le |cRXP_PICK_Chaudron des Mort-bois|r, juste à l'ouest de la sortie côté Gangrebois
    .turnin 5084 >>Rends Corrompu
    .accept 5085 >>Accepte Gelée mystère
    .isOnQuest 5084
step
    .goto Winterspring,31.27,45.16
    >>Reviens voir |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5085 >>Rends Gelée mystère
    .target 9298
    .isOnQuest 5085

-- ===== Long-guet =====
step
    #completewith ArriveeLongGuet
    .goto Winterspring,60.47,36.30,40 >>Suis la route vers l'est jusqu'à Long-guet
step
    #label ArriveeLongGuet
    .goto Winterspring,60.47,36.30
    >>Parle à |cRXP_FRIENDLY_Yugrek|r
    .fp Everlook >>Prends le point de vol de Long-guet
    .target 11139
step
    .goto Winterspring,61.33,36.92
    >>Parle à |cRXP_FRIENDLY_Nami|r
    .turnin 92008 >>Rends Pièces de premier choix
    .target 228216
    .isOnQuest 92008
step
    .goto Winterspring,60.88,37.62
    >>Parle à |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .accept 3783 >>Accepte Yéti ? Y es-tu ?
    .target 10305
step
    .goto Winterspring,61.63,38.61
    >>Parle à |cRXP_FRIENDLY_Felnok Steelspring|r
    .turnin 4808 >>Rends Felnok Steelspring
    .target 10468
    .isOnQuest 4808
step
    .goto Winterspring,61.36,38.83
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Vizzie|r
    .turnin 93197 >>Rends Rétablissement des communications
    .target 11118
    .isOnQuest 93197
step
    .goto Winterspring,61.36,38.83
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Vizzie|r
    .accept 93406 >>Accepte Livraison décongelée
    .target 11118
    .isQuestTurnedIn 93197
    .xp <56,1

-- ===== Nord : yétis =====
step
    #completewith FinYetisNord
    >>Ramasse le |cRXP_LOOT_Courrier manquant|r sur les yétis
    .complete 93406,1 --Courrier manquant (4)
    .isOnQuest 93406
step
    #label FinYetisNord
    .goto Winterspring,59.50,31.80
    >>Tue les |cRXP_ENEMY_Yétis Chardon de glace|r autour de la grotte pour leur |cRXP_LOOT_Fourrure épaisse|r
    >>|cRXP_WARN_~17 kills|r
    .complete 3783,1 --Fourrure épaisse de yéti (10)
    .mob 7458

-- ===== Long-guet, puis l'est =====
step
    .goto Winterspring,60.88,37.62
    >>Rentre à Long-guet et parle à |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 3783 >>Rends Yéti ? Y es-tu ?
    .accept 977 >>Accepte Yéti ? Y es-tu ?
    .target 10305
step
    #completewith FinEst
    >>Ramasse le |cRXP_LOOT_Courrier manquant|r sur les yétis
    .complete 93406,1 --Courrier manquant (4)
    .isOnQuest 93406
step
    .goto Winterspring,67.20,37.00
    >>Au village Tombe-hiver, à l'est, tue les |cRXP_ENEMY_Chamans|r, |cRXP_ENEMY_Protecteurs|r et |cRXP_ENEMY_Ursas Tombe-hiver|r
    .complete 8464,1 --Chaman Tombe-hiver (8)
    .complete 8464,2 --Protecteur Tombe-hiver (8)
    .complete 8464,3 --Ursa Tombe-hiver (8)
    .mob 7439
    .mob 7440
    .mob 7438
    .isOnQuest 8464
step
    #label FinEst
    .goto Winterspring,69.80,40.50
    >>Dans les collines Chardon de glace, tue les |cRXP_ENEMY_Matriarches|r et |cRXP_ENEMY_Patriarches Chardon de glace|r pour leurs |cRXP_LOOT_Cornes|r
    >>|cRXP_WARN_~9 kills, mobs 56-58 : un à la fois|r
    .complete 977,1 --Corne de yéti en parfait état (2)
    .mob 7459
    .mob 7460
step
    .goto Winterspring,60.88,37.62
    >>Rentre à Long-guet et parle à |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 977 >>Rends Yéti ? Y es-tu ?
    .target 10305
step
    .goto Winterspring,61.36,38.83
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Vizzie|r
    .turnin 93406 >>Rends Livraison décongelée
    .target 11118
    .isOnQuest 93406

-- ===== Sud : gorge du Murmure noir =====
step
    .goto Winterspring,59.82,74.25,15
    >>Va jusqu'à la gorge du Murmure noir, au sud
    .complete 4842,1 --Découvrir la gorge du Murmure noir
    .isOnQuest 4842
step
    .goto Winterspring,31.27,45.16
    >>Retourne à l'ouest voir |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 4842 >>Rends Sources étranges
    .turnin -5083 >>Rends L'eau de feu de Tombe-hiver
    .target 9298
    .isOnQuest 4842
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5083 >>Rends L'eau de feu de Tombe-hiver
    .target 9298
    .isOnQuest 5083
step
    .goto Winterspring,27.73,34.50
    >>Parle à |cRXP_FRIENDLY_Salfa|r à l'entrée du tunnel
    .turnin 8464 >>Rends Les Tombe-hiver s'agitent
    .target 11556
    .isOnQuest 8464
step
    .goto Winterspring,67.81,27.43
    >>Si tu as fait le temple d'Atal'Hakkar, porte le message d'Eranikus à |cRXP_FRIENDLY_Umbranse l'Implorateur d'esprits|r, au nord-est de Long-guet
    .turnin 3512 >>Rends Par les mots d'Eranikus
    .target 8588
    .isOnQuest 3512
step
    #label FinBerceau
    +|cRXP_WARN_Fin du speedrun. Repasse le tunnel, vole du poste de la Vénéneuse vers Bois-brisé et remonte au sanctuaire d'Émeraude (sud du Gangrebois) : le guide Mont Hyjal commence là, avec ta copine|r. Coche pour continuer
]])
