if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde de Zul'Farrak (nord-ouest de Tanaris), toutes classes.
-- Givers : Mazu'kon (Mulgore), Tabetha (Marécage d'Âprefange), Bilgewhizzle, Trenton
-- Lighthammer et Tran'rek (Gadgetzan), Yeh'kinya (Port-Vapeur), Wizzle Brassbolts (Salines,
-- Mille pointes), Maître Gadrin (Sen'jin), Krazek (Baie-du-Butin). Mage : La mission de
-- Tabetha (2861) chez Deino à Orgrimmar, Un cours d'écriture (82084) chez Owen Thadd
-- (Undercity). Voleur : Fahrad (Ravenholdt).
-- Données : QuestieDB Forever (tools/questiedb.py), zones 978 (quêtes) et 1176 (mobs de
-- l'instance), ForeverDungeonJournal (Dungeons.lua, QuestUpdates.lua, QuestChains.lua).
-- XP de xpDB-classic.lua ; 96775 Tête de Zum'rah absente des deux fichiers XP (XP inconnue).
-- Taux de drop wowheadData : bâtonnet 8548 ~67 % (Sergent Bly), tiare 9234 ~61 %
-- (Velratha), carapace 9238 ~10 % (Scarabées, ~100 kills en duo), agent durcissant 9523
-- 12-20 % (trolls Sandfury, ~235 kills en duo pour 20 + 20 : souvent deux passages).
-- Itinéraire : (voleur : Ravenholdt, Pins-Argentés, Serres-Rocheuses, Ombrecroc et Monastère
-- en solo) -> Undercity -> Hinterlands (bouteille de venin) -> Moulin-de-Tarren ->
-- Hinterlands (gardes Witherbark, Qiaga et autel de Jintha'Alor) -> Moulin-de-Tarren ->
-- Baie-du-Butin -> Sen'jin -> Orgrimmar -> Mulgore -> Mur-de-Fougères (Tabetha) -> Salines
-- (Wizzle) -> Gadgetzan -> Port-Vapeur -> Féralas (Hurleurs) -> Port-Vapeur -> Zul'Farrak ->
-- pierre de foyer Gadgetzan -> Port-Vapeur -> Salines -> Tabetha -> Mazu'kon -> Sen'jin ->
-- (mage : Undercity ; voleur : Ravenholdt).
-- Dans l'instance, QuestieDB n'a pas de coordonnées : ordre des boss décrit dans le texte.
-- Entrée : Tanaris 38.69,20.20 (RXP SoD/Rogue.lua).
-- Prérequis inclus (écrits depuis QuestieDB et ForeverDungeonJournal, aucun guide de région
-- ne les contient) :
--   2770 Gahz'rilla : Gahz'rilla n'apparaît qu'au gong, avec le Marteau de Zul'Farrak. Pas de
--   quête : tuer Qiaga la Gardienne (Hinterlands 48.64,68.24) pour le Maillet sacré, puis
--   l'utiliser sur l'autel au sommet de Jintha'Alor (58.5,77.5 d'après ForeverDungeonJournal).
--   Accept et rendu chez Wizzle Brassbolts aux Salines (sans point de vol Horde).
--   2936 Le dieu-araignée : 2933 Bouteilles de venin (objet dans les Hinterlands), 2934
--   Glande à venin intacte et 2935 Consulter Maître Gadrin (Apothicaire Lydon, Moulin-de-Tarren).
--   3527 La prophétie de Mosh'aru : 3520 Esprits de Hurleurs (Yeh'kinya, Hurleurs de Féralas).
--   2864 Tran'rek : accept chez Krazek à Baie-du-Butin.
--   Mage : 82084 Un cours d'écriture (plume en Hinterlands, résine de Zukk'ash en Féralas,
--   papyrus dans l'instance ; quantités de ForeverDungeonJournal).
--   Voleur : 80411 Le talisman de Kazdor, chaîne de ForeverDungeonJournal (QuestUpdates.lua) :
--   6681 Ravenholdt, le manoir (copiée de Horde-Classe-Rogue-Ravenholdt.lua), 78261 et 78270
--   (Corne de Xelthos, Ombrecroc en solo), 78307, 78676 (Œil de Bhossca, Monastère en solo),
--   78699, 80526 Dupe-moi deux fois. Le talisman se prend en solo dans Zul'Farrak.
-- Un joueur qui a déjà fait ces chaînes passe leurs étapes (accept validé si rendue,
-- objectifs, rendus et trajets gardés par .isOnQuest ou .isQuestAvailable).
-- L'agent durcissant (3042) demande souvent deux passages : son rendu, protégé par .isOnQuest,
-- reste affiché tant que la quête est dans le journal (refaire une run puis revenir). Il tombe aussi,
-- moins souvent, sur d'autres trolls de l'instance (2 à 16 %, Ruuzlu et Ukorz compris).
-- Hors guide de donjon : 2769 Les frères Brassbolts (envoi Alliance vers 2770), 96770 La tête
-- du féticheur et 2991 Médaillon de Nekrum (Alliance).

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 44-50 Zul'Farrak
#displayname [FDP] Zul'Farrak (44-50)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Voleur : Ravenholdt (prérequis du talisman de Kazdor) =====
step << Rogue
    >>Ouvre la |cRXP_LOOT_Lettre élégante|r (par la poste, ou demandée à un maître des voleurs) pour lancer la quête
    .collect 17125,1,6681,1
    .accept 6681 >>Accepte Ravenholdt, le manoir
    .use 17126
step << Rogue
    .goto Hillsbrad Foothills,78.64,17.84
    >>Va à l'entrée cachée de Ravenholdt, au nord-est de Hillsbrad, et passe le Rite d'astuce
    .complete 6681,1 --Rite d'astuce
    .isOnQuest 6681
step << Rogue
    .goto Alterac Mountains,84.45,80.32
    >>Parle à |cRXP_FRIENDLY_Fahrad|r dans le manoir de Ravenholdt
    .turnin 6681 >>Rends Ravenholdt, le manoir
    .target 6707
    .isOnQuest 6681

-- ===== Voleur : la Corne de Xelthos (Ombrecroc, seul) =====
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Va dans la cabane près du village de Bois-du-Bûcher (Pins-Argentés) et ouvre le |cRXP_PICK_Piquet boîte morte|r
    .accept 78261 >>Accepte La Corne de Xelthos
step << Rogue
    .goto Stonetalon Mountains,58.22,51.74
    >>Va aux Serres-Rocheuses (zeppelin pour Orgrimmar) et parle à |cRXP_FRIENDLY_Veenix|r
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
    .goto Silverpine Forest,44.80,67.80,15 >>Rentre aux Pins-Argentés (zeppelin pour Undercity) et va au Donjon d'Ombrecroc. |cRXP_WARN_Travail en solo : entre seul, hors groupe|r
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

-- ===== Voleur : l'Œil de Bhossca (Monastère écarlate, seul) =====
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

-- ===== Undercity =====
step << Mage
    .goto Undercity,73.40,33.00
    >>Parle à |cRXP_FRIENDLY_Owen Thadd|r à Undercity
    .accept 82084 >>Accepte Un cours d’écriture
    .target 211022

-- ===== Hinterlands : bouteille de venin =====
step
    .goto The Hinterlands,23.54,58.80
    >>Va dans les Hinterlands (à cheval depuis Moulin-de-Tarren, entrée ouest). Ramasse une |cRXP_PICK_Bouteille de venin|r au sol, dans le camp troll Witherbark
    .accept 2933 >>Accepte Bouteilles de venin
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Retourne à Moulin-de-Tarren et parle à l'|cRXP_FRIENDLY_Apothicaire Lydon|r
    .turnin 2933 >>Rends Bouteilles de venin
    .accept 2934 >>Accepte Glande à venin intacte
    .target 2216

-- ===== Hinterlands : gardes Witherbark, chouettards, Qiaga =====
step
    .goto The Hinterlands,32.00,71.39
    >>Tue les |cRXP_ENEMY_Gardes du clan Witherbark|r pour une |cRXP_LOOT_Glande à venin intacte|r
    .complete 2934,1 --Glande à venin intacte
    .mob 2686
    .isOnQuest 2934
step << Mage
    .goto The Hinterlands,33.88,63.21
    >>Tue des |cRXP_ENEMY_Chouettards|r (vicieux, primitifs ou sauvages) pour une |cRXP_LOOT_Plume de chouettard en parfait état|r
    .collect 221359,1,82084 --Plume de chouettard en parfait état
    .mob 2927
    .mob 2928
    .mob 2929
    .isOnQuest 82084
step
    .goto The Hinterlands,48.64,68.24,15,0
    .goto The Hinterlands,58.50,77.50
    >>Monte à l'autel de Zul et tue |cRXP_ENEMY_Qiaga la Gardienne|r (élite 50) pour le |cRXP_LOOT_Maillet sacré|r (chacun du groupe peut le looter). Monte ensuite au sommet de Jintha'Alor et utilise le maillet sur l'autel : il devient le |cRXP_LOOT_Marteau de Zul'Farrak|r
    >>|cRXP_WARN_Élites 45-50 tout le long : en groupe. Un seul marteau suffit au groupe, et il sert à chaque run : si un équipier l'a déjà, passe cette étape|r
    .collect 9240,1 --Marteau de Zul'Farrak
    .use 9241
    .mob 7996
    .isQuestAvailable 2770
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Retourne à Moulin-de-Tarren et parle à l'|cRXP_FRIENDLY_Apothicaire Lydon|r
    .turnin 2934 >>Rends Glande à venin intacte
    .accept 2935 >>Accepte Consulter Maître Gadrin
    .target 2216

-- ===== Voleur : Fahrad (Ravenholdt) =====
step << Rogue
    .goto Alterac Mountains,84.45,80.32
    >>Va au manoir de Ravenholdt et parle à |cRXP_FRIENDLY_Fahrad|r. |cRXP_WARN_Niveau 45 requis : sa lettre arrive dans une capitale une fois les travaux de C faits|r
    .accept 80526 >>Accepte Dupe-moi deux fois
    .turnin 80526 >>Rends Dupe-moi deux fois
    .accept 80411 >>Accepte Le talisman de Kazdor
    .target 6707
    .isQuestTurnedIn 78699

-- ===== Baie-du-Butin : Krazek =====
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Va à Baie-du-Butin (zeppelin d'Undercity pour Grom'gol, puis vol ou route vers le sud) et parle à |cRXP_FRIENDLY_Krazek|r
    .accept 2864 >>Accepte Tran'rek
    .target 773
    .isQuestAvailable 2865

-- ===== Kalimdor : Sen'jin, Orgrimmar, Mulgore =====
step
    .goto Durotar,55.95,74.72
    >>Prends le bateau pour Cabestan et va au village de Sen'jin. Parle à |cRXP_FRIENDLY_Maître Gadrin|r
    .turnin 2935 >>Rends Consulter Maître Gadrin
    .accept 2936 >>Accepte Le dieu-araignée
    .target 3188
step << Mage
    .goto Orgrimmar,38.45,86.13
    >>Parle à |cRXP_FRIENDLY_Deino|r, maître des mages dans la Vallée de la Sagesse (ou Anastasia Hartwell à Undercity)
    .accept 2861 >>Accepte La mission de Tabetha
    .target 5885
step
    #completewith Mazukon
    .goto Mulgore,32.50,20.66,40 >>Va voir |cRXP_FRIENDLY_Mazu'kon|r au nord-ouest de Mulgore (vol vers Thunder Bluff)
    .isQuestAvailable 96775
step
    #label Mazukon
    .goto Mulgore,32.50,20.66
    >>Parle à |cRXP_FRIENDLY_Mazu'kon|r
    .accept 96775 >>Accepte Tête de Zum’rah
    .target 264074

-- ===== Marécage d'Âprefange : Tabetha =====
step
    #completewith Tabetha
    .goto Dustwallow Marsh,46.06,57.09,40 >>Va à la maison de |cRXP_FRIENDLY_Tabetha|r, au centre du Marécage d'Âprefange (vol vers Mur-de-Fougères)
    .isQuestAvailable 2846
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Parle à |cRXP_FRIENDLY_Tabetha|r
    .turnin 2861 >>Rends La mission de Tabetha
    .accept 2846 >>Accepte La tiare des abysses
    .target 6546
    .isOnQuest 2861
step
    #label Tabetha
    .goto Dustwallow Marsh,46.06,57.09
    >>Parle à |cRXP_FRIENDLY_Tabetha|r
    .accept 2846 >>Accepte La tiare des abysses
    .target 6546

-- ===== Mille pointes : Wizzle Brassbolts =====
step
    .goto Thousand Needles,78.14,77.12
    >>Va aux Salines, à l'est de Mille pointes, et parle à |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .accept 2770 >>Accepte Gahz'rilla
    .target 4453

-- ===== Gadgetzan =====
step
    #completewith ArriveeGadgetzan
    .goto Tanaris,51.60,25.44,40 >>Va à Gadgetzan, au nord de Tanaris
step
    #label ArriveeGadgetzan
    .goto Tanaris,51.60,25.44
    >>Parle à |cRXP_FRIENDLY_Bulkrek Ragefist|r
    .fp Gadgetzan >>Prends le point de vol de Gadgetzan
    .target 7824
step
    .goto Tanaris,52.51,27.91
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Fizzgrimble|r : tu reviendras ici par la pierre de foyer après l'instance
    .home >>Fixe ta pierre de foyer à Gadgetzan
    .target 7733
step
    .goto Tanaris,52.46,28.51
    >>Parle à l'|cRXP_FRIENDLY_Ingénieur en chef Bilgewhizzle|r
    .accept 2768 >>Accepte Le bâtonnet divino-matic
    .target 7407
step
    .goto Tanaris,51.41,28.75
    >>Parle à |cRXP_FRIENDLY_Trenton Lighthammer|r
    .accept 3042 >>Accepte Agent durcissant troll
    .target 7804
step
    .goto Tanaris,51.57,26.76
    >>Parle à |cRXP_FRIENDLY_Tran'rek|r
    .turnin 2864 >>Rends Tran'rek
    .target 7876
    .isOnQuest 2864
step
    .goto Tanaris,51.57,26.76
    >>Parle à |cRXP_FRIENDLY_Tran'rek|r
    .accept 2865 >>Accepte Les carapaces de Scarabées
    .target 7876

-- ===== Port-Vapeur et Féralas : Yeh'kinya =====
step
    .goto Tanaris,66.99,22.36
    >>Va à Port-Vapeur, sur la côte nord-est, et parle à |cRXP_FRIENDLY_Yeh'kinya|r. Il te donne la |cRXP_LOOT_Ronce de Yeh'kinya|r
    .accept 3520 >>Accepte Esprits de Hurleurs
    .target 8579
step
    .goto Feralas,43.07,36.94
    >>Vole vers le camp Mojache (Féralas). Tue des |cRXP_ENEMY_Hurleurs des vallées insoumis|r, utilise la |cRXP_LOOT_Ronce de Yeh'kinya|r sur leur cadavre et capture l'|cRXP_FRIENDLY_Esprit d'Hurleur|r qui apparaît
    .complete 3520,1 --Esprit d'Hurleur capturé (3)
    .use 10699
    .mob 5308
    .target 8612
    .isOnQuest 3520
step << Mage
    .goto Feralas,75.71,62.92
    >>Au sud du camp Mojache, tue les |cRXP_ENEMY_Zukk'ash|r pour 5 |cRXP_LOOT_Résines de Zukk'ash|r
    .collect 221361,5,82084 --Résine de Zukk'ash (5)
    .mob 5244
    .mob 5245
    .mob 5246
    .mob 5247
    .isOnQuest 82084
step
    .goto Tanaris,66.99,22.36
    >>Vole vers Gadgetzan et retourne voir |cRXP_FRIENDLY_Yeh'kinya|r à Port-Vapeur
    .turnin 3520 >>Rends Esprits de Hurleurs
    .accept 3527 >>Accepte La prophétie de Mosh'aru
    .target 8579

-- ===== Zul'Farrak =====
step
    #sticky
    >>Tue les trolls |cRXP_ENEMY_Sandfury|r pendant toute l'instance pour l'|cRXP_LOOT_Agent durcissant troll|r
    >>|cRXP_WARN_Farm long en duo (~235 kills) : chacun doit looter ses objets. Souvent deux passages ; rends-la seulement si elle est finie|r
    .complete 3042,1 --Agent durcissant troll (20)
    .mob 5648
    .mob 5649
    .mob 5650
    .mob 7246
    .mob 7247
    .mob 7274
    .isOnQuest 3042
step
    #sticky
    >>Tue les |cRXP_ENEMY_Scarabées|r, nombreux autour de Theka le Martyr, pour les |cRXP_LOOT_Carapaces de scarabée intactes|r
    >>|cRXP_WARN_Farm long en duo (~100 kills) : chacun doit looter ses objets|r
    .complete 2865,1 --Carapace de scarabée intacte (5)
    .mob 7269
    .isOnQuest 2865
step
    #label EntreeZF
    .goto Tanaris,38.69,20.20,20 >>Va à Zul'Farrak, au nord-ouest de Tanaris, et entre dans l'instance
step
    >>Tue |cRXP_ENEMY_Theka le Martyr|r pour la |cRXP_LOOT_Première tablette Mosh'aru|r
    .complete 3527,1 --Première tablette Mosh'aru
    .mob 7272
    .isOnQuest 3527
step
    >>Dans la salle de Theka, lis la |cRXP_PICK_Tablette de Theka|r pour apprendre le nom du dieu-araignée
    .complete 2936,1 --Nom du dieu-araignée
    .isOnQuest 2936
step
    >>Monte au cimetière, gardé par les morts-vivants, et tue le |cRXP_ENEMY_Sorcier-docteur Zum'rah|r pour la |cRXP_LOOT_Tête de Zum'rah|r
    .complete 96775,1 --Tête de Zum'rah
    .mob 7271
    .isOnQuest 96775
step << Mage
    >>Au cimetière, tue les |cRXP_ENEMY_Zombies de Zul'Farrak|r qui sortent des |cRXP_PICK_Tombes peu profondes|r pour 8 |cRXP_LOOT_Papyrus farraki|r
    .collect 221360,8,82084 --Papyrus farraki (8)
    .mob 7286
    .isOnQuest 82084
step
    >>Au bassin sacré, tue l'|cRXP_ENEMY_Hydromancienne Velratha|r pour la |cRXP_LOOT_Tiare des abysses|r
    .complete 2846,1 --Tiare des abysses
    .mob 7795
    .isOnQuest 2846
step
    >>Ramasse aussi la |cRXP_LOOT_Deuxième tablette Mosh'aru|r sur l'|cRXP_ENEMY_Hydromancienne Velratha|r
    .complete 3527,2 --Deuxième tablette Mosh'aru
    .mob 7795
    .isOnQuest 3527
step
    >>Au bassin de Gahz'rilla, utilise le |cRXP_LOOT_Marteau de Zul'Farrak|r sur le gong pour l'invoquer, puis tue |cRXP_ENEMY_Gahz'rilla|r pour son |cRXP_LOOT_Ecaille électrique|r
    .complete 2770,1 --Ecaille électrique de Gahz'rilla
    .use 9240
    .mob 7273
    .isOnQuest 2770
step
    >>Pyramide : tue le |cRXP_ENEMY_Bourreau Sandfury|r pour la |cRXP_LOOT_Clé du bourreau|r, ouvre la cage du |cRXP_FRIENDLY_Sergent Bly|r pour lancer l'événement des marches et tiens les vagues de trolls. A la fin, |cRXP_ENEMY_Bly|r et son équipe se retournent contre toi : tue-le pour le |cRXP_LOOT_Bâtonnet divino-matic|r
    .complete 2768,1 --Bâtonnet divino-matic
    .mob 7274
    .mob 7604
    .isOnQuest 2768
step
    +Termine par |cRXP_ENEMY_Chef Ukorz Scalpessable|r et |cRXP_ENEMY_Ruuzlu|r, derrière la pyramide. Finis les carapaces et l'agent durcissant avant de sortir si tu le peux. Coche pour continuer
    .mob 7267
    .mob 7797
step << Rogue
    >>|cRXP_WARN_Travail en solo : ressors, quitte le groupe et rentre seul dans Zul'Farrak.|r Trouve le |cRXP_PICK_Coffre de guerre envoûté|r et prends le |cRXP_LOOT_Talisman de Kazdor|r. |cRXP_WARN_Emplacement absent de QuestieDB|r
    .collect 217609,1,80411 --Talisman de Kazdor
    .isOnQuest 80411
step
    .hs >>Utilise ta pierre de foyer pour Gadgetzan

-- ===== Rendus : Gadgetzan et Port-Vapeur =====
step
    .goto Tanaris,52.46,28.51
    >>Parle à l'|cRXP_FRIENDLY_Ingénieur en chef Bilgewhizzle|r
    .turnin 2768 >>Rends Le bâtonnet divino-matic
    .target 7407
    .isQuestComplete 2768
step
    .goto Tanaris,51.41,28.75
    >>Parle à |cRXP_FRIENDLY_Trenton Lighthammer|r. |cRXP_WARN_Agent durcissant pas fini : refais une run de Zul'Farrak sur les trolls Furie-des-sables, puis reviens|r
    .turnin 3042 >>Rends Agent durcissant troll
    .target 7804
    .isOnQuest 3042
step
    .goto Tanaris,51.57,26.76
    >>Parle à |cRXP_FRIENDLY_Tran'rek|r
    .turnin 2865 >>Rends Les carapaces de Scarabées
    .target 7876
    .isQuestComplete 2865
step
    .goto Tanaris,66.99,22.36
    >>Va à Port-Vapeur et parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3527 >>Rends La prophétie de Mosh'aru
    .target 8579
    .isOnQuest 3527

-- ===== Rendus : Salines, Tabetha, Mazu'kon, Sen'jin =====
step
    .goto Thousand Needles,78.14,77.12
    >>Va aux Salines (Mille pointes) et parle à |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .turnin 2770 >>Rends Gahz'rilla
    .target 4453
    .isOnQuest 2770
step
    #completewith RenduTabetha
    .goto Dustwallow Marsh,46.06,57.09,40 >>Retourne chez |cRXP_FRIENDLY_Tabetha|r (vol vers Mur-de-Fougères)
    .isQuestComplete 2846
step
    #label RenduTabetha
    .goto Dustwallow Marsh,46.06,57.09
    >>Parle à |cRXP_FRIENDLY_Tabetha|r
    .turnin 2846 >>Rends La tiare des abysses
    .target 6546
    .isQuestComplete 2846
step
    #completewith RenduMazukon
    .goto Mulgore,32.50,20.66,40 >>Retourne voir |cRXP_FRIENDLY_Mazu'kon|r au nord-ouest de Mulgore (vol vers Thunder Bluff)
    .isQuestComplete 96775
step
    #label RenduMazukon
    .goto Mulgore,32.50,20.66
    >>Parle à |cRXP_FRIENDLY_Mazu'kon|r
    .turnin 96775 >>Rends Tête de Zum’rah
    .target 264074
    .isQuestComplete 96775
step
    .goto Durotar,55.95,74.72
    >>Va au village de Sen'jin et parle à |cRXP_FRIENDLY_Maître Gadrin|r
    .turnin 2936 >>Rends Le dieu-araignée
    .target 3188
    .isOnQuest 2936

-- ===== Mage : Undercity ; voleur : Ravenholdt =====
step << Mage
    .goto Undercity,73.40,33.00
    >>Prends le zeppelin pour Undercity et parle à |cRXP_FRIENDLY_Owen Thadd|r
    .turnin 82084 >>Rends Un cours d’écriture
    .target 211022
    .isOnQuest 82084
step << Rogue
    .goto Alterac Mountains,84.45,80.32
    >>Va au manoir de Ravenholdt et parle à |cRXP_FRIENDLY_Fahrad|r
    .turnin 80411 >>Rends Le talisman de Kazdor
    .target 6707
    .isOnQuest 80411
step
    #label FinZulFarrak
    +Zul'Farrak terminé. Coche pour finir le guide
]])
