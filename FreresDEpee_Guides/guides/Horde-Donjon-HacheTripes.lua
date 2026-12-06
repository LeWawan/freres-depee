if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde de Hache-tripes (Dire Maul, Féralas), toutes classes.
-- Givers : Gorlach le Hurleguerre (Orgrimmar, envoi 7492), Rabine Saturna (Reflet-de-Lune),
-- Talo Thornhoof et Sage Korolusk (camp Mojache), Azj'Tordin (pavillon de Lariss, au
-- nord-est de Mojache), Ancienne de Shen'Dralar, Capitaine Kromcrush, Kreeg le Marteleur,
-- Knot Thimblejack et le Piège cassé (instance).
-- Règle des guides de donjon : aucune quête du donjon n'est sautée, prérequis inclus.
-- Données : QuestieDB Forever (tools/questiedb.py), zone 2557 (quêtes et PNJ de l'instance,
-- sous-zones 10022 à 10027) et 493 (Reflet-de-Lune). XP de xpDB-classic.lua. Dans
-- l'instance, QuestieDB n'a pas de coordonnées : ordre des salles décrit dans le texte.
-- Lieux tirés de ForeverDungeonJournal (Dungeons.lua) : panier de tanin « on the upper level
-- beyond Knot », squelette de Telmius « beside Lorekeeper Lydros in the Athenaeum », trésor
-- « chest under the library stairs », fragment de gangrevigne près de la vigne d'Alzzin.
-- Entrées (RXP Classic-0.5.lua et Classic-Attunements.lua) : est Kalimdor 43.84,67.41, nord
-- 43.39,66.52, ouest 42.98,67.73.
-- Niveaux : attente explicite au niveau 56 avant Reflet-de-Lune (5527, 5526, 7461, 7877,
-- 7703, 5518, 1193 demandent 56) et au niveau 57 avant l'aile nord (5525, 5528, 7429).
-- Ordre des ailes : est (Pusillin donne la Clé en croissant, nécessaire pour le nord et
-- l'ouest), puis nord, puis ouest, puis retour au nord. Le Gantelet de puissance gordok (7703)
-- sort du Coffre du prince (ouest), objet de quête qu'on ne peut sans doute pas ramasser sans
-- la quête, et la quête n'est donnée que par Kromcrush après une run Tribut au nord. D'où :
-- nord (Tribut, accept), ouest (gantelet), retour dans la même instance nord pour le rendu.
-- Si l'instance nord est réinitialisée, Kromcrush redevient hostile. Knot part quand on le
-- libère (ForeverDungeonJournal) : les tenues d'ogre se rendent avant 5525.
-- Exception à la règle des kills en duo : Filet de Lethtendris (18426, 19,5 %) et Livre des
-- Incantations (18261, 36 %), taux wowheadData dilués par les joueurs sans la quête ; ce sont
-- des objets de boss, un par run. Clé des menottes gordok (18250) : 46,6 % sur les Gordok
-- Bushwacker, 13-15 % sur les gardes, ~6,5 % sur les autres ogres.
-- Prérequis inclus : 5527 Un reliquaire de pureté (Rabine Saturna à Reflet-de-Lune, Reliquaire
-- poussiéreux au village de Sudevent à Silithus), prérequis de 5526 Fragment de la Gangrevigne.
-- Répétables, en étapes non bloquantes : 5519 La tenue d'ogre gordok (deuxième tenue, avant de
-- libérer Knot) et 7429 Libérez Knot ! (run nord suivante). 1193 Un piège cassé (répétable)
-- est une étape normale. Matériaux à acheter ou fabriquer avant : 5518/5519 (étoffe runique,
-- cuir robuste, fil runique) et 1193 (Rouage en thorium, Huile glaciale).
-- Envois protégés : 7492 (Orgrimmar) n'est pris que si 7489 est encore disponible.
-- Hors guide de donjon :
--   1318 (sans donneur dans QuestieDB, doublon de 7703),
--   7483, 7484, 7485, 98685, 84555 (librams, Gardien du savoir Lydros ; 84555 sans donneur),
--   7498, 7499, 7500, 7501, 7502, 7503, 7504, 7505, 7506 (livres de classe de Shen'dralar),
--   7507, 7508, 7509 Quel'Serrar (niveau 60, chaîne d'Onyxia),
--   7463 Rafraîchissement arcanique (mage, niveau 60 requis),
--   7631 Le destrier de l'effroi de Xoroth et sa chaîne 7563, 7564, 7623, 7624, 7625, 7626,
--   7627, 7628, 7629, 7630 (monture épique de démoniste, niveau 60 requis),
--   7643/7644 (monture de paladin, races Alliance),
--   7649/7650 (niveau 60 requis) et 7651 (quête de métier Forge 300, lancée par un objet,
--   absente de la liste ForeverDungeonJournal),
--   8913, 8921, 8923, 8924, 8925, 8927, 8928, 8930, 8945, 8946, 8947, 8948, 8949, 8950,
--   8957, 8961, 8962, 8966, 8967, 8970, 8978, 8985, 8990, 9015, 9032 (chaînes du set de
--   donjon 0.5, Anthion et Valthalak, niveau 58 requis),
--   7462, 7482, 7488, 7494, 5247, 5250 (Alliance).

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 55-60 Dire Maul
#displayname [FDP] Hache-tripes (55-60)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Orgrimmar =====
step
    .goto Orgrimmar,37.68,75.16
    >>Parle à |cRXP_FRIENDLY_Gorlach le Hurleguerre|r à Orgrimmar (ou au Messager Balthazad à Undercity, au Messager Windstrider à Thunder Bluff)
    .accept 7492 >>Accepte Camp Mojache
    .target 10880
    .isQuestAvailable 7489
step
    >>Prépare les matériaux de l'aile nord (hôtel des ventes ou métiers) : 4 |cRXP_LOOT_Rouleaux d'étoffe runique|r, 8 |cRXP_LOOT_Cuirs robustes|r et 2 |cRXP_LOOT_Fils runiques|r pour la tenue d'ogre. Le |cRXP_LOOT_Fil runique|r se vend chez les marchands de fournitures
    .collect 14048,4 --Rouleau d'étoffe runique (4)
    .collect 8170,8 --Cuir robuste (8)
    .collect 14341,2 --Fil runique (2)
    .isQuestAvailable 5518
step
    >>Prépare un |cRXP_LOOT_Rouage en thorium|r et une |cRXP_LOOT_Huile glaciale|r pour le piège cassé (hôtel des ventes, ingénierie, alchimie)
    .collect 15994,1 --Rouage en thorium
    .collect 3829,1 --Huile glaciale

-- ===== Reflet-de-Lune et Silithus : reliquaire de pureté =====
step
    .xp 56 >>Monte au niveau 56, requis pour Un reliquaire de pureté et la plupart des quêtes d'Hache-tripes
step
    #completewith Rabine
    .goto Moonglade,51.69,45.10,40 >>Va à Reflet-de-Lune : vol si tu as le point de vol, sinon à pied par le tunnel des Grumegueules, au nord de Gangrebois. |cRXP_WARN_Trajet non vérifié en jeu|r
    .isQuestAvailable 5526
step
    #label Rabine
    .goto Moonglade,51.69,45.10
    >>Parle à |cRXP_FRIENDLY_Rabine Saturna|r, au village de Reflet-de-Lune
    .accept 5527 >>Accepte Un reliquaire de pureté
    .target 11801
step
    #completewith Reliquaire
    .goto Silithus,63.23,55.35,40 >>Va au village de Sudevent, à Silithus (vol vers le Fort cénarien si tu as le point de vol, sinon par le cratère d'Un'Goro)
    .isOnQuest 5527
step
    #label Reliquaire
    .goto Silithus,63.23,55.35
    >>Ouvre le |cRXP_PICK_Reliquaire poussiéreux|r dans les ruines du village de Sudevent et prends le |cRXP_LOOT_Reliquaire de pureté|r
    .complete 5527,1 --Reliquaire de pureté
    .isOnQuest 5527
step
    #completewith RabineRendu
    .goto Moonglade,51.69,45.10,40 >>Retourne à Reflet-de-Lune
    .isOnQuest 5527
step
    #label RabineRendu
    .goto Moonglade,51.69,45.10
    >>Parle à |cRXP_FRIENDLY_Rabine Saturna|r : elle te confie un |cRXP_LOOT_Reliquaire de pureté|r pour Hache-tripes
    .turnin 5527 >>Rends Un reliquaire de pureté
    .accept 5526 >>Accepte Fragment de la Gangrevigne
    .target 11801

-- ===== Camp Mojache =====
step
    #completewith Talo
    .goto Feralas,76.18,43.83,40 >>Va au camp Mojache, à l'est de Féralas (vol vers le camp Mojache)
step
    .goto Feralas,74.80,45.18
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Greul|r
    .home >>Fixe ta pierre de foyer au camp Mojache
    .target 7737
step
    .goto Feralas,76.18,43.83
    >>Parle à |cRXP_FRIENDLY_Talo Thornhoof|r
    .turnin 7492 >>Rends Camp Mojache
    .target 7776
    .isOnQuest 7492
step
    #label Talo
    .goto Feralas,76.18,43.83
    >>Parle à |cRXP_FRIENDLY_Talo Thornhoof|r
    .accept 7489 >>Accepte Le filet de Lethtendris
    .target 7776
step
    .goto Feralas,74.40,44.00
    >>Parle au |cRXP_FRIENDLY_Sage Korolusk|r
    .accept 7481 >>Accepte Légendes elfiques
    .target 14373
step
    .goto Feralas,76.91,37.35
    >>Monte au pavillon de Lariss, au nord-est du camp, et parle à |cRXP_FRIENDLY_Azj'Tordin|r
    .accept 7441 >>Accepte Pusillin et l'Ancien Azj'Tordin
    .target 14355

-- ===== Aile est =====
step
    .goto Kalimdor,43.84,67.41,20 >>Va à Hache-tripes, au centre de Féralas, et entre dans l'aile est
step
    >>Poursuis le diablotin |cRXP_ENEMY_Pusillin|r à travers l'aile est (parle-lui à chaque arrêt) jusqu'à ce qu'il se batte. Tue-le pour le |cRXP_LOOT_Livre des Incantations|r et la |cRXP_LOOT_Clé en croissant|r
    >>|cRXP_WARN_Garde la Clé en croissant : elle ouvre les ailes nord et ouest|r
    .complete 7441,1 --Livre des Incantations
    .mob 14354
    .isOnQuest 7441
step
    >>Tue |cRXP_ENEMY_Lethtendris|r, sur la terrasse après la fosse, pour le |cRXP_LOOT_Filet de Lethtendris|r
    .complete 7489,1 --Filet de Lethtendris
    .mob 14327
    .isOnQuest 7489
step
    >>Finis l'aile est : tue |cRXP_ENEMY_Alzzin le Modeleur|r, ramasse un |cRXP_PICK_Fragment de gangrevigne|r près de la vigne et scelle-le dans le |cRXP_LOOT_Reliquaire de pureté|r
    .complete 5526,1 --Reliquaire de pureté scellé
    .use 18539
    .mob 11492
    .isOnQuest 5526

-- ===== Aile nord : run Tribut =====
step
    .xp 57 >>Monte au niveau 57, requis pour Libérez Knot ! et La dégustation gordok (aile nord)
step
    .goto Kalimdor,43.39,66.52,20 >>Entre dans l'aile nord (Clé en croissant)
step
    >>Va voir |cRXP_FRIENDLY_Knot Thimblejack|r, enchaîné dans l'aile nord
    .accept 5525 >>Accepte Libérez Knot !
    .accept 5518 >>Accepte La tenue d'ogre gordok
    .target 14338
step
    #sticky
    >>Tue les ogres |cRXP_ENEMY_Gordok|r pour une |cRXP_LOOT_Clé des menottes gordok|r chacun (surtout les |cRXP_ENEMY_Gordok Bushwacker|r)
    .complete 5525,1 --Clé des menottes gordok
    .mob 14351
    .isOnQuest 5525
step
    >>Ramasse le |cRXP_LOOT_Tanin ogre|r dans le |cRXP_PICK_Panier de tanin ogre|r, à l'étage au-delà de Knot
    .complete 5518,4 --Tanin ogre
    .isOnQuest 5518
step
    >>Apporte les matériaux à |cRXP_FRIENDLY_Knot Thimblejack|r. |cRXP_WARN_Fais les tenues avant de le libérer : il s'en va ensuite|r
    .complete 5518,1 --Rouleau d'étoffe runique (4)
    .complete 5518,2 --Cuir robuste (8)
    .complete 5518,3 --Fil runique (2)
    .turnin 5518 >>Rends La tenue d'ogre gordok
    .target 14338
    .isOnQuest 5518
step
    #completewith FinHacheTripes
    >>Tenue répétable : avec un deuxième jeu de matériaux (4 rouleaux d'étoffe runique, 8 cuirs robustes, 2 fils runiques) et un autre |cRXP_LOOT_Tanin ogre|r, refais la tenue chez |cRXP_FRIENDLY_Knot Thimblejack|r avant de le libérer. |cRXP_WARN_Répétable, rien de bloquant|r
    .accept 5519 >>Accepte La tenue d'ogre gordok
    .turnin 5519 >>Rends La tenue d'ogre gordok
    .target 14338
step
    >>Dans l'aile nord, trouve le |cRXP_PICK_Piège cassé|r et répare-le avec le |cRXP_LOOT_Rouage en thorium|r et l'|cRXP_LOOT_Huile glaciale|r. |cRXP_WARN_QuestieDB n'a pas sa position|r
    .accept 1193 >>Accepte Un piège cassé
    .turnin 1193 >>Rends Un piège cassé
step
    +Run Tribut : |cRXP_WARN_ne tue ni le Garde Mol'dar, ni Kreeg le Marteleur, ni le Garde Fengus, ni le Garde Slip'kik, ni le Capitaine Kromcrush|r. Tue le |cRXP_ENEMY_Roi Gordok|r : Kromcrush et Cho'Rush deviennent amicaux. Coche pour continuer
    .mob 11501
step
    >>Parle à |cRXP_FRIENDLY_Kreeg le Marteleur|r, resté en vie pendant la run Tribut
    .accept 5528 >>Accepte La dégustation gordok
    .turnin 5528 >>Rends La dégustation gordok
    .target 14322
step
    >>Parle au |cRXP_FRIENDLY_Capitaine Kromcrush|r, près du trône
    .accept 7703 >>Accepte Affaires inachevées chez les Gordok
    .target 14325
step
    >>Retourne voir |cRXP_FRIENDLY_Knot Thimblejack|r et donne-lui la |cRXP_LOOT_Clé des menottes gordok|r. |cRXP_WARN_Pas de clé : continue, l'étape passe toute seule|r
    .turnin 5525 >>Rends Libérez Knot !
    .target 14338
    .isQuestComplete 5525
step
    #completewith FinHacheTripes
    >>|cRXP_FRIENDLY_Libérez Knot !|r est répétable : à une prochaine run de l'aile nord, donne une nouvelle |cRXP_LOOT_Clé des menottes gordok|r à |cRXP_FRIENDLY_Knot Thimblejack|r. |cRXP_WARN_Rien de bloquant|r
    .accept 7429 >>Accepte Libérez Knot !
    .turnin 7429 >>Rends Libérez Knot !
    .target 14338
step
    +Sors de l'aile nord sans la réinitialiser : tu y reviens après l'aile ouest pour Kromcrush. Coche pour continuer
    .isOnQuest 7703

-- ===== Aile ouest =====
step
    .goto Kalimdor,42.98,67.73,20 >>Entre dans l'aile ouest (Clé en croissant)
step
    >>Dans la cour, parle à l'|cRXP_FRIENDLY_Ancienne de Shen'Dralar|r
    .accept 7461 >>Accepte Folie intérieure
    .target 14358
step
    >>Tue les gardiens des 5 pylônes, puis |cRXP_ENEMY_Immol'thar|r dans sa prison. Va ensuite à l'Athenaeum et tue le |cRXP_ENEMY_Prince Tortheldrin|r
    .complete 7461,1 --Immol'thar
    .complete 7461,2 --Prince Tortheldrin
    .mob 11496
    .mob 11486
    .isOnQuest 7461
step
    >>Dans l'Athenaeum, examine le |cRXP_PICK_Squelette de Telmius Cherche-Rêve|r, à côté du |cRXP_FRIENDLY_Gardien du savoir Lydros|r
    .complete 7481,1 --Squelette de Telmius Cherche-Rêve
    .isOnQuest 7481
step
    >>Ouvre |cRXP_PICK_Le coffre du prince|r, apparu à la mort de Tortheldrin, pour le |cRXP_LOOT_Gantelet de puissance gordok|r
    .complete 7703,1 --Gantelet de puissance gordok
    .isOnQuest 7703
step
    >>Retourne voir l'|cRXP_FRIENDLY_Ancienne de Shen'Dralar|r dans la cour
    .turnin 7461 >>Rends Folie intérieure
    .target 14358
    .isQuestComplete 7461
step
    >>Parle à l'|cRXP_FRIENDLY_Ancienne de Shen'Dralar|r
    .accept 7877 >>Accepte Le trésor des Shen'dralar
    .target 14358
    .isQuestTurnedIn 7461
step
    >>Retourne à l'Athenaeum et ouvre le |cRXP_PICK_Trésor des Shen'dralar|r, sous l'escalier de la bibliothèque
    .turnin 7877 >>Rends Le trésor des Shen'dralar
    .isOnQuest 7877

-- ===== Retour à l'aile nord =====
step
    .goto Kalimdor,43.39,66.52,20 >>Retourne dans l'aile nord, la même instance
    .isQuestComplete 7703
step
    >>Parle au |cRXP_FRIENDLY_Capitaine Kromcrush|r, près du trône
    .turnin 7703 >>Rends Affaires inachevées chez les Gordok
    .target 14325
    .isQuestComplete 7703

-- ===== Rendus : camp Mojache =====
step
    .hs >>Utilise ta pierre de foyer pour le camp Mojache
step
    .goto Feralas,76.91,37.35
    >>Monte au pavillon de Lariss et parle à |cRXP_FRIENDLY_Azj'Tordin|r
    .turnin 7441 >>Rends Pusillin et l'Ancien Azj'Tordin
    .target 14355
    .isQuestComplete 7441
step
    .goto Feralas,76.18,43.83
    >>Parle à |cRXP_FRIENDLY_Talo Thornhoof|r
    .turnin 7489 >>Rends Le filet de Lethtendris
    .target 7776
    .isQuestComplete 7489
step
    .goto Feralas,74.40,44.00
    >>Parle au |cRXP_FRIENDLY_Sage Korolusk|r
    .turnin 7481 >>Rends Légendes elfiques
    .target 14373
    .isQuestComplete 7481

-- ===== Rendu : Reflet-de-Lune =====
step
    #completewith FinHacheTripes
    .goto Moonglade,51.69,45.10,40 >>Va à Reflet-de-Lune
    .isOnQuest 5526
step
    #label FinHacheTripes
    .goto Moonglade,51.69,45.10
    >>Rends le |cRXP_LOOT_Reliquaire de pureté scellé|r à |cRXP_FRIENDLY_Rabine Saturna|r
    .turnin 5526 >>Rends Fragment de la Gangrevigne
    .target 11801
    .isOnQuest 5526
]])
