if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : speedrun druide Farouche, Horde, partie 3 (53-55). Méthode et sources dans l'en-tête de la partie 1.
-- Maleterres de l'Ouest -> Kargath -> Profondeurs de Rochenoire (passage 2, empereur). Non testé en jeu.
-- Suite au mont Hyjal : 374 650 xp de quêtes ouvertes dès 54-55, avant les donjons qui demandent 55 à 57.
RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde Druid
#name 53-55 Speedrun Druide
#displayname [FDP] Speedrun druide solo et donjons, partie 3
#version 1
#group Guide FDP (Horde)
#subgroup Speedrun
#next 56-60 Mount Hyjal

-- ===== Undercity et la Barricade =====
step
    #completewith SPBarricade
    .goto Undercity,58.05,91.79,30 >>Depuis Long-guet, vole à Orgrimmar et prends le zeppelin pour Undercity
    .isQuestAvailable 5961
step
    .goto Undercity,58.05,91.79
    >>Va à Undercity, dans la Chambre royale, et parle à |cRXP_FRIENDLY_Dame Sylvanas Windrunner|r
    .accept 5961 >>Accepte Le champion de la reine banshee
    .target 10181
    .xp <54,1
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
    >>|cRXP_WARN_Inscris-toi en tank (ours) ou en soigneur : tu trouveras un groupe bien plus vite qu'en dégâts. Rien après 15 min ? Passe les étapes de l'instance, les rendus se sautent tout seuls|r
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
    >>|cRXP_WARN_~95 nains pour les 12 clés : finis au deuxième passage (partie 3)|r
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

-- ===== Kargath : rendus des Profondeurs =====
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

-- ===== Orgrimmar : Thrall =====
step
    #completewith ThrallPrincesse
    .goto Orgrimmar,31.73,37.82,40 >>Va à Orgrimmar (vol vers Undercity ou Grom'gol, puis zeppelin). Thrall est dans la Vallée de la Sagesse
    .isOnQuest 4004
step
    #label ThrallPrincesse
    .goto Orgrimmar,31.73,37.82
    >>Parle à |cRXP_FRIENDLY_Thrall|r
    .turnin 4004 >>Rends La Princesse sauvée ?
    .target 4949
    .isOnQuest 4004
step
    .xp 54 >>Niveau 54 avant le mont Hyjal : presque toutes ses quêtes s'ouvrent là. La toute première demande 55 : pas proposée ? Commence par la suivante. S'il en manque, refais les Profondeurs de Rochenoire
step
    #label FinDruide3
    +|cRXP_WARN_Suite : le mont Hyjal (guide « 56-60 Mount Hyjal »). Il est prévu en duo : seul, passe les élites. Ensuite, le guide enchaîne sur la partie 4|r. Coche pour continuer
]])
