if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde de Stratholme (nord des Maleterres de l'est), toutes classes.
-- Givers : Dame Sylvanas Windrunner (Undercity), Tirion Fordring (maison de Tirion), Nathanos
-- le Flétrisseur (ferme des Marris), Orthas (Maleterres de l'est, paladin), Artiste Renfray,
-- Eva Sarkhoff et Magistrat Marduke (Caer Darrow), Leonid Barthalomew, Betina Bigglezink,
-- Smokey LaRue, Duc Nicholas Zverenhoff, Conservateur Alen et Seigneur Maxwell Tyrosus
-- (chapelle de l'Espoir de Lumière), Egan (Terreval), Aurius (dans l'instance, côté vivant).
-- Règle des guides de donjon : aucune quête du donjon n'est sautée. Les prérequis sont donc
-- inclus, même hors de la zone. Un joueur qui les a déjà faits passe ces étapes (accept validé
-- si rendue, objectifs et rendus gardés par .isOnQuest).
-- Prérequis inclus :
--   5961 Le champion de la reine banshee (Sylvanas, Undercity) ;
--   chaîne de Tirion pour 5846 et 5848 : 5542, 5543, 5544, 5742, 5781, 5845 ;
--   chaîne de Nathanos pour 6163 Ramstein : 6022, 6042, 6133, puis 6135 et 6136 ;
--   ces deux chaînes copiées de Horde-EasternPlaguelands.lua (étapes hors chaîne et gate
--   .xp <58,1 retirés) ;
--   chaîne d'Eva Sarkhoff pour 5461 et 5463 : 5382, 5515, 5384 (copiées de
--   Horde-Donjon-Scholomance.lua). Elle se fait dans Scholomance : il faut la clé squelette sur
--   un membre du groupe (chaîne de la clé dans le guide de Scholomance, pas un prérequis de
--   quête) ;
--   paladin : 84318 Ohé ! et 84319 Oh non, que nenni ! avant 84330 Un zeste de nécromancie
--   (ordre donné par ForeverDungeonJournal QuestChains.lua, absent de QuestieDB), écrites
--   depuis QuestieDB et ForeverDungeonJournal. Orthas apparaît quand on tue la Goule à gueule
--   béante au nord de Darrowshire ; on le rappelle avec sa Dent en or pour les rendus.
-- Ajoutées : 5212 La chair ne ment pas et 5213 L'agent actif (Betina Bigglezink).
-- Données : QuestieDB Forever (tools/questiedb.py), zone 2017 (quêtes et PNJ de l'instance).
-- XP de xpDB-classic.lua. Entrées : porte principale 26.5,10.4 et entrée de service 41.5,17.7
-- (QuestieDB dungeons.lua, entrées Classic).
-- Dans l'instance, QuestieDB n'a pas de coordonnées : ordre des salles décrit dans le texte.
-- Don de Menethil : rune au sol de la salle du baron Rivendare (ForeverDungeonJournal).
-- Itinéraire : Undercity -> maison de Tirion -> sud-ouest et Nathanos -> Croisée de Corin ->
-- nord (Quel'Lithien) -> Tirion -> Basse-crypte -> Nathanos (Crépuscaile) -> Tirion ->
-- Creusechair et Bourg-du-Nord -> Nathanos -> Tirion -> Caer Darrow et Scholomance (Eva) ->
-- Stromgarde -> Caer Darrow -> Espoir de Lumière -> Egan -> côté vivant jusqu'à Balnazzar ->
-- Espoir de Lumière -> côté mort-vivant jusqu'au baron Rivendare -> Espoir de Lumière ->
-- Nathanos -> Egan -> Tirion (fin).
-- Taux : Eau sacrée de Stratholme dans les Caisses de fournitures, taux inconnu ; Tabac de
-- Grimm 63 % sur Ezra Grimm (wowheadData) ; Echantillon de chair pestiférée 0,6 à 11 % selon
-- le mob (wowheadData), farm long : continue sur les deux côtés. Chair de ver putride 34 % (~88
-- kills en duo, repris du guide des Maleterres de l'est).
-- Hors guide de donjon :
--   8945 La supplique du mort, 8946, 8968 et 8991 Morceaux de l'amulette du seigneur
--   Valthalak, 8913, 8921-8930, 8947-8950, 8957, 8961, 8962, 8966, 8970, 8978, 8985, 9015,
--   9016-9022, 9032 (chaîne du set de donjon 2, Anthion et Valthalak, niveau requis 58),
--   5465 Souvenir lié et 5466 La Liche, Ras Murmegivre (suite de 5464, quêtes de Scholomance,
--   dans le guide de Scholomance),
--   5861 Trouver Myranda (suite de 5848 faite dehors, Maleterres de l'Ouest : pas une quête du
--   donjon), 84332 La gratitude de Thane (coffre après 84330, pas une quête du donjon),
--   5305, 5307, 8869 (forge), 9121 et suivantes (accès à Naxxramas, raid), 5508, 5509 et
--   pierres du Fléau (réputation Aube d'argent).

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 58-60 Stratholme
#displayname [FDP] Stratholme (58-60)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Prérequis : Undercity =====
step
    .goto Undercity,58.05,91.79
    >>Va à Undercity, dans la Chambre royale, et parle à |cRXP_FRIENDLY_Dame Sylvanas Windrunner|r
    .accept 5961 >>Accepte Le champion de la reine banshee
    .target 10181

-- ===== Prérequis : Tirion et Nathanos =====
step
    #completewith TirionStrat1
    .goto Eastern Plaguelands,5.16,35.57,30 >>Va aux Maleterres de l'est par les Maleterres de l'Ouest : la maison de Tirion est juste à l'est du pont sur la rivière Thondroril
step
    #label TirionStrat1
    .goto Eastern Plaguelands,5.16,35.57
    >>Parle à |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5542 >>Accepte Chiens-démons
    .accept 5543 >>Accepte Ciel couleur de sang
    .accept 5544 >>Accepte Larve putride
    .target 1855
step
    #completewith TirionStrat2
    >>Tue les |cRXP_ENEMY_Larves putrides|r et les |cRXP_ENEMY_Dévoreurs putrides|r croisés en route pour leur |cRXP_LOOT_Chair|r. |cRXP_WARN_Farm long en duo (~88 kills) : chacun doit looter ses objets|r
    .complete 5544,1 --Chair de Ver putride (15)
    .mob 8603
    .mob 8605
    .isOnQuest 5544
step
    .goto Eastern Plaguelands,15.00,58.00
    >>Au sud de la maison de Tirion, tue les |cRXP_ENEMY_Chiens pestiférés chétifs|r et les |cRXP_ENEMY_Chauves-souris pestiférées|r
    .complete 5542,1 --Chien pestiféré chétif (20)
    .complete 5543,1 --Chauve-souris pestiférée (30)
    .mob 8596
    .mob 8600
    .mob 8603
    .isOnQuest 5542
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Parle à |cRXP_FRIENDLY_Nathanos le Flétrisseur|r à la ferme des Marris
    .turnin 5961 >>Rends Le champion de la reine banshee
    .accept 6022 >>Accepte Tuer utile
    .accept 6042 >>Accepte Les petits soucis de la non-vie
    .accept 6133 >>Accepte L'ordre du seigneur forestier
    .target 11878
step << Paladin
    .goto Eastern Plaguelands,24.10,69.30,20 >>Va au nord de Darrowshire, entre la ferme des Marris et la Basse-crypte
    .isQuestAvailable 84318
step << Paladin
    >>Tue une |cRXP_ENEMY_Goule à gueule béante|r : |cRXP_FRIENDLY_Orthas|r apparaît. Parle-lui, il te donne sa |cRXP_LOOT_Dent en or préférée|r
    .accept 84318 >>Accepte Ohé !
    .mob 228620
    .target 228619
step
    .goto Eastern Plaguelands,52.50,57.50
    >>À la Croisée de Corin, tue les |cRXP_ENEMY_Magiciens noirs|r, |cRXP_ENEMY_Goules bredouillantes|r et |cRXP_ENEMY_Serviteurs invisibles|r pour 7 |cRXP_LOOT_Pourritures vivantes|r, puis utilise le |cRXP_LOOT_Mortier et pilon|r. |cRXP_WARN_La pourriture disparaît après 10 minutes : farmez l'un après l'autre (~28 kills chacun)|r
    .complete 6022,1 --Pourriture coagulée
    .use 15454
    .mob 8526
    .mob 8531
    .mob 8538
    .isOnQuest 6022
step << Paladin
    .goto Eastern Plaguelands,53.50,58.60
    >>Ramasse le |cRXP_PICK_Marteau d'Orthas|r, à l'étage de la maison à deux niveaux la plus à l'est de la Croisée de Corin
    .complete 84318,1 --Marteau de guerre orné
    .isOnQuest 84318
step << Paladin
    .goto Eastern Plaguelands,53.44,58.53
    >>Frotte la |cRXP_LOOT_Dent en or préférée d'Orthas|r pour l'appeler et parle à |cRXP_FRIENDLY_Orthas|r
    .turnin 84318 >>Rends Ohé !
    .accept 84319 >>Accepte Oh non, que nenni !
    .use 227687
    .target 228619
step
    .goto Eastern Plaguelands,50.00,48.00
    >>Tue les |cRXP_ENEMY_Chiens pestiférés|r et les |cRXP_ENEMY_Chauves-souris pestiférées nuisibles|r au centre de la zone
    .complete 5542,2 --Chien pestiféré (5)
    .complete 6042,1 --Chauve-souris pestiférée nuisible (20)
    .mob 8597
    .mob 8601
    .mob 8603
    .isOnQuest 5542
step
    .goto Eastern Plaguelands,45.30,12.70
    >>Au pavillon de Quel'Lithien, tue les |cRXP_ENEMY_Forestiers|r, |cRXP_ENEMY_Eclaireurs|r et |cRXP_ENEMY_Bûcherons|r et ramasse le |cRXP_PICK_Registre de Quel'Thalas|r dans le pavillon
    .complete 6133,1
    .complete 6133,2
    .complete 6133,3
    .complete 6133,4
    .mob 8564
    .mob 8565
    .mob 8563
    .isOnQuest 6133
step
    .goto Eastern Plaguelands,45.00,27.00
    >>Tue les |cRXP_ENEMY_Chiens pestiférés frénétiques|r et les |cRXP_ENEMY_Chauves-souris pestiférées monstrueuses|r
    .complete 5542,3 --Chien pestiféré frénétique (5)
    .complete 6042,2 --Chauve-souris pestiférée monstrueuse (10)
    .mob 8598
    .mob 8602
    .mob 8605
    .isOnQuest 5542
step << Paladin
    .goto Eastern Plaguelands,27.50,23.10
    >>Dans le bois de la Peste, tue les |cRXP_ENEMY_Horreurs raccommodées|r et les |cRXP_ENEMY_Abominations|r jusqu'à trouver l'|cRXP_LOOT_Armure de plaque partiellement digérée|r
    .complete 84319,1 --Armure de plaque partiellement digérée
    .mob 8543
    .mob 8545
    .isOnQuest 84319
step << Paladin
    >>Frotte la |cRXP_LOOT_Dent en or préférée d'Orthas|r pour l'appeler et parle à |cRXP_FRIENDLY_Orthas|r
    .turnin 84319 >>Rends Oh non, que nenni !
    .accept 84330 >>Accepte Un zeste de nécromancie
    .use 227687
    .target 228619
step
    #label TirionStrat2
    .goto Eastern Plaguelands,5.16,35.57
    >>Retourne voir |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5542 >>Rends Chiens-démons
    .turnin 5543 >>Rends Ciel couleur de sang
    .turnin 5544 >>Rends Larve putride
    .accept 5742 >>Accepte Rédemption
    .target 1855
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Écoute l'histoire de |cRXP_FRIENDLY_Tirion Fordring|r
    .complete 5742,1
    .target 1855
    .isOnQuest 5742
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Parle à |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5742 >>Rends Rédemption
    .accept 5781 >>Accepte Aux mémoires perdues
    .target 1855
step
    .goto Eastern Plaguelands,23.90,74.20
    >>À la Basse-crypte, au sud, tue |cRXP_ENEMY_Mercutio Filthgorger|r pour le |cRXP_LOOT_Marteau de Taelan|r
    .complete 5781,1 --Marteau de Taelan
    .mob 11886
    .isOnQuest 5781
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Retourne voir |cRXP_FRIENDLY_Nathanos le Flétrisseur|r
    .turnin 6022 >>Rends Tuer utile
    .turnin 6042 >>Rends Les petits soucis de la non-vie
    .turnin 6133 >>Rends L'ordre du seigneur forestier
    .accept 6135 >>Accepte Crépuscaile, oh comme je te hais !
    .accept 6136 >>Accepte Le corpulent
    .target 11878
step
    .goto Eastern Plaguelands,26.10,59.00
    >>Tue |cRXP_ENEMY_Crépuscaile|r au nord de la ferme et prends sa |cRXP_LOOT_Fourrure|r. |cRXP_WARN_Élite 60 : en groupe|r
    .complete 6135,1 --Touffe de fourrure de Crépuscaile
    .mob 11897
    .unitscan 11897
    .isOnQuest 6135
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Retourne voir |cRXP_FRIENDLY_Nathanos le Flétrisseur|r
    .turnin 6135 >>Rends Crépuscaile, oh comme je te hais !
    .target 11878
    .isOnQuest 6135
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Retourne voir |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5781 >>Rends Aux mémoires perdues
    .accept 5845 >>Accepte De l'honneur perdu
    .target 1855
step
    .goto Eastern Plaguelands,47.70,24.90
    >>Tue |cRXP_ENEMY_Creusechair|r. |cRXP_WARN_Élite 61 : en groupe|r
    .complete 6136,1 --Creusechair
    .mob 11896
    .unitscan 11896
    .isOnQuest 6136
step
    .goto Eastern Plaguelands,62.50,26.80
    >>À Bourg-du-Nord, ramasse le |cRXP_PICK_Symbole de l'honneur perdu|r
    .complete 5845,1 --Symbole de l'honneur perdu
    .isOnQuest 5845
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Retourne voir |cRXP_FRIENDLY_Nathanos le Flétrisseur|r
    .turnin 6136 >>Rends Le corpulent
    .accept 6163 >>Accepte Ramstein
    .target 11878
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Retourne voir |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5845 >>Rends De l'honneur perdu
    .accept 5846 >>Accepte L'amour et la famille
    .target 1855

-- ===== Caer Darrow et Scholomance : chaîne d'Eva Sarkhoff =====
step
    #completewith Renfray
    .goto Western Plaguelands,65.77,75.37,40 >>Va à Caer Darrow, l'île du lac au sud-est des Maleterres de l'Ouest
step
    #label Renfray
    .goto Western Plaguelands,65.77,75.37
    >>Parle à l'|cRXP_FRIENDLY_Artiste Renfray|r
    .turnin 5846 >>Rends L'amour et la famille
    .accept 5848 >>Accepte De l'amour et de la famille
    .target 11936
step
    .goto Western Plaguelands,70.22,73.71
    >>Parle à |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5382 >>Accepte Docteur Theolen Krastinov, le boucher
    .target 11216
step
    .goto Western Plaguelands,69.40,72.80,15 >>Entre dans Scholomance, sous le château de Caer Darrow, avec ton groupe. |cRXP_WARN_Il faut la clé squelette sur un membre du groupe (chaîne de la clé : guide FDP de Scholomance)|r
    .isOnQuest 5382
step
    >>Descends dans les salles du bas, tue le |cRXP_ENEMY_Docteur Theolen Krastinov|r, puis brûle le |cRXP_PICK_Cadavre d'Eva Sarkhoff|r et le |cRXP_PICK_Cadavre de Lucien Sarkhoff|r
    .complete 5382,1 --Docteur Theolen Krastinov
    .complete 5382,2 --Cadavre d'Eva Sarkhoff brûlé
    .complete 5382,3 --Cadavre de Lucien Sarkhoff brûlé
    .mob 11261
    .isOnQuest 5382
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
step
    .goto Western Plaguelands,70.57,74.11
    >>Parle au |cRXP_FRIENDLY_Magistrat Marduke|r
    .accept 5461 >>Accepte L'humain, Ras Murmegivre
    .target 11286

-- ===== Stromgarde (Hautes-terres d'Arathi) =====
step
    #completewith Souvenir
    .goto Arathi Highlands,27.60,66.00,40 >>Va aux ruines de Stromgarde, au sud-ouest des Hautes-terres d'Arathi (à cheval par Moulin-de-Tarren et le Mur de Thoradin)
    .isOnQuest 5461
step
    #label Souvenir
    .goto Arathi Highlands,27.60,66.00
    >>Fouille les ruines de Stromgarde et ramasse le |cRXP_PICK_Livre du souvenir|r (plusieurs emplacements possibles dans la ville)
    .complete 5461,1 --Livre du souvenir
    .isOnQuest 5461
step
    #completewith Marduke
    .goto Western Plaguelands,70.57,74.11,40 >>Retourne à Caer Darrow
    .isQuestComplete 5461
step
    #label Marduke
    .goto Western Plaguelands,70.57,74.11
    >>Parle au |cRXP_FRIENDLY_Magistrat Marduke|r
    .turnin 5461 >>Rends L'humain, Ras Murmegivre
    .accept 5462 >>Accepte Le moribond, Ras Murmegivre
    .target 11286
    .isQuestComplete 5461

-- ===== Chapelle de l'Espoir de Lumière =====
step
    #completewith Leonid
    .goto Eastern Plaguelands,71.89,48.29,40 >>Va à la chapelle de l'Espoir de Lumière, à l'est des Maleterres de l'est
step
    #label Leonid
    .goto Eastern Plaguelands,71.89,48.29
    >>Parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r, dans la chapelle
    .turnin 5462 >>Rends Le moribond, Ras Murmegivre
    .accept 5463 >>Accepte Le cadeau de Menethil
    .accept 5243 >>Accepte Les demeures du Sacré
    .target 11036
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Parle à |cRXP_FRIENDLY_Smokey LaRue|r
    .accept 5214 >>Accepte Le grand Ezra Grimm
    .target 11033
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Parle au |cRXP_FRIENDLY_Duc Nicholas Zverenhoff|r
    .accept 5251 >>Accepte L'archiviste
    .target 11039
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Parle à |cRXP_FRIENDLY_Betina Bigglezink|r
    .accept 5212 >>Accepte La chair ne ment pas
    .target 11035
step
    .goto Eastern Plaguelands,69.93,53.72
    >>Parle au |cRXP_FRIENDLY_Conservateur Alen|r, au sud de la chapelle
    .accept 5281 >>Accepte Âmes tourmentées
    .target 11038

-- ===== Egan =====
step
    .goto Eastern Plaguelands,11.36,26.60
    >>Parle à |cRXP_FRIENDLY_Egan|r, à Terreval au nord-ouest
    .turnin 5281 >>Rends Âmes tourmentées
    .target 11140
    .isOnQuest 5281
step
    .goto Eastern Plaguelands,11.36,26.60
    >>Parle à |cRXP_FRIENDLY_Egan|r : il te donne son |cRXP_LOOT_Libérateur|r
    .accept 5282 >>Accepte Âmes tourmentées
    .target 11140
    .isQuestTurnedIn 5281

-- ===== Stratholme, côté vivant =====
step
    #sticky
    >>Ouvre les |cRXP_PICK_Caisses de fournitures|r dans les rues pour l'|cRXP_LOOT_Eau sacrée de Stratholme|r. Certaines lâchent des rats ou des insectes
    >>|cRXP_WARN_Pas toutes les caisses en ont : chacun doit ouvrir ses caisses. Finis côté mort-vivant si besoin|r
    .complete 5243,1 --Eau sacrée de Stratholme (5)
    .isOnQuest 5243
step
    #sticky
    >>Ramasse les |cRXP_LOOT_Echantillons de chair pestiférée|r sur les mobs de Stratholme, des deux côtés
    >>|cRXP_WARN_Farm long en duo (0,6 à 11 % selon le mob) : chacun doit looter ses objets|r
    .complete 5212,1 --Echantillon de chair pestiférée
    .isOnQuest 5212
step
    #sticky
    >>Utilise le |cRXP_LOOT_Libérateur d'Egan|r sur les |cRXP_ENEMY_Citoyens spectraux|r et |cRXP_ENEMY_Citoyens fantomatiques|r, puis encore sur l'|cRXP_ENEMY_Ame sans repos|r qui en sort
    >>|cRXP_WARN_Chacun doit libérer ses âmes|r
    .complete 5282,1 --Âme libérée (15)
    .use 13289
    .mob 10384
    .mob 10385
    .mob 11122
    .isOnQuest 5282
step
    #label EntreeVivant
    .goto Eastern Plaguelands,26.52,10.36,20 >>Va à la porte principale de Stratholme, au nord des Maleterres de l'est, et entre dans l'instance
step
    >>Côté vivant, parle à |cRXP_FRIENDLY_Aurius|r, un paladin caché dans la ville écarlate
    .accept 5122 >>Accepte Le médaillon de foi
    .target 10917
step
    >>Trouve la boutique d'|cRXP_FRIENDLY_Ezra Grimm|r et ouvre la boîte de |cRXP_PICK_Tabac de Grimm|r. Si |cRXP_ENEMY_Ezra Grimm|r apparaît, tue-le pour le |cRXP_LOOT_Tabac de Grimm|r
    .complete 5214,1 --Tabac de Grimm
    .mob 11058
    .isOnQuest 5214
step
    >>Dans les archives écarlates, tue l'|cRXP_ENEMY_Archiviste Galford|r et mets le feu aux |cRXP_PICK_Archives écarlates|r
    .complete 5251,1 --Archiviste Galford
    .complete 5251,2 --Archives brûlées
    .mob 10811
    .isOnQuest 5251
step
    >>Dans le Bastion écarlate, tue |cRXP_ENEMY_Malor le Zélé|r et ouvre le |cRXP_PICK_Coffre de Malor|r pour le |cRXP_LOOT_Médaillon de foi|r
    .complete 5122,1 --Médaillon de foi
    .mob 11032
    .isOnQuest 5122
step
    >>Toujours dans le Bastion, trouve la |cRXP_PICK_Peinture inachevée|r (un tableau des deux lunes) : derrière se cache |cRXP_LOOT_De l'amour et de la famille|r
    .complete 5848,1 --De l'amour et de la famille
    .isOnQuest 5848
step
    >>Retourne voir |cRXP_FRIENDLY_Aurius|r
    .turnin 5122 >>Rends Le médaillon de foi
    .accept 5125 >>Accepte L'estimation d'Aurius
    .target 10917
    .isQuestComplete 5122
step
    >>Tue le |cRXP_ENEMY_Grand croisé Dathrohan|r, qui devient |cRXP_ENEMY_Balnazzar|r, dernier boss du côté vivant, et ramasse la |cRXP_LOOT_Tête de Balnazzar|r. Garde-la : elle lance sa quête une fois L'archiviste rendue
    .collect 13250,1 --Tête de Balnazzar
    .mob 10812
    .mob 10813
    .isQuestAvailable 5262

-- ===== Espoir de Lumière, entre les deux côtés =====
step
    +|cRXP_WARN_Ne réinitialise pas l'instance : Aurius doit t'attendre chez le baron, côté mort-vivant|r. Coche pour continuer
    .isOnQuest 5125
step
    #completewith Zverenhoff1
    .goto Eastern Plaguelands,71.63,50.09,40 >>Retourne à la chapelle de l'Espoir de Lumière
step
    #label Zverenhoff1
    .goto Eastern Plaguelands,71.63,50.09
    >>Parle au |cRXP_FRIENDLY_Duc Nicholas Zverenhoff|r
    .turnin 5251 >>Rends L'archiviste
    .target 11039
    .isQuestComplete 5251
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Utilise la |cRXP_LOOT_Tête de Balnazzar|r pour lancer la quête, puis rends-la au |cRXP_FRIENDLY_Duc Nicholas Zverenhoff|r
    .accept 5262 >>Accepte La vérité vient du ciel
    .turnin 5262 >>Rends La vérité vient du ciel
    .accept 5263 >>Accepte Au-dessus et au-delà
    .use 13250
    .target 11039
    .isQuestTurnedIn 5251
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Parle à |cRXP_FRIENDLY_Smokey LaRue|r
    .turnin 5214 >>Rends Le grand Ezra Grimm
    .target 11033
    .isQuestComplete 5214
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r
    .turnin 5243 >>Rends Les demeures du Sacré
    .target 11036
    .isQuestComplete 5243
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Si tes échantillons sont complets, parle à |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 5212 >>Rends La chair ne ment pas
    .accept 5213 >>Accepte L'agent actif
    .target 11035
    .isQuestComplete 5212

-- ===== Stratholme, côté mort-vivant =====
step
    #label EntreeMort
    .goto Eastern Plaguelands,41.45,17.74,20 >>Va à l'entrée de service de Stratholme, au nord-est de la ville, et entre dans l'instance
step
    >>Passe le |cRXP_ENEMY_Magistrat Barthilas|r. Dans les ziggourats, cherche la |cRXP_PICK_Donnée du Fléau|r
    .complete 5213,1 --Donnée du Fléau
    .isOnQuest 5213
step << Paladin
    >>Dans sa ziggourat, tue |cRXP_ENEMY_Maleki le Blafard|r et ramasse la |cRXP_LOOT_Pierre runique nécrotique|r
    .complete 84330,1 --Pierre runique nécrotique
    .mob 10438
    .isOnQuest 84330
step
    >>Tue les trois gardiens des ziggourats pour ouvrir l'abattoir. Tue |cRXP_ENEMY_Ramstein Grandgosier|r et ramasse sa |cRXP_LOOT_Tête|r
    .complete 6163,1 --Tête de Ramstein Grandgosier
    .mob 10439
    .isOnQuest 6163
step
    >>Tue le |cRXP_ENEMY_Baron Rivendare|r, dernier boss, et ramasse sa |cRXP_LOOT_Tête|r
    .complete 5263,1 --Tête du baron Rivendare
    .mob 10440
    .isOnQuest 5263
step
    >>Dans la salle du baron, trouve le |cRXP_PICK_Don de Menethil|r, une rune de terre impie au sol. Pose-y le |cRXP_LOOT_Livre du souvenir|r, puis reprends la quête qui apparaît
    .turnin 5463 >>Rends Le cadeau de Menethil
    .accept 5464 >>Accepte Le cadeau de Menethil
    .isOnQuest 5463
step
    >>Après le combat, parle au corps d'|cRXP_FRIENDLY_Aurius|r, venu t'aider contre le baron
    .turnin 5125 >>Rends L'estimation d'Aurius
    .target 10917
    .isOnQuest 5125

-- ===== Rendus : Espoir de Lumière =====
step
    #completewith Zverenhoff2
    .goto Eastern Plaguelands,71.63,50.09,40 >>Retourne à la chapelle de l'Espoir de Lumière
step
    #label Zverenhoff2
    .goto Eastern Plaguelands,71.63,50.09
    >>Parle au |cRXP_FRIENDLY_Duc Nicholas Zverenhoff|r
    .turnin 5263 >>Rends Au-dessus et au-delà
    .accept 5264 >>Accepte Seigneur Maxwell Tyrosus
    .target 11039
    .isQuestComplete 5263
step
    .goto Eastern Plaguelands,71.90,48.41
    >>Parle au |cRXP_FRIENDLY_Seigneur Maxwell Tyrosus|r, dans la chapelle
    .turnin 5264 >>Rends Seigneur Maxwell Tyrosus
    .accept 5265 >>Accepte Siège de l’Aube d'argent
    .target 11034
    .isOnQuest 5264
step
    .goto Eastern Plaguelands,71.96,48.41
    >>Ouvre le |cRXP_PICK_Siège de l'Aube d'argent|r à côté de Maxwell et choisis ta récompense
    .turnin 5265 >>Rends Siège de l’Aube d'argent
    .isOnQuest 5265
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r
    .turnin 5464 >>Rends Le cadeau de Menethil
    .target 11036
    .isOnQuest 5464
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r. |cRXP_WARN_Eau sacrée pas finie : ouvre d'autres caisses lors d'une prochaine run, puis reviens|r
    .turnin 5243 >>Rends Les demeures du Sacré
    .target 11036
    .isOnQuest 5243
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Parle à |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 5213 >>Rends L'agent actif
    .target 11035
    .isQuestComplete 5213
-- ===== Rendus : Orthas, Nathanos, Egan et Tirion =====
step << Paladin
    .goto Eastern Plaguelands,23.05,73.52
    >>Près de la Basse-crypte, trouve la |cRXP_FRIENDLY_Carcasse naine en putréfaction|r
    .turnin 84330 >>Rends Un zeste de nécromancie
    .target 229018
    .isOnQuest 84330
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Retourne voir |cRXP_FRIENDLY_Nathanos le Flétrisseur|r à la ferme des Marris
    .turnin 6163 >>Rends Ramstein
    .target 11878
    .isQuestComplete 6163
step
    .goto Eastern Plaguelands,11.36,26.60
    >>Retourne voir |cRXP_FRIENDLY_Egan|r à Terreval. |cRXP_WARN_Âmes pas finies : refais une run côté vivant puis reviens, ou passe l'étape|r
    .turnin 5282 >>Rends Âmes tourmentées
    .target 11140
    .isOnQuest 5282
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Rapporte le tableau à |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5848 >>Rends De l'amour et de la famille
    .target 1855
    .isOnQuest 5848

-- ===== Si besoin : échantillons et Donnée du Fléau =====
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Parle à |cRXP_FRIENDLY_Betina Bigglezink|r. |cRXP_WARN_Échantillons pas finis : continue lors d'une prochaine run, puis reviens|r
    .turnin 5212 >>Rends La chair ne ment pas
    .accept 5213 >>Accepte L'agent actif
    .target 11035
    .isOnQuest 5212
step
    >>Refais le côté mort-vivant de Stratholme et cherche la |cRXP_PICK_Donnée du Fléau|r dans les ziggourats
    .complete 5213,1 --Donnée du Fléau
    .isOnQuest 5213
step
    #label FinStratholme
    .goto Eastern Plaguelands,71.66,49.94
    >>Retourne voir |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 5213 >>Rends L'agent actif
    .target 11035
    .isOnQuest 5213
]])
