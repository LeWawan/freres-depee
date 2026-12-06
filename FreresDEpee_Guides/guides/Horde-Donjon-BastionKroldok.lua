if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde du Bastion Krol'dok (donjon Forever, nord des Rives Claires,
-- uiMap 2548), toutes classes.
-- Givers : Krom'rosh, Tran'gul et Kreza Sombreronce (Rog'mar), Da'grosh (Voile du Crépuscule).
-- Règle des guides de donjon : aucune quête du donjon n'est sautée. Les prérequis sont donc
-- inclus : 94968 L'œil de Mugg et 94972 Tome du Crépuscule demandent 95278, 94975 Un gage de
-- vengeance demande 94768, au bout de la trame Horde des Rives Claires (20 quêtes, de 93786
-- Message ensanglanté à 95278). Étapes copiées de Horde-Riverglades.lua, réduites aux quêtes
-- de la chaîne, gates de niveau retirés. Un joueur qui a déjà fait la chaîne passe ces étapes
-- (accept validé si rendue, objectifs et rendus gardés par .isOnQuest).
-- 94973 Moulage krol'dok commence par un objet lâché par Tunk dans l'instance ; sa suite 94974
-- Ingrédients clés (4 Cuir épais, 12 Barres de fer) donne la clé du raccourci vers le dernier
-- boss, utile pour une prochaine run.
-- Données : QuestieDB Forever (tools/questiedb.py), zones 16842 (quêtes et mobs de
-- l'instance) et 16591 (Rives Claires). XP de xpDB-traces.lua pour 94973 et 94974 (3300) ;
-- 94968, 94972 et 94975 de ForeverDungeonJournal (11500, 11050, 8200). Taux de drop inconnus.
-- Les mobs de l'instance n'ont pas de nom français dans QuestieDB : noms anglais. Pas de
-- coordonnées dans l'instance : ordre des boss décrit dans le texte.
-- Entrée : 2548,37.5,37.3 (ForeverDungeonJournal DungeonEntrances.lua), petite grotte à
-- l'ouest des grandes portes, sur la colline au-dessus de Clairsoleil.
-- 95056 Krol'dok No More! (escorte) : marquée NYI sur Wowhead, PNJ « NAME », ni donneur ni
-- rendu dans QuestieDB. Accept laissé en étape non bloquante dans l'instance, sans rendu.

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 40-47 Krol'dok Stronghold
#displayname [FDP] Bastion Krol'dok (40-47)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Rog'mar =====
step
    #completewith ArriveeRogmar
    .goto 2548,59.59,45.08,40 >>Va à Rog'mar, au centre des Rives Claires. |cRXP_WARN_Routes non vérifiées : à l'est depuis Kargath, au nord depuis Stonard par le col, ou le bateau de Port-Vapeur (Tanaris)|r
step
    #label ArriveeRogmar
    .goto 2548,59.59,45.08
    >>Parle à |cRXP_FRIENDLY_Grakna|r
    .fp Rog'mar >>Prends le point de vol de Rog'mar
    .target 255993

-- ===== Prérequis : trame de Krom'rosh =====
step
    .goto 2548,59.37,45.60
    >>Parle à |cRXP_FRIENDLY_Krom'rosh|r
    .accept 93786 >>Accepte Message ensanglanté
    .accept 93787 >>Accepte Un festin à portée de main
    .target 256418
step
    #completewith Satchels
    .goto 2548,46.20,81.00,0
    >>Tue les |cRXP_ENEMY_Journaliers de Ruissepré|r
    .complete 93786,1 --Journalier de Ruissepré (12)
    .mob 256383
    .isOnQuest 93786
step
    #label Satchels
    .goto 2548,44.96,80.46
    >>Va au sud et prends les |cRXP_PICK_Sacoches de nourriture|r à la ferme de Ruissepré
    .complete 93787,1 --Sacoche de nourriture (6)
    .isOnQuest 93787
step
    .goto 2548,46.20,81.00
    >>Finis les |cRXP_ENEMY_Journaliers de Ruissepré|r
    .complete 93786,1 --Journalier de Ruissepré (12)
    .mob 256383
    .isOnQuest 93786
step
    .goto 2548,59.37,45.60
    >>Retourne à Rog'mar et parle à |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 93786 >>Rends Message ensanglanté
    .turnin 93787 >>Rends Un festin à portée de main
    .accept 94483 >>Accepte On va leur montrer
    .target 256418
step
    .goto 2548,48.30,67.50
    >>Au sud de la rivière, tue les |cRXP_ENEMY_Prêtres|r et les |cRXP_ENEMY_Eclaireurs de Fort-Lointain|r
    .complete 94483,1 --Prêtre de Fort-Lointain (8)
    .complete 94483,2 --Eclaireur de Fort-Lointain (12)
    .mob 270667
    .mob 257926
    .isOnQuest 94483
step
    .goto 2548,59.37,45.60
    >>Retourne voir |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 94483 >>Rends On va leur montrer
    .target 256418
    .isOnQuest 94483

-- ===== Prérequis : Tran'gul et Clairsoleil =====
step
    .goto 2548,59.51,43.96
    >>Parle à |cRXP_FRIENDLY_Tran'gul|r
    .accept 94672 >>Accepte L'approche du Crépuscule
    .accept 94680 >>Accepte Missives du Crépuscule
    .target 256710
step
    .goto 2548,48.70,48.40
    >>À Clairsoleil, tue les |cRXP_ENEMY_Ecumeuses|r et |cRXP_ENEMY_Néophytes du Crépuscule|r. Les |cRXP_ENEMY_Ténébromanciens|r portent les |cRXP_LOOT_Missives|r
    .complete 94672,1 --Ecumeuse du Crépuscule (8)
    .complete 94672,2
    .complete 94672,3 --Néophyte du Crépuscule (8)
    .complete 94680,1 --Missive du Crépuscule (3)
    .mob 256952
    .mob 256798
    .mob 254560
    .isOnQuest 94672
step
    .goto 2548,59.51,43.96
    >>Retourne voir |cRXP_FRIENDLY_Tran'gul|r à Rog'mar
    .turnin 94672 >>Rends L'approche du Crépuscule
    .turnin 94680 >>Rends Missives du Crépuscule
    .accept 94727 >>Accepte Une mine de réponses
    .target 256710
step
    .goto 2548,49.95,46.99
    >>Parle à |cRXP_FRIENDLY_Frappe-orteils|r, le mineur ogre de Clairsoleil
    .turnin 94727 >>Rends Une mine de réponses
    .accept 95417 >>Accepte Les qui sont violets
    .accept 95602 >>Accepte La lumière qui fait malade
    .target 260931
step
    .goto 2548,49.18,46.74
    >>Entre dans les grottes et parle à la |cRXP_FRIENDLY_Brute du Crépuscule|r
    .turnin 95417 >>Rends Les qui sont violets
    .accept 95601 >>Accepte Les qui sont violets
    .target 261208
step
    .goto 2548,48.80,49.50
    >>Dans les grottes, tue les |cRXP_ENEMY_Brutes surpuissantes|r et les |cRXP_ENEMY_Ritualistes du Crépuscule|r, et détruis les |cRXP_PICK_Cercles rituels du Crépuscule|r
    .complete 95601,1 --Brute surpuissante (5)
    .complete 95601,2 --Ritualiste du Crépuscule (10)
    .complete 95602,1 --Cercle rituel du Crépuscule (5)
    .mob 261711
    .mob 262169
    .isOnQuest 95601
step
    .goto 2548,49.95,46.99
    >>Retourne voir |cRXP_FRIENDLY_Frappe-orteils|r
    .turnin 95601 >>Rends Les qui sont violets
    .turnin 95602 >>Rends La lumière qui fait malade
    .accept 95427 >>Accepte Crépuscule être nul
    .target 260931
step
    .goto 2548,45.03,48.68
    >>Au fond des grottes, tue |cRXP_ENEMY_Chogg'Zac|r et prends ses deux têtes. |cRXP_WARN_Élite 41 : en groupe|r
    .complete 95427,1 --Tête de Chogg
    .complete 95427,2 --Tête de Zac
    .mob 256899
    .isOnQuest 95427
step
    .goto 2548,49.95,46.99
    >>Retourne voir |cRXP_FRIENDLY_Frappe-orteils|r
    .turnin 95427 >>Rends Crépuscule être nul
    .accept 95418 >>Accepte Répandre la nouvelle
    .target 260931
step
    .goto 2548,59.51,43.96
    >>Retourne voir |cRXP_FRIENDLY_Tran'gul|r à Rog'mar
    .turnin 95418 >>Rends Répandre la nouvelle
    .accept 95420 >>Accepte La terre des géants
    .target 256710

-- ===== Prérequis : Bolder'ok =====
step
    #completewith Clugfist
    .goto 2548,64.25,15.72,40 >>Va au nord jusqu'à Bolder'ok, la cité ogre
    .isOnQuest 95420
step
    #label Clugfist
    .goto 2548,64.25,15.72
    >>Parle à |cRXP_FRIENDLY_Poing-Serré|r
    .turnin 95420 >>Rends La terre des géants
    .accept 95424 >>Accepte La raison du plus fort…
    .accept 95425 >>Accepte Pas champion de personne
    .target 255829
step
    .goto 2548,75.20,30.40
    >>Tue les |cRXP_ENEMY_Marteleurs|r et les |cRXP_ENEMY_Mandefeux du Crépuscule|r
    .complete 95424,1 --Marteleur du Crépuscule (7)
    .complete 95424,2 --Mandefeu du Crépuscule (7)
    .mob 260968
    .mob 261497
    .isOnQuest 95424
step
    .goto 2548,72.43,26.74
    >>Tue |cRXP_ENEMY_Clank|r et prends l'|cRXP_LOOT_Éclate-crâne|r
    .complete 95425,1 --Éclate-crâne
    .mob 260973
    .isOnQuest 95425
step
    .goto 2548,64.25,15.72
    >>Retourne voir |cRXP_FRIENDLY_Poing-Serré|r
    .turnin 95424 >>Rends La raison du plus fort…
    .turnin 95425 >>Rends Pas champion de personne
    .accept 95428 >>Accepte Le décret de Poing-Serré
    .target 255829
step
    .goto 2548,59.37,45.60
    >>Rentre à Rog'mar et parle à |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 95428 >>Rends Le décret de Poing-Serré
    .accept 94744 >>Accepte Le guerrier téméraire
    .target 256418

-- ===== Prérequis : Da'grosh et le Voile du Crépuscule =====
step
    .goto 2548,33.47,37.93
    >>Va à l'ouest voir |cRXP_FRIENDLY_Da'grosh|r dans les collines
    .turnin 94744 >>Rends Le guerrier téméraire
    .accept 94745 >>Accepte Tracer un chemin
    .accept 94748 >>Accepte Briser leurs chaînes
    .target 258570
step
    .goto 2548,29.50,42.90
    >>Dans le Voile du Crépuscule, tue les |cRXP_ENEMY_Fanatiques|r, |cRXP_ENEMY_Corruptrices|r et |cRXP_ENEMY_Champions du Crépuscule|r, et libère les |cRXP_FRIENDLY_Eclaireuses de Rog'mar|r
    .complete 94745,1 --Fanatique du Crépuscule (8)
    .complete 94745,2 --Corruptrice du Crépuscule (8)
    .complete 94745,3 --Champion du Crépuscule (8)
    .complete 94748,1 --Eclaireuse de Rog'mar (5)
    .mob 256795
    .mob 256797
    .mob 256799
    .target 257450
    .isOnQuest 94745
step
    .goto 2548,33.47,37.93
    >>Retourne voir |cRXP_FRIENDLY_Da'grosh|r
    .turnin 94745 >>Rends Tracer un chemin
    .turnin 94748 >>Rends Briser leurs chaînes
    .accept 94768 >>Accepte Ramenez-moi sa tête
    .target 258570
step
    .goto 2548,24.95,42.41
    >>Tue le |cRXP_ENEMY_Suzerain Kilgar|r et prends sa |cRXP_LOOT_Tête|r. |cRXP_WARN_Élite 46 : à faire avec le groupe du donjon|r
    .complete 94768,1 --Tête de Kilgar
    .mob 256881
    .isOnQuest 94768
step
    .goto 2548,33.47,37.93
    >>Retourne voir |cRXP_FRIENDLY_Da'grosh|r
    .turnin 94768 >>Rends Ramenez-moi sa tête
    .accept 95278 >>Accepte L'heure est venue, mon frère
    .accept 94975 >>Accepte Un gage de vengeance
    .target 258570

-- ===== Rog'mar : quêtes du donjon =====
step
    .goto 2548,59.39,45.63
    >>Rentre à Rog'mar et parle à |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 95278 >>Rends L'heure est venue, mon frère
    .accept 94968 >>Accepte L'œil de Mugg
    .target 256418
step
    .goto 2548,59.51,43.96
    >>Parle à |cRXP_FRIENDLY_Tran'gul|r
    .accept 94972 >>Accepte Tome du Crépuscule
    .target 256710

-- ===== Instance =====
step
    #label EntreeKroldok
    .goto 2548,37.50,37.30,15 >>Retourne à l'ouest et entre dans le Bastion Krol'dok : la petite grotte juste à l'ouest des grandes portes, sur la colline au-dessus de Clairsoleil
step
    #completewith SortieKroldok
    >>Tue les sectateurs |cRXP_ENEMY_Twilight|r pour les |cRXP_LOOT_Oreilles de sectateur|r
    .complete 94975,1 --Oreille de sectateur (15)
    .mob 258042
    .mob 258100
    .mob 258102
    .mob 258104
    .isOnQuest 94975
step
    #completewith SortieKroldok
    >>Si un prisonnier propose |cRXP_FRIENDLY_Krol'dok No More!|r, accepte et escorte-le. |cRXP_WARN_Quête marquée non implémentée sur Wowhead, sans données : rien de bloquant|r
    .accept 95056 >>Accepte Krol'dok No More!
step
    #completewith SortieKroldok
    >>Ramasse le |cRXP_LOOT_Moulage krol'dok|r sur |cRXP_ENEMY_Tunk|r, à la forge près de |cRXP_ENEMY_War Handler Ashka|r (chaque membre du groupe peut le prendre), puis utilise-le
    .collect 267137,1,94973,1 --Moulage krol'dok
    .accept 94973 >>Accepte Moulage krol'dok
    .use 267137
    .mob 259256
step
    >>Tue |cRXP_ENEMY_Nar'gurk|r et ramasse le |cRXP_LOOT_Tome du Crépuscule|r
    .complete 94972,1 --Tome du Crépuscule
    .mob 258964
    .isOnQuest 94972
step
    >>Tue le |cRXP_ENEMY_Overlord Mugg|r, dernier boss, et ramasse l'|cRXP_LOOT_Œil de Mugg|r
    .complete 94968,1 --Œil de Mugg
    .mob 258968
    .isOnQuest 94968
step
    #label SortieKroldok
    >>Finis les |cRXP_LOOT_Oreilles de sectateur|r avant de sortir. |cRXP_ENEMY_Twilight Commander Zarmok|r et |cRXP_ENEMY_Zalfan Moonshadow|r en lâchent aussi
    .complete 94975,1 --Oreille de sectateur (15)
    .mob 258972
    .mob 268423
    .isOnQuest 94975

-- ===== Rendus =====
step
    .goto 2548,33.47,37.93
    >>Sors et parle à |cRXP_FRIENDLY_Da'grosh|r, juste à l'ouest de l'entrée
    .turnin 94975 >>Rends Un gage de vengeance
    .target 258570
    .isOnQuest 94975
step
    #completewith RendusRogmar
    .goto 2548,59.39,45.63,40 >>Rentre à Rog'mar
step
    #label RendusRogmar
    .goto 2548,59.39,45.63
    >>Parle à |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 94968 >>Rends L'œil de Mugg
    .target 256418
    .isOnQuest 94968
step
    .goto 2548,59.51,43.96
    >>Parle à |cRXP_FRIENDLY_Tran'gul|r
    .turnin 94972 >>Rends Tome du Crépuscule
    .target 256710
    .isOnQuest 94972
step
    .goto 2548,59.92,45.97
    >>Parle à |cRXP_FRIENDLY_Kreza Sombreronce|r
    .turnin 94973 >>Rends Moulage krol'dok
    .accept 94974 >>Accepte Ingrédients clés
    .target 256657
    .isOnQuest 94973
step
    #label FinBastionKroldok
    .goto 2548,59.92,45.97
    >>Apporte 4 |cRXP_LOOT_Cuir épais|r et 12 |cRXP_LOOT_Barres de fer|r à |cRXP_FRIENDLY_Kreza Sombreronce|r (métiers ou hôtel des ventes). La clé ouvre un raccourci vers Mugg pour la prochaine run
    .collect 4304,4,94974,1 --Cuir épais (4)
    .collect 3575,12,94974,2 --Barre de fer (12)
    .turnin 94974 >>Rends Ingrédients clés
    .target 256657
    .isOnQuest 94974
]])
