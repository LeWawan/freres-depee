if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde du Monastère écarlate (Clairières de Tirisfal), toutes classes.
-- Ailes dans l'ordre : Cimetière, Bibliothèque, Armurerie, Cathédrale.
-- Givers : Varimathras, Faranell et Parqual Fintallas (Undercity), Sage Truthseeker
-- (Thunder Bluff, orc, tauren et troll seulement), Vorrel Sengutz (dans le Cimetière),
-- Piquet boîte morte (Pins-Argentés, voleur).
-- Itinéraire : Undercity -> Kalimdor (Marécage d'Âprefange pour le mage, Kraal de
-- Tranchebauge, Mille pointes, Thunder Bluff, Serres-Rocheuses, Ashenvale) -> Undercity ->
-- (voleur : Pins-Argentés et Ombrecroc en solo) -> Monastère -> Undercity -> Alterac et
-- Moulin-de-Tarren -> Thunder Bluff -> Mille pointes (Le dernier voyage).
-- Prérequis inclus :
--   1109 Corvée de guano (Kraal de Tranchebauge) pour 1113 Des cœurs zélés : étapes copiées de
--   Horde-Donjon-Tranchebauge.lua, réduites au guano, gates retirés. Demande une run du Kraal.
--   1149, 1150, 1151 (épreuves de Dorn) copiées de Horde-ThousandNeedles.lua, réduites à la
--   chaîne ; 1152, 1154, 6627, 1159 écrites depuis QuestieDB (Braug Dimspirit aux
--   Serres-Rocheuses, Héritage des aspects en Ashenvale) pour 1160, 6628 et 1394.
--   Voleur : 78261 et 78270 (Corne de Xelthos, Ombrecroc en solo, charge de Veenix aux
--   Serres-Rocheuses), 78307, 78676 (Œil de Bhossca, Monastère en solo) pour 78699, écrites
--   depuis QuestieDB et ForeverDungeonJournal (QuestUpdates.lua : objets et emplacements).
-- Un joueur qui a déjà fait ces chaînes passe leurs étapes (accept validé si rendue,
-- objectifs, rendus et trajets gardés par .isOnQuest).
-- La vengeance de Vorrel (1051) : l'anneau tombe de Nancy Vishas dans les Montagnes
-- d'Alterac, rendu à Moulin-de-Tarren.
-- Mage : baguette de Tabetha (1947-1952). Seul le livre Rituels du Pouvoir (1951) est dans
-- la Bibliothèque ; le reste se fait au Marécage d'Âprefange, à Mille pointes et dans les
-- Hautes-terres d'Arathi, et demande une Jade (minage ou hôtel des ventes).
-- Hors guide de donjon (Alliance) : 1050 Mythologie des Titans, 96800 Retard de retour, 6141
-- Frère Anton, 1053 Au nom de la Lumière, 79946 Un frère en détresse, 79963 Par la grâce de
-- la Lumière, 79970 Aeonas le Justifié.
-- Données : QuestieDB Forever (tools/questiedb.py). Dans l'instance, QuestieDB n'a pas de
-- coordonnées : ordre des boss décrit dans le texte.

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 30-40 Scarlet Monastery
#displayname [FDP] Monastère écarlate (30-40)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Undercity : départ =====
step << Mage
    .goto Undercity,85.14,10.03
    >>Parle à |cRXP_FRIENDLY_Anastasia Hartwell|r, maître des mages d'Undercity (ou Deino à Orgrimmar, Ursyn Ghull à Thunder Bluff)
    .accept 1947 >>Accepte Voyager vers le Marais
    .target 4568
step
    #completewith FaranellGuano
    .goto Undercity,48.82,69.28,40 >>Va à Undercity, à l'Apothicarium
    .isQuestAvailable 1109
step
    #label FaranellGuano
    .goto Undercity,48.82,69.28
    >>Parle au |cRXP_FRIENDLY_Maître apothicaire Faranell|r
    .accept 1109 >>Accepte Corvée de guano
    .target 2055
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Va dans la cabane près du village de Bois-du-Bûcher (Pins-Argentés) et ouvre le |cRXP_PICK_Piquet boîte morte|r
    .accept 78261 >>Accepte La Corne de Xelthos

-- ===== Kalimdor : mage, Tabetha =====
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Prends le zeppelin pour Orgrimmar et va voir |cRXP_FRIENDLY_Tabetha|r dans sa maison, au centre du Marécage d'Âprefange
    .turnin 1947 >>Rends Voyager vers le Marais
    .accept 1948 >>Accepte Les Objets de Puissance
    .accept 1949 >>Accepte Des secrets cachés
    .target 6546
    .isOnQuest 1947

-- ===== Prérequis : Kraal de Tranchebauge (Corvée de guano) =====
step
    #label EntreeRFKGuano
    .goto The Barrens,42.90,90.20,15 >>Entre dans le Kraal de Tranchebauge, tout au sud des Tarides
    .isOnQuest 1109
step
    >>Tue les |cRXP_ENEMY_Chauves-souris du kraal|r et les |cRXP_ENEMY_Chasseurs aveugles|r pour le |cRXP_LOOT_Guano du kraal|r
    .complete 1109,1 --Guano du kraal
    .mob 4538
    .mob 4539
    .mob 4425
    .isOnQuest 1109

-- ===== Prérequis : épreuves de Dorn (Mille pointes) =====
step
    #completewith Dorn1SM
    .goto Thousand Needles,54.57,44.36,12,0
    .goto Thousand Needles,53.71,42.59,10,0
    .goto Thousand Needles,53.95,41.49,10 >>Monte jusqu'au |cRXP_FRIENDLY_Traqueur des plaines Dorn|r
    .isQuestAvailable 1152
step
    #label Dorn1SM
    .goto Thousand Needles,53.95,41.49
    >>Parle au |cRXP_FRIENDLY_Traqueur des plaines Dorn|r
    .accept 1149 >>Accepte L'épreuve de la Foi
    .timer 7,RP de L'épreuve de la Foi
    .target 2986
step
    .goto Thousand Needles,53.95,41.49
    >>|cRXP_WARN_Attends la fin du RP, puis saute du bout de la planche : tu es téléporté au lieu de mourir|r
    .complete 1149,1 --L'épreuve de la Foi
    .isOnQuest 1149
step
    .goto Thousand Needles,53.95,41.49
    >>Parle au |cRXP_FRIENDLY_Traqueur des plaines Dorn|r
    .turnin 1149 >>Rends L'épreuve de la Foi
    .accept 1150 >>Accepte L'épreuve de l'Endurance
    .target 2986
step
    #completewith GrenkaSM
    .goto Thousand Needles,26.89,52.07,12,0
    .goto Thousand Needles,26.66,53.55,12,0
    .goto Thousand Needles,25.84,54.78,10 >>Va à l'ouest et ouvre les |cRXP_PICK_Vivres de harpie|r au sol pour invoquer |cRXP_ENEMY_Grenka|r
    >>|cRXP_WARN_Les Imploratrices célestes étourdissent 4 s autour d'elles, les Harpies hurlantes réduisent au silence 8 s|r
    .isOnQuest 1150
step
    #label GrenkaSM
    .goto Thousand Needles,25.90,55.23
    >>Tue |cRXP_ENEMY_Grenka Hurlesang|r et prends ses |cRXP_LOOT_Griffes de Grenka|r
    .complete 1150,1 --Griffes de Grenka
    .mob 4490
    .isOnQuest 1150
step
    .goto Thousand Needles,53.95,41.49
    >>Parle au |cRXP_FRIENDLY_Traqueur des plaines Dorn|r
    .turnin 1150 >>Rends L'épreuve de l'Endurance
    .accept 1151 >>Accepte L'épreuve de la Force
    .target 2986
step
    .goto Thousand Needles,17.10,38.10
    >>Va à l'ouest et tue |cRXP_ENEMY_Rok'Alim le Marteleur|r (élite) pour ses |cRXP_LOOT_Fragments de Rok'Alim|r
    .complete 1151,1 --Fragments de Rok'Alim
    .mob 4499
    .isOnQuest 1151
step
    .goto Thousand Needles,53.95,41.49
    >>Parle au |cRXP_FRIENDLY_Traqueur des plaines Dorn|r
    .turnin 1151 >>Rends L'épreuve de la Force
    .accept 1152 >>Accepte L'épreuve de la Connaissance
    .target 2986

-- ===== Mage : Magus Tirth (Mille pointes) =====
step << Mage
    .goto Thousand Needles,78.29,75.70
    >>Va voir |cRXP_FRIENDLY_Magus Tirth|r aux Salines (Mille pointes)
    .turnin 1949 >>Rends Des secrets cachés
    .accept 1950 >>Accepte Trouver le Scoop
    .target 6548
    .isOnQuest 1949
step << Mage
    .goto Thousand Needles,79.61,75.63
    >>Parle à |cRXP_FRIENDLY_Johnson "le Brave"|r juste à côté pour obtenir la phrase du coffre
    .complete 1950,1 --La phrase du coffre
    .target 6626
    .isOnQuest 1950
step << Mage
    .goto Thousand Needles,78.29,75.70
    >>Parle à |cRXP_FRIENDLY_Magus Tirth|r
    .turnin 1950 >>Rends Trouver le Scoop
    .accept 1951 >>Accepte Rituels du Pouvoir
    .target 6548
    .isOnQuest 1950

-- ===== Thunder Bluff : Sage Truthseeker (pas les morts-vivants) =====
step << Orc/Tauren/Troll
    .goto Thunder Bluff,34.40,46.87
    >>Parle au |cRXP_FRIENDLY_Sage Truthseeker|r à Thunder Bluff
    .accept 1049 >>Accepte Compendium des Déchus
    .target 3978

-- ===== Prérequis : Braug Dimspirit (Serres-Rocheuses) et Ashenvale =====
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Va aux Serres-Rocheuses, près de l'entrée de la Voie des Serres, et parle à |cRXP_FRIENDLY_Braug Dimspirit|r
    .turnin 1152 >>Rends L'épreuve de la Connaissance
    .accept 1154 >>Accepte L'épreuve de la Connaissance
    .target 4489
step << Rogue
    .goto Stonetalon Mountains,58.22,51.74
    >>Parle à |cRXP_FRIENDLY_Veenix|r
    .accept 78270 >>Accepte Rossignols gobelins
    .target 4086
    .isOnQuest 78261
step << Rogue
    .goto Stonetalon Mountains,71.80,50.03
    >>Tue des gobelins de la |cRXP_ENEMY_KapitalRisk|r pour une |cRXP_LOOT_Commande de la KapitalRisk|r
    .complete 78270,1 --Commande de la KapitalRisk
    .mob 3988
    .mob 3989
    .mob 3991
    .mob 5931
    .isOnQuest 78270
step << Rogue
    .goto Stonetalon Mountains,58.22,51.74
    >>Retourne voir |cRXP_FRIENDLY_Veenix|r : il te donne la |cRXP_LOOT_Charge perforante|r qui ouvre la porte de la cour d'Ombrecroc
    .turnin 78270 >>Rends Rossignols gobelins
    .target 4086
    .isOnQuest 78270
step
    .goto Ashenvale,75.57,74.37
    >>Va en Ashenvale et ramasse l'|cRXP_PICK_Héritage des aspects|r
    .complete 1154,1 --Héritage des Aspects
    .isOnQuest 1154
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Retourne voir |cRXP_FRIENDLY_Braug Dimspirit|r
    .turnin 1154 >>Rends L'épreuve de la Connaissance
    .accept 6627 >>Accepte L'épreuve de la Connaissance
    .target 4489
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Réponds à la question de |cRXP_FRIENDLY_Braug Dimspirit|r, puis parle-lui de nouveau
    .complete 6627,1 --Répondre à Braug
    .turnin 6627 >>Rends L'épreuve de la Connaissance
    .target 4489
    .isOnQuest 6627
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Parle à |cRXP_FRIENDLY_Braug Dimspirit|r. La suite est à Undercity
    .accept 1159 >>Accepte L'épreuve de la Connaissance
    .target 4489

-- ===== Undercity =====
step
    #completewith FaranellRendu
    .goto Undercity,48.82,69.28,40 >>Rentre à Undercity (vol vers Orgrimmar puis zeppelin), à l'Apothicarium
    .isOnQuest 1109
step
    #label FaranellRendu
    .goto Undercity,48.82,69.28
    >>Parle au |cRXP_FRIENDLY_Maître apothicaire Faranell|r à l'Apothicarium
    .turnin 1109 >>Rends Corvée de guano
    .accept 1113 >>Accepte Des cœurs zélés
    .target 2055
step
    .goto Undercity,57.80,65.42
    >>Parle à |cRXP_FRIENDLY_Parqual Fintallas|r
    .turnin 1159 >>Rends L'épreuve de la Connaissance
    .accept 1160 >>Accepte L'épreuve de la Connaissance
    .target 4488
step
    .xp 33 >>|cRXP_WARN_Monte au niveau 33, requis pour Au monastère écarlate (Varimathras)|r
step
    #label Varimathras
    .goto Undercity,56.25,92.20
    >>Parle à |cRXP_FRIENDLY_Varimathras|r dans le Quartier royal
    .accept 1048 >>Accepte Au monastère écarlate
    .target 2425

-- ===== Voleur : la Corne de Xelthos (Ombrecroc, seul) =====
step << Rogue
    #label EntreeSFKVoleur
    .goto Silverpine Forest,44.80,67.80,15 >>Va au Donjon d'Ombrecroc (Pins-Argentés). |cRXP_WARN_Travail en solo : entre seul, hors groupe|r
    .isOnQuest 78261
step << Rogue
    >>Fais sauter la porte de la cour avec la |cRXP_LOOT_Charge perforante|r. Fais les poches de la sœur (salle à manger) et du frère (à l'étage) pour les deux demi-clés, puis combine-les en |cRXP_LOOT_Clé jumelle|r (cela rompt le camouflage). Ouvre le coffre verrouillé des écuries de la cour et prends la |cRXP_LOOT_Corne de Xelthos|r
    .collect 210183,1,78261 --Corne de Xelthos
    .isOnQuest 78261
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Ressors et rapporte la corne au |cRXP_PICK_Piquet boîte morte|r près de Bois-du-Bûcher
    .turnin 78261 >>Rends La Corne de Xelthos
    .isOnQuest 78261
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Passe par une capitale (Undercity) : la lettre suivante de C y arrive. Reviens ensuite au |cRXP_PICK_Piquet boîte morte|r chercher ta paie et le travail suivant
    .accept 78307 >>Accepte La Corne de Xelthos
    .turnin 78307 >>Rends La Corne de Xelthos
    .accept 78676 >>Accepte L’Œil de Bhossca

-- ===== Voleur : l'Œil de Bhossca (Monastère, seul) =====
step << Rogue
    .goto Tirisfal Glades,82.60,33.80,20
    >>Va au Monastère écarlate. Prends l'|cRXP_LOOT_Uniforme d'initié écarlate|r dans la |cRXP_PICK_Malle de ravitaillement|r des écuries derrière le monastère et porte-le dans chaque aile (le camouflage ou une attaque l'enlève). |cRXP_WARN_Travail en solo : hors groupe|r
    .collect 210955,1,78676 --Uniforme d'initié écarlate
    .isOnQuest 78676
step << Rogue
    >>Dans le Cimetière, fais les poches d'un |cRXP_ENEMY_Clairvoyant écarlate|r (première grande salle) pour la |cRXP_LOOT_Clé de clairvoyant|r
    .collect 210963,1,78676 --Clé de clairvoyant
    .mob 4293
    .isOnQuest 78676
step << Rogue
    >>Dans le mausolée au nord du Cimetière, assieds-toi sur les deux bancs entre les deux statues, puis ouvre le |cRXP_PICK_Coffre de pierre|r pour la |cRXP_LOOT_Clé du reliquaire|r
    .collect 210968,1,78676 --Clé du reliquaire
    .isOnQuest 78676
step << Rogue
    >>Dans la Bibliothèque, ouvre la |cRXP_PICK_Boîte aux lettres personnelle|r de la salle de l'Arcaniste Doan avec la Clé de clairvoyant (|cRXP_LOOT_Message confidentiel|r), et le |cRXP_PICK_Reliquaire cadenassé|r de la première petite salle à gauche avec la Clé du reliquaire
    .collect 210953,1,78676 --Œil de Bhossca
    .isOnQuest 78676

-- ===== Instance : Cimetière =====
step
    #label EntreeSM
    .goto Tirisfal Glades,82.60,33.80,20 >>Va au Monastère écarlate, au nord-est des Clairières de Tirisfal. Entre dans le Cimetière avec ton groupe
step
    #sticky
    >>Ramasse les |cRXP_LOOT_Cœurs zélés|r sur les humains écarlates des quatre ailes
    >>|cRXP_WARN_Farm long en duo (~120 kills) : chacun doit looter ses objets|r
    .complete 1113,1 --Coeur zélé (20)
    .isOnQuest 1113
step
    >>Parle à |cRXP_FRIENDLY_Vorrel Sengutz|r, mourant au début du Cimetière
    .accept 1051 >>Accepte La vengeance de Vorrel
    .target 3981

-- ===== Instance : Bibliothèque =====
step
    >>Entre dans la Bibliothèque. Tue le |cRXP_ENEMY_Maître-chien Loksey|r au premier grand couloir
    .complete 1048,4 --Maître-chien Loksey
    .mob 3974
    .isOnQuest 1048
step
    >>Ramasse la |cRXP_PICK_Naissance de la menace des morts-vivants|r sur une étagère de la Bibliothèque
    .complete 1160,1 --Naissance de la menace des morts-vivants
    .isOnQuest 1160
step << Mage
    >>Ramasse les |cRXP_PICK_Rituels du Pouvoir|r dans la Bibliothèque
    .complete 1951,1 --Rituels du Pouvoir
    .isOnQuest 1951
step << Orc/Tauren/Troll
    >>Ramasse le |cRXP_PICK_Compendium des Déchus|r, sur une étagère de la dernière salle de la Bibliothèque (après Loksey)
    .complete 1049,1 --Compendium des Déchus
    .isOnQuest 1049

-- ===== Instance : Armurerie et Cathédrale =====
step
    >>Entre dans l'Armurerie et tue |cRXP_ENEMY_Herod|r dans la dernière salle
    .complete 1048,3 --Herod
    .mob 3975
    .isOnQuest 1048
step
    >>Entre dans la Cathédrale. Tue le |cRXP_ENEMY_Commandant écarlate Mograine|r, puis le |cRXP_ENEMY_Grand Inquisiteur Whitemane|r qui vient le relever
    .complete 1048,1 --Grand Inquisiteur Whitemane
    .complete 1048,2 --Commandant écarlate Mograine
    .mob 3976
    .mob 3977
    .isOnQuest 1048

-- ===== Undercity : rendus =====
step
    .goto Undercity,56.25,92.20
    >>Retourne voir |cRXP_FRIENDLY_Varimathras|r
    .turnin 1048 >>Rends Au monastère écarlate
    .target 2425
    .isQuestComplete 1048
step
    .goto Undercity,48.82,69.28
    >>Parle au |cRXP_FRIENDLY_Maître apothicaire Faranell|r
    .turnin 1113 >>Rends Des cœurs zélés
    .target 2055
    .isQuestComplete 1113
step
    .goto Undercity,57.80,65.42
    >>Parle à |cRXP_FRIENDLY_Parqual Fintallas|r
    .turnin 1160 >>Rends L'épreuve de la Connaissance
    .accept 6628 >>Accepte L'épreuve de la Connaissance
    .target 4488
    .isQuestComplete 1160
step
    .goto Undercity,57.80,65.42
    >>Réponds à la question de |cRXP_FRIENDLY_Parqual Fintallas|r, puis parle-lui de nouveau
    .complete 6628,1 --Répondre à Parqual
    .turnin 6628 >>Rends L'épreuve de la Connaissance
    .target 4488
    .isOnQuest 6628
step
    .goto Undercity,57.80,65.42
    >>Parle à |cRXP_FRIENDLY_Parqual Fintallas|r. Le rendu est chez Dorn, à Mille pointes
    .accept 1394 >>Accepte Le dernier voyage
    .target 4488
    .isQuestTurnedIn 6628

-- ===== Voleur : paie de l'Œil de Bhossca =====
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Rapporte l'|cRXP_LOOT_Œil de Bhossca|r au |cRXP_PICK_Piquet boîte morte|r près de Bois-du-Bûcher
    .turnin 78676 >>Rends L’Œil de Bhossca
    .isOnQuest 78676
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Passe par une capitale (Undercity) : la lettre suivante de C y arrive. Reviens ensuite au |cRXP_PICK_Piquet boîte morte|r chercher ta paie
    .accept 78699 >>Accepte L’Œil de Bhossca
    .turnin 78699 >>Rends L’Œil de Bhossca

-- ===== Vorrel : Alterac puis Moulin-de-Tarren =====
step
    .goto Alterac Mountains,32.33,32.78
    >>Va dans les Montagnes d'Alterac et tue |cRXP_ENEMY_Nancy Vishas|r pour l'|cRXP_LOOT_Anneau de mariage de Vorrel|r
    .complete 1051,1 --Anneau de mariage de Vorrel
    .mob 3984
    .isOnQuest 1051
step
    .goto Hillsbrad Foothills,62.67,18.88
    >>Va à Moulin-de-Tarren et parle à |cRXP_FRIENDLY_Monika Sengutz|r
    .turnin 1051 >>Rends La vengeance de Vorrel
    .target 3982
    .isOnQuest 1051

-- ===== Mage : Roncier de foudre (Arathi) =====
step << Mage
    .goto Arathi Highlands,52.00,50.80
    >>Va dans les Hautes-terres d'Arathi et ramasse le |cRXP_PICK_Roncier de foudre|r (Branche électrifiée)
    >>|cRXP_WARN_Il te faut aussi une |cRXP_LOOT_Jade|r : minage ou hôtel des ventes|r
    .complete 1948,2 --Roncier de foudre
    .isOnQuest 1948

-- ===== Thunder Bluff : Compendium =====
step << Orc/Tauren/Troll
    .goto Thunder Bluff,34.40,46.87
    >>Parle au |cRXP_FRIENDLY_Sage Truthseeker|r à Thunder Bluff
    .turnin 1049 >>Rends Compendium des Déchus
    .target 3978
    .isOnQuest 1049

-- ===== Mage : fin de la baguette =====
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Retourne voir |cRXP_FRIENDLY_Tabetha|r au Marécage d'Âprefange
    .turnin 1948 >>Rends Les Objets de Puissance
    .turnin 1951 >>Rends Rituels du Pouvoir
    .target 6546
    .isQuestComplete 1948
    .isQuestComplete 1951
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Parle à |cRXP_FRIENDLY_Tabetha|r et attends la fin de son rituel
    .accept 1952 >>Accepte La baguette du mage
    .turnin 1952 >>Rends La baguette du mage
    .target 6546
    .isQuestTurnedIn 1948

-- ===== Mille pointes : Le dernier voyage =====
step
    #label FinMonastere
    .goto Thousand Needles,53.95,41.49
    >>Va à Mille pointes et parle au |cRXP_FRIENDLY_Traqueur des plaines Dorn|r
    .turnin 1394 >>Rends Le dernier voyage
    .target 2986
    .isOnQuest 1394
]])
