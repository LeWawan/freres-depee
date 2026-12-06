if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde de la Cité de Dalaran (donjon Forever, Montagnes d'Alterac),
-- toutes classes. Entrée par les égouts, à l'ouest du dôme (Alterac 8.5,59.2).
-- Givers : Docteur Martin Felben (Undercity), Magus Wordeen Voidglare et Melisara
-- (Moulin-de-Tarren), Image de l'archimage Modera (bord du lac Lordamere).
-- Règle des guides de donjon : aucune quête du donjon n'est sautée.
-- Prérequis inclus : 544 L'invasion de la prison, 93680 Clé de la ville et 545 Les
-- patrouilles de Dalaran, qui ouvrent 92434 Du sang dans les rues puis 96984 et 97287
-- (chaîne FDJ QUEST_PREREQ_CHAINS[96984]). 544 copiée de Horde-AlteracMountains.lua ;
-- 93680 (Cantine de la gardienne, Alterac 16.3,89.31) et 545 (Invocateurs et Élémentaires
-- asservis, Alterac 22-25,50-61) écrites depuis QuestieDB. Un joueur qui a déjà fait la
-- chaîne passe ces étapes (accept validé si rendue, le reste gardé par .isOnQuest).
-- 96987 Éducation opportuniste : donnée et rendue dans l'instance par Rexxie Copperclutch,
-- près de l'entrée des égouts (FDJ) ; le Tome de Dalaran est à la bibliothèque (FDJ).
-- Pas de position dans QuestieDB (spawns -1,-1).
-- Données : QuestieDB Forever (tools/questiedb.py), XP inconnue pour ces quêtes Forever.
-- Les mobs de l'instance n'ont pas de nom français dans QuestieDB : noms anglais.

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 30-35 City of Dalaran
#displayname [FDP] Cité de Dalaran (30-35)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Undercity : Felben =====
step
    #completewith Felben
    .goto Undercity,46.61,74.09,40 >>Va à Undercity, à l'Apothicarium
step
    #label Felben
    .goto Undercity,46.61,74.09
    >>Parle au |cRXP_FRIENDLY_Docteur Martin Felben|r
    .accept 96988 >>Accepte Source de pouvoir
    .target 11044

-- ===== Moulin-de-Tarren =====
step
    #completewith Voidglare
    .goto Hillsbrad Foothills,61.60,20.85,40 >>Va à Moulin-de-Tarren (vol depuis Undercity)
step
    #label Voidglare
    .goto Hillsbrad Foothills,61.60,20.85
    >>Parle au |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .accept 544 >>Accepte L'invasion de la prison
    .accept 93680 >>Accepte Clé de la ville
    .target 2410
step
    .goto Hillsbrad Foothills,62.63,20.65
    >>Parle à |cRXP_FRIENDLY_Melisara|r
    .accept 96986 >>Accepte Le Chevalier de la tombe
    .target 2278

-- ===== Prérequis : camp d'internement de Lordamere =====
step
    #completewith PrisonCOD
    .goto Alterac Mountains,20.00,82.00,40 >>Va à l'ouest jusqu'au camp de Dalaran, au bord du lac Lordamere
    .isOnQuest 544
step
    #label PrisonCOD
    .goto Alterac Mountains,20.16,84.28,15,0
    .goto Alterac Mountains,19.91,85.97,15,0
    .goto Alterac Mountains,20.34,86.40,15,0
    .goto Alterac Mountains,17.80,83.20
    >>Tue |cRXP_ENEMY_Ricter|r, |cRXP_ENEMY_Dermot|r, |cRXP_ENEMY_Alina|r et |cRXP_ENEMY_Kegan Darkmar|r pour leurs pierres de sang
    .complete 544,1 --Coeur de pierre de sang (Dermot)
    .complete 544,2 --Pierre de sang marbrée (Ricter)
    .complete 544,3 --Eclat de pierre de sang (Alina)
    .complete 544,4 --Pierre de sang ovale (Kegan Darkmar)
    .mob 2411
    .mob 2413
    .mob 2412
    .mob 2414
    .isOnQuest 544
step
    .goto Alterac Mountains,16.30,89.31
    >>Au sud du camp, ouvre la |cRXP_PICK_Cantine de la gardienne|r et prends la |cRXP_LOOT_Clé crasseuse|r
    .complete 93680,1 --Clé crasseuse
    .isOnQuest 93680
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Retourne à Moulin-de-Tarren et parle au |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .turnin 544 >>Rends L'invasion de la prison
    .turnin 93680 >>Rends Clé de la ville
    .accept 545 >>Accepte Les patrouilles de Dalaran
    .target 2410
    .isOnQuest 544
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Parle au |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .turnin 93680 >>Rends Clé de la ville
    .accept 545 >>Accepte Les patrouilles de Dalaran
    .target 2410
    .isOnQuest 93680
step
    .goto Alterac Mountains,23.80,57.20
    >>Autour de Dalaran, tue les |cRXP_ENEMY_Invocateurs de Dalaran|r et les |cRXP_ENEMY_Elémentaires asservis|r
    .complete 545,1 --Invocateur de Dalaran (6)
    .complete 545,2 --Elémentaire asservi (12)
    .mob 2358
    .mob 2359
    .isOnQuest 545
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Retourne à Moulin-de-Tarren et parle au |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .turnin 545 >>Rends Les patrouilles de Dalaran
    .target 2410
    .isOnQuest 545
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Parle au |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .accept 92434 >>Accepte Du sang dans les rues
    .target 2410

-- ===== Lac Lordamere : l'Image de Modera =====
step
    .goto Silverpine Forest,68.55,45.89,15
    >>Longe le lac Lordamere jusqu'au passage vers Dalaran, à l'est de la Forêt des Pins-Argentés
    .complete 92434,1 --Trouver un passage vers Dalaran
    .isOnQuest 92434
step
    .goto Silverpine Forest,68.62,45.13
    >>Parle à l'|cRXP_FRIENDLY_Image de l'archimage Modera|r
    .turnin 92434 >>Rends Du sang dans les rues
    .accept 96984 >>Accepte Cœur de la perturbation
    .target 269127
    .isOnQuest 92434
step
    .goto Silverpine Forest,68.62,45.13
    >>Parle à l'|cRXP_FRIENDLY_Image de l'archimage Modera|r
    .accept 96984 >>Accepte Cœur de la perturbation
    .target 269127
    .isQuestTurnedIn 92434

-- ===== Instance =====
step
    #label EntreeCOD
    .goto Alterac Mountains,8.46,59.21,15 >>Va à l'entrée des égouts de Dalaran, à l'ouest du dôme, et entre dans l'instance
step
    >>Près de l'entrée des égouts, parle à |cRXP_FRIENDLY_Rexxie Copperclutch|r
    .accept 96987 >>Accepte Éducation opportuniste
    .target 268743
step
    #completewith SortieCOD
    >>Tue les |cRXP_ENEMY_Fragmented Sentries|r et les |cRXP_ENEMY_Unstable Sentinels|r (ou fouille les sentinelles brisées) pour les |cRXP_LOOT_Noyaux de sentinelle fissurés|r
    .complete 96988,1 --Noyau de sentinelle fissuré (6)
    .mob 246664
    .mob 246017
step
    >>Tue la |cRXP_ENEMY_Shade of the Archmage|r et ramasse le |cRXP_LOOT_Granule arcanique|r
    .complete 96984,1 --Granule arcanique
    .mob 246020
    .isOnQuest 96984
step
    >>Tue |cRXP_ENEMY_Atrexis the Grave Knight|r
    .complete 96986,1 --Atrexis
    .mob 247126
step
    >>À la bibliothèque (côté du portail de l'Alliance du Dalaran de Wrath), prends le |cRXP_PICK_Tome de Dalaran|r : |cRXP_LOOT_La fondation de Dalaran|r
    .complete 96987,1 --La fondation de Dalaran
    .isOnQuest 96987
step
    #label SortieCOD
    >>Finis les |cRXP_LOOT_Noyaux de sentinelle fissurés|r avant de sortir
    .complete 96988,1 --Noyau de sentinelle fissuré (6)
step
    >>En sortant, rends le livre à |cRXP_FRIENDLY_Rexxie Copperclutch|r, près de l'entrée des égouts
    .turnin 96987 >>Rends Éducation opportuniste
    .target 268743
    .isOnQuest 96987

-- ===== Rendus =====
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Retourne à Moulin-de-Tarren et parle au |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .turnin 96984 >>Rends Cœur de la perturbation
    .accept 97287 >>Accepte Négociations avisées
    .target 2410
    .isOnQuest 96984
step
    .goto Hillsbrad Foothills,62.63,20.65
    >>Parle à |cRXP_FRIENDLY_Melisara|r
    .turnin 96986 >>Rends Le Chevalier de la tombe
    .target 2278
step
    .goto Alterac Mountains,14.30,59.57
    >>Retourne à Dalaran et parle à l'|cRXP_FRIENDLY_Image de l'archimage Modera|r, devant le dôme
    .turnin 97287 >>Rends Négociations avisées
    .target 269127
    .isOnQuest 97287
step
    #label FinDalaran
    .goto Undercity,46.61,74.09
    >>Retourne à Undercity et parle au |cRXP_FRIENDLY_Docteur Martin Felben|r
    .turnin 96988 >>Rends Source de pouvoir
    .target 11044
]])
