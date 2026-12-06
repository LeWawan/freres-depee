if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde du Pic Rochenoire, Bas et Sommet (Mont Rochenoire, entre la Gorge
-- des Vents brûlants et les Steppes ardentes), toutes classes.
-- Givers : Chef de guerre Goretooth, Galamav le Tireur d'élite, Lexlort et Ombremage Vivian
-- Lagrave (Kargath, Terres ingrates), Kibler, John le Loqueteux et Tinkee Steamboil (Crête de
-- la flamme, Steppes ardentes), Warosh, Bijou, Vaelan et Awbee (dans l'instance), Apothicaire
-- Zinge (Undercity), Yeh'kinya et Prospecteur Ironboot (Port-Vapeur, Tanaris), Felnok
-- Steelspring (Long-guet, Berceau-de-l'Hiver), Thrall (Orgrimmar).
-- Règle des guides de donjon : aucune quête du donjon n'est sautée, les prérequis sont inclus.
-- Données : QuestieDB Forever (tools/questiedb.py), zone 1583 (le Sommet du pic partage la zone).
-- XP de xpDB-classic.lua, 98325 Sang et tonnerre de xpDB-traces.lua (660 xp). Les entrées de
-- blacklist de 4903/4941 (>= Wotlk) et 4724/4866 (>= Cata) ne s'appliquent pas : Forever est Era.
-- Dans l'instance, QuestieDB n'a pas de coordonnées : ordre des salles décrit dans le texte,
-- d'après QuestieDB et ForeverDungeonJournal (Vaelan, Awbee, Colonie, tablettes Smolderthorn).
-- Entrée : Eastern Kingdoms 48.95,63.89 (RXP Classic-Attunements.lua).
-- Taux de drop wowheadData : Corne intacte de Noroît 12444 27,8 % sur la Petite Noroît
-- (8 cornes, ~58 kills en duo).
-- Niveau 57 requis : 4769, 4768, 4742, 4743, 4907, 4734, 4735 et 5160. Une attente explicite
-- du niveau 57 précède Undercity (première de ces prises) ; aucune prise n'est sautée.
-- Prérequis inclus :
--   chaîne de Mosh'aru 3520 -> 3527 -> 4787 -> 3528 (Yeh'kinya, Féralas, Zul'Farrak,
--   Jintha'Alor, Temple englouti), copiée de Horde-Donjon-TempleEnglouti.lua (gardes de
--   trajet refaites sur 3520/3527/4787/3528, étapes hors chaîne retirées), puis 5065 Les
--   tablettes perdues de Mosh'aru (Zul'Mashar, Maleterres de l'Est) et 4788, écrites depuis
--   QuestieDB ;
--   chaîne de Tinkee 4726 -> 4808 -> 4809 -> 4810 -> 4907 -> 4734 -> 4735 : 4726 copiée de
--   Horde-BurningSteppes.lua, 4808 de Horde-Winterspring.lua, 4809, 4810, 4907 écrites
--   depuis QuestieDB ;
--   4769 Vivian Lagrave et la tablette de Darkstone (Undercity, avant 4768) ;
--   4742 -> 4743 Le sceau de l'ascension (Brandeguerre, Tourbière du Ver, Marécage
--   d'Âprefange), clé de la porte du Sommet ;
--   4974 Pour la Horde ! (suite de 4941, Rend au Sommet du pic), 5160 Le Protectorat de la
--   matrone (Awbee, rendue à Haleh, Berceau-de-l'Hiver).
-- Itinéraire : Tanaris -> Féralas -> Tanaris -> Zul'Farrak -> Tanaris -> Hinterlands
-- (Jintha'Alor) -> Crête de la flamme (Tinkee) -> Tanaris -> Berceau-de-l'Hiver (Felnok) ->
-- Temple englouti -> Crête de la flamme -> Tanaris -> Maleterres de l'Est (Zul'Mashar) ->
-- Undercity -> Kargath -> Crête de la flamme -> Bas du pic Rochenoire (Vaelan, Pierre-du-pic,
-- Hordemar et Bijou, Vosh'gajin et Voone, araignées et Matriarche Couveuse, Omokk et Urok,
-- Zigris, Halycon, Gizrul, Wyrmthalak) -> Crête de la flamme -> Kargath -> Orgrimmar ->
-- Marécage d'Âprefange (Brandeguerre) -> Tanaris -> Berceau-de-l'Hiver -> Crête de la flamme
-- -> Pic Rochenoire (Vaelan, tablettes Smolderthorn, Sommet : Colonie, Rend, Awbee) -> Crête
-- de la flamme -> Sommet (oeufs) -> Crête de la flamme -> Tanaris -> Berceau-de-l'Hiver
-- (Haleh) -> Orgrimmar (fin).
-- Les rendus sont protégés par .isOnQuest : ils restent proposés après un deuxième passage
-- (documents de Rochenoire à apparition aléatoire, 15 oeufs chacun en duo).
-- Entrantes : 4729, 4862 et 4866 (coupées par le guide des Steppes ardentes) sont prises ici.
-- Hors guide de donjon :
--   6566 Ce que le vent apporte, 6567 Le Champion de la Horde, 6568 Le testament de Rexxar,
--   6569 Illusions d'Occulus, 6570 Brandeguerre, 6582 L'épreuve des crânes, Clairvoyant, 6583
--   L'épreuve des crânes, Somnus, 6584 L'épreuve des crânes, Chronalis, 6585 L'épreuve des
--   crânes, Axtroz, 6601 Ascension..., 6602 Le sang du champion des dragons noirs, 6821 Oeil du
--   Prophète ardent : accès au raid d'Onyxia (Rexxar, Myranda) ;
--   7761 Les ordres de Blackhand : accès au Repaire de l'Aile noire (orbe de commandement),
--   marquée indisponible par ForeverDungeonJournal ;
--   8913 Une proposition sérieuse, 8921 L'alambic ectoplasmique, 8923 Un objet surnaturel, 8924
--   La chasse aux ectoplasmes, 8925 Une source d'énergie portable, 8927 Une juste
--   compensation, 8928 Un marchand à éclipses, 8930 À la recherche d'Anthion, 8945 La supplique
--   du mort, 8946 Une preuve de vie, 8947 L'étonnante requête d'Anthion, 8948 Le vieil ami
--   d'Anthion, 8949 La vendetta de Falrin, 8950 L'enchantement du provocateur, 8957 Les adieux
--   d'Anthion, 8961 Les trois rois des flammes, 8962 Des composants importants, 8966 Le morceau
--   gauche de l'amulette du seigneur Valthalak, 8970 Votre avenir passe par l'île d'Alcaz, 8978
--   Retourner voir Mokvar, 8985 D'autres composants importants, 8989 Le morceau droit de
--   l'amulette du seigneur Valthalak, 8994 Derniers préparatifs, 8995 Mea culpa, seigneur
--   Valthalak, 9015 Le défi, 9032 Le triste destin de Bodley : ensemble de donjon 2 (T0.5),
--   niveau requis 58 ;
--   5047 Pépin Preste-Jugeote, à votre service ! : marquée indisponible par
--   ForeverDungeonJournal ;
--   5126 L'histoire de Lorax et 5127 La forge démoniaque, 5306 Pierre du serpent, 5141/5145
--   Travail du cuir de dragon : quêtes de métier (forge 270, travail du cuir) ;
--   5166/5167 (vol chromatique, objets de raid, Catalogue de Wayward) ;
--   librams 4463/4481/4482/4483/4484 (Mathredis Firestar, Steppes ardentes, pas d'XP) ;
--   5522 Leonid Barthalomew (suite de 4735, Maleterres de l'Est, quête de région) et 5161 La
--   colère du vol bleu (suite de 5160, Berceau-de-l'Hiver) ;
--   Alliance : 4701, 4764, 4765, 4766, 5001, 5002, 5081, 5089, 5102, 6502.

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 55-60 Lower Blackrock Spire
#displayname [FDP] Bas du pic Rochenoire (55-60)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Tanaris : Yeh'kinya =====
step
    #completewith YehkinyaPic1
    .goto Tanaris,66.99,22.36,40 >>Vole à Gadgetzan puis va à l'est jusqu'à Port-Vapeur
    .isQuestAvailable 3520
step
    #label YehkinyaPic1
    .goto Tanaris,66.99,22.36
    >>Parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .accept 3520 >>Accepte Esprits de Hurleurs
    .target 8579

-- ===== Féralas : hurleurs =====
step
    #completewith HurleursPic
    .goto Feralas,43.07,36.94,40 >>Vole au camp Mojache, à l'est de Féralas, puis va à l'ouest jusqu'aux hurleurs
    .isOnQuest 3520
step
    #label HurleursPic
    .goto Feralas,43.07,36.94
    >>Tue les |cRXP_ENEMY_Hurleurs des vallées insoumis|r, utilise la |cRXP_LOOT_Ronce de Yeh'kinya|r sur leur cadavre puis parle à l'|cRXP_FRIENDLY_Esprit d'Hurleur|r. |cRXP_WARN_Déroulé non vérifié en jeu|r
    .complete 3520,1 --Esprit d'Hurleur (3)
    .use 10699
    .mob 5308
    .target 8612
    .isOnQuest 3520

-- ===== Tanaris : Zul'Farrak =====
step
    #completewith YehkinyaPic2
    .goto Tanaris,66.99,22.36,40 >>Vole à Gadgetzan puis va à Port-Vapeur
    .isOnQuest 3520
step
    #label YehkinyaPic2
    .goto Tanaris,66.99,22.36
    >>Parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3520 >>Rends Esprits de Hurleurs
    .accept 3527 >>Accepte La prophétie de Mosh'aru
    .target 8579
step
    .goto Tanaris,38.69,20.20,20 >>Va à Zul'Farrak, au nord-ouest de Tanaris, et entre dans l'instance
    .isOnQuest 3527
step
    >>Dans Zul'Farrak, tue |cRXP_ENEMY_Theka le Martyr|r, entouré de scarabées, pour la |cRXP_LOOT_Première tablette Mosh'aru|r
    .complete 3527,1 --Première tablette Mosh'aru
    .mob 7272
    .isOnQuest 3527
step
    >>Au bassin sacré, tue l'|cRXP_ENEMY_Hydromancienne Velratha|r pour la |cRXP_LOOT_Deuxième tablette Mosh'Aru|r
    .complete 3527,2 --Deuxième tablette Mosh'Aru
    .mob 7795
    .isOnQuest 3527
step
    #completewith YehkinyaPic3
    .goto Tanaris,66.99,22.36,40 >>Sors de l'instance et retourne à Port-Vapeur
    .isOnQuest 3527
step
    #label YehkinyaPic3
    .goto Tanaris,66.99,22.36
    >>Parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3527 >>Rends La prophétie de Mosh'aru
    .accept 4787 >>Accepte L'oeuf antique. |cRXP_WARN_L'oeuf est à Jintha'Alor, dans les Hinterlands|r
    .target 8579

-- ===== Hinterlands : Jintha'Alor =====
step
    #completewith OeufAntiquePic
    .goto The Hinterlands,57.58,86.79,40 >>Rentre dans les Royaumes de l'Est (zeppelin d'Orgrimmar pour Undercity), vole au village des Revantusk puis va au sud-ouest jusqu'à Jintha'Alor
    .isOnQuest 4787
step
    #label OeufAntiquePic
    .goto The Hinterlands,57.58,86.79
    >>Va à Jintha'Alor, au sud des Hinterlands (zone élite), et ramasse l'|cRXP_PICK_Oeuf antique|r
    .complete 4787,1 --Oeuf antique
    .isOnQuest 4787

-- ===== Crête de la flamme : Tinkee et les rejetons =====
step
    #completewith TinkeePic1
    .goto Burning Steppes,65.24,24.00,40 >>Vole à la Crête de la flamme, au nord-est des Steppes ardentes
    .isQuestAvailable 4726
step
    #label TinkeePic1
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
    >>Retourne voir |cRXP_FRIENDLY_Tinkee Steamboil|r à la Crête de la flamme
    .turnin 4726 >>Rends L'essence de rejeton
    .accept 4808 >>Accepte Felnok Steelspring
    .target 10267

-- ===== Tanaris : l'oeuf d'Hakkar =====
step
    #completewith YehkinyaPic4
    .goto Tanaris,66.99,22.36,40 >>Rentre en Kalimdor (zeppelin d'Undercity ou de Grom'gol pour Orgrimmar), vole à Gadgetzan puis va à Port-Vapeur
    .isOnQuest 4787
step
    #label YehkinyaPic4
    .goto Tanaris,66.99,22.36
    >>Parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 4787 >>Rends L'oeuf antique
    .accept 3528 >>Accepte Le dieu Hakkar
    .target 8579

-- ===== Berceau-de-l'Hiver : Felnok =====
step
    #completewith FelnokPic1
    .goto Winterspring,61.63,38.61,40 >>Vole à Long-guet, au Berceau-de-l'Hiver
    .isOnQuest 4808
step
    #label FelnokPic1
    .goto Winterspring,61.63,38.61
    >>Parle à |cRXP_FRIENDLY_Felnok Steelspring|r
    .turnin 4808 >>Rends Felnok Steelspring
    .accept 4809 >>Accepte Cornes de Noroît
    .target 10468
step
    .goto Winterspring,48.54,45.16
    >>A l'ouest de Long-guet, tue les |cRXP_ENEMY_Petites Noroît|r pour les |cRXP_LOOT_Cornes intactes de Noroît|r. Les |cRXP_ENEMY_Chimères Noroît|r, à l'est de Long-guet, en donnent aussi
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

-- ===== Temple englouti : Avatar d'Hakkar =====
step
    #completewith TempleHakkarPic
    .goto Swamp of Sorrows,69.80,53.80,40 >>Rentre dans les Royaumes de l'Est, vole à Pierrêche puis va au bassin des Larmes, à l'est du Marais des Chagrins. Plonge vers le temple englouti et entre dans l'instance
    .isOnQuest 3528
step
    #label TempleHakkarPic
    >>Dans le temple d'Atal'Hakkar, remplis l'|cRXP_LOOT_Oeuf d'Hakkar|r auprès des |cRXP_ENEMY_Gardes de sang Hakkar'i|r pour invoquer l'|cRXP_ENEMY_Avatar d'Hakkar|r, puis tue-le. |cRXP_WARN_Déroulé non vérifié en jeu (note de ForeverDungeonJournal)|r
    .complete 3528,1 --Oeuf d'Hakkar rempli
    .use 10465
    .mob 8438
    .mob 8443
    .isOnQuest 3528

-- ===== Crête de la flamme : retour chez Tinkee =====
step
    #completewith TinkeePic2
    .goto Burning Steppes,65.24,24.00,40 >>Vole à la Crête de la flamme
    .isOnQuest 4810
step
    #label TinkeePic2
    .goto Burning Steppes,65.24,24.00
    >>Parle à |cRXP_FRIENDLY_Tinkee Steamboil|r. |cRXP_WARN_N'accepte pas Un oeuf congelé maintenant : prends d'abord Tinkee Steamboil chez Felnok, plus loin dans le guide|r
    .turnin 4810 >>Rends Retourner voir Tinkee
    .target 10267
    .isOnQuest 4810

-- ===== Tanaris : Yeh'kinya et Ironboot =====
step
    #completewith YehkinyaPic5
    .goto Tanaris,66.99,22.36,40 >>Va à Port-Vapeur, à Tanaris (zeppelin d'Undercity ou de Grom'gol pour Orgrimmar)
    .isOnQuest 3528
step
    #label YehkinyaPic5
    .goto Tanaris,66.99,22.36
    >>Parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3528 >>Rends Le dieu Hakkar
    .target 8579
    .isOnQuest 3528
step
    .goto Tanaris,66.89,24.03
    >>Parle au |cRXP_FRIENDLY_Prospecteur Ironboot|r, juste au sud de Yeh'kinya
    .accept 5065 >>Accepte Les tablettes perdues de Mosh'aru
    .target 10460

-- ===== Maleterres de l'Est : Zul'Mashar =====
step
    #completewith TablettesZulMashar
    .goto Eastern Plaguelands,63.43,7.84,40 >>Rentre dans les Royaumes de l'Est, vole à la chapelle de l'Espoir de Lumière puis va au nord jusqu'à Zul'Mashar
    .isOnQuest 5065
step
    #label TablettesZulMashar
    .goto Eastern Plaguelands,63.43,7.84
    >>A Zul'Mashar, ramasse la |cRXP_PICK_Troisième Tablette Mosh'aru|r en haut du temple troll
    .complete 5065,1 --Troisième Tablette Mosh'aru
    .isOnQuest 5065
step
    .goto Eastern Plaguelands,63.76,10.22
    >>Ramasse la |cRXP_PICK_Quatrième Tablette Mosh'aru|r en bas du temple. |cRXP_WARN_ForeverDungeonJournal place les deux tablettes vers 72,13 et 73,16 : regarde là si elles n'y sont pas|r
    .complete 5065,2 --Quatrième Tablette Mosh'aru
    .isOnQuest 5065

-- ===== Niveau 57 =====
step
    .xp 57 >>|cRXP_WARN_Monte niveau 57 : Vivian Lagrave, Le sceau de l'ascension, la chaîne des oeufs de Tinkee et Le Protectorat de la matrone le demandent|r

-- ===== Undercity : Zinge =====
step
    #completewith Zinge
    .goto Undercity,50.14,67.97,20 >>Vole à Undercity et va à l'Apothicarium
    .isQuestAvailable 4769
step
    #label Zinge
    .goto Undercity,50.14,67.97
    >>Parle à l'|cRXP_FRIENDLY_Apothicaire Zinge|r, à l'Apothicarium
    .accept 4769 >>Accepte Vivian Lagrave et la tablette de Darkstone
    .target 5204

-- ===== Kargath =====
step
    #completewith Goretooth
    .goto Badlands,5.81,47.52,40 >>Va à Kargath, à l'ouest des Terres ingrates
step
    #label Goretooth
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .accept 4903 >>Accepte Ordre du chef de guerre
    .target 9077
step
    .goto Badlands,5.81,47.52
    >>Parle encore au |cRXP_FRIENDLY_Chef de guerre Goretooth|r. |cRXP_WARN_Quête Forever sans objectif, non vérifiée en jeu : passe l'étape si elle n'est pas proposée|r
    .accept 98325 >>Accepte Sang et tonnerre
    .turnin 98325 >>Rends Sang et tonnerre
    .target 9077
step
    .goto Badlands,5.96,47.73
    >>Parle à |cRXP_FRIENDLY_Galamav le Tireur d'élite|r
    .accept 4724 >>Accepte La maîtresse de meute
    .target 9081
step
    .goto Badlands,5.88,47.63
    >>Parle à |cRXP_FRIENDLY_Lexlort|r
    .accept 4981 >>Accepte Agent Bijou
    .target 9080
step
    .goto Badlands,2.90,47.76
    >>Parle à l'|cRXP_FRIENDLY_Ombremage Vivian Lagrave|r
    .turnin 4769 >>Rends Vivian Lagrave et la tablette de Darkstone
    .target 9078
    .isOnQuest 4769
step
    .goto Badlands,2.90,47.76
    >>Parle à l'|cRXP_FRIENDLY_Ombremage Vivian Lagrave|r
    .accept 4768 >>Accepte La tablette de Darkstone
    .target 9078

-- ===== Crête de la flamme =====
step
    #completewith Kibler
    .goto Burning Steppes,65.89,21.92,40 >>Vole vers la Crête de la flamme, au nord-est des Steppes ardentes
step
    #label Kibler
    .goto Burning Steppes,65.89,21.92
    >>Parle à |cRXP_FRIENDLY_Kibler|r. Il te donne une |cRXP_LOOT_Cage de jeune worg vide|r
    .accept 4729 >>Accepte Les animaux exotiques de Kibler
    .accept 4862 >>Accepte Mauvais
    .target 10260
step
    .goto Burning Steppes,65.01,23.76
    >>Parle à |cRXP_FRIENDLY_John le Loqueteux|r
    .accept 4866 >>Accepte Le lait matriarcal
    .target 9563

-- ===== Bas du pic Rochenoire =====
step
    #sticky
    >>Ramasse les |cRXP_PICK_Documents discrets|r : ils apparaissent au hasard près d'un des boss (Omokk, Voone ou Wyrmthalak). |cRXP_WARN_Absents de cette run : refais-la plus tard, le rendu reste proposé|r
    .complete 4903,4 --Importants documents de Rochenoire
    .isOnQuest 4903
step
    #label EntreePic
    .goto Eastern Kingdoms,48.95,63.89,20 >>Va au Mont Rochenoire (au nord des Steppes ardentes), monte jusqu'à l'entrée du Pic Rochenoire et entre dans l'instance avec ton groupe
step
    >>Trouve |cRXP_FRIENDLY_Vaelan|r, un |cRXP_FRIENDLY_Infiltrateur du Bouclier balafré|r, au début de l'instance. |cRXP_WARN_Emplacement absent de QuestieDB, non vérifié en jeu|r
    .accept 4742 >>Accepte Le sceau de l'ascension
    .target 10299
step
    #sticky
    #completewith VaelanRendu
    >>Les monstres du Pic lâchent au hasard le |cRXP_LOOT_Sceau d'ascension non décoré|r : garde-le
    .complete 4742,4 --Sceau d'ascension non décoré
    .isOnQuest 4742
step
    >>Traverse les orcs |cRXP_ENEMY_Pierre-du-pic|r jusqu'à la cité de Hordemar. Trouve |cRXP_FRIENDLY_Bijou|r, la gnome cachée au début de la cité
    .turnin 4981 >>Rends Agent Bijou
    .accept 4982 >>Accepte Les effets de Bijou
    .target 10257
    .isOnQuest 4981
step
    >>Descends à l'étage du bas de la cité et ramasse les |cRXP_PICK_Affaires de Bijou|r
    .complete 4982,1 --Affaires de Bijou
    .isOnQuest 4982
step
    >>Retourne voir |cRXP_FRIENDLY_Bijou|r
    .turnin 4982 >>Rends Les effets de Bijou
    .accept 4983 >>Accepte Rapport de reconnaissance de Bijou
    .target 10257
    .isOnQuest 4982
step
    >>Parle à |cRXP_FRIENDLY_Warosh|r, troll amical près du territoire des |cRXP_ENEMY_Smolderthorn|r, puis lis le |cRXP_LOOT_Parchemin de Warosh|r. |cRXP_WARN_Emplacement non vérifié en jeu|r
    .accept 4867 >>Accepte Urok Hurleruine
    .target 10799
step
    >>Tue la |cRXP_ENEMY_Chasseresse des ombres Vosh'gajin|r et ramasse la |cRXP_PICK_Tablette de Darkstone|r dans sa salle
    .complete 4768,1 --Tablette de Darkstone
    .mob 9236
    .isOnQuest 4768
step
    >>Tue le |cRXP_ENEMY_Maître de guerre Voone|r, chef des trolls Smolderthorn
    .complete 4903,3 --Maître de guerre Voone
    .mob 9237
    .isOnQuest 4903
step
    >>Ramasse la |cRXP_LOOT_Gemme de Smolderthorn|r sur le |cRXP_ENEMY_Maître de guerre Voone|r
    .complete 4742,2 --Gemme de Smolderthorn
    .mob 9237
    .isOnQuest 4742
step
    >>Passe dans les tunnels des araignées et ramasse les |cRXP_PICK_Oeufs d'araignée du pic|r. |cRXP_WARN_15 oeufs chacun en duo : chaque joueur doit ramasser les siens|r
    .complete 4862,1 --Oeuf d'araignée du pic (15)
    .mob 10374
    .isOnQuest 4862
step
    >>Engage la |cRXP_ENEMY_Matriarche Couveuse|r au fond des tunnels et laisse-la t'empoisonner, puis tue-la. |cRXP_WARN_Ne dissipe pas le poison et ne meurs pas : il faut l'avoir sur toi chez John le Loqueteux. Regarde sa durée sur l'icône ; si elle est courte, sors tout de suite à la Crête de la flamme (non vérifié en jeu)|r
    +Coche une fois empoisonné par la |cRXP_ENEMY_Matriarche Couveuse|r
    .mob 10596
    .isOnQuest 4866
step
    >>Tue le |cRXP_ENEMY_Généralissime Omokk|r, chef des ogres. Ramasse la |cRXP_LOOT_Tête d'Omokk|r et la |cRXP_PICK_Pique de fortune|r près de lui
    .complete 4903,2 --Généralissime Omokk
    .mob 9196
    .isOnQuest 4903
step
    >>Ramasse la |cRXP_LOOT_Gemme de Pierre-du-pic|r sur le |cRXP_ENEMY_Généralissime Omokk|r
    .complete 4742,1 --Gemme de Pierre-du-pic
    .mob 9196
    .isOnQuest 4742
step
    >>Assemble la tête et la pique au |cRXP_PICK_Tribut d'Urok|r : des vagues d'ogres arrivent, puis |cRXP_ENEMY_Urok Hurleruine|r (élite). Ramasse le |cRXP_LOOT_Mojo de Warosh|r
    .complete 4867,1 --Mojo de Warosh
    .mob 10584
    .isOnQuest 4867
step
    >>Retourne voir |cRXP_FRIENDLY_Warosh|r
    .turnin 4867 >>Rends Urok Hurleruine
    .target 10799
    .isOnQuest 4867
step
    >>Après l'|cRXP_ENEMY_Intendant Zigris|r, tue |cRXP_ENEMY_Halycon|r dans l'antre des worgs
    .complete 4724,1 --Halycon
    .mob 10220
    .isOnQuest 4724
step
    >>Utilise la |cRXP_LOOT_Cage de jeune worg vide|r sur un |cRXP_ENEMY_Jeune worgen Bloodaxe|r près de Halycon
    .complete 4729,1 --Jeune worg en cage
    .use 12262
    .mob 10221
    .isOnQuest 4729
step
    >>Tue |cRXP_ENEMY_Gizrul l'esclavagiste|r, qui arrive après Halycon, puis le |cRXP_ENEMY_Seigneur Wyrmthalak|r, dernier boss
    .complete 4903,1 --Seigneur Wyrmthalak
    .mob 10268
    .mob 9568
    .isOnQuest 4903
step
    >>Ramasse la |cRXP_LOOT_Gemme de Bloodaxe|r sur le |cRXP_ENEMY_Seigneur Wyrmthalak|r
    .complete 4742,3 --Gemme de Bloodaxe
    .mob 9568
    .isOnQuest 4742
step
    #label VaelanRendu
    >>Retourne voir |cRXP_FRIENDLY_Vaelan|r au début de l'instance. Ouvre ensuite le |cRXP_LOOT_Cadeau de Vaelan|r : il contient le |cRXP_LOOT_Sceau d'ascension brut|r et l'|cRXP_LOOT_Orbe d'énergie draconique|r
    .turnin 4742 >>Rends Le sceau de l'ascension
    .accept 4743 >>Accepte Le sceau de l'ascension
    .target 10299
    .isOnQuest 4742

-- ===== Rendus : Crête de la flamme =====
step
    .goto Burning Steppes,65.01,23.76
    >>Sors de l'instance et va voir |cRXP_FRIENDLY_John le Loqueteux|r à la Crête de la flamme, encore empoisonné
    .complete 4866,1 --Traite par John le Loqueteux
    .turnin 4866 >>Rends Le lait matriarcal
    .target 9563
    .isOnQuest 4866
step
    .goto Burning Steppes,65.89,21.92
    >>Parle à |cRXP_FRIENDLY_Kibler|r
    .turnin -4729 >>Rends Les animaux exotiques de Kibler
    .turnin -4862 >>Rends Mauvais
    .target 10260
    .isOnQuest 4729
step
    .goto Burning Steppes,65.89,21.92
    >>Parle à |cRXP_FRIENDLY_Kibler|r
    .turnin 4862 >>Rends Mauvais
    .target 10260
    .isOnQuest 4862

-- ===== Rendus : Kargath =====
step
    .goto Badlands,5.88,47.63
    >>Vole vers Kargath et parle à |cRXP_FRIENDLY_Lexlort|r
    .turnin 4983 >>Rends Rapport de reconnaissance de Bijou
    .target 9080
    .isOnQuest 4983
step
    .goto Badlands,5.96,47.73
    >>Parle à |cRXP_FRIENDLY_Galamav le Tireur d'élite|r
    .turnin 4724 >>Rends La maîtresse de meute
    .target 9081
    .isOnQuest 4724
step
    .goto Badlands,2.90,47.76
    >>Parle à l'|cRXP_FRIENDLY_Ombremage Vivian Lagrave|r
    .turnin 4768 >>Rends La tablette de Darkstone
    .target 9078
    .isOnQuest 4768
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .turnin 4903 >>Rends Ordre du chef de guerre
    .accept 4941 >>Accepte Sagesse d'Eitrigg
    .target 9077
    .isOnQuest 4903
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .accept 4941 >>Accepte Sagesse d'Eitrigg
    .target 9077
    .isQuestTurnedIn 4903

-- ===== Orgrimmar : Eitrigg et Thrall =====
step
    .goto Orgrimmar,34.28,39.35
    >>Va à Orgrimmar, dans la salle de Thrall (Vallée de la Sagesse), et parle à |cRXP_FRIENDLY_Eitrigg|r jusqu'au bout de la discussion
    .complete 4941,1 --Discussion avec Eitrigg
    .target 3144
    .isOnQuest 4941
step
    .goto Orgrimmar,31.73,37.82
    >>Parle à |cRXP_FRIENDLY_Thrall|r
    .turnin 4941 >>Rends Sagesse d'Eitrigg
    .target 4949
    .isOnQuest 4941
step
    .goto Orgrimmar,31.73,37.82
    >>Parle à |cRXP_FRIENDLY_Thrall|r
    .accept 4974 >>Accepte Pour la Horde !
    .target 4949
    .isQuestTurnedIn 4941

-- ===== Marécage d'Âprefange : Brandeguerre =====
step
    #completewith Brandeguerre
    .goto Dustwallow Marsh,56.66,87.72,40 >>Vole à Mur-de-Fougères, au Marécage d'Âprefange, puis descends au sud jusqu'à la Tourbière du Ver
    .isOnQuest 4743
step
    #label Brandeguerre
    .goto Dustwallow Marsh,56.66,87.72
    >>Frappe |cRXP_ENEMY_Brandeguerre|r (élite) jusqu'à briser sa volonté, pose le |cRXP_LOOT_Sceau d'ascension brut|r devant lui et utilise vite l'|cRXP_LOOT_Orbe d'énergie draconique|r sur lui. Force-le à souffler sur le sceau, puis ramasse le |cRXP_PICK_Sceau d'ascension forgé|r. |cRXP_WARN_Dragon élite 61 : déroulé non vérifié en jeu|r
    .complete 4743,1 --Sceau d'ascension forgé
    .use 12300
    .mob 10321
    .isOnQuest 4743

-- ===== Tanaris : Ironboot =====
step
    #completewith IronbootPic
    .goto Tanaris,66.89,24.03,40 >>Vole à Gadgetzan puis va à Port-Vapeur
    .isOnQuest 5065
step
    #label IronbootPic
    .goto Tanaris,66.89,24.03
    >>Parle au |cRXP_FRIENDLY_Prospecteur Ironboot|r
    .turnin 5065 >>Rends Les tablettes perdues de Mosh'aru
    .target 10460
    .isOnQuest 5065
step
    .goto Tanaris,66.89,24.03
    >>Parle au |cRXP_FRIENDLY_Prospecteur Ironboot|r. |cRXP_WARN_Les deux dernières tablettes sont dans le Bas du pic Rochenoire|r
    .accept 4788 >>Accepte Les dernières tablettes
    .target 10460
    .isQuestTurnedIn 5065

-- ===== Berceau-de-l'Hiver : Felnok =====
step
    #completewith FelnokPic2
    .goto Winterspring,61.63,38.61,40 >>Vole à Long-guet, au Berceau-de-l'Hiver
    .isQuestTurnedIn 4810
    .isQuestAvailable 4907
step
    #label FelnokPic2
    .goto Winterspring,61.63,38.61
    >>Parle à |cRXP_FRIENDLY_Felnok Steelspring|r
    .accept 4907 >>Accepte Tinkee Steamboil
    .target 10468
    .isQuestTurnedIn 4810

-- ===== Crête de la flamme : Tinkee =====
step
    #completewith TinkeePic3
    .goto Burning Steppes,65.24,24.00,40 >>Rentre dans les Royaumes de l'Est (zeppelin d'Orgrimmar) et vole à la Crête de la flamme
    .isQuestAvailable 4734
step
    #label TinkeePic3
    .goto Burning Steppes,65.24,24.00
    >>Parle à |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4907 >>Rends Tinkee Steamboil
    .target 10267
    .isOnQuest 4907
step
    .goto Burning Steppes,65.24,24.00
    >>Parle à |cRXP_FRIENDLY_Tinkee Steamboil|r. Il te donne le |cRXP_LOOT_Prototype d'Oeufilloscope|r
    .accept 4734 >>Accepte Un oeuf congelé
    .target 10267

-- ===== Pic Rochenoire : Vaelan, tablettes et Sommet =====
step
    .goto Eastern Kingdoms,48.95,63.89,20 >>Retourne au Pic Rochenoire et entre dans l'instance avec ton groupe
    .isQuestAvailable 4735
step
    >>Retourne voir |cRXP_FRIENDLY_Vaelan|r au début de l'instance. Il te remet le |cRXP_LOOT_Sceau d'ascension|r, la clé de la porte du Sommet du pic
    .turnin 4743 >>Rends Le sceau de l'ascension
    .target 10299
    .isOnQuest 4743
step
    >>Traverse le Bas du pic jusqu'au territoire des trolls |cRXP_ENEMY_Smolderthorn|r et ramasse la |cRXP_PICK_Cinquième tablette Mosh'aru|r. |cRXP_WARN_Emplacement absent de QuestieDB (ForeverDungeonJournal : quartier Smolderthorn), non vérifié en jeu|r
    .complete 4788,1 --Cinquième tablette Mosh'aru
    .isOnQuest 4788
step
    >>Ramasse aussi la |cRXP_PICK_Sixième tablette Mosh'aru|r dans le quartier Smolderthorn
    .complete 4788,2 --Sixième tablette Mosh'aru
    .isOnQuest 4788
step
    >>Reviens au hall d'entrée et ouvre la porte du Sommet du pic Rochenoire avec le |cRXP_LOOT_Sceau d'ascension|r. Passe le |cRXP_ENEMY_Pyrogarde Prophète ardent|r, puis dans la Colonie de |cRXP_ENEMY_Solakar Voluteflamme|r utilise le |cRXP_LOOT_Prototype d'Oeufilloscope|r sur un |cRXP_PICK_Œuf de la colonie|r
    .complete 4734,1 --Œuf de la colonie scanné
    .use 12286
    .isOnQuest 4734
step
    >>Dans l'arène, tue |cRXP_ENEMY_Gyth|r puis le |cRXP_ENEMY_Chef de guerre Rend Blackhand|r et ramasse sa |cRXP_LOOT_Tête|r
    .complete 4974,1 --Tête de Rend Blackhand
    .mob 10429
    .isOnQuest 4974
step
    >>Après Rend, sur le chemin de l'arène, parle à |cRXP_FRIENDLY_Awbee|r, la dragonne bleue blessée. Elle te donne son |cRXP_LOOT_Ecaille|r. |cRXP_WARN_Emplacement absent de QuestieDB, non vérifié en jeu|r
    .accept 5160 >>Accepte Le Protectorat de la matrone
    .target 10740

-- ===== Crête de la flamme : Tinkee, puis les oeufs =====
step
    .goto Burning Steppes,65.24,24.00
    >>Sors de l'instance et va voir |cRXP_FRIENDLY_Tinkee Steamboil|r à la Crête de la flamme
    .turnin 4734 >>Rends Un oeuf congelé
    .target 10267
    .isOnQuest 4734
step
    .goto Burning Steppes,65.24,24.00
    >>Parle à |cRXP_FRIENDLY_Tinkee Steamboil|r. Il te donne le |cRXP_LOOT_Module collectronique|r
    .accept 4735 >>Accepte La collecte d'oeufs
    .target 10267
    .isQuestTurnedIn 4734
step
    .goto Eastern Kingdoms,48.95,63.89,20 >>Retourne au Sommet du pic Rochenoire avec ton groupe
    .isOnQuest 4735
step
    >>Dans la Colonie, utilise le |cRXP_LOOT_Module collectronique|r sur les |cRXP_PICK_Œufs de la colonie|r pour récolter 8 |cRXP_LOOT_Oeufs de dragon|r. |cRXP_WARN_Des dragonnets peuvent éclore : tue-les|r
    .complete 4735,1 --Oeufs de dragon récoltés (8)
    .use 12287
    .isOnQuest 4735
step
    .goto Burning Steppes,65.24,24.00
    >>Sors et retourne voir |cRXP_FRIENDLY_Tinkee Steamboil|r. |cRXP_WARN_La suite, Leonid Barthalomew, se rend dans les Maleterres de l'Est : hors de ce guide|r
    .turnin 4735 >>Rends La collecte d'oeufs
    .target 10267
    .isOnQuest 4735

-- ===== Tanaris : Ironboot =====
step
    #completewith IronbootPic2
    .goto Tanaris,66.89,24.03,40 >>Rentre en Kalimdor (zeppelin pour Orgrimmar), vole à Gadgetzan puis va à Port-Vapeur
    .isOnQuest 4788
step
    #label IronbootPic2
    .goto Tanaris,66.89,24.03
    >>Parle au |cRXP_FRIENDLY_Prospecteur Ironboot|r. |cRXP_WARN_La suite (Affronter Yeh'kinya) n'est pas une quête du Pic : hors de ce guide|r
    .turnin 4788 >>Rends Les dernières tablettes
    .target 10460
    .isOnQuest 4788

-- ===== Berceau-de-l'Hiver : Haleh =====
step
    #completewith Haleh
    .goto Winterspring,54.55,51.20,40 >>Vole à Long-guet, au Berceau-de-l'Hiver, puis va au sud jusqu'à la grotte de Mazthoril. Au fond de la grotte, utilise la rune pour monter jusqu'à Haleh
    .isOnQuest 5160
step
    #label Haleh
    .goto Winterspring,54.55,51.20
    >>Parle à |cRXP_FRIENDLY_Haleh|r et donne-lui l'|cRXP_LOOT_Ecaille d'Awbee|r
    .turnin 5160 >>Rends Le Protectorat de la matrone
    .target 10929
    .isOnQuest 5160

-- ===== Orgrimmar : Thrall =====
step
    #label FinPicRochenoire
    .goto Orgrimmar,31.73,37.82
    >>Rentre à Orgrimmar et parle à |cRXP_FRIENDLY_Thrall|r. |cRXP_WARN_N'accepte pas la suite (Ce que le vent apporte) : c'est l'accès au raid d'Onyxia, hors de ce guide|r
    .turnin 4974 >>Rends Pour la Horde !
    .target 4949
    .isOnQuest 4974
]])
