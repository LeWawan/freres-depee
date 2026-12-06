if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde des Souilles de Tranchebauge (sud des Tarides), toutes classes.
-- Givers : Andrew Brownell et Varimathras (Undercity), Sutara Marche-plaines (plateau des
-- Guetteurs du ciel, Mulgore), Myriam Moonsinger (devant l'entrée), Belnistrasz (instance).
-- Règle des guides de donjon : aucune quête du donjon n'est sautée.
-- Prérequis inclus :
--   6522 Une alliance impie (Petit parchemin de Charlga Trancheflanc, Kraal de Tranchebauge),
--   qui ouvre 6521 : étape copiée de Horde-Donjon-Tranchebauge.lua, gate retiré, en tête du
--   guide. L'Ambassadeur Malcin est dehors, devant l'entrée (élite 36).
--   Chaîne de 93604 Le sang d'Agamaggan (FDJ QUEST_PREREQ_CHAINS[93604]) : 92914, 96010,
--   96018, 93016, 93394, 93341, 93594 (Shen'dralas, copiées de Horde-Shendralas.lua via la
--   version gardée de Horde-Donjon-Maraudon.lua, réduites à la chaîne), 93404 Pourriture et
--   regret (Maraudon intérieur, fiole au geyser des bassins de Grippe-charogne, FDJ), 93601
--   Passer le blâme (Kog'thug le Brave, retraite Dos-hirsute). Le Sang virulent d'Agamaggan
--   (élite 42) est DEHORS, devant l'entrée des Souilles (QuestieDB : Tarides 48-49,92-94).
--   Ces quêtes (niveau 41 à 49) forment un deuxième passage en fin de guide, derrière un
--   palier .xp 43 : élites 45 à Shen'dralas, Maraudon 45-51. Ce passage reprend aussi 3341 et
--   97196 pour qui était trop bas au premier passage.
-- Un joueur qui a déjà fait ces chaînes passe les étapes (accept validé si rendue, le reste
-- gardé par .isOnQuest).
-- Données : QuestieDB Forever (tools/questiedb.py). L'Œil du Porte-froid (97196) est un
-- objet Forever sans position dans QuestieDB. Dans l'instance, QuestieDB n'a pas de
-- coordonnées : ordre des boss décrit dans le texte.

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 33-40 Razorfen Downs
#displayname [FDP] Souilles de Tranchebauge (33-40)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Prérequis : Kraal de Tranchebauge (Petit parchemin) =====
step
    #completewith ParcheminCharlga
    .goto The Barrens,42.90,90.20,15 >>Entre dans le Kraal de Tranchebauge, tout au sud des Tarides
    .isQuestAvailable 6522
    .isNotOnQuest 6522
step
    #label ParcheminCharlga
    >>Ramasse le |cRXP_LOOT_Petit parchemin|r sur |cRXP_ENEMY_Charlga Trancheflanc|r, dernier boss au fond du Kraal, et utilise-le pour lancer la quête
    .collect 17008,1,6522,1 --Petit parchemin
    .accept 6522 >>Accepte Une alliance impie
    .use 17008
    .mob 4421

-- ===== Undercity =====
step
    #completewith Brownell
    .goto Undercity,74.05,33.31,40 >>Va à Undercity, au Quartier des mages
    .xp <37,1
step
    #label Brownell
    .goto Undercity,74.05,33.31
    >>Parle à |cRXP_FRIENDLY_Andrew Brownell|r
    .accept 3341 >>Accepte L'anéantissement
    .target 2308
    .xp <37,1
step
    .goto Undercity,56.25,92.20
    >>Parle à |cRXP_FRIENDLY_Varimathras|r dans le Quartier royal
    .turnin 6522 >>Rends Une alliance impie
    .accept 6521 >>Accepte Une alliance impie
    .target 2425
    .isOnQuest 6522
step
    .goto Undercity,56.25,92.20
    >>Parle à |cRXP_FRIENDLY_Varimathras|r dans le Quartier royal
    .accept 6521 >>Accepte Une alliance impie
    .target 2425
    .isQuestTurnedIn 6522

-- ===== Mulgore : Sutara =====
step
    #completewith Sutara
    .goto Mulgore,34.56,23.00,40 >>Va au plateau des Guetteurs du ciel, au nord-ouest de Mulgore
    .xp <34,1
step
    #label Sutara
    .goto Mulgore,34.56,23.00
    >>Parle à |cRXP_FRIENDLY_Sutara Marche-plaines|r
    .accept 97196 >>Accepte L'Œil du Porte-froid
    .target 264078
    .xp <34,1

-- ===== Devant l'entrée =====
step
    #completewith Myriam
    .goto The Barrens,49.01,94.94,40 >>Va aux Souilles de Tranchebauge, tout au sud des Tarides (vol vers le Camp Taurajo)
step
    #label Myriam
    .goto The Barrens,49.01,94.94
    >>Parle à |cRXP_FRIENDLY_Myriam Moonsinger|r
    .accept 6626 >>Accepte L'hôte du mal
    .target 12866
step
    .goto The Barrens,46.20,90.20
    >>Tue l'|cRXP_ENEMY_Ambassadeur Malcin|r (élite) à l'ouest de l'entrée et ramasse sa |cRXP_LOOT_Tête|r
    .complete 6521,1 --Tête de l'Ambassadeur Malcin
    .mob 12865
    .isOnQuest 6521
step
    .goto The Barrens,47.06,88.31,30,0
    .goto The Barrens,48.65,89.71,30,0
    .goto The Barrens,48.06,90.28
    >>Tue les |cRXP_ENEMY_Gardes de guerre|r, les |cRXP_ENEMY_Tisseurs d'épines|r et les |cRXP_ENEMY_Sectateurs de la Tête de Mort|r (élites) autour de l'entrée
    .complete 6626,1 --Garde de guerre de Tranchebauge (8)
    .complete 6626,2 --Tisseur d'épines de Tranchebauge (8)
    .complete 6626,3 --Sectateur de la Tête de Mort (8)
    .mob 7873
    .mob 7874
    .mob 7872
step
    .goto The Barrens,49.01,94.94
    >>Parle à |cRXP_FRIENDLY_Myriam Moonsinger|r
    .turnin 6626 >>Rends L'hôte du mal
    .target 12866

-- ===== Instance =====
step
    #label EntreeRFD
    .goto The Barrens,49.00,93.90,15 >>Entre dans les Souilles de Tranchebauge
step
    >>Parle à |cRXP_FRIENDLY_Belnistrasz|r, prisonnier au début de l'instance. Accepte, puis rends-lui la |cRXP_LOOT_Pierre de voeu|r
    .accept 3523 >>Accepte Le Fléau des Souilles
    .turnin 3523 >>Rends Le Fléau des Souilles
    .accept 3525 >>Accepte L'extinction de l'idole
    .target 8516
step
    >>Escorte |cRXP_FRIENDLY_Belnistrasz|r jusqu'à l'idole et protège-le pendant le rituel. Des vagues de mobs arrivent, puis un boss
    >>Clique ensuite sur le |cRXP_PICK_Brasero de Belnistrasz|r
    .turnin 3525 >>Rends L'extinction de l'idole
step
    >>Ramasse |cRXP_PICK_L'Œil du Porte-froid|r dans l'instance
    >>|cRXP_WARN_Objet Forever sans position connue : note où tu le trouves|r
    .complete 97196,1 --L'Œil du Porte-froid
    .isOnQuest 97196
step
    >>Tue |cRXP_ENEMY_Amnennar le Porte-froid|r, dernier boss au fond de l'instance, et ramasse son |cRXP_LOOT_Crâne|r
    .complete 3341,1 --Crâne du Porte-froid
    .mob 7358
    .isOnQuest 3341

-- ===== Rendus =====
step
    .goto Mulgore,34.56,23.00
    >>Retourne voir |cRXP_FRIENDLY_Sutara Marche-plaines|r à Mulgore
    .turnin 97196 >>Rends L'Œil du Porte-froid
    .target 264078
    .isOnQuest 97196
step
    .goto Undercity,74.05,33.31
    >>Parle à |cRXP_FRIENDLY_Andrew Brownell|r à Undercity
    .turnin 3341 >>Rends L'anéantissement
    .target 2308
    .isOnQuest 3341
step
    .goto Undercity,56.25,92.20
    >>Parle à |cRXP_FRIENDLY_Varimathras|r
    .turnin 6521 >>Rends Une alliance impie
    .target 2425
    .isOnQuest 6521

-- ===== Deuxième passage : chaîne de Kog'thug (Le sang d'Agamaggan) =====
step
    .xp 43 >>|cRXP_WARN_Deuxième passage : Le sang d'Agamaggan demande une chaîne à Shen'dralas (élites 45) et un passage dans Maraudon (45-51). Monte au niveau 43 (autres guides ou donjons), puis reviens ici|r
step
    .goto Undercity,74.05,33.31
    >>Si tu ne l'as pas déjà, prends |cRXP_FRIENDLY_L'anéantissement|r chez |cRXP_FRIENDLY_Andrew Brownell|r à Undercity
    .accept 3341 >>Accepte L'anéantissement
    .target 2308
step
    .goto Mulgore,34.56,23.00
    >>Si tu ne l'as pas déjà, prends |cRXP_FRIENDLY_L'Œil du Porte-froid|r chez |cRXP_FRIENDLY_Sutara Marche-plaines|r à Mulgore
    .accept 97196 >>Accepte L'Œil du Porte-froid
    .target 264078

-- ===== Prérequis : chaîne des pylônes de Shen'dralas =====
step
    #completewith ArriveeShenRFD
    .zoneskip Desolace/2652
    .fly Shadowprey Village >>Vole jusqu'au village de Shadowprey (Désolace)
    .isQuestAvailable 93594
step
    #completewith ArriveeShenRFD
    .goto Desolace,65.41,84.21,30 >>Longe le sud de la Désolace vers l'est jusqu'à |cRXP_FRIENDLY_Orgrul|r, au sud du village magram. |cRXP_WARN_Route non vérifiée en jeu : l'entrée de la vallée des Ossements est là d'après QuestieDB|r
    .zoneskip 2652
    .isQuestAvailable 93594
step
    #label ArriveeShenRFD
    .goto 2652,35.71,12.66,30 >>Entre dans Shen'dralas par la vallée des Ossements
    .isQuestAvailable 93594
step
    .goto 2652,43.66,34.36
    >>Clique sur le |cRXP_PICK_Pylône shen'dralar|r au sud de la vallée
    .accept 92914 >>Accepte D'étranges pylônes
step
    .goto 2652,72.76,23.11,15
    >>Va à l'est trouver l'autre pylône. |cRXP_WARN_Les Nécrobis sont élites 45 : contourne-les|r
    .complete 92914,1 --Pylône de l'est trouvé
    .isOnQuest 92914
step
    .goto 2652,35.17,46.61
    >>Va au sud-ouest voir |cRXP_FRIENDLY_Mordent Ombrégale|r. |cRXP_WARN_Des Protecteurs de pylône naissants (élites 43) rôdent autour de lui|r
    .turnin 92914 >>Rends D'étranges pylônes
    .accept 96010 >>Accepte Des fragments de pylône
    .target 253471
step
    #completewith FragmentMagramRFD
    .goto 2652,35.71,12.66,30 >>Remonte au nord par la vallée des Ossements et ressors en Désolace
    .isOnQuest 96010
step
    #label FragmentMagramRFD
    .goto Desolace,68.00,78.90
    >>Au village magram, ramasse le |cRXP_LOOT_Fragment de pylône|r gardé par les centaures
    .complete 96010,1 --Fragment de pylône
    .isOnQuest 96010
step
    .goto Desolace,36.20,85.60
    >>Va à l'ouest jusqu'au village gelkis et ramasse l'|cRXP_LOOT_Éclat de pylône|r gardé par les centaures
    .complete 96010,2 --Éclat de pylône
    .isOnQuest 96010
step
    .goto Desolace,65.41,84.21,30 >>Retourne à l'est jusqu'à l'entrée de la vallée des Ossements, près d'|cRXP_FRIENDLY_Orgrul|r
    .isOnQuest 96010
step
    .goto 2652,35.17,46.61
    >>Retourne voir |cRXP_FRIENDLY_Mordent Ombrégale|r
    .turnin 96010 >>Rends Des fragments de pylône
    .accept 96018 >>Accepte Alimenter les pylônes
    .target 253471
step
    .goto 2652,47.40,76.50,20 >>Va au sud jusqu'au temple de Shen'dralas
    .isOnQuest 96018
step
    .goto 2652,47.40,76.50,0
    .goto 2652,43.66,34.36,15,0
    .goto 2652,72.76,23.11,15,0
    >>Prends le |cRXP_PICK_Tamis à mana|r dans le temple, utilise-le pour recueillir les |cRXP_PICK_Cristaux de mana anciens|r, puis charge les pylônes (43,34 et 73,23)
    >>|cRXP_WARN_Emplacements absents de QuestieDB : suis le texte de la quête et la carte du jeu|r
    .complete 96018,1
    .isOnQuest 96018
step
    .goto 2652,35.17,46.61
    >>Retourne voir |cRXP_FRIENDLY_Mordent Ombrégale|r
    .turnin 96018 >>Rends Alimenter les pylônes
    .accept 93016 >>Accepte Une courte leçon d'histoire
    .turnin 93016 >>Rends Une courte leçon d'histoire
    .accept 93394 >>Accepte Rencontre avec le magistère
    .target 253471
step
    .goto 2652,47.40,76.50
    >>Dans le temple, parle au |cRXP_FRIENDLY_Magistère Kirandis|r
    .turnin 93394 >>Rends Rencontre avec le magistère
    .target 254656
    .isOnQuest 93394
step
    .goto 2652,53.32,76.02
    >>Parle à |cRXP_FRIENDLY_Mithéra|r
    .accept 93341 >>Accepte Les jardins Lugubres
    .target 254578
step
    .goto 2652,70.21,79.71
    >>À l'est, examine le |cRXP_PICK_Piédestal|r des jardins Lugubres
    .complete 93341,1 --Piédestal examiné
    .isOnQuest 93341
step
    .goto 2652,53.32,76.02
    >>Retourne voir |cRXP_FRIENDLY_Mithéra|r au temple
    .turnin 93341 >>Rends Les jardins Lugubres
    .accept 93594 >>Accepte Des nouvelles du jardin
    .target 254578
step
    .goto 2652,69.66,71.78
    >>Parle à |cRXP_FRIENDLY_Astrebois|r dans les jardins
    .turnin 93594 >>Rends Des nouvelles du jardin
    .accept 93404 >>Accepte Pourriture et regret
    .target 254674

-- ===== Prérequis : Maraudon, Fiole d'eau de Chanteterre =====
step
    #completewith FioleChanteterre
    .goto 2652,35.71,12.66,30 >>Remonte au nord par la vallée des Ossements et ressors en Désolace
    .zoneskip Desolace
    .isOnQuest 93404
step
    #completewith FioleChanteterre
    .goto Desolace,29.10,62.50,15 >>Va à l'ouest jusqu'à l'entrée de Maraudon et entre dans l'instance. |cRXP_WARN_Donjon 45-51 : en groupe|r
    .isOnQuest 93404
step
    #label FioleChanteterre
    >>Descends jusqu'à Maraudon intérieur, aux chutes de Chanteterre. Dans les bassins où nage |cRXP_ENEMY_Grippe-charogne|r, remplis la |cRXP_LOOT_Fiole d'eau de Chanteterre|r au petit |cRXP_PICK_geyser|r (Éclaboussure de Chanteterre)
    .collect 258296,1,93404 --Fiole d'eau de Chanteterre
    .isOnQuest 93404
step
    #completewith AstreboisRFD
    .goto Desolace,65.41,84.21,30 >>Sors, va au sud-est jusqu'à la vallée des Ossements, près d'|cRXP_FRIENDLY_Orgrul|r, et entre dans Shen'dralas
    .zoneskip 2652
    .isOnQuest 93404
step
    #label AstreboisRFD
    .goto 2652,69.66,71.78
    >>Dans les jardins Lugubres, utilise la |cRXP_LOOT_Fiole d'eau de Chanteterre|r sur l'arbre en feu à côté d'|cRXP_FRIENDLY_Astrebois|r (pas sur Astrebois), puis parle-lui
    .complete 93404,1
    .complete 93404,2
    .turnin 93404 >>Rends Pourriture et regret
    .use 258296
    .target 254674
    .isOnQuest 93404
step
    .goto 2652,69.66,71.78
    >>Parle à |cRXP_FRIENDLY_Astrebois|r
    .accept 93601 >>Accepte Passer le blâme
    .target 254674

-- ===== Prérequis : retraite Dos-hirsute, Kog'thug =====
step
    .goto 2652,72.73,31.17
    >>Va au nord jusqu'à la retraite Dos-hirsute et parle à |cRXP_FRIENDLY_Kog'thug le Brave|r. |cRXP_WARN_Attitude des Dos-hirsute envers la Horde non vérifiée en jeu|r
    .turnin 93601 >>Rends Passer le blâme
    .accept 93604 >>Accepte Le sang d'Agamaggan
    .target 253527
    .isOnQuest 93601
step
    .goto 2652,72.73,31.17
    >>Parle à |cRXP_FRIENDLY_Kog'thug le Brave|r
    .accept 93604 >>Accepte Le sang d'Agamaggan
    .target 253527

-- ===== Souilles de Tranchebauge : deuxième passage =====
step
    .goto The Barrens,48.90,93.40
    >>Retourne devant l'entrée des Souilles de Tranchebauge. Le |cRXP_PICK_Cauldron of Agamaggan's Blood|r invoque le |cRXP_ENEMY_Sang virulent d'Agamaggan|r (élite 42) : tue-le et ramasse le |cRXP_LOOT_Sang virulent d'Agamaggan|r
    >>|cRXP_WARN_C'est dehors, pas dans l'instance (celui du Kraal de Tranchebauge ne compte pas)|r
    .complete 93604,1 --Sang virulent d'Agamaggan
    .mob 255669
    .isOnQuest 93604
step
    #completewith SortieRFD2
    .goto The Barrens,49.00,93.90,15 >>Si tu as encore L'anéantissement ou L'Œil du Porte-froid, entre dans l'instance
    .isOnQuest 3341
step
    >>Ramasse |cRXP_PICK_L'Œil du Porte-froid|r dans l'instance
    .complete 97196,1 --L'Œil du Porte-froid
    .isOnQuest 97196
step
    #label SortieRFD2
    >>Tue |cRXP_ENEMY_Amnennar le Porte-froid|r, dernier boss au fond de l'instance, et ramasse son |cRXP_LOOT_Crâne|r
    .complete 3341,1 --Crâne du Porte-froid
    .mob 7358
    .isOnQuest 3341
step
    #completewith KogthugRendu
    .goto Desolace,65.41,84.21,30 >>Retourne en Désolace (vol vers Shadowprey) puis à la vallée des Ossements, près d'|cRXP_FRIENDLY_Orgrul|r
    .zoneskip 2652
    .isOnQuest 93604
step
    #label KogthugRendu
    .goto 2652,72.73,31.17
    >>Parle à |cRXP_FRIENDLY_Kog'thug le Brave|r à la retraite Dos-hirsute
    .turnin 93604 >>Rends Le sang d'Agamaggan
    .target 253527
    .isOnQuest 93604
step
    .goto Mulgore,34.56,23.00
    >>Retourne voir |cRXP_FRIENDLY_Sutara Marche-plaines|r à Mulgore
    .turnin 97196 >>Rends L'Œil du Porte-froid
    .target 264078
    .isOnQuest 97196
step
    #label FinSouilles
    .goto Undercity,74.05,33.31
    >>Parle à |cRXP_FRIENDLY_Andrew Brownell|r à Undercity
    .turnin 3341 >>Rends L'anéantissement
    .target 2308
    .isOnQuest 3341
]])
