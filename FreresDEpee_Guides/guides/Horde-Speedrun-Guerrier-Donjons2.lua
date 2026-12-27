if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : speedrun guerrier Armes, Horde, quêtes de région et donjons mélangés. Partie 2, 55-59.
-- Suite de Horde-Speedrun-Guerrier-Donjons1.lua (méthode et sources de l'XP dans son en-tête). Non testé en jeu.
-- Arrivée simulée vers 58,6 sans marge. Le mont Hyjal (374 650 xp de quêtes) finit le 60.
-- Itinéraire : Undercity -> Maleterres de l'Ouest -> Kargath -> Profondeurs (passage 2, empereur) -> Bas du pic
--   Rochenoire -> Maleterres de l'Est -> Scholomance -> Stratholme (deux côtés) -> Orgrimmar -> Hache-tripes -> Tanaris.
-- Butin rappelé sur les boss : choix de Horde-Classe-Warrior-Prepa60.lua.
-- Coupées :
--   Pic : 4742, 4743 (sceau de l'ascension), 4734, 4735, 4974, 5160 (Sommet, raid), 4768 (niveau 57 requis),
--   5065, 4788 (tablettes de Mosh'aru), 98325 (660 xp) ;
--   Scholomance : 964, 5514, 5802, 5804, 5511 (clé : un membre du groupe suffit), 4771 (demande 4735), 5461 à
--   5466 (Ras Murmegivre, détour par Stromgarde), 5582 (deuxième passage) ;
--   Stratholme : 5212, 5213 (échantillons à 0,6-11 %), 5463, 5464 (chaîne de Ras) ;
--   Hache-tripes : 5527, 5526 (Silithus et Reflet-de-Lune), 1193, 5519, 7429, 5528 (répétables ou sans xp) ;
--   Maleterres de l'Ouest : 5235, 5236, 5238 (fin des chaudrons, comme dans Horde-Speedrun-Guerrier.lua).
RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde Warrior
#name 55-59 Speedrun Guerrier Donjons
#displayname [FDP] Speedrun guerrier donjons, partie 2 (55-59)
#version 1
#group Guide FDP (Horde)
#subgroup Speedrun
#next 56-60 Mount Hyjal

-- ===== Undercity et la Barricade =====
step
    #completewith SPBarricade
    .goto Undercity,58.05,91.79,30 >>Depuis Long-guet, vole à Orgrimmar (passe chez ton entraîneur) et prends le zeppelin pour Undercity
    .isQuestAvailable 5961
step
    .goto Undercity,58.05,91.79
    >>Va à Undercity, dans la Chambre royale, et parle à |cRXP_FRIENDLY_Dame Sylvanas Windrunner|r
    .accept 5961 >>Accepte Le champion de la reine banshee
    .target 10181
step
    .goto Undercity,63.90,44.08
    >>À Undercity (zeppelin depuis Orgrimmar ou Grom'gol), parle au |cRXP_FRIENDLY_Messager Balthazad|r
    .accept 5094 >>Accepte Un appel aux armes : les Maleterres
    .target 10879
    .isQuestAvailable 5093
    .isQuestAvailable 5095
    .isNotOnQuest 5093
    .isNotOnQuest 5095
step
    #completewith SPBarricade
    .goto Tirisfal Glades,83.10,69.50,30 >>Sors d'Undercity et suis la route à l'est jusqu'à la Barricade
    .isQuestAvailable 5096
step
    .goto Tirisfal Glades,83.13,68.94
    >>Parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5094 >>Rends Un appel aux armes : les Maleterres
    .target 10837
    .isOnQuest 5094
step
    .goto Tirisfal Glades,83.13,68.94
    >>Parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5093 >>Rends Un appel aux armes : les Maleterres
    .target 10837
    .isOnQuest 5093
step
    .goto Tirisfal Glades,83.13,68.94
    >>Parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5095 >>Rends Un appel aux armes : les Maleterres
    .target 10837
    .isOnQuest 5095
step
    #label SPBarricade
    .goto Tirisfal Glades,83.13,68.94
    >>Parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .accept 5096 >>Accepte Diversions écarlates
    .target 10837
step
    .goto Tirisfal Glades,83.17,69.09
    >>Prends des |cRXP_LOOT_Flammes en bouteille|r dans la |cRXP_PICK_Boîte d'inflammables|r à côté de Derrington
    .collect 12814,1
step
    .goto Tirisfal Glades,83.06,71.60
    >>Parle à |cRXP_FRIENDLY_Alexi Barov|r
    .accept 5341 >>Accepte Fortune de la famille Barov
    .target 11022

-- ===== Maleterres de l'Ouest : Felstone et camp écarlate =====
step
    .goto Western Plaguelands,38.40,54.05
    >>Entre dans les Maleterres et parle à |cRXP_FRIENDLY_Janice Felstone|r, à la ferme de Felstone
    .accept 5021 >>Accepte Mieux vaut tard que jamais
    .target 10778
step
    .goto Western Plaguelands,38.73,55.24
    >>Ouvre le |cRXP_PICK_Colis de Janice|r dans l'écurie
    .turnin 5021 >>Rends Mieux vaut tard que jamais
    .accept 5023 >>Accepte Mieux vaut tard que jamais
step
    .goto Western Plaguelands,40.72,52.04
    >>Au camp avancé écarlate, au nord-est de la ferme, mets le feu à la |cRXP_PICK_Tente de commandement|r puis plante la |cRXP_LOOT_Bannière du Fléau|r
    .complete 5096,1
    .use 12807
    .mob 10605
    .mob 1831

-- ===== Barricade et Undercity =====
step
    .goto Tirisfal Glades,83.13,68.94
    >>Retourne à la Barricade et parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5096 >>Rends Diversions écarlates
    .accept 5098 >>Accepte Tout au long des tours de guet
    .accept 5228 >>Accepte Les chaudrons du Fléau
    .target 10837
step
    .goto Tirisfal Glades,83.04,71.91
    >>Parle à la |cRXP_FRIENDLY_Prêtresse des ombres Vandis|r
    .turnin 5228 >>Rends Les chaudrons du Fléau
    .accept 5229 >>Accepte Cible : le Champ de Felstone
    .target 11055
step
    .goto Undercity,69.79,43.16
    >>Retourne à Undercity par la route de l'ouest et parle au |cRXP_FRIENDLY_Surveillant royal Bauhaus|r, près du registre des guildes
    .turnin 5023 >>Rends Mieux vaut tard que jamais
    .accept 5049 >>Accepte Le blues de Jeremiah
    .target 10781
step
    .goto Undercity,67.60,44.16
    >>Parle à |cRXP_FRIENDLY_Jeremiah Payson|r, sous l'escalier
    .turnin 5049 >>Rends Le blues de Jeremiah
    .accept 5050 >>Accepte Charme porte-bonheur
    .target 8403

-- ===== Champ de Felstone =====
step
    .goto Western Plaguelands,38.40,54.05
    >>Retourne voir |cRXP_FRIENDLY_Janice Felstone|r
    .turnin 5050 >>Rends Charme porte-bonheur
    .accept 5051 >>Accepte Deux moitiés deviennent Une
    .target 10778
step
    .goto Western Plaguelands,37.60,56.30
    >>Tue les |cRXP_ENEMY_Goules jacassantes|r du champ pour l'|cRXP_LOOT_Autre demi-charme|r, puis utilise le |cRXP_LOOT_Demi-charme|r pour les assembler
    .complete 5051,1 --Charme porte-bonheur
    .use 12721
    .use 12722
    .mob 10801
step
    .goto Western Plaguelands,36.93,57.41
    >>Tue le |cRXP_ENEMY_Seigneur du Chaudron Bilegueule|r et prends sa |cRXP_LOOT_Clé|r. |cRXP_WARN_Unique : attends sa réapparition si quelqu'un l'a tué|r
    .complete 5229,1 --Clé du chaudron du Champ de Felstone
    .mob 11075
step
    .goto Western Plaguelands,37.25,56.78
    >>Ouvre le |cRXP_PICK_Chaudron du Fléau|r
    .turnin 5229 >>Rends Cible : le Champ de Felstone
    .accept 5230 >>Accepte Retour à la Barricade
step
    .goto Western Plaguelands,38.40,54.05
    >>Rends le charme à |cRXP_FRIENDLY_Janice Felstone|r
    .turnin 5051 >>Rends Deux moitiés deviennent Une
    .target 10778

-- ===== Andorhal : Chromie et les tours =====
step
    .goto Western Plaguelands,39.46,66.76
    >>Parle à |cRXP_FRIENDLY_Chromie|r, dans l'auberge d'Andorhal
    .accept 4971 >>Accepte Une question de temps
    .target 10667
step
    .goto Western Plaguelands,42.33,66.24
    >>Marque la |cRXP_PICK_Tour deux|r en te tenant dans l'entrée
    .complete 5098,2
step
    .goto Western Plaguelands,44.30,63.25
    >>Marque la |cRXP_PICK_Tour trois|r
    .complete 5098,3
step
    .goto Western Plaguelands,46.40,62.50
    >>Utilise le |cRXP_LOOT_Déplaceur temporel|r près des silos et tue les |cRXP_ENEMY_Parasites temporels|r qui sortent
    .complete 4971,1 --Parasite temporel (10)
    .use 12627
    .mob 10717
step
    .goto Western Plaguelands,46.62,71.05
    >>Marque la |cRXP_PICK_Tour quatre|r
    .complete 5098,4
step
    .goto Western Plaguelands,40.05,71.60
    >>Marque la |cRXP_PICK_Tour un|r
    .complete 5098,1
step
    .goto Western Plaguelands,39.46,66.76
    >>Retourne voir |cRXP_FRIENDLY_Chromie|r
    .turnin 4971 >>Rends Une question de temps
    .accept 4972 >>Accepte Arrêt du temps
    .target 10667
step
    .goto Western Plaguelands,42.00,69.50
    >>Ouvre les |cRXP_PICK_Petits coffrets|r dans les décombres d'Andorhal pour les |cRXP_LOOT_Montres|r
    .complete 4972,1 --Montre d'Andorhal (5)
step
    .goto Western Plaguelands,39.46,66.76
    >>Retourne voir |cRXP_FRIENDLY_Chromie|r
    .turnin 4972 >>Rends Arrêt du temps
    .target 10667

-- ===== Barricade =====
step
    .goto Tirisfal Glades,83.13,68.94
    >>Retourne à la Barricade et parle au |cRXP_FRIENDLY_Grand exécuteur Derrington|r
    .turnin 5098 >>Rends Tout au long des tours de guet
    .target 10837
step
    .goto Tirisfal Glades,83.04,71.91
    >>Parle à la |cRXP_FRIENDLY_Prêtresse des ombres Vandis|r
    .turnin 5230 >>Rends Retour à la Barricade
    .accept 5231 >>Accepte Cible : les Larmes de Dalson
    .target 11055

-- ===== Larmes de Dalson =====
step
    .goto Western Plaguelands,46.11,52.61
    >>Tue le |cRXP_ENEMY_Seigneur du Chaudron Malvinious|r et prends sa |cRXP_LOOT_Clé|r
    .complete 5231,1 --Clé du chaudron des Larmes de Dalson
    .mob 11077
step
    .goto Western Plaguelands,46.18,51.90
    >>Ouvre le |cRXP_PICK_Chaudron du Fléau|r
    .turnin 5231 >>Rends Cible : les Larmes de Dalson
    .accept 5232 >>Accepte Retour à la Barricade
step
    .goto Western Plaguelands,47.71,49.87
    >>Tue le |cRXP_ENEMY_Squelette errant|r autour de la ferme et prends la |cRXP_LOOT_Clé des toilettes|r
    .collect 12738,1
    .mob 10816
step
    .goto Western Plaguelands,48.23,49.67
    >>Ouvre les |cRXP_PICK_Toilettes|r derrière la ferme avec la clé (accepte et rends Enfermé), le |cRXP_ENEMY_Fermier Dalson|r en sort. Tue le |cRXP_ENEMY_Fermier Dalson|r et prends la |cRXP_LOOT_Clé du cabinet|r.
    .collect 12739,1
    .mob 10836
step
    .goto Western Plaguelands,47.35,49.63
    >>Ouvre le |cRXP_PICK_Cabinet verrouillé|r à l'étage de la ferme
    .accept 5060 >>Accepte Enfermé
    .turnin 5060 >>Rends Enfermé

-- ===== Nord : Kirsta Deepshadow =====
step
    .goto Western Plaguelands,51.92,28.06
    >>Monte au nord et parle à |cRXP_FRIENDLY_Kirsta Deepshadow|r, sur la colline à l'est de l'Âtreval
    .accept 6004 >>Accepte Un travail inachevé
    .target 11610
step
    .goto Western Plaguelands,51.70,44.40
    >>Au sud de la scierie de la Pinède, tue 2 |cRXP_ENEMY_Médecins|r et 2 |cRXP_ENEMY_Chasseresses écarlates|r
    .complete 6004,1 --Médecin écarlate (2)
    .complete 6004,2 --Chasseresse écarlate (2)
    .mob 10605
    .mob 1831
step
    .goto Western Plaguelands,52.80,37.50
    >>À la scierie de la Pinède, tue 2 |cRXP_ENEMY_Mages|r et 2 |cRXP_ENEMY_Chevaliers écarlates|r
    .complete 6004,3 --Mage écarlate (2)
    .complete 6004,4 --Chevalier écarlate (2)
    .mob 1826
    .mob 1833
step
    .goto Western Plaguelands,51.92,28.06
    >>Retourne voir |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .turnin 6004 >>Rends Un travail inachevé
    .accept 6023 >>Accepte Un travail inachevé
    .target 11610
step
    .goto Western Plaguelands,57.83,36.10
    >>Tue le |cRXP_ENEMY_Veneur Radley|r, à l'est de la scierie
    .complete 6023,1 --Veneur Radley
    .mob 11613
step
    .goto Western Plaguelands,55.15,23.62
    >>Tue le |cRXP_ENEMY_Cavalier Durgen|r, en haut de la tour de Mardenholde
    .complete 6023,2 --Cavalier Durgen
    .mob 11611
step
    .goto Western Plaguelands,51.92,28.06
    >>Retourne voir |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .turnin 6023 >>Rends Un travail inachevé
    .target 11610
step
    .goto Western Plaguelands,51.92,28.06
    >>Parle à |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .accept 6025 >>Accepte Un travail inachevé
    .target 11610
    .xp <55,1
step
    .goto Western Plaguelands,45.81,18.25
    >>Entre dans l'Âtreval et monte sur un point haut pour observer la ville. |cRXP_WARN_Écarlates de niveau 58 à 60 : évite les groupes|r
    .complete 6025,1
    .isOnQuest 6025
step
    .goto Western Plaguelands,51.92,28.06
    >>Retourne voir |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .turnin 6025 >>Rends Un travail inachevé
    .target 11610
    .isQuestComplete 6025

-- ===== Barricade, puis Repaire putride =====
step
    .goto Tirisfal Glades,83.04,71.91
    >>Retourne à la Barricade et parle à la |cRXP_FRIENDLY_Prêtresse des ombres Vandis|r
    .turnin 5232 >>Rends Retour à la Barricade
    .accept 5233 >>Accepte Cible : le Repaire putride
    .target 11055
step
    .goto Western Plaguelands,53.73,64.66
    >>Parle à |cRXP_FRIENDLY_Mulgris Deepriver|r, au Repaire putride
    .accept 4984 >>Accepte La faune et la flore souffrent aussi
    .target 10739
step
    .goto Western Plaguelands,52.88,66.08
    >>Tue le |cRXP_ENEMY_Seigneur du Chaudron Razarch|r et prends sa |cRXP_LOOT_Clé|r
    .complete 5233,1 --Clé du chaudron du Repaire putride
    .mob 11076
step
    .goto Western Plaguelands,53.02,65.61
    >>Ouvre le |cRXP_PICK_Chaudron du Fléau|r
    .turnin 5233 >>Rends Cible : le Repaire putride
    .accept 5234 >>Accepte Retour à la Barricade
step
    .goto Western Plaguelands,47.00,59.50
    >>Tue les |cRXP_ENEMY_Loups malades|r à l'ouest, entre le Repaire et Andorhal. S'il en manque, remonte vers le nord (46,46), où ils sont plus nombreux
    .complete 4984,1 --Loup malade (8)
    .mob 1817
step
    .goto Western Plaguelands,53.73,64.66
    >>Retourne voir |cRXP_FRIENDLY_Mulgris Deepriver|r
    .turnin 4984 >>Rends La faune et la flore souffrent aussi
    .accept 4985 >>Accepte La faune et la flore en souffrent aussi
    .target 10739
step
    .goto Western Plaguelands,55.80,60.50
    >>Tue les |cRXP_ENEMY_Grizzlys malades|r autour du Repaire
    .complete 4985,1 --Grizzly malade (8)
    .mob 1816
step
    .goto Western Plaguelands,53.73,64.66
    >>Retourne voir |cRXP_FRIENDLY_Mulgris Deepriver|r
    .turnin 4985 >>Rends La faune et la flore en souffrent aussi
    .target 10739
step
    .goto Tirisfal Glades,83.04,71.91
    >>Retourne à la Barricade et parle à la |cRXP_FRIENDLY_Prêtresse des ombres Vandis|r
    .turnin 5234 >>Rends Retour à la Barricade
    .target 11055

-- ===== Kargath : prises =====
step
    #completewith Kargath2
    .goto Badlands,3.99,44.78,40 >>Va à Kargath, à l'ouest des Terres ingrates (pierre de foyer, sinon vol depuis Undercity)
    .isQuestAvailable 4941
step
    #label Kargath2
    .goto Badlands,2.82,45.86
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Shul'kar|r : chaque passage se termine par la pierre de foyer
    .home >>Fixe ta pierre de foyer à Kargath
    .target 9356
    .isQuestAvailable 4941
step
    .goto Badlands,3.94,46.73
    >>Lis l'affiche |cRXP_PICK_TUER A VUE|r
    .accept 4082 >>Accepte TUER A VUE : Officiers de haut rang Sombrefer
    .isQuestTurnedIn 4081

-- ===== Profondeurs de Rochenoire : deuxième passage, jusqu'à l'empereur =====
step
    #completewith BRDEntreeBRD2
    .goto Searing Gorge,34.84,30.87,40 >>Vole vers la Halte du Thorium
    .isOnQuest 4003
step
    #label BRDEntreeBRD2
    .goto Searing Gorge,34.80,83.80,20 >>Entre à nouveau dans les Profondeurs de Rochenoire. |cRXP_WARN_Groupe de 5 conseillé|r
    .isOnQuest 4003
    >>|cRXP_WARN_Pas de groupe après 15 min de recherche ? Passe les étapes de l'instance et continue la route, les rendus se sautent tout seuls|r
step
    #sticky
    >>Tue les |cRXP_ENEMY_Médecins|r, |cRXP_ENEMY_Soldats|r et |cRXP_ENEMY_Officiers Ragenclume|r après l'Anneau de la Loi, sur la route d'Ombreforge
    .complete 4082,1 --Médecin Ragenclume (10)
    .complete 4082,2 --Soldat Ragenclume (10)
    .complete 4082,3 --Officier Ragenclume (10)
    .mob 8894
    .mob 8893
    .mob 8895
    .isOnQuest 4082
step
    #sticky
    >>Garde les |cRXP_LOOT_Clés du coffret à relique|r des nains Ragenclume (~1 sur 8). Avec 12 clés, ouvre les 12 |cRXP_PICK_Coffrets à relique|r de la chambre forte (The Vault), près du bloc de détention : la |cRXP_ENEMY_Sentinelle Doomgrip|r et ses golems apparaissent. Tue-les puis ouvre le |cRXP_PICK_Coffre-fort secret|r
    >>|cRXP_WARN_~95 nains pour les 12 clés : finis au deuxième passage (partie 2)|r
    .complete 4123,1 --Le Coeur de la montagne
    .mob 9476
    .isOnQuest 4123
step
    >>Continue vers l'Enclume noire (Black Anvil) et tue |cRXP_ENEMY_Fineous Darkvire|r, qui patrouille devant la salle d'Incendius, pour |cRXP_LOOT_Souillefer|r
    .complete 3802,1 --Souillefer
    .mob 9056
    .isOnQuest 3802
step
    >>Si tu ne l'as pas eu au premier passage : |cRXP_ENEMY_Seigneur Incendius|r et la |cRXP_LOOT_Tablette de Kurniya|r
    .complete 3907,1 --Seigneur Incendius
    .complete 3907,2 --Tablette de Kurniya
    .mob 9017
    .isOnQuest 3907
step
    >>Si tu ne l'as pas eue : tue |cRXP_ENEMY_Bael'Gar|r et utilise le |cRXP_LOOT_Cuir de dragon noir altéré|r sur son corps
    .complete 4024,1 --Essence féerique enchâssée
    .use 11231
    .mob 9016
    .isOnQuest 4024
step
    >>Retourne au-dessus de l'Anneau de la Loi et pose Souillefer sur le |cRXP_PICK_Monument de Franclorn Forgewright|r. Tu reçois la |cRXP_LOOT_Clé d'Ombreforge|r
    .turnin 3802 >>Rends Héritage Sombrefer
    .isQuestComplete 3802
step
    >>Si elle manque encore : |cRXP_LOOT_Recette perdue de la Thunderbrew|r sur |cRXP_ENEMY_Hurley Blackbreath|r au Grim Guzzler
    .complete 4134,1 --Recette perdue de la Thunderbrew
    .mob 9537
    .mob 9541
    .isOnQuest 4134
step
    >>Tue |cRXP_ENEMY_Ribbly Screwspigot|r au Grim Guzzler pour sa |cRXP_LOOT_Tête|r
    .complete 4136,1 --Tête de Ribbly
    .mob 9543
    .isOnQuest 4136
step
    >>Ouvre la serrure d'Ombreforge avec la clé, passe le Grim Guzzler et allume les deux braseros du Lycée (Lyceum). Tue |cRXP_ENEMY_Magmus|r devant la salle du trône
    +Magmus est mort. Coche pour continuer
    .isOnQuest 4003
step
    >>Tue l'|cRXP_ENEMY_Empereur Dagran Thaurissan|r. |cRXP_WARN_Ne tue pas la Princesse Moira, même si elle soigne l'empereur : il faut lui parler ensuite|r
    .complete 4003,1 --Empereur Dagran Thaurissan
    .mob 9019
    .isOnQuest 4003
step
    >>Parle à la |cRXP_FRIENDLY_Princesse Moira Bronzebeard|r
    .turnin 4003 >>Rends Un sauvetage royal
    .accept 4004 >>Accepte La Princesse sauvée ?
    .target 8929
    .isQuestComplete 4003
step
    >>Parle à la |cRXP_FRIENDLY_Princesse Moira Bronzebeard|r
    .accept 4004 >>Accepte La Princesse sauvée ?
    .target 8929
    .isQuestTurnedIn 4003
step
    #label BRDFinBRD2
    .hs >>Sors et utilise ta pierre de foyer pour Kargath
    .isOnQuest 4004

-- ===== Kargath : rendus et prises du Pic =====
step
    .goto Badlands,3.33,48.26
    >>Parle à |cRXP_FRIENDLY_Thunderheart|r
    .turnin 3907 >>Rends Discordance des flammes
    .target 9084
    .isQuestComplete 3907
step
    .goto Badlands,2.90,47.76
    >>Parle à l'|cRXP_FRIENDLY_Ombremage Vivian Lagrave|r
    .turnin 4134 >>Rends La recette perdue de Thunderbrew
    .target 9078
    .isQuestComplete 4134
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .turnin 4082 >>Rends TUER A VUE : Officiers de haut rang Sombrefer
    .target 9077
    .isQuestComplete 4082
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .accept 4903 >>Accepte Ordre du chef de guerre
    .target 9077
    .xp <55,1
step
    .goto Badlands,5.96,47.73
    >>Parle à |cRXP_FRIENDLY_Galamav le Tireur d'élite|r
    .accept 4724 >>Accepte La maîtresse de meute
    .target 9081
    .xp <55,1
step
    .goto Badlands,5.88,47.63
    >>Parle à |cRXP_FRIENDLY_Lexlort|r
    .accept 4981 >>Accepte Agent Bijou
    .target 9080
    .xp <55,1

-- ===== Crête de la flamme : rendus et prises du Pic =====
step
    #completewith BRDRenduCrete
    .goto Burning Steppes,65.69,24.22,40 >>Vole vers la Crête de la flamme
    .isQuestAvailable 4866
step
    #label BRDRenduCrete
    .goto Burning Steppes,65.15,23.91
    >>Parle à |cRXP_FRIENDLY_Maxwort Uberglint|r.
    .turnin 4123 >>Rends Le Coeur de la montagne
    .target 9536
    .isQuestComplete 4123
step
    .goto Burning Steppes,66.06,21.95
    >>Parle à |cRXP_FRIENDLY_Yuka Screwspigot|r
    .turnin 4136 >>Rends Ribbly Screwspigot
    .target 9544
    .isQuestComplete 4136
step
    .goto Burning Steppes,65.24,24.00
    >>Parle à |cRXP_FRIENDLY_Tinkee Steamboil|r. |cRXP_WARN_N'accepte pas Un oeuf congelé : il demande un raid au Sommet du pic|r
    .turnin 4810 >>Rends Retourner voir Tinkee
    .target 10267
    .isOnQuest 4810
step
    #label PICKibler
    .goto Burning Steppes,65.89,21.92
    >>Parle à |cRXP_FRIENDLY_Kibler|r. Il te donne une |cRXP_LOOT_Cage de jeune worg vide|r
    .accept 4729 >>Accepte Les animaux exotiques de Kibler
    .accept 4862 >>Accepte Mauvais
    .target 10260
    .xp <55,1
step
    .goto Burning Steppes,65.01,23.76
    >>Parle à |cRXP_FRIENDLY_John le Loqueteux|r
    .accept 4866 >>Accepte Le lait matriarcal
    .target 9563
    .xp <55,1

-- ===== Bas du pic Rochenoire =====
step
    #sticky
    >>Ramasse les |cRXP_PICK_Documents discrets|r : ils apparaissent au hasard près d'un des boss (Omokk, Voone ou Wyrmthalak). |cRXP_WARN_Absents de cette run : refais-la plus tard, le rendu reste proposé|r
    .complete 4903,4 --Importants documents de Rochenoire
    .isOnQuest 4903
step
    #label PICEntreePic
    .goto Eastern Kingdoms,48.95,63.89,20 >>Va au Mont Rochenoire (au nord des Steppes ardentes), monte jusqu'à l'entrée du Pic Rochenoire et entre dans l'instance avec ton groupe
    .isOnQuest 4903
    >>|cRXP_WARN_Pas de groupe après 15 min de recherche ? Passe les étapes de l'instance et continue la route, les rendus se sautent tout seuls|r
step
    >>Traverse les orcs |cRXP_ENEMY_Pierre-du-pic|r jusqu'à la cité de Hordemar. Trouve |cRXP_FRIENDLY_Bijou|r, la gnome cachée au début de la cité
    .turnin 4981 >>Rends Agent Bijou
    .accept 4982 >>Accepte Les effets de Bijou
    .target 10257
    .isOnQuest 4981
step
    >>Traverse les orcs |cRXP_ENEMY_Pierre-du-pic|r jusqu'à la cité de Hordemar. Trouve |cRXP_FRIENDLY_Bijou|r, la gnome cachée au début de la cité
    .accept 4982 >>Accepte Les effets de Bijou
    .target 10257
    .isQuestTurnedIn 4981
step
    >>Descends à l'étage du bas de la cité et ramasse les |cRXP_PICK_Affaires de Bijou|r
    .complete 4982,1 --Affaires de Bijou
    .isOnQuest 4982
step
    >>Retourne voir |cRXP_FRIENDLY_Bijou|r
    .turnin 4982 >>Rends Les effets de Bijou
    .accept 4983 >>Accepte Rapport de reconnaissance de Bijou
    .target 10257
    .isQuestComplete 4982
step
    >>Retourne voir |cRXP_FRIENDLY_Bijou|r
    .accept 4983 >>Accepte Rapport de reconnaissance de Bijou
    .target 10257
    .isQuestTurnedIn 4982
step
    >>Parle à |cRXP_FRIENDLY_Warosh|r, troll amical près du territoire des |cRXP_ENEMY_Smolderthorn|r, puis lis le |cRXP_LOOT_Parchemin de Warosh|r. |cRXP_WARN_Emplacement non vérifié en jeu|r
    .accept 4867 >>Accepte Urok Hurleruine
    .target 10799
    .isOnQuest 4903
step
    >>Tue le |cRXP_ENEMY_Maître de guerre Voone|r, chef des trolls Smolderthorn
    .complete 4903,3 --Maître de guerre Voone
    .mob 9237
    .isOnQuest 4903
step
    >>Passe dans les tunnels des araignées et ramasse les |cRXP_PICK_Oeufs d'araignée du pic|r. |cRXP_WARN_15 oeufs par joueur : partagez les nids avec le groupe|r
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
    >>Assemble la tête et la pique au |cRXP_PICK_Tribut d'Urok|r : des vagues d'ogres arrivent, puis |cRXP_ENEMY_Urok Hurleruine|r (élite). Ramasse le |cRXP_LOOT_Mojo de Warosh|r
    .complete 4867,1 --Mojo de Warosh
    .mob 10584
    .isOnQuest 4867
step
    >>Retourne voir |cRXP_FRIENDLY_Warosh|r
    .turnin 4867 >>Rends Urok Hurleruine
    .target 10799
    .isQuestComplete 4867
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
    >>Butin utile : |cRXP_LOOT_Coeur de Wyrmthalak|r (bijou)

-- ===== Pic Rochenoire : rendus =====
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
    .isQuestComplete 4862
step
    #completewith BRDRenduCyrus
    .goto Burning Steppes,95.09,31.56,40 >>Va voir |cRXP_FRIENDLY_Cyrus Therepentous|r, tout à l'est
    .isQuestComplete 4024
step
    #label BRDRenduCyrus
    .goto Burning Steppes,95.09,31.56
    >>Parle à |cRXP_FRIENDLY_Cyrus Therepentous|r
    .turnin 4024 >>Rends Un goût de flammes
    .target 9459
    .isQuestComplete 4024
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
    .isQuestComplete 4724
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .turnin 4903 >>Rends Ordre du chef de guerre
    .accept 4941 >>Accepte Sagesse d'Eitrigg
    .target 9077
    .isQuestComplete 4903
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .accept 4941 >>Accepte Sagesse d'Eitrigg
    .target 9077
    .isQuestTurnedIn 4903
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .accept 4941 >>Accepte Sagesse d'Eitrigg
    .target 9077
    .isQuestTurnedIn 4903

-- ===== Maleterres de l'Est : Tirion et Terreval =====
step
    #completewith EPArriveeTirion
    .goto Western Plaguelands,53.73,64.66,40 >>Vole de Kargath à Undercity, passe la Barricade et traverse les Maleterres de l'Ouest vers l'est
    .isQuestAvailable 5542
step
    #completewith EPArriveeTirion
    .goto Eastern Plaguelands,5.20,35.60,30 >>Depuis les Maleterres de l'Ouest, passe la rivière Thondroril : la maison de Tirion est juste à l'est du pont
    .isQuestAvailable 5542
step
    #label EPArriveeTirion
    .goto Eastern Plaguelands,5.20,35.60
    >>Parle à |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5542 >>Accepte Chiens-démons
    .accept 5543 >>Accepte Ciel couleur de sang
    .accept 5544 >>Accepte Larve putride
    .target 1855
step
    #completewith EPTirionRendu
    >>Tue les |cRXP_ENEMY_Larves putrides|r et les |cRXP_ENEMY_Dévoreurs putrides|r croisés en route pour leur |cRXP_LOOT_Chair|r. |cRXP_WARN_~44 kills|r
    .complete 5544,1 --Chair de Ver putride (15)
    .mob 8603
    .mob 8605
step
    .goto Eastern Plaguelands,11.40,26.40
    >>Parle à |cRXP_FRIENDLY_Augustus le Touché|r, à Terreval au nord
    .accept 6164 >>Accepte Le livre de compte d'Augustus
    .target 12384
step
    .goto Eastern Plaguelands,14.00,24.20
    >>Ramasse le |cRXP_PICK_Livre de compte d'Augustus|r dans la maison
    .complete 6164,1 --Livre de compte d'Augustus
step
    .goto Eastern Plaguelands,11.40,26.40
    >>Retourne voir |cRXP_FRIENDLY_Augustus le Touché|r
    .turnin 6164 >>Rends Le livre de compte d'Augustus
    .target 12384

-- ===== Maleterres de l'Est : Nathanos et Darrowshire =====
step
    .goto Eastern Plaguelands,15.00,58.00
    >>Au sud de la maison de Tirion, tue les |cRXP_ENEMY_Chiens pestiférés chétifs|r et les |cRXP_ENEMY_Chauves-souris pestiférées|r
    .complete 5542,1 --Chien pestiféré chétif (20)
    .complete 5543,1 --Chauve-souris pestiférée (30)
    .mob 8596
    .mob 8600
    .mob 8603
step
    .goto Eastern Plaguelands,22.20,63.50
    >>Parle à |cRXP_FRIENDLY_Nathanos le Flétrisseur|r à la ferme de Marris
    .turnin 5961 >>Rends Le champion de la reine banshee
    .target 11878
    .isOnQuest 5961
step
    .goto Eastern Plaguelands,22.20,63.50
    >>Parle à |cRXP_FRIENDLY_Nathanos le Flétrisseur|r
    .accept 6022 >>Accepte Tuer utile
    .accept 6042 >>Accepte Les petits soucis de la non-vie
    .accept 6133 >>Accepte L'ordre du seigneur forestier
    .target 11878
step
    .goto Eastern Plaguelands,22.90,73.00
    >>Lis le |cRXP_PICK_Parchemin déchiré|r près de l'entrée de la Basse-crypte
    .accept 6024 >>Accepte L'appel d'Hameya
step
    .goto Eastern Plaguelands,31.10,78.00
    >>Parle à |cRXP_FRIENDLY_Pamela Redpath|r à Darrowshire
    .turnin 5142 >>Rends La petite Pamela
    .target 10926
    .isOnQuest 5142
step
    .goto Eastern Plaguelands,31.10,78.00
    >>Parle à |cRXP_FRIENDLY_Pamela Redpath|r
    .turnin 5601 >>Rends Pamela, ma sœur
    .target 10926
    .isOnQuest 5601
step
    .goto Eastern Plaguelands,31.10,78.00
    >>Parle à |cRXP_FRIENDLY_Pamela Redpath|r
    .accept 5149 >>Accepte Poupée de Pamela
    .target 10926
step
    .goto Eastern Plaguelands,33.50,78.50
    >>Fouille les maisons de Darrowshire : ramasse la |cRXP_PICK_Tête|r, le |cRXP_PICK_Flanc gauche|r et le |cRXP_PICK_Flanc droit|r de la poupée, puis assemble-les
    .complete 5149,1 --Poupée de Pamela
step
    .goto Eastern Plaguelands,31.10,78.00
    >>Retourne voir |cRXP_FRIENDLY_Pamela Redpath|r
    .turnin 5149 >>Rends Poupée de Pamela
    .accept 5241 >>Accepte Oncle Carlin
    .target 10926

-- ===== Chapelle de l'Espoir de Lumière =====
step
    #completewith EPArriveeChapelle
    .goto Eastern Plaguelands,70.50,47.50,40 >>Prends la route de l'est jusqu'à la chapelle de l'Espoir de Lumière
    .isQuestAvailable 5211
step
    #label EPArriveeChapelle
    .goto Eastern Plaguelands,70.50,47.50
    >>Parle à |cRXP_FRIENDLY_Georgia|r
    .fp Light's Hope >>Prends le point de vol de la chapelle de l'Espoir de Lumière
    .target 12636
step
    .goto Eastern Plaguelands,71.70,50.00
    >>Parle à |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5241 >>Rends Oncle Carlin
    .accept 5211 >>Accepte Défenseurs de Darrowshire
    .target 11063
step
    .goto Eastern Plaguelands,71.70,50.00
    >>Parle à |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5210 >>Rends Frère Carlin
    .target 11063
    .isOnQuest 5210
step
    .goto Eastern Plaguelands,71.70,50.00
    >>Parle à |cRXP_FRIENDLY_Carlin Redpath|r
    .accept 5181 >>Accepte Vilains de Darrowshire
    .target 11063
    .isQuestTurnedIn 5210
step
    .goto Eastern Plaguelands,69.90,53.70
    >>Parle au |cRXP_FRIENDLY_Conservateur Alen|r, au sud de la chapelle
    .accept 6021 >>Accepte Zaeldarr le Banni
    .accept 5281 >>Accepte Âmes tourmentées
    .target 11038
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Parle à |cRXP_FRIENDLY_Betina Bigglezink|r
    .accept 5529 >>Accepte Portée contaminée
    .target 11035
step
    #completewith EPCarlinRendu
    >>Tue les |cRXP_ENEMY_Goules cannibales|r et |cRXP_ENEMY_Goules bredouillantes|r et parle aux |cRXP_FRIENDLY_Esprits de Darrowshire|r qui apparaissent.
    .complete 5211,1 --Esprit de Darrowshire libéré (15)
    .mob 8530
    .mob 8531

-- ===== Croisée de Corin et nord =====
step
    .goto Eastern Plaguelands,46.90,55.40
    >>Ramasse l'|cRXP_PICK_Epée brisée de Marduk|r
    .complete 5181,2 --Epée brisée de Marduk
    .isOnQuest 5181
step
    .goto Eastern Plaguelands,52.50,57.50
    >>À la Croisée de Corin, tue les |cRXP_ENEMY_Magiciens noirs|r, |cRXP_ENEMY_Goules bredouillantes|r et |cRXP_ENEMY_Serviteurs invisibles|r pour 7 |cRXP_LOOT_Pourritures vivantes|r, puis utilise le |cRXP_LOOT_Mortier et pilon|r. |cRXP_WARN_La pourriture disparaît après 10 minutes : enchaîne les kills (~28)|r
    .complete 6022,1 --Pourriture coagulée
    .use 15454
    .mob 8526
    .mob 8531
    .mob 8538
step
    .goto Eastern Plaguelands,50.00,48.00
    >>Tue les |cRXP_ENEMY_Chiens pestiférés|r et les |cRXP_ENEMY_Chauves-souris pestiférées nuisibles|r au centre de la zone
    .complete 5542,2 --Chien pestiféré (5)
    .complete 6042,1 --Chauve-souris pestiférée nuisible (20)
    .mob 8597
    .mob 8601
    .mob 8603
step
    .goto Eastern Plaguelands,44.30,41.20
    >>Ramasse le |cRXP_PICK_Crâne d'Horgus|r
    .complete 5181,1 --Crâne d'Horgus
    .isOnQuest 5181
step
    .goto Eastern Plaguelands,62.00,11.10
    >>Au nord-est, tue l'|cRXP_ENEMY_Infiltrateur Hameya|r et prends sa |cRXP_LOOT_Clé|r
    .complete 6024,1 --Clé d'Hameya
    .mob 12248
    .unitscan 12248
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
step
    .goto Eastern Plaguelands,45.00,27.00
    >>Tue les |cRXP_ENEMY_Chiens pestiférés frénétiques|r et les |cRXP_ENEMY_Chauves-souris pestiférées monstrueuses|r
    .complete 5542,3 --Chien pestiféré frénétique (5)
    .complete 6042,2 --Chauve-souris pestiférée monstrueuse (10)
    .mob 8598
    .mob 8602
    .mob 8605

-- ===== Terreval et Tirion =====
step
    .goto Eastern Plaguelands,11.40,26.60
    >>Traverse le bois de la Peste (|cRXP_ENEMY_Goules cannibales|r pour les esprits) jusqu'à Terreval et parle à |cRXP_FRIENDLY_Egan|r
    .turnin 5281 >>Rends Âmes tourmentées
    .target 11140
step
    #label EPTirionRendu
    .goto Eastern Plaguelands,5.20,35.60
    >>Retourne voir |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5542 >>Rends Chiens-démons
    .turnin 5543 >>Rends Ciel couleur de sang
    .turnin 5544 >>Rends Larve putride
    .accept 5742 >>Accepte Rédemption
    .target 1855
step
    .goto Eastern Plaguelands,5.20,35.60
    >>Écoute l'histoire de |cRXP_FRIENDLY_Tirion Fordring|r
    .complete 5742,1
    .target 1855
step
    .goto Eastern Plaguelands,5.20,35.60
    >>Parle à |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5742 >>Rends Rédemption
    .accept 5781 >>Accepte Aux mémoires perdues
    .target 1855

-- ===== Basse-crypte et Nathanos =====
step
    .goto Eastern Plaguelands,23.90,74.20
    >>À la Basse-crypte, tue |cRXP_ENEMY_Mercutio Filthgorger|r pour le |cRXP_LOOT_Marteau de Taelan|r et |cRXP_ENEMY_Zaeldarr le Banni|r pour sa |cRXP_LOOT_Tête|r
    .complete 5781,1 --Marteau de Taelan
    .complete 6021,1 --Tête de Zaeldarr
    .mob 11886
    .mob 12250
step
    .goto Eastern Plaguelands,23.60,73.80
    >>Utilise la clé d'Hameya sur le |cRXP_PICK_Monticule de poussière|r derrière la Basse-crypte
    .turnin 6024 >>Rends L'appel d'Hameya
step
    .goto Eastern Plaguelands,22.20,63.50
    >>Retourne voir |cRXP_FRIENDLY_Nathanos le Flétrisseur|r
    .turnin 6022 >>Rends Tuer utile
    .turnin 6042 >>Rends Les petits soucis de la non-vie
    .turnin 6133 >>Rends L'ordre du seigneur forestier
    .target 11878
step
    .goto Eastern Plaguelands,22.20,63.50
    >>Parle à |cRXP_FRIENDLY_Nathanos le Flétrisseur|r. |cRXP_WARN_Deux élites (60 et 61), à faire à deux ou plus : passe-les si tu es seul|r
    .accept 6135 >>Accepte Crépuscaile, oh comme je te hais !
    .accept 6136 >>Accepte Le corpulent
    .target 11878
    .xp <56,1
step
    .goto Eastern Plaguelands,26.10,59.00
    >>Tue |cRXP_ENEMY_Crépuscaile|r au nord de la ferme et prends sa |cRXP_LOOT_Fourrure|r. |cRXP_WARN_Élite 60 : à deux ou plus, sinon passe|r
    .complete 6135,1 --Touffe de fourrure de Crépuscaile
    .mob 11897
    .unitscan 11897
    .isOnQuest 6135
step
    .goto Eastern Plaguelands,22.20,63.50
    >>Retourne voir |cRXP_FRIENDLY_Nathanos le Flétrisseur|r
    .turnin 6135 >>Rends Crépuscaile, oh comme je te hais !
    .target 11878
    .isQuestComplete 6135
step
    .goto Eastern Plaguelands,5.20,35.60
    >>Retourne voir |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5781 >>Rends Aux mémoires perdues
    .accept 5845 >>Accepte De l'honneur perdu
    .target 1855

-- ===== Bourg-du-Nord et chapelle =====
step
    .goto Eastern Plaguelands,47.70,24.90
    >>Tue |cRXP_ENEMY_Creusechair|r. |cRXP_WARN_Élite 61 : à deux ou plus, sinon passe|r
    .complete 6136,1 --Creusechair
    .mob 11896
    .unitscan 11896
    .isOnQuest 6136
step
    .goto Eastern Plaguelands,62.50,26.80
    >>À Bourg-du-Nord, ramasse le |cRXP_PICK_Symbole de l'honneur perdu|r
    .complete 5845,1 --Symbole de l'honneur perdu
step
    #label EPCarlinRendu
    .goto Eastern Plaguelands,71.70,50.00
    >>Retourne à la chapelle et parle à |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5211 >>Rends Défenseurs de Darrowshire
    .turnin -5181 >>Rends Vilains de Darrowshire
    .target 11063
step
    .goto Eastern Plaguelands,69.90,53.70
    >>Parle au |cRXP_FRIENDLY_Conservateur Alen|r
    .turnin 6021 >>Rends Zaeldarr le Banni
    .target 11038

-- ===== Retour à l'ouest =====
step
    .goto Eastern Plaguelands,22.20,63.50
    >>Retourne voir |cRXP_FRIENDLY_Nathanos le Flétrisseur|r
    .turnin 6136 >>Rends Le corpulent
    .target 11878
    .isQuestComplete 6136
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Retourne voir |cRXP_FRIENDLY_Nathanos le Flétrisseur|r
    .accept 6163 >>Accepte Ramstein
    .target 11878
    .isQuestTurnedIn 6136
    .isQuestTurnedIn 6135
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Retourne voir |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5845 >>Rends De l'honneur perdu
    .accept 5846 >>Accepte L'amour et la famille
    .target 1855

-- ===== Caer Darrow et Scholomance =====
step
    #completewith STRRenfray
    .goto Western Plaguelands,65.77,75.37,40 >>Va à Caer Darrow, l'île du lac au sud-est des Maleterres de l'Ouest
    .isOnQuest 5846
step
    #label STRRenfray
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
    >>|cRXP_WARN_Pas de groupe après 15 min de recherche ? Passe les étapes de l'instance et continue la route, les rendus se sautent tout seuls|r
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
    +Descends dans le Grand ossuaire et tue |cRXP_ENEMY_Cliquettripes|r : il porte la clé de la Salle d'observation. Coche pour continuer
    .mob 11622
    .isOnQuest 5382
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
step
    .goto Western Plaguelands,70.22,73.71
    >>Sors et parle à |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin 5382 >>Rends Docteur Theolen Krastinov, le boucher
    .accept 5515 >>Accepte Sac des horreurs de Krastinov
    .target 11216
    .isQuestComplete 5382
step
    .goto Western Plaguelands,70.22,73.71
    >>Sors et parle à |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5515 >>Accepte Sac des horreurs de Krastinov
    .target 11216
    .isQuestTurnedIn 5382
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
    .goto Western Plaguelands,70.22,73.71
    >>Parle à |cRXP_FRIENDLY_Eva Sarkhoff|r : elle te donne le |cRXP_LOOT_Sang des innocents|r
    .accept 5384 >>Accepte Kirtonos le héraut
    .target 11216
    .isQuestTurnedIn 5515
step
    >>Retourne dans l'instance, monte au porche et pose le |cRXP_LOOT_Sang des innocents|r dans le |cRXP_PICK_Brasero du héraut|r. Tue |cRXP_ENEMY_Kirtonos le Héraut|r
    .complete 5384,1 --Kirtonos le Héraut
    .mob 10506
    .isOnQuest 5384
    >>Butin utile : |cRXP_LOOT_Bottes du Déchirevent|r
step
    .goto Western Plaguelands,70.22,73.71
    >>Parle à |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin 5384 >>Rends Kirtonos le héraut
    .target 11216
    .isQuestComplete 5384
step
    .goto Tirisfal Glades,83.06,71.60
    >>Retourne à la Barricade et parle à |cRXP_FRIENDLY_Alexi Barov|r
    .turnin 5341 >>Rends Fortune de la famille Barov
    .target 11022
    .isQuestComplete 5341

-- ===== Chapelle : prises pour Stratholme =====
step
    #completewith STRLeonid
    .goto Eastern Plaguelands,71.89,48.29,40 >>Va à la chapelle de l'Espoir de Lumière, à l'est des Maleterres de l'est
    .isQuestAvailable 5251
step
    #label STRLeonid
    .goto Eastern Plaguelands,71.89,48.29
    >>Parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r, dans la chapelle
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
    .turnin 5529 >>Rends Portée contaminée
    .target 11035
    .isQuestComplete 5529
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
    >>|cRXP_WARN_Pas toutes les caisses en ont : partagez-les. Finis côté mort-vivant si besoin|r
    .complete 5243,1 --Eau sacrée de Stratholme (5)
    .isOnQuest 5243
step
    #sticky
    >>Utilise le |cRXP_LOOT_Libérateur d'Egan|r sur les |cRXP_ENEMY_Citoyens spectraux|r et |cRXP_ENEMY_Citoyens fantomatiques|r, puis encore sur l'|cRXP_ENEMY_Ame sans repos|r qui en sort
    >>|cRXP_WARN_Chaque joueur libère ses propres âmes|r
    .complete 5282,1 --Âme libérée (15)
    .use 13289
    .mob 10384
    .mob 10385
    .mob 11122
    .isOnQuest 5282
step
    #label STREntreeVivant
    .goto Eastern Plaguelands,26.52,10.36,20 >>Va à la porte principale de Stratholme, au nord des Maleterres de l'est, et entre dans l'instance
    .isOnQuest 5251
    >>|cRXP_WARN_Pas de groupe après 15 min de recherche ? Passe les étapes de l'instance et continue la route, les rendus se sautent tout seuls|r
step
    >>Butin utile sur la route : |cRXP_LOOT_Masque du Condamné|r sur |cRXP_ENEMY_Le Condamné|r, |cRXP_LOOT_Protège-bras du sadique|r sur |cRXP_ENEMY_Timmy le Cruel|r
    +Noté
    .isOnQuest 5251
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
    >>Retourne voir |cRXP_FRIENDLY_Aurius|r
    .accept 5125 >>Accepte L'estimation d'Aurius
    .target 10917
    .isQuestTurnedIn 5122
step
    >>Tue le |cRXP_ENEMY_Grand croisé Dathrohan|r, qui devient |cRXP_ENEMY_Balnazzar|r, dernier boss du côté vivant, et ramasse la |cRXP_LOOT_Tête de Balnazzar|r. Garde-la : elle lance sa quête une fois L'archiviste rendue
    .collect 13250,1 --Tête de Balnazzar
    .mob 10812
    .mob 10813
    .isQuestAvailable 5262

-- ===== Chapelle, entre les deux côtés =====
step
    +|cRXP_WARN_Ne réinitialise pas l'instance : Aurius doit t'attendre chez le baron, côté mort-vivant|r. Coche pour continuer
    .isOnQuest 5125
step
    #completewith STRZverenhoff1
    .goto Eastern Plaguelands,71.63,50.09,40 >>Retourne à la chapelle de l'Espoir de Lumière
    .isQuestComplete 5251
step
    #label STRZverenhoff1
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

-- ===== Stratholme, côté mort-vivant =====
step
    #label STREntreeMort
    .goto Eastern Plaguelands,41.45,17.74,20 >>Va à l'entrée de service de Stratholme, au nord-est de la ville, et entre dans l'instance
    .isOnQuest 5263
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
    >>Après le combat, parle au corps d'|cRXP_FRIENDLY_Aurius|r, venu t'aider contre le baron
    .turnin 5125 >>Rends L'estimation d'Aurius
    .target 10917
    .isOnQuest 5125

-- ===== Rendus : chapelle =====
step
    #completewith STRZverenhoff2
    .goto Eastern Plaguelands,71.63,50.09,40 >>Retourne à la chapelle de l'Espoir de Lumière
    .isQuestComplete 5263
step
    #label STRZverenhoff2
    .goto Eastern Plaguelands,71.63,50.09
    >>Parle au |cRXP_FRIENDLY_Duc Nicholas Zverenhoff|r
    .turnin 5263 >>Rends Au-dessus et au-delà
    .accept 5264 >>Accepte Seigneur Maxwell Tyrosus
    .target 11039
    .isQuestComplete 5263
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Parle au |cRXP_FRIENDLY_Duc Nicholas Zverenhoff|r
    .accept 5264 >>Accepte Seigneur Maxwell Tyrosus
    .target 11039
    .isQuestTurnedIn 5263
step
    .goto Eastern Plaguelands,71.90,48.41
    >>Parle au |cRXP_FRIENDLY_Seigneur Maxwell Tyrosus|r, dans la chapelle
    .turnin 5264 >>Rends Seigneur Maxwell Tyrosus
    .accept 5265 >>Accepte Siège de l’Aube d'argent
    .target 11034
    .isOnQuest 5264
step
    .goto Eastern Plaguelands,71.90,48.41
    >>Parle au |cRXP_FRIENDLY_Seigneur Maxwell Tyrosus|r, dans la chapelle
    .accept 5265 >>Accepte Siège de l’Aube d'argent
    .target 11034
    .isQuestTurnedIn 5264
step
    .goto Eastern Plaguelands,71.96,48.41
    >>Ouvre le |cRXP_PICK_Siège de l'Aube d'argent|r à côté de Maxwell et choisis ta récompense
    .turnin 5265 >>Rends Siège de l’Aube d'argent
    .isOnQuest 5265
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r. |cRXP_WARN_Eau sacrée pas finie : ouvre d'autres caisses lors d'une prochaine run, puis reviens|r
    .turnin 5243 >>Rends Les demeures du Sacré
    .target 11036
    .isQuestComplete 5243

-- ===== Rendus : Nathanos, Egan et Tirion =====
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
    .isQuestComplete 5282
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Rapporte le tableau à |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5848 >>Rends De l'amour et de la famille
    .target 1855
    .isQuestComplete 5848

-- ===== Orgrimmar : Thrall et Eitrigg =====
step
    #completewith PICThrall3
    .goto Orgrimmar,31.73,37.82,40 >>Va à Undercity et prends le zeppelin pour Orgrimmar. Passe chez ton entraîneur
    .isQuestAvailable 7441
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
    .isQuestComplete 4941
step
    .goto Orgrimmar,31.73,37.82
    >>Parle à |cRXP_FRIENDLY_Thrall|r
    .turnin 4004 >>Rends La Princesse sauvée ?
    .target 4949
    .isOnQuest 4004
    #label PICThrall3

-- ===== Hache-tripes : préparation =====
step
    >>Prépare les matériaux de l'aile nord (hôtel des ventes ou métiers) : 4 |cRXP_LOOT_Rouleaux d'étoffe runique|r, 8 |cRXP_LOOT_Cuirs robustes|r et 2 |cRXP_LOOT_Fils runiques|r pour la tenue d'ogre. Le |cRXP_LOOT_Fil runique|r se vend chez les marchands de fournitures
    .collect 14048,4 --Rouleau d'étoffe runique (4)
    .collect 8170,8 --Cuir robuste (8)
    .collect 14341,2 --Fil runique (2)
    .isQuestAvailable 5518
step
    #completewith DMTalo
    .goto Feralas,76.18,43.83,40 >>Va au camp Mojache, à l'est de Féralas (vol vers le camp Mojache)
    .isQuestAvailable 7441
step
    .goto Feralas,74.80,45.18
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Greul|r
    .home >>Fixe ta pierre de foyer au camp Mojache
    .target 7737
    .isQuestAvailable 7441
step
    #label DMTalo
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

-- ===== Hache-tripes : aile est =====
step
    .goto Kalimdor,43.84,67.41,20 >>Va à Hache-tripes, au centre de Féralas, et entre dans l'aile est
    .isOnQuest 7441
    >>|cRXP_WARN_Pas de groupe après 15 min de recherche ? Passe les étapes de l'instance et continue la route, les rendus se sautent tout seuls|r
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

-- ===== Hache-tripes : aile nord, run Tribut =====
step
    .goto Kalimdor,43.39,66.52,20 >>Entre dans l'aile nord (Clé en croissant)
    .isOnQuest 7481
step
    >>Va voir |cRXP_FRIENDLY_Knot Thimblejack|r, enchaîné dans l'aile nord
    .accept 5525 >>Accepte Libérez Knot !
    .accept 5518 >>Accepte La tenue d'ogre gordok
    .target 14338
    .xp <57,1
step
    #sticky
    >>Tue les ogres |cRXP_ENEMY_Gordok|r pour une |cRXP_LOOT_Clé des menottes gordok|r (surtout les |cRXP_ENEMY_Gordok Bushwacker|r)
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
    +Run Tribut : |cRXP_WARN_ne tue ni le Garde Mol'dar, ni Kreeg le Marteleur, ni le Garde Fengus, ni le Garde Slip'kik, ni le Capitaine Kromcrush|r. Tue le |cRXP_ENEMY_Roi Gordok|r : Kromcrush et Cho'Rush deviennent amicaux. Coche pour continuer
    .mob 11501
    .isOnQuest 7481
    >>Butin à viser dans le coffre du tribut : |cRXP_LOOT_Fléau du tréant|r, ta plus grosse amélioration gratuite. Annonce-le au groupe
step
    >>Parle au |cRXP_FRIENDLY_Capitaine Kromcrush|r, près du trône
    .accept 7703 >>Accepte Affaires inachevées chez les Gordok
    .target 14325
    .xp <56,1
step
    >>Retourne voir |cRXP_FRIENDLY_Knot Thimblejack|r et donne-lui la |cRXP_LOOT_Clé des menottes gordok|r. |cRXP_WARN_Pas de clé : continue, l'étape passe toute seule|r
    .turnin 5525 >>Rends Libérez Knot !
    .target 14338
    .isQuestComplete 5525
step
    +Sors de l'aile nord sans la réinitialiser : tu y reviens après l'aile ouest pour Kromcrush. Coche pour continuer
    .isOnQuest 7703

-- ===== Hache-tripes : aile ouest =====
step
    .goto Kalimdor,42.98,67.73,20 >>Entre dans l'aile ouest (Clé en croissant)
    .isOnQuest 7481
step
    >>Dans la cour, parle à l'|cRXP_FRIENDLY_Ancienne de Shen'Dralar|r
    .accept 7461 >>Accepte Folie intérieure
    .target 14358
    .xp <56,1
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

-- ===== Hache-tripes : retour au nord et rendus =====
step
    .goto Kalimdor,43.39,66.52,20 >>Retourne dans l'aile nord, la même instance
    .isQuestComplete 7703
step
    >>Parle au |cRXP_FRIENDLY_Capitaine Kromcrush|r, près du trône
    .turnin 7703 >>Rends Affaires inachevées chez les Gordok
    .target 14325
    .isQuestComplete 7703
step
    .hs >>Utilise ta pierre de foyer pour le camp Mojache
    .isOnQuest 7441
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

-- ===== Tanaris et Un'Goro : rendus du Temple englouti =====
step
    #completewith STYehkinya5
    .goto Tanaris,66.99,22.36,40 >>Va à Port-Vapeur, à Tanaris (zeppelin d'Undercity pour Orgrimmar si tu es encore dans les Royaumes de l'Est)
    .isQuestComplete 3528
step
    #label STYehkinya5
    .goto Tanaris,66.99,22.36
    >>Parle à |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3528 >>Rends Le dieu Hakkar
    .target 8579
    .isQuestComplete 3528
step
    #completewith STFinTempleEnglouti
    .goto Un'Goro Crater,45.54,8.72,40 >>Retourne voir |cRXP_FRIENDLY_Larion|r au refuge de Marshal
    .isQuestComplete 4146
step
    #label STFinTempleEnglouti
    .goto Un'Goro Crater,45.54,8.72
    >>Parle à |cRXP_FRIENDLY_Larion|r
    .turnin 4146 >>Rends Carburant de baguette
    .target 9118
    .isQuestComplete 4146

-- ===== Fin du speedrun =====
step
    #label FinPartie2
    +|cRXP_WARN_Fin du speedrun. Pas encore 60 ? Le mont Hyjal s'enchaîne juste après (~374 000 xp de quêtes, prévu en duo). Déjà 60 ? Passe au guide Prépa 60 Armes|r. Coche pour continuer
]])
