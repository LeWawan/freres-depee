if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : speedrun druide Farouche, Horde, partie 2 (50-53). Méthode et sources dans l'en-tête de la partie 1.
-- Azshara -> Un'Goro (chaîne de druide 9052, 9051, 9053) -> Gangrebois -> Temple englouti -> Kargath -> Steppes
--   ardentes -> Profondeurs de Rochenoire (passage 1) -> Orgrimmar -> Berceau-de-l'Hiver. Non testé en jeu.
-- 9053 : la Liane putride tombe sur Atal'alarion (QuestieDB), rendue à Torwa après Orgrimmar (rattrapage en fin de partie 4).
-- Azshara commence dès ~48,6. Coupes : voir Horde-Speedrun-Guerrier.lua et Horde-Speedrun-Guerrier-Donjons1.lua.
RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde Druid
#name 50-53 Speedrun Druide
#displayname [FDP] Speedrun druide solo et donjons, partie 2
#version 1
#group Guide FDP (Horde)
#subgroup Speedrun
#next 53-55 Speedrun Druide

-- ===== Azshara : Valormok et Loh'atu =====
step
    #completewith SPArriveeValormok
    .goto Azshara,21.96,49.62,40 >>Va à Valormok, à l'ouest d'Azshara. |cRXP_WARN_Tu n'as pas ce point de vol : vole d'Orgrimmar au poste de Bois-brisé (Ashenvale), puis suis la route vers l'est jusqu'à Azshara|r
step
    #label SPArriveeValormok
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
step
    #completewith SPFinPeaux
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
    #label SPFinPeaux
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

-- ===== Azshara : Eldarath, Orgrimmar, Xylem =====
step
    #completewith SPTablettes
    .goto Azshara,46.80,53.60,0
    >>Fouille le |cRXP_PICK_Sable meuble|r avec la |cRXP_LOOT_Truelle à trésor 3000|r. Les |cRXP_ENEMY_Fouisseurs makrinnis|r en donnent aussi
    .complete 91568,1 --Fragment de trésor de Bien-né (10)
    .use 246683
    .mob 247470
step
    #label SPTablettes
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

-- ===== Azshara : legashi et Kim'jael =====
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
step
    #completewith SPTomeKaldorei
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
    #label SPTomeKaldorei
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
    .isQuestComplete 3505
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
    .isQuestComplete 91497
step
    .goto Azshara,59.53,31.24
    >>Retourne au |cRXP_FRIENDLY_Tome d'invocation sin'dorei|r
    .accept 91500 >>Accepte Un stratagème explosif
    .accept 91538 >>Accepte Le tome d'invocation sin'dorei
    .target 247449
    .isQuestTurnedIn 91497
step
    .goto Azshara,59.51,31.37
    >>Brise les sceaux, puis tue le |cRXP_ENEMY_Magus Rimtori|r et prends sa |cRXP_LOOT_Tête|r. |cRXP_WARN_Niveau 55 non élite : tire-le seul, garde Écorce et une potion|r
    .complete 91500,1 --Tête du magus Rimtori
    .mob 8578
    .isOnQuest 91500
step
    #label SPFinCampThalassien
    .goto Azshara,53.45,21.82
    >>Retourne voir |cRXP_FRIENDLY_Kim'jael|r
    .turnin 3601 >>Rends Kim'jael évidemment !
    .target 8420

-- ===== Azshara : Ursolan et rendus =====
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
step
    .goto Azshara,22.26,51.48
    >>Parle à |cRXP_FRIENDLY_Ag'tor Bloodfist|r
    .turnin 91500 >>Rends Un stratagème explosif
    .accept 91531 >>Accepte Vengeance accomplie
    .target 8576
    .isQuestComplete 91500
step
    .goto Azshara,22.26,51.48
    >>Parle à |cRXP_FRIENDLY_Ag'tor Bloodfist|r
    .accept 91531 >>Accepte Vengeance accomplie
    .target 8576
    .isQuestTurnedIn 91500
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
    #label SPFinAzshara
    +|cRXP_WARN_Azshara finie. À Orgrimmar, vole vers Gadgetzan (Tanaris) pour Un'Goro|r. Coche pour continuer

-- ===== Niveau 50 =====
step
    .xp 50 >>Niveau 50 avant Un'Goro : plusieurs quêtes et ta chaîne de druide le demandent. S'il en manque un peu, refais Zul'Farrak en tank ou en soigneur

-- ===== Un'Goro : Torwa et la chaîne de druide =====
step
    #completewith SPArriveeTorwa
    .goto Un'Goro Crater,71.64,75.96,40 >>Depuis Gadgetzan, va au sud-ouest de Tanaris et descends la rampe dans le cratère. |cRXP_FRIENDLY_Torwa Pathfinder|r campe en bas, au sud-est. |cRXP_WARN_Rampe non vérifiée en jeu. Attention aux diablosaures élites qui patrouillent|r
step
    #label SPArriveeTorwa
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
    #completewith SPGlandes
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
    #label SPGlandes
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
step
    .goto Un'Goro Crater,71.64,75.96
    >>Parle à |cRXP_FRIENDLY_Torwa Pathfinder|r. |cRXP_WARN_Quête de druide, niveau 50|r
    .accept 9052 >>Accepte Le poison de Pétale-de-sang
    .target 9619
    .xp <50,1
step
    #completewith DruideTorwa
    >>Ramasse les |cRXP_PICK_Pousses de Pétale-de-sang|r au sol pour les |cRXP_LOOT_Chapeaux de sang|r, partout dans le cratère
    .complete 9052,1 --Chapeau de sang (8)
    .isOnQuest 9052

-- ===== Un'Goro : refuge et nord-est =====
step
    #completewith SPArriveeRefuge
    .goto Un'Goro Crater,45.22,5.84,40 >>Remonte au nord par l'est jusqu'au Refuge de l'Ornithologue. |cRXP_WARN_Garde Lar'korwi pour plus tard : il se fait près du pylône est|r
step
    #label SPArriveeRefuge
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
step
    #completewith SPRetourRefuge
    >>Ramasse les |cRXP_PICK_Cristaux de puissance|r partout sur la route (amas de cristaux colorés au sol). |cRXP_WARN_~28 cristaux, à ramasser au fil de la boucle|r
    .complete 4284,1 --Cristal de puissance rouge (7)
    .complete 4284,2 --Cristal de puissance jaune (7)
    .complete 4284,3 --Cristal de puissance vert (7)
    .complete 4284,4 --Cristal de puissance bleu (7)
step
    #completewith SPFinUngoro
    >>Si un mob lâche un |cRXP_LOOT_Journal abîmé|r, utilise-le pour lancer la quête
    .collect 11116,1,3884,1
    .accept 3884 >>Accepte Le journal de Williden
    .use 11116
    .isQuestAvailable 3884
step
    #completewith SPAMi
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
    #label SPAMi
    .goto Un'Goro Crater,66.10,16.10
    >>Tue les |cRXP_ENEMY_Gorilles|r, |cRXP_ENEMY_Marteleurs|r et |cRXP_ENEMY_Foudroyeurs d'Un'Goro|r pour leurs |cRXP_LOOT_Peaux|r. |cRXP_WARN_~30 kills. Laisse U'cha dans la grotte pour plus tard|r
    .complete 4289,1 --Peau de gorille d'Un'Goro (2)
    .complete 4289,2 --Peau de Marteleur d'Un'Goro (2)
    .complete 4289,3 --Peau de Foudroyeur d'Un'Goro (2)
    .mob 6514
    .mob 6513
    .mob 6516
step
    #completewith SPCaisse
    .goto Un'Goro Crater,64.00,30.00,0
    >>En descendant vers le sud, tue les |cRXP_ENEMY_Flagellants|r et les |cRXP_ENEMY_Batteurs Pétale-de-sang|r
    .complete 4145,1 --Flagellant Pétale-de-sang (5)
    .complete 4145,4 --Batteur Pétale-de-sang (5)
    .mob 6509
    .mob 6511
step
    #label SPCaisse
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

-- ===== Un'Goro : ruche, os et ouest =====
step
    #completewith SPRuche
    .goto Un'Goro Crater,55.00,65.00,0
    >>En route vers le sud, finis les |cRXP_ENEMY_Ecorcheurs Pétale-de-sang|r et les |cRXP_ENEMY_Pterreurdactyles|r
    .complete 4145,3 --Ecorcheur Pétale-de-sang (5)
    .complete 4501,1 --Pterreurdactyle (10)
    .mob 6510
    .mob 9166
step
    #label SPRuche
    .goto Un'Goro Crater,48.70,85.30
    >>Entre dans la ruche Gorishi (le Repli sinueux) et utilise la |cRXP_LOOT_Fiole de raclage|r dans la salle aux larves suspendues
    .complete 3883,1 --Echantillon de paroi de la ruche
    .use 11132
step
    .goto Un'Goro Crater,48.10,81.50
    >>Autour et dans la ruche, tue les |cRXP_ENEMY_Guêpes|r et les |cRXP_ENEMY_Dards Gorishi|r pour leurs |cRXP_LOOT_Dards|r
    .complete 9052,2 --Dard de Gorishi (8)
    .mob 6551
    .mob 6554
    .isOnQuest 9052
step
    .goto Un'Goro Crater,50.00,82.00
    >>Si besoin, finis les |cRXP_ENEMY_Pterreurdactyles|r autour de la ruche
    .complete 4501,1 --Pterreurdactyle (10)
    .mob 9166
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
step
    #completewith SPKrakle
    .goto Un'Goro Crater,32.00,46.00,0
    >>Tue les |cRXP_ENEMY_Pterreurdactyles frénétiques|r et les |cRXP_ENEMY_Trappeurs Pétale-de-sang|r de l'ouest
    .complete 4501,2 --Pterreurdactyle frénétique (15)
    .complete 4145,2 --Trappeur Pétale-de-sang (5)
    .mob 9167
    .mob 6512
step
    #label SPKrakle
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

-- ===== Un'Goro : Fournaise et rendus =====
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
    #label SPRetourRefuge
    .goto Un'Goro Crater,43.71,8.29
    >>Escorte |cRXP_FRIENDLY_Ringo|r jusqu'à Spraggle au Refuge. |cRXP_WARN_S'il s'évanouit, utilise la Gourde de Spraggle sur lui|r
    .complete 4491,1
    .use 11804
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

-- ===== Un'Goro : pylônes et Torwa =====
step
    .goto Un'Goro Crater,23.86,59.19
    >>Traverse le cratère au sud-ouest jusqu'au |cRXP_PICK_Pylône de cristal ouest|r
    .complete 4288,1 --Pylône ouest découvert
step
    .goto Un'Goro Crater,30.93,50.44
    >>Retourne voir |cRXP_FRIENDLY_Krakle|r
    .turnin 974 >>Rends À la recherche de la source
    .target 10302
    .isQuestComplete 974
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
    #label DruideTorwa
    .goto Un'Goro Crater,71.55,57.40
    >>Finis les |cRXP_LOOT_Chapeaux de sang|r sur les pousses au nord de Torwa (aussi en 70.5,54.6 et 72.9,47.2)
    .complete 9052,1 --Chapeau de sang (8)
    .isOnQuest 9052
step
    .goto Un'Goro Crater,71.64,75.96
    >>Parle à |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 9052 >>Rends Le poison de Pétale-de-sang
    .accept 9051 >>Accepte Test de toxicité
    .target 9619
    .isQuestComplete 9052
step
    .goto Un'Goro Crater,71.64,75.96
    >>Parle à |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 9051 >>Accepte Test de toxicité
    .target 9619
    .isQuestTurnedIn 9052
step
    .goto Un'Goro Crater,74.20,33.04,60,0
    .goto Un'Goro Crater,57.29,61.75,60,0
    .goto Un'Goro Crater,57.26,23.68
    >>Pique un |cRXP_ENEMY_Diablosaure|r avec l'|cRXP_LOOT_Aiguillon de diablosaure|r. |cRXP_WARN_Élites 54-56 : ne le tue pas. Pique, puis fuis en forme de voyage|r
    .complete 9051,1 --Diablosaure piqué
    .use 22432
    .unitscan Diablosaure
    .isOnQuest 9051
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
    #label SPFinUngoro
    .goto Un'Goro Crater,71.64,75.96
    >>Parle à |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 9051 >>Rends Test de toxicité
    .accept 9053 >>Accepte Un meilleur ingrédient
    .target 9619
    .isQuestComplete 9051
step
    .goto Un'Goro Crater,71.64,75.96
    >>Parle à |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 9053 >>Accepte Un meilleur ingrédient
    .target 9619
    .isQuestTurnedIn 9051
step
    #completewith SPArriveeGrifleur
    .goto Moonglade,52.53,40.57,30 >>Lance |cRXP_WARN_Téléportation : Reflet-de-Lune|r et passe chez ton entraîneur, |cRXP_FRIENDLY_Loganaar|r. Vole ensuite aux Pitons-du-Tonnerre avec |cRXP_FRIENDLY_Bunthen Plainswind|r (44.3,45.9), réservé aux druides, puis vers le poste de Bois-brisé (Ashenvale)
    .isQuestAvailable 8460

-- ===== Gangrebois : Mort-bois et sanctuaire d'Émeraude =====
step
    #completewith SPArriveeGrifleur
    .goto Felwood,50.93,85.01,40 >>Depuis le poste de Bois-brisé (Ashenvale), prends la route du nord jusqu'au sud de Gangrebois
    .isQuestAvailable 8460
step
    #label SPArriveeGrifleur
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

-- ===== Gangrebois : poste de la Vénéneuse et Jaedenar =====
step
    #completewith SPArriveeVeneneuse
    .goto Felwood,34.44,53.96,40 >>Suis la route vers le nord-ouest jusqu'au poste de la Vénéneuse
step
    #label SPArriveeVeneneuse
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
    .isOnQuest 4506
step
    .goto Felwood,34.21,52.34
    >>Le |cRXP_FRIENDLY_Sabre corrompu|r te suit : ramène-le à |cRXP_FRIENDLY_Winna Hazzard|r. Si ce n'est pas fait, utilise le panier au bord du puits
    .complete 4506,1
    .turnin 4506 >>Rends Sabres corrompus
    .use 12565
    .target 9996

-- ===== Gangrebois : val de la Balafre et nord =====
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
step
    .goto Felwood,57.80,22.20
    >>Au nord, tue les |cRXP_ENEMY_Ecorcheurs|r et |cRXP_ENEMY_Déchireurs Crochebois|r pour leur |cRXP_LOOT_Ambre de sang|r
    >>|cRXP_WARN_~19 kills|r
    .complete 4102,1 --Ambre de sang (15)
    .mob 7100
    .mob 7101
step
    #completewith SPArriveeNafien
    .goto Felwood,64.77,8.13,30 >>Suis la route vers le nord jusqu'à l'entrée du repaire des Grumegueules
    .isOnQuest 8462
step
    #label SPArriveeNafien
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

-- ===== Gangrebois : retour au sud et eau de Jaedenar =====
step
    #completewith SPRetourGreta
    .goto Felwood,51.21,82.11,40 >>Redescends la route jusqu'au sanctuaire d'Émeraude, tout au sud
step
    #label SPRetourGreta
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
    .fly Ratchet >>Vole vers Cabestan.
    .target 11900
    .isOnQuest 5158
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
    .isOnQuest 5159
step
    .goto Felwood,51.21,82.11
    >>Rejoins le sanctuaire d'Émeraude et parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5159 >>Rends L'eau purifiée retourne à Gangrebois
    .accept 5165 >>Accepte En calmant les flammes de protection
    .target 10922

-- ===== Gangrebois : Shadow Hold =====
step
    #completewith SPFinShadowHold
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
    >>Parle à |cRXP_FRIENDLY_Arko'narin capturée|r, près du Brasero de la Douleur
    .accept 5203 >>Accepte Sauvetage à Jaedenar
    .target 11016
    .isQuestTurnedIn 5202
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
    .isQuestComplete 5203
step
    .goto Felwood,51.35,82.01
    >>Parle à |cRXP_FRIENDLY_Jessir Moonbow|r
    .accept 5204 >>Accepte Le châtiment de la Lumière
    .target 11019
    .isQuestTurnedIn 5203
    .xp <53,1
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
    .isQuestComplete 5204
step
    .goto Felwood,38.50,50.41
    >>Fouille le |cRXP_FRIENDLY_Cadavre de Trey Lightforge|r, juste à côté
    .accept 5385 >>Accepte Les restes de Trey Lightforge
    .target 11020
    .isQuestTurnedIn 5204
step
    .goto Felwood,38.80,46.80
    >>Au fond de la grotte, tue |cRXP_ENEMY_Moora|r, |cRXP_ENEMY_Salia|r et le |cRXP_ENEMY_Seigneur des ténèbres Fel'dan|r, et prends sa |cRXP_LOOT_Tête|r. |cRXP_WARN_Niveaux 52 à 57 : tire-les un par un, garde Écorce pour Fel'dan (57)|r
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
    >>Sur le chemin de la sortie, parle à |cRXP_FRIENDLY_Arko'narin capturée|r
    .accept 5203 >>Accepte Sauvetage à Jaedenar
    .target 11016
    .isQuestTurnedIn 5202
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
    .isQuestComplete 5242
step
    .goto Felwood,51.35,82.01
    >>Parle à |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5385 >>Rends Les restes de Trey Lightforge
    .target 11019
    .isOnQuest 5385
step
    #label SPFinShadowHold
    .goto Felwood,51.35,82.01
    >>Parle à |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5203 >>Rends Sauvetage à Jaedenar
    .target 11019
    .isQuestComplete 5203

-- ===== Marais des Chagrins : Pierrêche =====
step
    #completewith STKarakul
    .goto Swamp of Sorrows,45.16,56.66,40 >>Gangrebois fini. Vole vers Orgrimmar, prends le zeppelin pour Grom'gol et vole à Pierrêche. |cRXP_WARN_Sans ce point de vol : à cheval vers l'est, par le Défilé de Deuillevent|r
    .isOnQuest 9053
step
    #label STKarakul
    .goto Swamp of Sorrows,45.16,56.66
    >>Parle à |cRXP_FRIENDLY_Karakul l'aubergiste|r : tu reviendras ici par la pierre de foyer après l'instance
    .home >>Fixe ta pierre de foyer à Pierrêche
    .target 6930
    .isOnQuest 9053

-- ===== Temple englouti =====
step
    >>À partir d'ici, garde tous tes |cRXP_LOOT_Réaux de Terremine ternis|r : un par boss et par jour (plafond : 165)
    >>Il t'en faut 150 au niveau 60 pour la cape et l'anneau de Baie-du-Butin
    +J'ai compris
step
    #sticky
    >>Dans l'eau du niveau inférieur, tue les |cRXP_ENEMY_Vers des boues|r, |cRXP_ENEMY_Limons saturés|r et |cRXP_ENEMY_Rôdeurs des Abysses|r pour la |cRXP_LOOT_Brume atal'ai|r
    .complete 4146,1 --Brume atal'ai (5)
    .mob 5226
    .mob 5228
    .mob 8384
    .isOnQuest 4146
step
    #label STEntreeTemple
    .goto Swamp of Sorrows,69.80,53.80,20 >>Va au bassin des Larmes, à l'est du Marais des Chagrins, plonge vers le temple englouti et entre dans l'instance
    .isOnQuest 9053
    >>|cRXP_WARN_C'est le donjon le moins rentable en XP du guide : si le groupe tarde, passe-le et file à Kargath|r
    >>|cRXP_WARN_Inscris-toi en tank (ours) ou en soigneur : tu trouveras un groupe bien plus vite qu'en dégâts. Rien après 15 min ? Passe les étapes de l'instance, les rendus se sautent tout seuls|r
step
    >>Descends au niveau inférieur, au cercle des statues. Active les |cRXP_PICK_Statues atal'ai|r dans l'ordre sud, nord, sud-ouest, sud-est, nord-ouest, nord-est, puis tue |cRXP_ENEMY_Atal'alarion|r pour la |cRXP_LOOT_Liane putride|r
    >>|cRXP_WARN_Ordre des statues non vérifié en jeu. Demande-le au groupe dès l'entrée : beaucoup sautent ce boss|r
    .complete 9053,1 --Liane putride
    .mob 8580
    .isOnQuest 9053
step
    >>Remplis l'|cRXP_LOOT_Oeuf d'Hakkar|r auprès des |cRXP_ENEMY_Gardes de sang Hakkar'i|r pour invoquer l'|cRXP_ENEMY_Avatar d'Hakkar|r, puis tue-le. |cRXP_WARN_Déroulé non vérifié en jeu (note de ForeverDungeonJournal)|r
    .complete 3528,1 --Oeuf d'Hakkar rempli
    .use 10465
    .mob 8438
    .mob 8443
    .isOnQuest 3528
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
    .hs >>Utilise ta pierre de foyer pour Pierrêche
    .isOnQuest 9053

-- ===== Marais des Chagrins : rendus =====
step
    #completewith STItharius
    .goto Swamp of Sorrows,13.67,71.72,40 >>Va voir |cRXP_FRIENDLY_Itharius|r, à l'extrême ouest du Marais des Chagrins
    .isQuestTurnedIn 3373
step
    #label STItharius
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

-- ===== Niveau 52 =====
step
    .xp 52 >>Niveau 52 avant les Steppes ardentes, les Profondeurs et le Berceau-de-l'Hiver. S'il en manque, refais le Temple englouti, ou les Profondeurs de Rochenoire (à partir de 52, tu y reviens de toute façon)

-- ===== Kargath : prises =====
step
    #completewith BRDArriveeKargath
    .goto Badlands,3.99,44.78,40 >>Va à Kargath, à l'ouest des Terres ingrates (vol depuis Pierrêche)
    .isQuestAvailable 4004
step
    #label BRDArriveeKargath
    .goto Badlands,3.99,44.78
    >>Parle à |cRXP_FRIENDLY_Gorrik|r
    .fp Kargath >>Prends le point de vol de Kargath
    .target 2861
step
    .goto Badlands,2.82,45.86
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Shul'kar|r : chaque passage se termine par la pierre de foyer
    .home >>Fixe ta pierre de foyer à Kargath
    .target 9356
step
    .goto Badlands,3.33,48.26
    >>Parle à |cRXP_FRIENDLY_Thunderheart|r
    .accept 3906 >>Accepte Discordance des flammes
    .target 9084
step
    .goto Badlands,2.90,47.76
    >>Parle à l'|cRXP_FRIENDLY_Ombremage Vivian Lagrave|r
    .accept 4134 >>Accepte La recette perdue de Thunderbrew
    .target 9078
step
    .goto Badlands,3.74,47.43
    >>Lis l'|cRXP_PICK_affiche de recherche|r (WANTED) près du chef de guerre
    .accept 4081 >>Accepte TUER A VUE : nains Sombrefer
step
    .goto Badlands,3.36,48.06
    >>Parle à |cRXP_FRIENDLY_Thal'trak Proudtusk|r
    .accept 3821 >>Accepte Le Rocher des Cognepeurs
    .target 9082
step
    .goto Badlands,3.02,47.81
    >>Parle à la |cRXP_FRIENDLY_Hiérophante Theodora Mulvadania|r
    .accept 4061 >>Accepte La révolte des machines
    .target 9079

-- ===== Steppes ardentes : Crête de la flamme et le centre =====
step
    #completewith BRDArriveeCrete
    .goto Burning Steppes,65.69,24.22,40 >>Vole vers la Crête de la flamme, à l'est des Steppes ardentes
    .isQuestAvailable 4726
step
    #label BRDArriveeCrete
    .goto Burning Steppes,65.69,24.22
    >>Parle à |cRXP_FRIENDLY_Vahgruk|r
    .fp Flame Crest >>Prends le point de vol de la Crête de la flamme
    .target 13177
step
    .goto Burning Steppes,65.15,23.91
    >>Parle à |cRXP_FRIENDLY_Maxwort Uberglint|r
    .accept 4123 >>Accepte Le Coeur de la montagne
    .target 9536
step
    .goto Burning Steppes,66.06,21.95
    >>Parle à |cRXP_FRIENDLY_Yuka Screwspigot|r
    .accept 4136 >>Accepte Ribbly Screwspigot
    .target 9544
step
    .goto Burning Steppes,65.15,23.91
    >>Parle à |cRXP_FRIENDLY_Maxwort Uberglint|r
    .accept 4296 >>Accepte Tablette des Sept
    .target 9536
step
    .goto Burning Steppes,65.24,24.00
    >>Parle à |cRXP_FRIENDLY_Tinkee Steamboil|r
    .accept 4726 >>Accepte L'essence de rejeton
    .target 10267
step
    .goto Burning Steppes,66.06,21.95
    >>Parle à |cRXP_FRIENDLY_Yuka Screwspigot|r
    .turnin 4324 >>Rends Yuka Screwspigot
    .target 9544
    .isOnQuest 4324
step
    .goto Burning Steppes,60.79,38.50
    >>Tue les |cRXP_ENEMY_Ravageurs de guerre|r pour leurs |cRXP_LOOT_Fragments d'élémentaire fracturés|r. Les |cRXP_ENEMY_Grands élémentaires d'obsidienne|r en donnent rarement
    >>|cRXP_WARN_~20 kills|r
    .complete 4061,1 --Fragment d'élémentaire fracturé (10)
    .mob 7039
    .mob 7032
    .isOnQuest 4061
step
    .goto Burning Steppes,54.12,40.76
    >>Clique sur la |cRXP_PICK_Tablette des Sept|r pour obtenir la |cRXP_LOOT_Transcription de la tablette|r.
    .complete 4296,1 --Transcription de la tablette

-- ===== Steppes ardentes : est et Cyrus =====
step
    .goto Burning Steppes,79.95,45.40
    >>Trouve la dépouille de |cRXP_FRIENDLY_Sha'ni Proudtusk|r au pied du Rocher des Cognepeurs
    .turnin 3821 >>Rends Le Rocher des Cognepeurs
    .accept 3822 >>Accepte Krom'Grul
    .target 9136
step
    .goto Burning Steppes,79.66,47.43
    >>Tue |cRXP_ENEMY_Krom'Grul|r dans les grottes du Rocher des Cognepeurs et ramasse l'|cRXP_LOOT_Anneau de nez de Sha'ni|r. |cRXP_WARN_Un seul Krom'Grul : attends sa réapparition si quelqu'un l'a tué|r
    .complete 3822,1 --Anneau de nez de Sha'ni
    .mob 8977
    .unitscan 8977
step
    .goto Burning Steppes,86.00,31.50
    >>Utilise le |cRXP_LOOT_Draco-Incarcinatrix 900|r sur un |cRXP_ENEMY_Rejeton noir|r, tue-le puis ramasse l'|cRXP_PICK_Essence de rejeton|r qui apparaît.
    .complete 4726,1 --Essence de rejeton (8)
    .use 12284
    .mob 7047
step
    .goto Burning Steppes,95.09,31.56
    >>Parle à |cRXP_FRIENDLY_Cyrus Therepentous|r
    .accept 4023 >>Accepte Un goût de flammes
    .target 9459
    .isQuestAvailable 3481
    >>|cRXP_WARN_Le drake est un élite 54. Pas à l'aise seul ? Passe cette quête et la suivante|r
step
    .goto Burning Steppes,94.40,31.80
    >>Tue le |cRXP_ENEMY_Drake noir frénétique|r, à côté de Cyrus, pour le |cRXP_LOOT_Cuir de dragon noir|r. |cRXP_WARN_Élite 54, taux de butin inconnu|r
    .complete 4023,1 --Cuir de dragon noir
    .mob 9461
    .isOnQuest 4023
step
    .goto Burning Steppes,95.09,31.56
    >>Retourne voir |cRXP_FRIENDLY_Cyrus Therepentous|r
    .turnin 4023 >>Rends Un goût de flammes
    .accept 4024 >>Accepte Un goût de flammes
    .target 9459
    .isQuestComplete 4023
step
    .goto Burning Steppes,95.09,31.56
    >>Retourne voir |cRXP_FRIENDLY_Cyrus Therepentous|r
    .accept 4024 >>Accepte Un goût de flammes
    .target 9459
    .isQuestTurnedIn 4023

-- ===== Steppes ardentes : rendus =====
step
    .goto Burning Steppes,65.15,23.91
    >>Retourne voir |cRXP_FRIENDLY_Maxwort Uberglint|r
    .turnin 4296 >>Rends Tablette des Sept
    .target 9536
step
    .goto Burning Steppes,65.24,24.00
    >>Retourne voir |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4726 >>Rends L'essence de rejeton
    .accept 4808 >>Accepte Felnok Steelspring
    .target 10267

-- ===== Mont Rochenoire : Franclorn et Pyron =====
step
    .goto Burning Steppes,28.96,28.93
    >>Entre dans le Mont Rochenoire par l'ouest des Steppes ardentes. |cRXP_FRIENDLY_Franclorn Forgewright|r est un fantôme sur la plateforme centrale, au-dessus de la lave
    >>|cRXP_WARN_Il faut être un fantôme pour le voir : meurs dans la lave, libère ton esprit et reviens jusqu'à lui. Ressuscite ensuite à ton corps|r
    .accept 3801 >>Accepte Héritage Sombrefer
    .turnin 3801 >>Rends Héritage Sombrefer
    .accept 3802 >>Accepte Héritage Sombrefer
    .target 8888
step
    >>Descends par les chaînes jusqu'au portail des Profondeurs de Rochenoire et tue le |cRXP_ENEMY_Grand seigneur Pyron|r, dans la carrière juste devant le portail (élite 52). |cRXP_WARN_Seul : potion, Écorce et soins. Sinon tue-le avec un joueur qui attend au portail|r
    .complete 3906,1 --Grand seigneur Pyron
    .mob 9026
step
    .hs >>Utilise ta pierre de foyer pour Kargath
    .isQuestComplete 3906
step
    .goto Badlands,3.33,48.26
    >>Parle à |cRXP_FRIENDLY_Thunderheart|r
    .turnin 3906 >>Rends Discordance des flammes
    .accept 3907 >>Accepte Discordance des flammes
    .target 9084
    .isQuestComplete 3906
step
    .goto Badlands,3.33,48.26
    >>Parle à |cRXP_FRIENDLY_Thunderheart|r
    .accept 3907 >>Accepte Discordance des flammes
    .target 9084
    .isQuestTurnedIn 3906
step
    .goto Badlands,5.96,47.73
    >>Parle à |cRXP_FRIENDLY_Galamav le Tireur d'élite|r
    .accept 3981 >>Accepte Le commandant Gor'shak
    .target 9081
    .isQuestTurnedIn 3906
step
    .goto Badlands,3.02,47.81
    >>Parle à la |cRXP_FRIENDLY_Hiérophante Theodora Mulvadania|r
    .turnin 4061 >>Rends La révolte des machines
    .target 9079
    .isQuestComplete 4061
step
    .goto Badlands,3.36,48.06
    >>Parle à |cRXP_FRIENDLY_Thal'trak Proudtusk|r
    .turnin 3822 >>Rends Krom'Grul
    .target 9082

-- ===== Profondeurs de Rochenoire : premier passage =====
step
    #completewith BRDEntreeBRD1
    .goto Searing Gorge,34.84,30.87,40 >>Retourne à Kargath et vole vers la Halte du Thorium (Gorge des Vents brûlants)
    .isOnQuest 4081
step
    #label BRDEntreeBRD1
    .goto Searing Gorge,34.80,83.80,20 >>Va au sud jusqu'à l'entrée du Mont Rochenoire, descends jusqu'au portail et entre dans les Profondeurs de Rochenoire. |cRXP_WARN_Groupe de 5 conseillé|r
    .isOnQuest 4081
    >>|cRXP_WARN_Inscris-toi en tank (ours) ou en soigneur : tu trouveras un groupe bien plus vite qu'en dégâts. Rien après 15 min ? Passe les étapes de l'instance, les rendus se sautent tout seuls|r
step
    #sticky
    >>Tue les nains |cRXP_ENEMY_Ragenclume|r pendant tout le passage
    .complete 4081,1 --Garde Ragenclume (15)
    .complete 4081,2 --Gardien Ragenclume (10)
    .complete 4081,3 --Fantassin Ragenclume (5)
    .mob 8891
    .mob 8890
    .mob 8892
    .isOnQuest 4081
step
    #sticky
    >>Garde les |cRXP_LOOT_Clés du coffret à relique|r des nains Ragenclume (~1 sur 8). Avec 12 clés, ouvre les 12 |cRXP_PICK_Coffrets à relique|r de la chambre forte (The Vault), près du bloc de détention : la |cRXP_ENEMY_Sentinelle Doomgrip|r et ses golems apparaissent. Tue-les puis ouvre le |cRXP_PICK_Coffre-fort secret|r
    >>|cRXP_WARN_~95 nains pour les 12 clés : finis au deuxième passage (partie 3)|r
    .complete 4123,1 --Le Coeur de la montagne
    .mob 9476
    .isOnQuest 4123
step
    >>Dans le bloc de détention (Detention Block), tue le |cRXP_ENEMY_Grand Interrogateur Gerstahn|r pour la |cRXP_LOOT_Clé de la prison|r (un voleur peut crocheter), ouvre la cellule de |cRXP_FRIENDLY_Gor'shak|r et parle-lui
    .turnin 3981 >>Rends Le commandant Gor'shak
    .accept 3982 >>Accepte Que se passe-t-il ?
    .target 9020
    .mob 9018
    .isOnQuest 3981
step
    >>Dans le bloc de détention (Detention Block), tue le |cRXP_ENEMY_Grand Interrogateur Gerstahn|r pour la |cRXP_LOOT_Clé de la prison|r (un voleur peut crocheter), ouvre la cellule de |cRXP_FRIENDLY_Gor'shak|r et parle-lui
    .accept 3982 >>Accepte Que se passe-t-il ?
    .target 9020
    .mob 9018
    .isQuestTurnedIn 3981
step
    >>Défends |cRXP_FRIENDLY_Gor'shak|r contre les vagues de nains
    .complete 3982,1 --Défendre Gor'shak
    .isOnQuest 3982
step
    >>Parle à |cRXP_FRIENDLY_Gor'shak|r
    .turnin 3982 >>Rends Que se passe-t-il ?
    .accept 4001 >>Accepte Que se passe-t-il ?
    .target 9020
    .isQuestComplete 3982
step
    >>Parle à |cRXP_FRIENDLY_Gor'shak|r
    .accept 4001 >>Accepte Que se passe-t-il ?
    .target 9020
    .isQuestTurnedIn 3982
step
    >>Ouvre la cellule voisine de |cRXP_FRIENDLY_Kharan Mighthammer|r et écoute son récit
    .complete 4001,1 --Kharan Mighthammer
    .target 9021
    .isOnQuest 4001
step
    +Va à l'Anneau de la Loi (Ring of Law) : le |cRXP_ENEMY_Juge Supérieur Grimstone|r lance des vagues puis un boss au hasard. Tue-les pour ouvrir la suite. Coche pour continuer
    .isOnQuest 3802
step
    >>Continue vers l'Enclume noire (Black Anvil) et tue |cRXP_ENEMY_Fineous Darkvire|r, qui patrouille devant la salle d'Incendius, pour |cRXP_LOOT_Souillefer|r
    .complete 3802,1 --Souillefer
    .mob 9056
    .isOnQuest 3802
step
    >>Tue le |cRXP_ENEMY_Seigneur Incendius|r sur l'Enclume noire et ramasse la |cRXP_LOOT_Tablette de Kurniya|r
    .complete 3907,1 --Seigneur Incendius
    .complete 3907,2 --Tablette de Kurniya
    .mob 9017
    .isOnQuest 3907
step
    >>Tue |cRXP_ENEMY_Bael'Gar|r, le géant de lave près de la Forge noire (Black Forge), puis utilise le |cRXP_LOOT_Cuir de dragon noir altéré|r sur son corps
    .complete 4024,1 --Essence féerique enchâssée
    .use 11231
    .mob 9016
    .isOnQuest 4024
step
    >>Retourne au-dessus de l'Anneau de la Loi et pose Souillefer sur le |cRXP_PICK_Monument de Franclorn Forgewright|r. Tu reçois la |cRXP_LOOT_Clé d'Ombreforge|r
    .turnin 3802 >>Rends Héritage Sombrefer
    .isQuestComplete 3802
step
    >>Au Grim Guzzler, achète une |cRXP_LOOT_Chope de bière sombrefer|r à |cRXP_FRIENDLY_Plugger Spazzring|r et donne-la au |cRXP_FRIENDLY_Soldat Rocknot|r
    .accept 4295 >>Accepte La bière de Rocknot
    .complete 4295,1 --Chope de bière sombrefer
    .turnin 4295 >>Rends La bière de Rocknot
    .target 9499
    .target 9503
step
    >>Dans la taverne du Grim Guzzler, casse les tonneaux de lager Thunderbrew pour faire venir |cRXP_ENEMY_Hurley Blackbreath|r et ses compères, puis ramasse la |cRXP_LOOT_Recette perdue de la Thunderbrew|r
    .complete 4134,1 --Recette perdue de la Thunderbrew
    .mob 9537
    .mob 9541
    .isOnQuest 4134
step
    >>Tue |cRXP_ENEMY_Ribbly Screwspigot|r au Grim Guzzler pour sa |cRXP_LOOT_Tête|r
    .complete 4136,1 --Tête de Ribbly
    .mob 9543
    .isOnQuest 4136
step
    #label BRDFinBRD1
    .hs >>Sors et utilise ta pierre de foyer pour Kargath
    .isQuestAvailable 4082

-- ===== Kargath : rendus =====
step
    .goto Badlands,3.33,48.26
    >>Parle à |cRXP_FRIENDLY_Thunderheart|r
    .turnin 3907 >>Rends Discordance des flammes
    .target 9084
    .isQuestComplete 3907
step
    .goto Badlands,2.90,47.76
    >>Parle à l'|cRXP_FRIENDLY_Ombremage Vivian Lagrave|r
    .turnin 4134 >>Rends La recette perdue de Thunderbrew
    .target 9078
    .isQuestComplete 4134
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .turnin 4081 >>Rends TUER A VUE : nains Sombrefer
    .target 9077
    .isQuestComplete 4081
step
    .goto Badlands,3.94,46.73
    >>Lis l'affiche |cRXP_PICK_TUER A VUE|r
    .accept 4082 >>Accepte TUER A VUE : Officiers de haut rang Sombrefer
    .isQuestTurnedIn 4081

-- ===== Orgrimmar : Thrall =====
step
    #completewith BRDThrall
    .goto Orgrimmar,31.73,37.82,40 >>Va à Orgrimmar : vol vers Undercity ou Grom'gol puis zeppelin. Thrall est dans la Vallée de la Sagesse
    .isOnQuest 4001
step
    #label BRDThrall
    .goto Orgrimmar,31.73,37.82
    >>Parle à |cRXP_FRIENDLY_Thrall|r
    .turnin 4001 >>Rends Que se passe-t-il ?
    .accept 4002 >>Accepte Les Royaumes de l'est
    .turnin 4002 >>Rends Les Royaumes de l'est
    .accept 4003 >>Accepte Un sauvetage royal
    .target 4949
    .isQuestComplete 4001
step
    .goto Orgrimmar,31.73,37.82
    >>Parle à |cRXP_FRIENDLY_Thrall|r
    .accept 4002 >>Accepte Les Royaumes de l'est
    .turnin 4002 >>Rends Les Royaumes de l'est
    .accept 4003 >>Accepte Un sauvetage royal
    .target 4949
    .isQuestTurnedIn 4001
step
    >>À Orgrimmar, passe à l'hôtel des ventes
    >>|cRXP_LOOT_Gantelets diablosaures|r (~13 po) et |cRXP_LOOT_Jambières diablosaures|r (~28 po, à porter au niveau 55) : du cuir puissance d'attaque et critique, très bon en Farouche. Achète-les si ta bourse le permet, et porte les deux ensemble
    +C'est fait
    .isQuestAvailable 5082

-- ===== Un'Goro : rendu de la quête de druide =====
step
    #completewith DruideRendu
    .goto Un'Goro Crater,45.22,5.84,40 >>Vole d'Orgrimmar au refuge de Marshal, puis descends au sud-est voir Torwa en forme de voyage
    .isQuestComplete 9053
step
    #label DruideRendu
    .goto Un'Goro Crater,71.64,75.96
    >>Parle à |cRXP_FRIENDLY_Torwa Pathfinder|r. |cRXP_WARN_Farouche : prends la Fourrure grisonnante (torse)|r
    .turnin 9053 >>Rends Un meilleur ingrédient
    .target 9619
    .isQuestComplete 9053

-- ===== Berceau-de-l'Hiver : tunnel et Donova =====
step
    #completewith SPArriveeTunnel
    .goto Moonglade,52.53,40.57,30 >>Lance |cRXP_WARN_Téléportation : Reflet-de-Lune|r, passe chez |cRXP_FRIENDLY_Loganaar|r, ton entraîneur, puis sors par le sud : le tunnel des Grumegueules mène droit au Berceau-de-l'Hiver
    .isQuestAvailable 5082
step
    #label SPArriveeTunnel
    .goto Winterspring,27.73,34.50,30 >>Traverse le tunnel jusqu'au Berceau-de-l'Hiver. |cRXP_WARN_Sous Neutre avec les Grumegueules, les furbolgs du tunnel peuvent t'attaquer : traverse sur ta monture sans t'arrêter|r
    .isQuestAvailable 5082
step
    .goto Winterspring,27.73,34.50
    >>Parle à |cRXP_FRIENDLY_Salfa|r à la sortie du tunnel
    .accept 8464 >>Accepte Les Tombe-hiver s'agitent
    .target 11556
    .isQuestTurnedIn 8461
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
    #completewith SPFinCampsOuest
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
    #label SPFinCampsOuest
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
    .goto Felwood,60.20,5.84
    >>Repasse le tunnel et fouille le |cRXP_PICK_Chaudron des Mort-bois|r, juste à l'ouest de la sortie côté Gangrebois
    .accept 5085 >>Accepte Gelée mystère
    .isQuestTurnedIn 5084
step
    .goto Winterspring,31.27,45.16
    >>Reviens voir |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5085 >>Rends Gelée mystère
    .target 9298
    .isOnQuest 5085

-- ===== Berceau-de-l'Hiver : Long-guet =====
step
    #completewith SPArriveeLongGuet
    .goto Winterspring,60.47,36.30,40 >>Suis la route vers l'est jusqu'à Long-guet
step
    #label SPArriveeLongGuet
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
    .accept 4809 >>Accepte Cornes de Noroît
    .target 10468
    .isOnQuest 4808
step
    .goto Winterspring,61.63,38.61
    >>Parle à |cRXP_FRIENDLY_Felnok Steelspring|r
    .accept 4809 >>Accepte Cornes de Noroît
    .target 10468
    .isQuestTurnedIn 4808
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
step
    .goto Winterspring,67.81,27.43
    >>Porte le message d'Eranikus à |cRXP_FRIENDLY_Umbranse l'Implorateur d'esprits|r, au nord-est de Long-guet
    .turnin 3512 >>Rends Par les mots d'Eranikus
    .target 8588
    .isOnQuest 3512

-- ===== Berceau-de-l'Hiver : yétis et village Tombe-hiver =====
step
    #completewith SPFinYetisNord
    >>Ramasse le |cRXP_LOOT_Courrier manquant|r sur les yétis
    .complete 93406,1 --Courrier manquant (4)
    .isOnQuest 93406
step
    #label SPFinYetisNord
    .goto Winterspring,59.50,31.80
    >>Tue les |cRXP_ENEMY_Yétis Chardon de glace|r autour de la grotte pour leur |cRXP_LOOT_Fourrure épaisse|r
    >>|cRXP_WARN_~17 kills|r
    .complete 3783,1 --Fourrure épaisse de yéti (10)
    .mob 7458
step
    .goto Winterspring,60.88,37.62
    >>Rentre à Long-guet et parle à |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 3783 >>Rends Yéti ? Y es-tu ?
    .accept 977 >>Accepte Yéti ? Y es-tu ?
    .target 10305
step
    #completewith SPFinEst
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
    #label SPFinEst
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
    .isQuestComplete 93406

-- ===== Berceau-de-l'Hiver : cornes et gorge =====
step
    .goto Winterspring,48.54,45.16
    >>À l'ouest de Long-guet, tue les |cRXP_ENEMY_Petites Noroît|r pour les |cRXP_LOOT_Cornes intactes de Noroît|r. Les |cRXP_ENEMY_Chimères Noroît|r, à l'est de Long-guet, en donnent aussi
    >>|cRXP_WARN_~29 kills|r
    .complete 4809,1 --Corne intacte de Noroît (8)
    .mob 7447
    .mob 7448
    .isOnQuest 4809
step
    .goto Winterspring,61.63,38.61
    >>Retourne voir |cRXP_FRIENDLY_Felnok Steelspring|r
    .turnin 4809 >>Rends Cornes de Noroît
    .accept 4810 >>Accepte Retourner voir Tinkee
    .target 10468
    .isQuestComplete 4809
step
    .goto Winterspring,61.63,38.61
    >>Retourne voir |cRXP_FRIENDLY_Felnok Steelspring|r
    .accept 4810 >>Accepte Retourner voir Tinkee
    .target 10468
    .isQuestTurnedIn 4809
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
    .isQuestComplete 4842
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
    .isQuestComplete 8464

-- ===== Fin de la première partie =====
step
    #label FinDruide2
    +|cRXP_WARN_Suite : partie 3. Rejoins Orgrimmar (vol de Long-guet) : elle commence à Undercity. Garde ta pierre de foyer sur Kargath|r. Coche pour continuer
]])
