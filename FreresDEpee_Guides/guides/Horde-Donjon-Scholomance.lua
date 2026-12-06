if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde de Scholomance (Caer Darrow, Maleterres de l'Ouest), toutes classes.
-- Givers : Grand exécuteur Derrington, Apothicaire Dithers et Alexi Barov (la Barricade,
-- Tirisfal 83,69), Krinkle Goodsteel (Gadgetzan), Tinkee Steamboil (Crête de la flamme,
-- Steppes ardentes), Felnok Steelspring (Long-guet, Berceau-de-l'Hiver), Eva Sarkhoff et
-- Magistrat Marduke (Caer Darrow), Leonid Barthalomew et Betina Bigglezink (Chapelle de
-- l'Espoir de Lumière).
-- Règle des guides de donjon : aucune quête du donjon n'est sautée. Les prérequis sont donc
-- inclus, même hors de la zone. Un joueur qui les a déjà faits passe ces étapes (accept validé
-- si rendue, objectifs et rendus gardés par .isOnQuest).
-- Prérequis inclus :
--   5096 Diversions écarlates et 5098 Tout au long des tours de guet, avant 838 et la clé de
--   Scholomance (copiées de Horde-WesternPlaguelands.lua, étapes hors chaîne retirées) ;
--   chaîne des oeufs de Tinkee pour 4771 Le gambit de l'aube : 4726 L'essence de rejeton
--   (copiée de Horde-BurningSteppes.lua), 4808 Felnok Steelspring (Horde-Winterspring.lua),
--   4809 Cornes de Noroît, 4810 Retourner voir Tinkee, 4734 Un oeuf congelé, 4735 La collecte
--   d'oeufs (écrites depuis QuestieDB et ForeverDungeonJournal), puis 5522 et 5531 ;
--   chaîne de Ras Murmegivre pour 5466 La Liche : 5461, 5462, 5463, 5464 et 5465 (copiées de
--   Horde-Donjon-Stratholme.lua ; 5463 se rend dans Stratholme, côté mort-vivant).
-- 4734 et 4735 se font dans la Colonie du Sommet du pic Rochenoire : il faut le Sceau de
-- l'ascension (voir « Hors guide de donjon ») sur au moins un membre du groupe.
-- 4907 Tinkee Steamboil (Felnok vers Tinkee) n'est qu'un message pour 4734 : 4810 suffit.
-- 5582 L'écaille de dragon luisante : l'écaille ne tombe des Jeunes pestiférés qu'une fois 5529
-- rendue, donc pendant la deuxième run (celle de Ras Murmegivre).
-- Données : QuestieDB Forever (tools/questiedb.py), zone 2057 (quêtes et PNJ de l'instance).
-- XP de xpDB-classic.lua. Taux de drop wowheadData : fragments de squelette 14619 ~36 %
-- (Bourreaux et Acolytes squelettes d'Andorhal), ~85 kills en duo pour 15 + 15 ; Corne intacte
-- de Noroît 12444 27,8 % sur la Petite Noroît, ~58 kills en duo pour 8 + 8.
-- Itinéraire : Barricade -> camp écarlate -> Barricade -> Andorhal (tours) -> Barricade ->
-- Andorhal (fragments) -> Barricade -> Crête de la flamme (rejetons) -> Gadgetzan -> Un'Goro
-- -> Long-guet (cornes) -> Crête de la flamme -> Sommet du pic (oeuf) -> Crête de la flamme ->
-- Sommet du pic (oeufs) -> Crête de la flamme -> Barricade -> Andorhal (Araj) -> Barricade ->
-- Espoir de Lumière -> Caer Darrow -> Scholomance (run complète) -> Eva -> Jandice -> Eva ->
-- Kirtonos -> Eva -> Barricade -> Stromgarde -> Caer Darrow -> Espoir de Lumière ->
-- Stratholme (côté mort-vivant) -> Espoir de Lumière -> Caer Darrow -> Scholomance (Ras) ->
-- Caer Darrow -> Espoir de Lumière (fin).
-- Chaîne d'Eva Sarkhoff (5382 -> 5515 -> 5384) : chaque quête se rend dehors, à côté de l'entrée.
-- Dans l'instance, QuestieDB n'a pas de coordonnées : ordre des salles décrit dans le texte.
-- Hors guide de donjon :
--   5342 Le dernier Barov (suite de 5341 faite dehors, Weldon Barov au camp du Noroît : pas une
--   quête du donjon),
--   4742 et 4743 Le sceau de l'ascension (clé de la porte du Sommet du pic Rochenoire, pas un
--   prérequis de quête de 4734 ; chaîne dans le guide du Pic Rochenoire),
--   8969 et 8992 Amulette du seigneur Valthalak, 8961, 8962, 8966, 8970, 8985, 8913-8918,
--   8921-8930, 8939, 8943, 8945-8950, 8957, 8978, 9007-9015, 9020-9022, 9032 et 84155-84210
--   (chaîne du set de donjon 2, Anthion, Valthalak et Ysida, niveau requis 58),
--   7629 Livraison de diablotin et 7623, 7624, 7625 (monture épique du démoniste, niveau 60),
--   7667 Assistance matérielle et 8258 La menace de Ravassombre (chaman, niveau requis 58 et 60),
--   7647, 97184, 97185 (paladin, Ravassombre, Alliance), 97169 La menace de Ravassombre
--   (Alliance), 5343, 5344 (Barov, Alliance), 5533, 5537, 5538 (clé, Alliance),
--   9319 et 9386 Une lumière au sein des ombres (fête du Feu du solstice),
--   5402-5408, 5508-5510 (pierres du Fléau, réputation Aube d'argent), 9124-9127, 9200, 9202
--   (Naxxramas, Aube d'argent).

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 57-60 Scholomance
#displayname [FDP] Scholomance (57-60)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== La Barricade =====
step
    #completewith Derrington
    .goto Tirisfal Glades,83.13,68.94,40 >>Va à la Barricade, à l'est de Tirisfal
step
    #label Derrington
    .goto Tirisfal Glades,83.13,68.94
    >>Parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .accept 5096 >>Accepte Diversions écarlates
    .target 10837
step
    .goto Tirisfal Glades,83.17,69.09
    >>Prends des |cRXP_LOOT_Flammes en bouteille|r dans la |cRXP_PICK_Boîte d'inflammables|r à côté de Derrington
    .collect 12814,1
    .isOnQuest 5096
step
    .goto Tirisfal Glades,83.06,71.60
    >>Parle à |cRXP_FRIENDLY_Alexi Barov|r
    .accept 5341 >>Accepte Fortune de la famille Barov
    .target 11022

-- ===== Prérequis : camp écarlate et tours d'Andorhal =====
step
    .goto Western Plaguelands,40.72,52.04
    >>Entre dans les Maleterres. Au camp avancé écarlate, au nord-est de la ferme de Felstone, mets le feu à la |cRXP_PICK_Tente de commandement|r puis plante la |cRXP_LOOT_Bannière du Fléau|r
    .complete 5096,1
    .use 12807
    .mob 10605
    .mob 1831
    .isOnQuest 5096
step
    .goto Tirisfal Glades,83.13,68.94
    >>Retourne à la Barricade et parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5096 >>Rends Diversions écarlates
    .accept 5098 >>Accepte Tout au long des tours de guet
    .target 10837
step
    .goto Western Plaguelands,42.33,66.24
    >>À Andorhal, marque la |cRXP_PICK_Tour deux|r en te tenant dans l'entrée
    .complete 5098,2
    .isOnQuest 5098
step
    .goto Western Plaguelands,44.30,63.25
    >>Marque la |cRXP_PICK_Tour trois|r
    .complete 5098,3
    .isOnQuest 5098
step
    .goto Western Plaguelands,46.62,71.05
    >>Marque la |cRXP_PICK_Tour quatre|r
    .complete 5098,4
    .isOnQuest 5098
step
    .goto Western Plaguelands,40.05,71.60
    >>Marque la |cRXP_PICK_Tour un|r
    .complete 5098,1
    .isOnQuest 5098
step
    .goto Tirisfal Glades,83.13,68.94
    >>Retourne à la Barricade et parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5098 >>Rends Tout au long des tours de guet
    .accept 838 >>Accepte Scholomance
    .target 10837
step
    .goto Tirisfal Glades,83.28,69.23
    >>Parle à l'|cRXP_FRIENDLY_Apothicaire Dithers|r
    .turnin 838 >>Rends Scholomance
    .accept 964 >>Accepte Fragments de squelette
    .target 11057

-- ===== Clé de Scholomance =====
step
    .goto Western Plaguelands,44.50,69.80
    >>Tue les |cRXP_ENEMY_Bourreaux squelettes|r et les |cRXP_ENEMY_Acolytes squelettes|r à Andorhal pour les |cRXP_LOOT_Fragments de squelette|r
    >>|cRXP_WARN_Farm long en duo (~85 kills) : chacun doit looter ses objets|r
    .complete 964,1 --Fragments de squelette (15)
    .mob 1787
    .mob 1789
    .isOnQuest 964
step
    .goto Tirisfal Glades,83.28,69.23
    >>Retourne voir l'|cRXP_FRIENDLY_Apothicaire Dithers|r à la Barricade
    .turnin 964 >>Rends Fragments de squelette
    .accept 5514 >>Accepte Moisissure rime avec…
    .target 11057
    .isQuestComplete 964

-- ===== Prérequis : Tinkee et les rejetons (Steppes ardentes) =====
step
    #completewith TinkeeScholo1
    .goto Burning Steppes,65.24,24.00,40 >>Vole à la Crête de la flamme, au nord-est des Steppes ardentes
    .isQuestAvailable 4726
step
    #label TinkeeScholo1
    .goto Burning Steppes,65.24,24.00
    >>Parle à |cRXP_FRIENDLY_Tinkee Steamboil|r
    .accept 4726 >>Accepte L'essence de rejeton
    .target 10267
step
    .goto Burning Steppes,86.00,31.50
    >>Utilise le |cRXP_LOOT_Draco-Incarcinatrix 900|r sur un |cRXP_ENEMY_Rejeton noir|r, tue-le puis ramasse l'|cRXP_PICK_Essence de rejeton|r qui apparaît. |cRXP_WARN_Chacun utilise son propre appareil|r
    .complete 4726,1 --Essence de rejeton (8)
    .use 12284
    .mob 7047
    .isOnQuest 4726
step
    .goto Burning Steppes,65.24,24.00
    >>Retourne voir |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4726 >>Rends L'essence de rejeton
    .accept 4808 >>Accepte Felnok Steelspring
    .target 10267

-- ===== Kalimdor : Gadgetzan, Un'Goro et Long-guet =====
step
    .goto Tanaris,51.46,28.81
    >>Va à Gadgetzan (zeppelin pour Orgrimmar, puis vol) et parle à |cRXP_FRIENDLY_Krinkle Goodsteel|r
    >>|cRXP_WARN_Le rendu coûte 15 pièces d'or|r
    .turnin 5514 >>Rends Moisissure rime avec…
    .accept 5802 >>Accepte Forgée dans la Fournaise
    .target 5411
    .isOnQuest 5514
step
    >>|cRXP_WARN_Achète 2|r |cRXP_LOOT_Barres de thorium|r |cRXP_WARN_à l'hôtel des ventes si tu n'en as pas|r
    .collect 12359,2,5802,1 --Barre de thorium (2)
    .isOnQuest 5802
step
    #completewith ForgeCle
    .goto Un'Goro Crater,49.62,47.56,60 >>Vole au Refuge des Marshal (Un'Goro) et monte au sommet de la Crête de la Fournaise
    .isOnQuest 5802
step
    #label ForgeCle
    .goto Un'Goro Crater,49.28,47.04
    >>Utilise le |cRXP_LOOT_Moule de clé squelette|r au bord du lac de lave pour obtenir la |cRXP_LOOT_Clé squelette inachevée|r
    .complete 5802,1 --Clé squelette inachevée
    .use 14644
    .isOnQuest 5802
step
    #completewith FelnokScholo
    .goto Winterspring,61.63,38.61,40 >>Vole à Long-guet, au Berceau-de-l'Hiver
    .isOnQuest 4808
step
    #label FelnokScholo
    .goto Winterspring,61.63,38.61
    >>Parle à |cRXP_FRIENDLY_Felnok Steelspring|r
    .turnin 4808 >>Rends Felnok Steelspring
    .accept 4809 >>Accepte Cornes de Noroît
    .target 10468
step
    .goto Winterspring,48.54,45.16
    >>À l'ouest de Long-guet, tue les |cRXP_ENEMY_Petites Noroît|r pour les |cRXP_LOOT_Cornes intactes de Noroît|r. Les |cRXP_ENEMY_Chimères Noroît|r, à l'est de Long-guet, en donnent aussi
    >>|cRXP_WARN_Farm long en duo (~58 kills) : chacun doit looter ses objets|r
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

-- ===== Prérequis : les oeufs de la Colonie (Sommet du pic Rochenoire) =====
step
    #completewith TinkeeScholo2
    .goto Burning Steppes,65.24,24.00,40 >>Rentre dans les Royaumes de l'Est (zeppelin d'Orgrimmar) et vole à la Crête de la flamme
    .isOnQuest 4810
step
    #label TinkeeScholo2
    .goto Burning Steppes,65.24,24.00
    >>Parle à |cRXP_FRIENDLY_Tinkee Steamboil|r. Il te donne le |cRXP_LOOT_Prototype d'Oeufilloscope|r
    .turnin 4810 >>Rends Retourner voir Tinkee
    .accept 4734 >>Accepte Un oeuf congelé
    .target 10267
step
    .goto Eastern Kingdoms,48.95,63.89,20 >>Va au Mont Rochenoire et entre dans le Sommet du pic Rochenoire avec ton groupe. |cRXP_WARN_Il faut le Sceau d'ascension sur un membre du groupe (hors de ce guide)|r
    .isOnQuest 4734
step
    >>Ouvre la porte du Sommet du pic. Passe le |cRXP_ENEMY_Pyrogarde Prophète ardent|r, puis dans la Colonie de |cRXP_ENEMY_Solakar Voluteflamme|r utilise le |cRXP_LOOT_Prototype d'Oeufilloscope|r sur un |cRXP_PICK_Œuf de la colonie|r
    .complete 4734,1 --Œuf de la colonie scanné
    .use 12286
    .isOnQuest 4734
step
    .goto Burning Steppes,65.24,24.00
    >>Sors de l'instance et retourne voir |cRXP_FRIENDLY_Tinkee Steamboil|r. Il te donne le |cRXP_LOOT_Module collectronique|r
    .turnin 4734 >>Rends Un oeuf congelé
    .accept 4735 >>Accepte La collecte d'oeufs
    .target 10267
step
    .goto Eastern Kingdoms,48.95,63.89,20 >>Retourne au Sommet du pic Rochenoire avec ton groupe
    .isOnQuest 4735
step
    >>Dans la Colonie, utilise le |cRXP_LOOT_Module collectronique|r sur les |cRXP_PICK_Œufs de la colonie|r pour récolter les |cRXP_LOOT_Oeufs de dragon|r. |cRXP_WARN_Des dragonnets peuvent éclore : tue-les|r
    .complete 4735,1 --Oeufs de dragon récoltés (8)
    .use 12287
    .isOnQuest 4735
step
    .goto Burning Steppes,65.24,24.00
    >>Sors et retourne voir |cRXP_FRIENDLY_Tinkee Steamboil|r. Il te confie les |cRXP_LOOT_Oeufs congelés|r
    .turnin 4735 >>Rends La collecte d'oeufs
    .accept 5522 >>Accepte Leonid Barthalomew
    .target 10267

-- ===== Clé de Scholomance : Araj =====
step
    .goto Tirisfal Glades,83.28,69.23
    >>Rentre à la Barricade et parle à l'|cRXP_FRIENDLY_Apothicaire Dithers|r
    .turnin 5802 >>Rends Forgée dans la Fournaise
    .accept 5804 >>Accepte Le Scarabée d'Araj
    .target 11057
    .isQuestComplete 5802
step
    .goto Western Plaguelands,45.27,69.21
    >>Tue |cRXP_ENEMY_Araj l'Invocateur|r au centre d'Andorhal et ouvre le |cRXP_PICK_Petit coffret|r au sol pour le |cRXP_LOOT_Scarabée d'Araj|r
    >>|cRXP_WARN_Araj est un élite 61 entouré de squelettes : viens avec ton groupe de donjon|r
    .complete 5804,1 --Scarabée d'Araj
    .mob 1852
    .isOnQuest 5804
step
    .goto Tirisfal Glades,83.28,69.23
    >>Parle à l'|cRXP_FRIENDLY_Apothicaire Dithers|r
    .turnin 5804 >>Rends Le Scarabée d'Araj
    .target 11057
    .isQuestComplete 5804
step
    .goto Tirisfal Glades,83.13,68.94
    >>Parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r, à côté
    .accept 5511 >>Accepte La clé de Scholomance
    .turnin 5511 >>Rends La clé de Scholomance
    .target 10837
    .isQuestTurnedIn 5804

-- ===== Chapelle de l'Espoir de Lumière =====
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Vole à la Chapelle de l'Espoir de Lumière, à l'est des Maleterres de l'Est, et parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r
    .turnin 5522 >>Rends Leonid Barthalomew
    .accept 5531 >>Accepte Betina Bigglezink
    .target 11036
    .isOnQuest 5522
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Parle à |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 5531 >>Rends Betina Bigglezink
    .accept 4771 >>Accepte Le gambit de l'aube
    .target 11035
    .isOnQuest 5531
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Parle à |cRXP_FRIENDLY_Betina Bigglezink|r
    .accept 5529 >>Accepte Portée contaminée
    .target 11035

-- ===== Caer Darrow =====
step
    #completewith Eva
    .goto Western Plaguelands,70.22,73.71,40 >>Va à Caer Darrow, l'île du lac au sud-est des Maleterres de l'Ouest
step
    #label Eva
    .goto Western Plaguelands,70.22,73.71
    >>Parle à |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5382 >>Accepte Docteur Theolen Krastinov, le boucher
    .target 11216

-- ===== Scholomance : run complète =====
step
    #sticky
    >>Tue les |cRXP_ENEMY_Jeunes pestiférés|r dans la couveuse de la Salle d'observation
    .complete 5529,1 --Jeune pestiféré (20)
    .mob 10678
    .isOnQuest 5529
step
    #sticky
    >>Ramasse les quatre titres de propriété posés dans les salles de l'instance : |cRXP_LOOT_Caer Darrow|r, |cRXP_LOOT_Brill|r, |cRXP_LOOT_Moulin-de-Tarren|r et |cRXP_LOOT_Austrivage|r
    .complete 5341,1 --Titre de propriété de Brill
    .complete 5341,2 --Titre de propriété de Caer Darrow
    .complete 5341,3 --Titre de propriété d'Austrivage
    .complete 5341,4 --Titre de propriété de Moulin-de-Tarren
    .isOnQuest 5341
step
    .goto Western Plaguelands,69.40,72.80,15 >>Entre dans Scholomance, sous le château de Caer Darrow. Laisse le porche de |cRXP_ENEMY_Kirtonos|r et la salle de |cRXP_ENEMY_Jandice Barov|r pour plus tard
step
    +Descends dans le Grand ossuaire et tue |cRXP_ENEMY_Cliquettripes|r : il porte la clé de la Salle d'observation. Coche pour continuer
    .mob 11622
step
    >>Dans la Salle d'observation, pose le |cRXP_LOOT_Gambit de l'aube|r, puis tue |cRXP_ENEMY_Vectus|r et |cRXP_ENEMY_Marduk Noirétang|r
    .complete 4771,1 --Vectus
    .use 12368
    .mob 10432
    .isOnQuest 4771
step
    >>Dans les salles du bas, tue le |cRXP_ENEMY_Docteur Theolen Krastinov|r, puis brûle le |cRXP_PICK_Cadavre d'Eva Sarkhoff|r et le |cRXP_PICK_Cadavre de Lucien Sarkhoff|r
    .complete 5382,1 --Docteur Theolen Krastinov
    .complete 5382,2 --Cadavre d'Eva Sarkhoff brûlé
    .complete 5382,3 --Cadavre de Lucien Sarkhoff brûlé
    .mob 11261
    .isOnQuest 5382
step
    >>Finis les six salles (Malicia, Krastinov, Polkelt, le Voracien, Alexei et Illucia Barov) : |cRXP_ENEMY_Sombre Maître Gandling|r apparaît dans le bureau du directeur. Finis les titres et les jeunes pestiférés avant de sortir
    .complete 5341,1 --Titre de propriété de Brill
    .complete 5341,2 --Titre de propriété de Caer Darrow
    .complete 5341,3 --Titre de propriété d'Austrivage
    .complete 5341,4 --Titre de propriété de Moulin-de-Tarren
    .mob 1853
    .isOnQuest 5341

-- ===== Chaîne d'Eva Sarkhoff : Jandice puis Kirtonos =====
step
    .goto Western Plaguelands,70.22,73.71
    >>Sors et parle à |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin 5382 >>Rends Docteur Theolen Krastinov, le boucher
    .accept 5515 >>Accepte Sac des horreurs de Krastinov
    .target 11216
    .isQuestComplete 5382
step
    >>Retourne dans l'instance et tue |cRXP_ENEMY_Jandice Barov|r, à l'étage, pour le |cRXP_LOOT_Sac des horreurs de Krastinov|r. Attaque la vraie Jandice parmi ses images
    .complete 5515,1 --Sac des horreurs de Krastinov
    .mob 10503
    .isOnQuest 5515
step
    .goto Western Plaguelands,70.22,73.71
    >>Parle à |cRXP_FRIENDLY_Eva Sarkhoff|r : elle te donne le |cRXP_LOOT_Sang des innocents|r
    .turnin 5515 >>Rends Sac des horreurs de Krastinov
    .accept 5384 >>Accepte Kirtonos le héraut
    .target 11216
    .isQuestComplete 5515
step
    >>Retourne dans l'instance, monte au porche et pose le |cRXP_LOOT_Sang des innocents|r dans le |cRXP_PICK_Brasero du héraut|r. Tue |cRXP_ENEMY_Kirtonos le Héraut|r
    .complete 5384,1 --Kirtonos le Héraut
    .mob 10506
    .isOnQuest 5384
step
    .goto Western Plaguelands,70.22,73.71
    >>Parle à |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin 5384 >>Rends Kirtonos le héraut
    .target 11216
    .isQuestComplete 5384

-- ===== Prérequis : Ras Murmegivre, Stromgarde =====
step
    .goto Western Plaguelands,70.57,74.11
    >>Parle au |cRXP_FRIENDLY_Magistrat Marduke|r
    .accept 5461 >>Accepte L'humain, Ras Murmegivre
    .target 11286
step
    .goto Tirisfal Glades,83.06,71.60
    >>Passe par la Barricade et parle à |cRXP_FRIENDLY_Alexi Barov|r
    .turnin 5341 >>Rends Fortune de la famille Barov
    .target 11022
    .isQuestComplete 5341
step
    #completewith SouvenirScholo
    .goto Arathi Highlands,27.60,66.00,40 >>Va aux ruines de Stromgarde, au sud-ouest des Hautes-terres d'Arathi (à cheval par Moulin-de-Tarren et le Mur de Thoradin)
    .isOnQuest 5461
step
    #label SouvenirScholo
    .goto Arathi Highlands,27.60,66.00
    >>Fouille les ruines de Stromgarde et ramasse le |cRXP_PICK_Livre du souvenir|r (plusieurs emplacements possibles dans la ville)
    .complete 5461,1 --Livre du souvenir
    .isOnQuest 5461
step
    #completewith MardukeScholo1
    .goto Western Plaguelands,70.57,74.11,40 >>Retourne à Caer Darrow
    .isQuestComplete 5461
step
    #label MardukeScholo1
    .goto Western Plaguelands,70.57,74.11
    >>Parle au |cRXP_FRIENDLY_Magistrat Marduke|r
    .turnin 5461 >>Rends L'humain, Ras Murmegivre
    .accept 5462 >>Accepte Le moribond, Ras Murmegivre
    .target 11286
    .isQuestComplete 5461

-- ===== Espoir de Lumière, puis Stratholme =====
step
    #completewith LeonidScholo1
    .goto Eastern Plaguelands,71.89,48.29,40 >>Va à la chapelle de l'Espoir de Lumière
    .isOnQuest 5462
step
    #label LeonidScholo1
    .goto Eastern Plaguelands,71.89,48.29
    >>Parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r, dans la chapelle
    .turnin 5462 >>Rends Le moribond, Ras Murmegivre
    .accept 5463 >>Accepte Le cadeau de Menethil
    .target 11036
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Parle à |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 4771 >>Rends Le gambit de l'aube
    .target 11035
    .isQuestComplete 4771
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Parle à |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 5529 >>Rends Portée contaminée
    .target 11035
    .isQuestComplete 5529
step
    .goto Eastern Plaguelands,41.45,17.74,20 >>Va à l'entrée de service de Stratholme, au nord-est de la ville, et entre dans l'instance avec ton groupe (côté mort-vivant)
    .isOnQuest 5463
step
    >>Traverse le côté mort-vivant jusqu'à la salle du |cRXP_ENEMY_Baron Rivendare|r. Sur le sol, trouve le |cRXP_PICK_Don de Menethil|r, une rune de terre impie : pose-y le |cRXP_LOOT_Livre du souvenir|r, puis reprends la quête qui apparaît
    .turnin 5463 >>Rends Le cadeau de Menethil
    .accept 5464 >>Accepte Le cadeau de Menethil
    .mob 10440
    .isOnQuest 5463
step
    #completewith LeonidScholo2
    .goto Eastern Plaguelands,71.89,48.29,40 >>Retourne à la chapelle de l'Espoir de Lumière
    .isOnQuest 5464
step
    #label LeonidScholo2
    .goto Eastern Plaguelands,71.89,48.29
    >>Parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r
    .turnin 5464 >>Rends Le cadeau de Menethil
    .accept 5465 >>Accepte Souvenir lié
    .target 11036

-- ===== Caer Darrow et Scholomance : Ras Murmegivre =====
step
    #completewith MardukeScholo2
    .goto Western Plaguelands,70.57,74.11,40 >>Retourne à Caer Darrow
    .isOnQuest 5465
step
    #label MardukeScholo2
    .goto Western Plaguelands,70.57,74.11
    >>Parle au |cRXP_FRIENDLY_Magistrat Marduke|r
    .turnin 5465 >>Rends Souvenir lié
    .accept 5466 >>Accepte La Liche, Ras Murmegivre
    .target 11286
step
    #completewith SortieScholo2
    >>Dans la couveuse de la Salle d'observation, tue des |cRXP_ENEMY_Jeunes pestiférés|r jusqu'à ce que l'un d'eux lâche une |cRXP_LOOT_Ecaille de dragon luisante|r, puis utilise-la pour lancer la quête
    .collect 13920,1,5582,1 --Ecaille de dragon luisante
    .accept 5582 >>Accepte L'écaille de dragon luisante
    .use 13920
    .mob 10678
    .isQuestTurnedIn 5529
step
    .goto Western Plaguelands,69.40,72.80,15 >>Entre de nouveau dans Scholomance avec ton groupe
    .isOnQuest 5466
step
    #label SortieScholo2
    >>Utilise le |cRXP_LOOT_Souvenir lié|r sur |cRXP_ENEMY_Ras Murmegivre|r pour le rendre mortel, puis tue-le pour sa |cRXP_LOOT_Tête humaine|r
    .complete 5466,1 --Tête humaine de Ras Murmegivre
    .use 13752
    .mob 10508
    .isOnQuest 5466
step
    .goto Western Plaguelands,70.57,74.11
    >>Sors et parle au |cRXP_FRIENDLY_Magistrat Marduke|r
    .turnin 5466 >>Rends La Liche, Ras Murmegivre
    .target 11286
    .isQuestComplete 5466

-- ===== Rendus restants : Barricade et Espoir de Lumière =====
step
    .goto Tirisfal Glades,83.06,71.60
    >>Si les titres n'étaient pas finis à la première run, retourne à la Barricade et parle à |cRXP_FRIENDLY_Alexi Barov|r
    .turnin 5341 >>Rends Fortune de la famille Barov
    .target 11022
    .isOnQuest 5341
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Vole à l'Espoir de Lumière et parle à |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 4771 >>Rends Le gambit de l'aube
    .target 11035
    .isOnQuest 4771
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Parle à |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 5529 >>Rends Portée contaminée
    .target 11035
    .isOnQuest 5529
step
    #label FinScholomance
    .goto Eastern Plaguelands,71.66,49.94
    >>Parle à |cRXP_FRIENDLY_Betina Bigglezink|r. |cRXP_WARN_Pas d'écaille si Portée contaminée n'était pas rendue avant la deuxième run : elle tombera à une prochaine run|r
    .turnin 5582 >>Rends L'écaille de dragon luisante
    .target 11035
    .isOnQuest 5582
]])
