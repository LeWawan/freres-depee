if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde du Donjon d'Ombrecroc (Forêt des Pins-Argentés), toutes classes.
-- Givers : Gardien Bel'dugur (Undercity), Grand exécuteur Hadrec et Dalar Dawnweaver (Le Sépulcre).
-- Démoniste : grand fragment de L'Orbe de Soran'ruk (1740, prise à Brassenoire chez Doan
-- Karhan), protégé par .isOnQuest. Taux 0,9 % sur les Ténébreux d'Ombrecroc.
-- Règle des guides de donjon : aucune quête du donjon n'est sautée.
-- Prérequis inclus (paladin) : 95140 Le vieil Œil-de-feu, listée par ForeverDungeonJournal pour
-- ce donjon. Chaîne de Lumina (91858 à 95034) copiée de Horde-Classe-Paladin-Lumina.lua (gate
-- .xp 18 retiré), puis 95036 Une lame caressée par la lune (lingot d'argent enchanté chez
-- Arugal), sa gemme de Kor (95042, Ulric, Zoram'gar), le bois des Mortemines, 95111, 95125,
-- 95126 et 95140 : mêmes étapes que Horde-Donjon-Brassenoire.lua. QuestieDB réserve la chaîne
-- aux Morts-vivants (ForeverDungeonJournal dit aussi Taurens) : << Undead Paladin, sauf 95042.
-- Prérequis inclus (voleur) : 78261 et 78307 La Corne de Xelthos, avec 78270 Rossignols
-- gobelins (Veenix, Serres-Rocheuses, donne la charge qui ouvre la cour). Copiées de
-- Horde-Donjon-MonastereEcarlate.lua. Travail en solo : deuxième passage dans l'instance.
-- Données : QuestieDB Forever (tools/questiedb.py). Dans l'instance, QuestieDB n'a pas de
-- coordonnées : ordre des boss décrit dans le texte.

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 20-26 Shadowfang Keep
#displayname [FDP] Donjon d'Ombrecroc (20-26)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Undercity : Bel'dugur =====
step
    #completewith Beldugur
    .goto Undercity,53.74,54.46,40 >>Va à Undercity, à l'Apothicarium
step
    #label Beldugur
    .goto Undercity,53.74,54.46
    >>Parle au |cRXP_FRIENDLY_Gardien Bel'dugur|r
    .accept 1013 >>Accepte Le Livre d'Ur
    .target 2934

-- ===== Paladin : Lumina Chantelevent (Tirisfal, Pins-Argentés) =====
step << Undead Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Parle à |cRXP_FRIENDLY_Danitha Morr|r au donjon de Bandarion
    .accept 91858 >>Accepte Incident diplomatique
    .target 246378
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Parle à |cRXP_FRIENDLY_Trevan Rol|r au Sépulcre
    .turnin 91858 >>Rends Incident diplomatique
    .accept 91859 >>Accepte Un curieux duo
    .target 248840
step << Undead Paladin
    .goto Silverpine Forest,45.81,41.88
    >>Parle au |cRXP_FRIENDLY_Nécrogarde Baldren|r
    .turnin 91859 >>Rends Un curieux duo
    .accept 91860 >>Accepte Un sort terrible
    .target 259611
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Va sur l'île de Fenris et examine les |cRXP_PICK_Restes carbonisés|r
    .turnin 91860 >>Rends Un sort terrible
    .accept 91861 >>Accepte Dans le donjon de Fenris
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Entre dans le donjon de Fenris et trouve |cRXP_FRIENDLY_Lumina Chantelevent|r
    .turnin 91861 >>Rends Dans le donjon de Fenris
    .accept 91862 >>Accepte Lumina Chantelevent
    .target 248755
step << Undead Paladin
    .goto Silverpine Forest,66.36,23.50
    >>Tue les gnolls |cRXP_ENEMY_Poil-Putride|r du donjon jusqu'à la |cRXP_LOOT_Clé de l'île de Fenris|r
    .complete 91862,1 --Clé de l'île de Fenris (1)
    .mob 1942
    .mob 1943
    .isOnQuest 91862
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Libère |cRXP_FRIENDLY_Lumina Chantelevent|r
    .turnin 91862 >>Rends Lumina Chantelevent
    .accept 96204 >>Accepte La colère de la Sculpte-vent
    .target 248755
step << Undead Paladin
    .goto Silverpine Forest,65.70,29.70
    >>Escorte |cRXP_FRIENDLY_Lumina Chantelevent|r hors du donjon de Fenris. Tue ce qui l'attaque
    .complete 96204,1
    .isOnQuest 96204
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Retourne au Sépulcre et parle à |cRXP_FRIENDLY_Lumina Chantelevent|r
    .turnin 96204 >>Rends La colère de la Sculpte-vent
    .accept 95034 >>Accepte La dette
    .target 259620
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Écoute |cRXP_FRIENDLY_Lumina Chantelevent|r jusqu'au bout
    .complete 95034,1
    .turnin 95034 >>Rends La dette
    .accept 95036 >>Accepte Une lame caressée par la lune
    .target 259620
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Parle à |cRXP_FRIENDLY_Trevan Rol|r pour ses |cRXP_LOOT_Notes d'arme|r
    .complete 95036,1 --Parler à Trevan Rol
    .target 248840
    .isOnQuest 95036

-- ===== Le Sépulcre =====
step
    #completewith Hadrec
    .goto Silverpine Forest,43.42,40.86,40 >>Va au Sépulcre, dans la Forêt des Pins-Argentés (vol depuis Undercity)
step
    #label Hadrec
    .goto Silverpine Forest,43.42,40.86
    >>Parle au |cRXP_FRIENDLY_Grand exécuteur Hadrec|r
    .accept 1098 >>Accepte Des Traqueurs noirs à Ombrecroc
    .target 1952
step
    .goto Silverpine Forest,44.20,39.81
    >>Parle à |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .accept 1014 >>Accepte Arugal doit mourir
    .target 1938

-- ===== Instance =====
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Va dans la cabane près du village de Bois-du-Bûcher et ouvre le |cRXP_PICK_Piquet boîte morte|r
    .accept 78261 >>Accepte La Corne de Xelthos
step
    #label EntreeSFK
    .goto Silverpine Forest,44.80,67.80,15 >>Entre dans le Donjon d'Ombrecroc, au sud du Sépulcre
step << Warlock
    #completewith Arugal
    >>Tue les |cRXP_ENEMY_Ténébreux d'Ombrecroc|r pour le |cRXP_LOOT_Grand fragment de Soran'ruk|r
    >>|cRXP_WARN_Taux très faible (~1 %) : prends-le s'il tombe, sinon ne farme pas|r
    .complete 1740,2 --Grand fragment de Soran'ruk
    .mob 3855
    .isOnQuest 1740
step
    >>Avance après |cRXP_ENEMY_Rethilgore|r jusqu'à la cour. Parle au |cRXP_FRIENDLY_Traqueur noir Vincent|r, à terre près de l'entrée de la cour
    .turnin 1098 >>Rends Des Traqueurs noirs à Ombrecroc
    .target 4444
step
    >>Ramasse |cRXP_PICK_Le Livre d'Ur|r, posé dans la bibliothèque au sommet du donjon, avant la dernière salle
    .complete 1013,1 --Le Livre d'Ur
step
    #label Arugal
    >>Tue l'|cRXP_ENEMY_Archimage Arugal|r, dernier boss au sommet du donjon, et ramasse sa |cRXP_LOOT_Tête|r
    .complete 1014,1 --Tête d'Arugal
    .mob 4275
step << Undead Paladin
    >>Dans la salle d'Arugal, prends le |cRXP_LOOT_Lingot d'argent enchanté|r sur la table
    .complete 95036,3 --Lingot d'argent enchanté (1)
    .isOnQuest 95036

-- ===== Rendus =====
step
    .goto Silverpine Forest,44.20,39.81
    >>Retourne au Sépulcre et parle à |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .turnin 1014 >>Rends Arugal doit mourir
    .target 1938
step
    .goto Undercity,53.74,54.46
    >>Parle au |cRXP_FRIENDLY_Gardien Bel'dugur|r à Undercity
    .turnin 1013 >>Rends Le Livre d'Ur
    .target 2934

-- ===== Voleur : la Corne de Xelthos (Serres-Rocheuses, puis Ombrecroc seul) =====
step << Rogue
    #completewith Veenix
    .goto Stonetalon Mountains,58.22,51.74,40 >>Va aux Serres-Rocheuses (Kalimdor) voir Veenix
    .isOnQuest 78261
step << Rogue
    #label Veenix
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
step << Rogue
    #label EntreeSFKVoleur
    .goto Silverpine Forest,44.80,67.80,15 >>Retourne au Donjon d'Ombrecroc (Pins-Argentés). |cRXP_WARN_Travail en solo : entre seul, hors groupe|r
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
    >>Passe par une capitale (Undercity) : la lettre suivante de C y arrive. Reviens ensuite au |cRXP_PICK_Piquet boîte morte|r chercher ta paie
    .accept 78307 >>Accepte La Corne de Xelthos
    .turnin 78307 >>Rends La Corne de Xelthos

-- ===== Paladin : fin de la lame de sélénargent =====
step << Paladin
    #completewith Ulric
    .goto Ashenvale,11.84,34.47,40 >>Va à l'avant-poste de Zoram'gar, sur la côte ouest d'Ashenvale
    .isOnQuest 95036
step << Paladin
    #label Ulric
    .goto Ashenvale,11.84,34.47
    >>Parle à |cRXP_FRIENDLY_Ulric Voile-de-givre|r
    .accept 95042 >>Accepte À la recherche de la gemme de Kor
    .target 259649
    .isOnQuest 95036
step << Paladin
    .goto Ashenvale,13.55,12.06
    >>Dans la grotte d'accès des Profondeurs de Brassenoire, au nord de Zoram'gar, tue les |cRXP_ENEMY_Prêtresses des marées|r (élites) pour une |cRXP_LOOT_Gemme de Kor corrompue|r. Elle tombe aussi des |cRXP_ENEMY_Sorcières des mers|r dans l'instance
    .complete 95042,1 --Gemme de Kor corrompue (1)
    .mob 4802
    .isOnQuest 95042
step << Paladin
    .goto Ashenvale,11.84,34.47
    >>Retourne voir |cRXP_FRIENDLY_Ulric Voile-de-givre|r
    .turnin 95042 >>Rends À la recherche de la gemme de Kor
    .target 259649
    .isOnQuest 95042
step << Undead Paladin
    #completewith BoisBlanchepierre
    .goto Westfall,42.50,71.70,15 >>Va aux Mortemines, à Ruisselune dans la Marche de l'Ouest
    .isOnQuest 95036
step << Undead Paladin
    #label BoisBlanchepierre
    >>Dans les Mortemines, tue les |cRXP_ENEMY_Sculpteurs gobelins|r pour le |cRXP_LOOT_Bois de chêne de blanchepierre|r
    .complete 95036,2 --Bois de chêne de blanchepierre (1)
    .mob 641
    .isOnQuest 95036
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Retourne voir |cRXP_FRIENDLY_Trevan Rol|r au Sépulcre
    .turnin 95036 >>Rends Une lame caressée par la lune
    .accept 95111 >>Accepte Un talent sous-coté
    .target 248840
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Va à Moulin-de-Tarren et parle à |cRXP_FRIENDLY_Ott|r
    .turnin 95111 >>Rends Un talent sous-coté
    .accept 95125 >>Accepte Le chef-d'œuvre d'Ott
    .target 3539
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Regarde |cRXP_FRIENDLY_Ott|r forger ta lame
    .complete 95125,1
    .turnin 95125 >>Rends Le chef-d'œuvre d'Ott
    .accept 95126 >>Accepte La lame de sélénargent
    .target 3539
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Retourne au Sépulcre et parle à |cRXP_FRIENDLY_Trevan Rol|r
    .turnin 95126 >>Rends La lame de sélénargent
    .target 248840
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Parle à |cRXP_FRIENDLY_Lumina Chantelevent|r
    .accept 95140 >>Accepte Le vieil Œil-de-feu
    .target 259620
step << Undead Paladin
    .goto Silverpine Forest,47.92,85.29
    >>Va au mur de Grisetête, au sud de la forêt. Utilise la |cRXP_LOOT_Lame de sélénargent|r pour détruire le |cRXP_ENEMY_Vieil Oeil-de-feu|r
    .complete 95140,1
    .mob 259897
    .isOnQuest 95140
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Retourne voir |cRXP_FRIENDLY_Lumina Chantelevent|r
    .turnin 95140 >>Rends Le vieil Œil-de-feu
    .target 259620
    .isOnQuest 95140

step << Warlock
    #label FinOmbrecroc
    .goto The Barrens,49.31,57.21
    >>Va voir |cRXP_FRIENDLY_Doan Karhan|r dans les Tarides
    .turnin 1740 >>Rends L'Orbe de Soran'ruk
    .target 6247
    .isQuestComplete 1740
]])
