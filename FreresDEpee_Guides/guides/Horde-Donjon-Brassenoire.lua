if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde des Profondeurs de Brassenoire (Ashenvale), toutes classes.
-- Givers : Je'neu Sancrea et Ulric Voile-de-givre (Zoram'gar), Tsunaman (Roche-Soleil),
-- Garde d'argent Thaelrid (instance, rendu à Bashana Runetotem, Thunder Bluff), Lumina
-- Chantelevent et Trevan Rol (Sépulcre, paladin), Doan Karhan (Tarides, démoniste).
-- Règle des guides de donjon : aucune quête du donjon n'est sautée.
-- Ajoutées : 6562 Problèmes dans les profondeurs (Tsunaman, position reprise de
-- Horde-StonetalonMountains.lua), 6561 L'infamie de Brassenoire (Thaelrid, Kelris, Bashana).
-- Prérequis inclus (paladin) : 95140 Le vieil Œil-de-feu, listée par ForeverDungeonJournal pour
-- ce donjon. Chaîne de Lumina (91858 à 95034) copiée de Horde-Classe-Paladin-Lumina.lua (gate
-- .xp 18 retiré), puis 95036 Une lame caressée par la lune et sa gemme de Kor (95042, Ulric),
-- 95111, 95125, 95126 et 95140, écrites depuis QuestieDB et ForeverDungeonJournal. 95036 demande
-- aussi le bois des Mortemines et le lingot du Donjon d'Ombrecroc : étapes en fin de guide.
-- QuestieDB réserve la chaîne aux Morts-vivants (ForeverDungeonJournal dit aussi Taurens) :
-- étapes en << Undead Paladin, sauf 95042 (toutes races Horde, gardée par 95036).
-- Hors guide de donjon : 1198 À la recherche de Thaelrid (Alliance, donneuse à Darnassus) ;
-- 78917 The Heart of the Void (Saison de la Découverte, sans donneur, blacklistée par Questie).
-- Données : QuestieDB Forever (tools/questiedb.py). Les saphirs et les Prêtresses des
-- marées sont dans la grotte d'accès (zone Ashenvale) ; dans l'instance, QuestieDB n'a
-- pas de coordonnées (Pierre de la Brasse, Baron Aquanis, Lorgus Jett).
-- Démoniste : L'Orbe de Soran'ruk (1740, sans suite dans QuestieDB). Les 3 fragments tombent
-- des Acolytes du crépuscule ici (8,9 %), le grand fragment des Ténébreux d'Ombrecroc
-- (0,9 %) dans le Donjon d'Ombrecroc : rendu dans ce guide ou dans celui d'Ombrecroc.

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 22-28 Blackfathom Deeps
#displayname [FDP] Profondeurs de Brassenoire (22-28)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Démoniste : Doan Karhan (Tarides) =====
step << Warlock
    #completewith next
    .goto The Barrens,49.31,57.21,30 >>Va voir |cRXP_FRIENDLY_Doan Karhan|r, à l'est du Camp Taurajo, dans les Tarides
    .isQuestAvailable 1740
step << Warlock
    .goto The Barrens,49.31,57.21
    >>Parle à |cRXP_FRIENDLY_Doan Karhan|r
    .accept 1740 >>Accepte L'Orbe de Soran'ruk
    .target 6247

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

-- ===== Roche-Soleil : Tsunaman =====
step
    #completewith Tsunaman
    .goto Stonetalon Mountains,47.40,64.20,40 >>Va à la Retraite de Roche-Soleil, dans les Serres-Rocheuses
    .isQuestAvailable 6563
    .isNotOnQuest 6563
step
    #label Tsunaman
    .goto Stonetalon Mountains,47.40,64.20
    >>Parle à |cRXP_FRIENDLY_Tsunaman|r
    .accept 6562 >>Accepte Problèmes dans les profondeurs
    .target 11862
    .isQuestAvailable 6563
    .isNotOnQuest 6563

-- ===== Zoram'gar : quêtes de Je'neu =====
step
    #completewith Jeneu
    .goto Ashenvale,12.24,33.80,40 >>Va à l'avant-poste de Zoram'gar, sur la côte ouest d'Ashenvale
step
    .goto Ashenvale,12.24,33.80
    >>Parle à |cRXP_FRIENDLY_Andruk|r
    .fp Zoram'gar Outpost >>Prends le point de vol de Zoram'gar
    .target 11901
step
    .goto Ashenvale,11.56,34.29
    >>Parle à |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 6562 >>Rends Problèmes dans les profondeurs
    .target 12736
    .isOnQuest 6562
step
    #label Jeneu
    .goto Ashenvale,11.56,34.29
    >>Parle à |cRXP_FRIENDLY_Je'neu Sancrea|r
    .accept 6563 >>Accepte L'Essence d'Aku'Mai
    .accept 6921 >>Accepte Parmi les ruines
    .target 12736
step << Paladin
    .goto Ashenvale,11.84,34.47
    >>Parle à |cRXP_FRIENDLY_Ulric Voile-de-givre|r
    .accept 95042 >>Accepte À la recherche de la gemme de Kor
    .target 259649
    .isOnQuest 95036
step << Paladin
    #completewith RetourJeneu
    >>Tue les |cRXP_ENEMY_Prêtresses des marées|r de la grotte d'accès et les |cRXP_ENEMY_Sorcières des mers de Brassenoire|r de l'instance pour une |cRXP_LOOT_Gemme de Kor corrompue|r
    .complete 95042,1 --Gemme de Kor corrompue (1)
    .mob 4802
    .mob 4805
    .isOnQuest 95042

-- ===== Grotte d'accès : saphirs et Note humide =====
step
    #completewith Saphirs
    >>Tue les |cRXP_ENEMY_Prêtresses des marées de Brassenoire|r (élites) et ramasse la |cRXP_LOOT_Note humide|r si elle tombe. Utilise-la pour lancer la quête
    .collect 16790,1,6564,1 --Note humide
    .accept 6564 >>Accepte Allégeance aux Dieux très anciens
    .use 16790
    .mob 4802
step
    #label Saphirs
    .goto Ashenvale,13.59,13.14,10,0
    .goto Ashenvale,13.53,11.85,10,0
    .goto Ashenvale,13.73,10.61,10,0
    .goto Ashenvale,13.17,13.49
    >>Ramasse les |cRXP_PICK_Saphirs d'Aku'Mai|r sur les parois de la grotte, au nord de Zoram'gar
    >>|cRXP_WARN_Chacun doit ramasser ses propres saphirs (20 chacun)|r
    .complete 6563,1 --Saphir d'Aku'Mai (20)

-- ===== Instance =====
step << Warlock
    #completewith RetourJeneu
    >>Tue les |cRXP_ENEMY_Acolytes du crépuscule|r (fond de l'instance, autour des autels) pour 3 |cRXP_LOOT_Fragments de Soran'ruk|r
    >>|cRXP_WARN_Taux faible (~9 %), il faut souvent plusieurs passages. Le grand fragment tombe des Ténébreux d'Ombrecroc (Donjon d'Ombrecroc)|r
    .complete 1740,1 --Fragment de Soran'ruk (3)
    .mob 4809
    .isOnQuest 1740
step
    >>Entre dans l'instance. Clique sur la |cRXP_PICK_Pierre de la Brasse|r dans l'eau pour le |cRXP_LOOT_Noyau de la Brasse|r
    >>|cRXP_WARN_Cliquer la pierre fait apparaître le |cRXP_ENEMY_Baron Aquanis|r (élite 28)|r
    .complete 6921,1 --Noyau de la Brasse
step
    >>Tue le |cRXP_ENEMY_Baron Aquanis|r et ramasse le |cRXP_LOOT_Globe d'eau étrange|r. Utilise-le pour lancer la quête
    .collect 16782,1,6922,1 --Globe d'eau étrange
    .accept 6922 >>Accepte Baron Aquanis
    .use 16782
    .mob 12876
step
    >>Plus loin, parle au |cRXP_FRIENDLY_Garde d'argent Thaelrid|r
    .accept 6561 >>Accepte L'infamie de Brassenoire
    .target 4787
step
    >>Tue le |cRXP_ENEMY_Seigneur du crépuscule Kelris|r et ramasse sa |cRXP_LOOT_Tête|r
    .complete 6561,1 --Tête de Kelris (1)
    .mob 4832
    .isOnQuest 6561
step
    >>Tue |cRXP_ENEMY_Lorgus Jett|r si tu as déjà la suite d'Allégeance aux Dieux très anciens
    .complete 6565,1 --Lorgus Jett
    .mob 12902
    .isOnQuest 6565

-- ===== Zoram'gar : rendus =====
step
    #label RetourJeneu
    .goto Ashenvale,11.56,34.29
    >>Retourne voir |cRXP_FRIENDLY_Je'neu Sancrea|r à Zoram'gar
    .turnin 6563 >>Rends L'Essence d'Aku'Mai
    .turnin 6921 >>Rends Parmi les ruines
    .target 12736
step << Paladin
    .goto Ashenvale,11.84,34.47
    >>Parle à |cRXP_FRIENDLY_Ulric Voile-de-givre|r
    .turnin 95042 >>Rends À la recherche de la gemme de Kor
    .target 259649
    .isOnQuest 95042
step
    .goto Ashenvale,11.56,34.29
    >>Parle à |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 6922 >>Rends Baron Aquanis
    .target 12736
    .isOnQuest 6922
step
    .goto Ashenvale,11.56,34.29
    >>Parle à |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 6564 >>Rends Allégeance aux Dieux très anciens
    .accept 6565 >>Accepte Allégeance aux Dieux très anciens
    .target 12736
    .isOnQuest 6564

-- ===== Deuxième passage : Lorgus Jett =====
step
    >>Retourne dans les Profondeurs de Brassenoire et tue |cRXP_ENEMY_Lorgus Jett|r
    .complete 6565,1 --Lorgus Jett
    .mob 12902
    .isOnQuest 6565
step
    .goto Ashenvale,11.56,34.29
    >>Parle à |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 6565 >>Rends Allégeance aux Dieux très anciens
    .target 12736
    .isQuestComplete 6565

-- ===== Thunder Bluff : Bashana =====
step
    #completewith Bashana
    .goto Thunder Bluff,71.06,34.19,40 >>Va à Thunder Bluff (vol depuis Zoram'gar), sur la Cime des Anciens
    .isOnQuest 6561
step
    #label Bashana
    .goto Thunder Bluff,71.06,34.19
    >>Parle à |cRXP_FRIENDLY_Bashana Runetotem|r
    .turnin 6561 >>Rends L'infamie de Brassenoire
    .target 9087
    .isOnQuest 6561

-- ===== Paladin : fin de la lame de sélénargent =====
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
    .goto Silverpine Forest,44.80,67.80
    >>Va au Donjon d'Ombrecroc, au sud du Sépulcre. Tue l'|cRXP_ENEMY_Archimage Arugal|r puis prends le |cRXP_LOOT_Lingot d'argent enchanté|r sur la table de sa salle
    .complete 95036,3 --Lingot d'argent enchanté (1)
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

-- ===== Démoniste : rendu si le grand fragment est déjà fait (Ombrecroc) =====
step << Warlock
    .goto The Barrens,49.31,57.21
    >>Retourne voir |cRXP_FRIENDLY_Doan Karhan|r dans les Tarides
    .turnin 1740 >>Rends L'Orbe de Soran'ruk
    .target 6247
    .isQuestComplete 1740
]])
