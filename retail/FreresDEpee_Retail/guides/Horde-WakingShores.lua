if not RXPGuides then return end -- RestedXP absent : guide ignoré
-- Guide FDP Retail : Rivage de l'Éveil (The Waking Shores), Horde, toutes classes.
-- Couvre l'arrivée depuis Orgrimmar, toute la campagne de la zone, la formation au vol à dos
-- de dragon (indispensable pour la suite) et les quêtes secondaires des camps traversés.
-- Données : numéros de quêtes, ordre des objectifs et coordonnées relevés dans les fichiers
-- WoW-Pro (DF_Intro.lua, DF_Waking_Shores.lua, dépôt Ludovicus-Maior/WoW-Pro-Guides, 2026-12-08).
-- Noms de quêtes en dur, relevés en jeu (client français) : RestedXP Retail laisse « *quest* »
-- sur les étapes non actives quand le nom manque.
-- Cartes : 85 Orgrimmar, 1 Durotar, 2022 Rivage de l'Éveil.
-- Coupées : Ruines du Caveau de vie (66435-66447, détour à l'est), chaîne de la Sojourneuse
--   (65687-65691), Lubbins (70849-70854, quête d'ouverture introuvable), quêtes de métier
--   (67564, 67100, 67143, 67137), « Stay a While » et « Memories » (70132, 70134, très longues),
--   70179 (déclencheur inconnu), 72397 et 70335 (orientation du camp, peu d'XP),
--   70148 et 70042 (Évocateur et Voleur seulement), glyphes de vol (guide à part dans RestedXP),
--   quête de donjon 66119.
-- 72293 (carte d'éclaireur) et 72266 ne sont pas obligatoires : 69911 n'exige que 69910, et
-- 72293 n'est pas proposée à tous les personnages. 72266 est rendue seulement si elle est dans le journal.
-- À vérifier en jeu : tout le guide (premier essai sans relevé en jeu).

RXPGuides.RegisterGuide([[
#retail
<< Horde
#version 1
#group Guide FDP (Retail)
#name 10-70 Waking Shores
#displayname [FDP] Rivage de l'Éveil

-- ===== Départ d'Orgrimmar =====
step
    .goto 85,43.98,38.21
    >>Parle à |cRXP_FRIENDLY_Ebyssian|r. |cRXP_WARN_Sous le niveau 70, choisis d'abord la ligne temporelle Dragonflight auprès de Chromie à Orgrimmar, sinon il ne propose rien|r
    .accept 65435 >>Accepte Les îles aux Dragons vous attendent
step
    .goto 85,44.22,38.11
    >>Utilise l'écaille, puis parle à |cRXP_FRIENDLY_Ebyssian|r
    .complete 65435,1
    .complete 65435,2
    .use 205458
step
    .goto 85,44.22,38.11
    >>Parle à |cRXP_FRIENDLY_Ebyssian|r
    .turnin 65435 >>Rends Les îles aux Dragons vous attendent
    .accept 65437 >>Accepte L’invitation des Aspects
step
    .goto 85,44.22,38.11
    >>Parle à |cRXP_FRIENDLY_Ebyssian|r
    .complete 65437,1
step
    .goto 85,44.22,38.11
    .turnin 65437 >>Rends L’invitation des Aspects
step
    .goto 85,44.27,38.21
    >>Prends les deux quêtes à côté d'|cRXP_FRIENDLY_Ebyssian|r
    .accept 65443 >>Accepte Coordination expéditionnaire
    .accept 72256 >>Accepte Les Serres-Noires
step
    #completewith Tacha
    .goto 85,44.03,38.59,5 >>Prends le portail vers le barrage de Dranosh'ar
step
    #label Tacha
    .goto 1,54.03,13.00
    >>Parle à |cRXP_FRIENDLY_Tacha|r en haut du piton rocheux
    .complete 65443,2
step
    .goto 1,54.15,9.93
    >>Livre les ordres à |cRXP_FRIENDLY_Kodethi|r
    .complete 72256,1
step
    .goto 1,55.14,11.52
    >>Parle à |cRXP_FRIENDLY_Magor|r sur le ponton
    .complete 65443,1
step
    .goto 1,55.94,13.23
    >>Parle à |cRXP_FRIENDLY_Coralie|r
    .complete 65443,3
step
    .goto 1,55.80,12.63
    >>Monte en haut de la tour des zeppelins et parle à |cRXP_FRIENDLY_Naleidea|r
    .turnin 65443 >>Rends Coordination expéditionnaire
    .turnin 72256 >>Rends Les Serres-Noires
step
    .goto 1,55.91,12.61
    >>Parle à |cRXP_FRIENDLY_Khadgar|r
    .accept 65439 >>Accepte Des murmures dans le vent
    .complete 65439,1
step
    .goto 1,55.85,12.74
    >>Parle à |cRXP_FRIENDLY_Ebyssian|r
    .turnin 65439 >>Rends Des murmures dans le vent
step
    .goto 1,55.85,12.62
    >>Parle à |cRXP_FRIENDLY_Naleidea|r
    .turnin -70198 >>Rends L’appel des îles
    .accept 65444 >>Accepte Direction, les îles aux Dragons !
step
    .goto 1,55.95,13.02
    >>Attends l'écaille-de-dragon et monte dessus
    .complete 65444,1
step
    .goto 2022,80.83,27.67
    >>Laisse-toi porter jusqu'aux Îles aux Dragons
    .complete 65444,2

-- ===== Arrivée sur le Rivage de l'Éveil =====
step
    .goto 2022,80.62,27.61
    >>Parle à |cRXP_FRIENDLY_Naleidea|r et aux deux PNJ à côté
    .turnin 65444 >>Rends Direction, les îles aux Dragons !
    .accept 65452 >>Accepte Périlleuse exploration
    .accept 65453 >>Accepte Vermine primordiale
    .accept 65451 >>Accepte Matériel d’entraînement
step
    #completewith ExplorateursFin
    >>Tue les |cRXP_ENEMY_proto-dragonnets|r et les |cRXP_ENEMY_proto-drakes primordiaux|r en chemin
    .complete 65451,1
    .complete 65453,1
step
    .goto 2022,77.31,29.96
    >>Libère l'explorateur suspendu au-dessus de la lave (entre par la droite)
    .complete 65452,3
step
    .goto 2022,78.75,24.31
    >>Clique sur l'archiviste transportée par les drakes qui volent bas
    .complete 65452,2
step
    #label ExplorateursFin
    .goto 2022,80.30,26.31
    >>Dégage l'éclaireuse coincée sous les os
    .complete 65452,1
step
    .goto 2022,77.96,29.80
    >>Finis les |cRXP_ENEMY_proto-dragonnets|r et les |cRXP_ENEMY_proto-drakes|r
    .complete 65451,1
    .complete 65453,1
step
    .goto 2022,76.61,33.59
    >>Parle à |cRXP_FRIENDLY_Naleidea|r à l'Ambassade de l'Aile-du-Repos
    .turnin 65452 >>Rends Périlleuse exploration
    .accept 69910 >>Accepte Où est Irion ?
step
    .goto 2022,76.58,33.67
    >>Parle à |cRXP_FRIENDLY_Sendrax|r
    .complete 69910,1
step
    .goto 2022,76.58,33.67
    >>Parle à |cRXP_FRIENDLY_Sendrax|r
    .turnin 69910 >>Rends Où est Irion ?
step
    .goto 2022,76.57,33.66
    >>Parle à |cRXP_FRIENDLY_Sendrax|r. Si elle te propose la carte d'éclaireur, choisis le Rivage de l'Éveil
    .turnin -72266 >>Rends Les rivages de l’Éveil
    .accept 69911 >>Accepte Pardon pour le désordre

-- ===== Ambassade de l'Aile-du-Repos =====
step
    .goto 2022,76.36,33.07
    >>Parle à |cRXP_FRIENDLY_Breka Grimaxe|r
    .accept 66110 >>Accepte Une chance de paix
step
    .goto 2022,76.29,33.02
    .turnin 65453 >>Rends Vermine primordiale
step
    .goto 2022,75.98,33.23
    .turnin 65451 >>Rends Matériel d’entraînement
step
    .goto 2022,75.84,33.50
    >>Parle à |cRXP_FRIENDLY_Aster|r
    .accept 66101 >>Accepte Depuis de telles hauteurs
step
    .goto 2022,75.90,33.58
    >>Monte sur le disque d'arpenteur et utilise ses trois techniques
    .complete 66101,1
    .complete 66101,2
    .complete 66101,3
    .complete 66101,4
step
    .goto 2022,75.84,33.50
    .turnin 66101 >>Rends Depuis de telles hauteurs
step
    .goto 2022,76.33,35.62
    >>Dis à l'ambassadeur que tu es un nouveau visiteur
    .complete 69911,1
step
    .goto 2022,76.29,35.59
    >>Signe le |cRXP_PICK_registre des visiteurs|r
    .complete 69911,2
step
    .goto 2022,76.74,34.55
    >>Parle à |cRXP_FRIENDLY_Garrick|r
    .turnin 66110 >>Rends Une chance de paix
    .accept 66111 >>Accepte Élémentaires envahissants
step
    .goto 2022,76.36,34.63
    >>Parle au forgeron du camp
    .accept 66112 >>Accepte L’artisanat avant tout
step
    .goto 2022,75.61,34.14
    >>Lis la |cRXP_PICK_tablette de pierre|r
    .complete 69911,3
step
    #completewith BaronCendres
    >>Tue les |cRXP_ENEMY_élémentaires primordiaux|r à l'ouest du camp
    .complete 66111,1
step
    #label BaronCendres
    .goto 2022,73.15,33.01
    >>Tue le |cRXP_ENEMY_baron|r dans la petite mare de lave en haut de la pente
    .complete 66112,1
step
    .goto 2022,73.98,33.91
    >>Finis les |cRXP_ENEMY_élémentaires primordiaux|r
    .complete 66111,1
step
    .goto 2022,78.42,31.82
    >>Rallume le |cRXP_PICK_brasero de la parenté|r
    .complete 69911,4
step
    .goto 2022,76.71,34.55
    .turnin 66111 >>Rends Élémentaires envahissants
step
    .goto 2022,76.35,34.65
    .turnin 66112 >>Rends L’artisanat avant tout
step
    .goto 2022,76.41,34.45
    >>Parle à |cRXP_FRIENDLY_Haephesta|r. Si elle n'est pas là, passe cette étape
    .accept 69965 >>Accepte Assurance qualité
step
    .goto 2022,74.52,35.19
    >>Fouille les |cRXP_PICK_géodes volcaniques|r lumineuses
    .complete 69965,1
    .isOnQuest 69965
step
    .goto 2022,76.41,34.47
    .turnin 69965 >>Rends Assurance qualité
    .isOnQuest 69965
step
    .goto 2022,76.58,33.66
    >>Parle à |cRXP_FRIENDLY_Sendrax|r
    .turnin 69911 >>Rends Pardon pour le désordre
    .accept 69912 >>Accepte Ma première urgence véritable !
step
    .goto 2022,76.58,33.66
    >>Demande à |cRXP_FRIENDLY_Sendrax|r de lancer la fusée de signalisation
    .complete 69912,1
step
    .goto 2022,76.22,34.45
    >>Attends l'arrivée des dragons
    .complete 69912,2
step
    .goto 2022,76.19,34.50
    >>Parle à |cRXP_FRIENDLY_Wrathion|r
    .turnin 69912 >>Rends Ma première urgence véritable !
step
    .goto 2022,76.22,34.53
    >>Parle à |cRXP_FRIENDLY_Selistra|r
    .accept 69914 >>Accepte Les Djaradins se sont réveillés
    .complete 69914,1
step
    .goto 2022,76.26,34.40
    >>Parle à |cRXP_FRIENDLY_Sendrax|r
    .turnin 69914 >>Rends Les Djaradins se sont réveillés
    .accept 65760 >>Accepte Au rapport

-- ===== Avant-poste Cœur-de-dragon =====
step
    .goto 2022,71.21,40.75
    >>Rejoins |cRXP_FRIENDLY_Lethanak|r au sud-ouest
    .complete 65760,1
step
    .goto 2022,71.21,40.75
    >>Parle à |cRXP_FRIENDLY_Lethanak|r
    .turnin 65760 >>Rends Au rapport
    .accept 65989 >>Accepte Invasion djaradine
    .accept 65990 >>Accepte Délivrer les Dragonnets du mal
step
    #completewith Dragonnets
    >>Tue les |cRXP_ENEMY_djaradins|r
    .complete 65989,1
step
    #label Dragonnets
    .goto 2022,69.33,43.44
    >>Libère les dragonnets marqués sur ta carte
    .complete 65990,1
step
    .goto 2022,70.82,45.73
    >>Finis les |cRXP_ENEMY_djaradins|r
    .complete 65989,1
step
    .goto 2022,71.20,40.77
    >>Parle à |cRXP_FRIENDLY_Lethanak|r et au soigneur à côté
    .turnin 65989 >>Rends Invasion djaradine
    .turnin 65990 >>Rends Délivrer les Dragonnets du mal
    .accept 65991 >>Accepte L’heure du jugement
    .accept 72122 >>Accepte Écologistes d’autrefois

-- ===== Camp des écologues =====
step
    .goto 2022,74.43,42.15
    >>Va au camp des écologues à l'est
    .turnin 72122 >>Rends Écologistes d’autrefois
    .accept 66105 >>Accepte Une solution au scalpel
    .accept 66107 >>Accepte Sauvetage de la faune
step
    #completewith Scalpel
    >>Sauve les animaux pris au piège
    .complete 66107,1
step
    #label Scalpel
    .goto 2022,75.87,48.34
    >>Tue les |cRXP_ENEMY_vents et eaux déchaînés|r
    .complete 66105,1
step
    .goto 2022,76.16,43.05
    >>Finis de sauver les animaux
    .complete 66107,1
step
    .goto 2022,74.50,42.18
    .turnin 66107 >>Rends Sauvetage de la faune
    .turnin 66105 >>Rends Une solution au scalpel
    .accept 66104 >>Accepte Autopsie écologique
step
    .goto 2022,74.47,42.17
    >>Utilise les objets sur la table à côté de toi
    .complete 66104,1
step
    .goto 2022,74.43,42.14
    .turnin 66104 >>Rends Autopsie écologique
    .accept 66108 >>Accepte Une solution au marteau-pilon
    .accept 66106 >>Accepte Sortez-les de leurs coquilles !
step
    #completewith Murlocs
    >>Ramasse les |cRXP_PICK_tas de coquillages|r, les murlocs en lâchent aussi
    .complete 66106,1
step
    .goto 2022,80.12,42.87
    >>Clique sur le caneton dans sa bulle
    .accept 66196 >>Accepte Un coin-coin à l’abri
step
    .goto 2022,79.69,44.02
    >>Tue le |cRXP_ENEMY_chef murloc|r du sud (il réapparaît vite, éloigne-toi ensuite)
    .complete 66108,1
step
    #label Murlocs
    .goto 2022,79.79,39.79
    >>Tue le |cRXP_ENEMY_chef murloc|r du nord
    .complete 66108,2
step
    .goto 2022,79.37,41.53
    >>Finis les coquillages
    .complete 66106,1
step
    .goto 2022,74.72,42.21
    >>Ramène le caneton au camp des écologues
    .complete 66196,1
step
    .goto 2022,74.51,42.17
    .turnin 66106 >>Rends Sortez-les de leurs coquilles !
    .turnin 66196 >>Rends Un coin-coin à l’abri
    .turnin 66108 >>Rends Une solution au marteau-pilon

-- ===== Fort Brise-Écaille =====
step
    .goto 2022,66.58,34.57
    >>Rejoins |cRXP_FRIENDLY_Wrathion|r au fort au nord-ouest
    .complete 65991,1
step
    .goto 2022,66.36,34.99
    >>Parle à |cRXP_FRIENDLY_Wrathion|r
    .turnin 65991 >>Rends L’heure du jugement
    .accept 65993 >>Accepte Rabat-joie
    .accept 65992 >>Accepte Renseignements de la Griffe noire
step
    .goto 2022,63.03,33.35
    >>Consulte |cRXP_FRIENDLY_Kavia|r
    .complete 65992,1
step
    .goto 2022,65.10,29.36
    >>Consulte |cRXP_FRIENDLY_Right|r
    .complete 65992,3
step
    .goto 2022,63.22,29.66
    >>Tue le |cRXP_ENEMY_hachoir|r et fouille son corps : il porte des plans
    .complete 65993,1
step
    .goto 2022,63.22,29.66
    >>Utilise les |cRXP_LOOT_plans Qalashi|r ramassés
    .accept 65995 >>Accepte La citadelle d’Obsidienne
    .use 193874
step
    .goto 2022,63.43,28.86
    >>Consulte |cRXP_FRIENDLY_Left|r
    .complete 65992,2
step
    .goto 2022,62.65,33.19
    >>Parle à |cRXP_FRIENDLY_Wrathion|r
    .turnin 65993 >>Rends Rabat-joie
    .turnin 65992 >>Rends Renseignements de la Griffe noire
    .turnin 65995 >>Rends La citadelle d’Obsidienne
step
    .goto 2022,62.77,33.10
    >>Parle à |cRXP_FRIENDLY_Selistra|r
    .accept 65996 >>Accepte Renforts de vétérans
step
    #completewith ConservatoireRelais
    >>Soigne les drakonides blessés avec l'objet de quête
    .complete 65996,1
    .use 193917
step
    .goto 2022,59.10,34.86
    >>Parle au soigneur, puis tue les gouttelettes
    .accept 66998 >>Accepte Combattre le feu par… l’eau
    .complete 66998,1
    .use 194441
step
    .goto 2022,59.10,34.86
    .turnin 66998 >>Rends Combattre le feu par… l’eau
step
    .goto 2022,56.67,34.79
    >>Finis de soigner les drakonides blessés
    .complete 65996,1
    .use 193917
step
    #label ConservatoireRelais
    .goto 2022,55.14,31.32
    >>Rejoins |cRXP_FRIENDLY_Sendrax|r à l'avant-poste du conservatoire
    .complete 65996,2
step
    .goto 2022,54.99,30.76
    .turnin 65996 >>Rends Renforts de vétérans
    .accept 65997 >>Accepte À la recherche de Sendrax
step
    .goto 2022,55.15,24.89
    >>Suis la route vers le nord et parle à |cRXP_FRIENDLY_Sendrax|r
    .complete 65997,1
step
    .goto 2022,55.17,24.93
    >>Parle à |cRXP_FRIENDLY_Sendrax|r, puis lis le livre sur le rocher à côté
    .turnin 65997 >>Rends À la recherche de Sendrax
    .accept 65998 >>Accepte Vols et avenir
    .accept 65999 >>Accepte Rouges jusqu’au bout des crocs et des griffes
    .accept 66000 >>Accepte La bibliothèque d’Alexstrasza
step
    #completewith OeufsFin
    >>Tue les |cRXP_ENEMY_primalistes|r
    .complete 65999,1
step
    #completewith OeufsFin
    >>Ramasse les livres marqués sur ta minicarte
    .complete 66000,1
step
    #label OeufsFin
    .goto 2022,54.94,21.45
    >>Trouve les œufs de dragon imprégnés et tue les dragonnets
    .complete 65998,1
step
    .goto 2022,54.66,20.76
    >>Finis les |cRXP_ENEMY_primalistes|r
    .complete 65999,1
step
    .goto 2022,57.08,23.75
    >>Finis les livres
    .complete 66000,1
step
    >>Rends les trois quêtes à |cRXP_FRIENDLY_Sendrax|r (elle te suit)
    .turnin 65998 >>Rends Vols et avenir
    .turnin 65999 >>Rends Rouges jusqu’au bout des crocs et des griffes
    .turnin 66000 >>Rends La bibliothèque d’Alexstrasza
step
    .goto 2022,57.13,23.63
    >>Parle à |cRXP_FRIENDLY_Sendrax|r
    .accept 66001 >>Accepte Un dernier espoir
step
    .goto 2022,56.23,22.06
    >>Rejoins |cRXP_FRIENDLY_Sendrax|r sur le site du rituel et dis-lui que tu es prêt
    .complete 66001,1
step
    .goto 2022,56.89,21.60
    >>Prends l'|cRXP_PICK_œuf de dragon imprégné|r
    .complete 66001,2
step
    .goto 2022,55.07,30.62
    >>Porte l'œuf en lieu sûr, à pied : pas de monture ni de sorts
    .complete 66001,3
step
    .goto 2022,55.10,31.00
    >>Parle à |cRXP_FRIENDLY_Selistra|r
    .turnin 66001 >>Rends Un dernier espoir
    .accept 66114 >>Accepte Pour le bénéfice de la reine
step
    .goto 2022,55.10,31.00
    >>Demande à |cRXP_FRIENDLY_Selistra|r de t'emmener au sanctuaire de la Vie rubis
    .complete 66114,1

-- ===== Sanctuaire de la Vie rubis =====
step
    .goto 2022,62.33,73.02
    >>Montre l'œuf à |cRXP_FRIENDLY_Alexstrasza|r
    .complete 66114,2
step
    .goto 2022,62.33,73.02
    >>Parle à |cRXP_FRIENDLY_Alexstrasza|r
    .turnin 66114 >>Rends Pour le bénéfice de la reine
    .accept 66115 >>Accepte Le mandat des rouges
    .accept 68795 >>Accepte Vol dynamique
step
    .goto 2022,61.89,73.84
    >>Parle au lieur de vie, puis clique sur les objets de sa table
    .accept 66825 >>Accepte Vocation
    .complete 66825,1
step
    .goto 2022,61.89,73.84
    .turnin 66825 >>Rends Vocation
step
    .home >>Lie ta pierre de foyer au sanctuaire de la Vie rubis
    .goto 2022,61.89,73.84,0
step
    .goto 2022,61.73,73.76
    >>Prends les quêtes des trois PNJ à côté
    .accept 66997 >>Accepte Direction de la nourricerie
    .accept 70351 >>Accepte Fête en plein air
    .accept 66879 >>Accepte Chaos chez les trotte-bois
step
    .goto 2022,60.69,74.07
    >>Demande à |cRXP_FRIENDLY_Xius|r ce qu'il fait
    .complete 66115,1
step
    .goto 2022,59.36,72.41
    >>Demande à |cRXP_FRIENDLY_Akxall|r pourquoi il y a si peu d'œufs
    .complete 66115,2
step
    .goto 2022,59.86,70.37
    >>Parle à |cRXP_FRIENDLY_Lillistrasza|r
    .accept 70058 >>Accepte Un ami mal en point
step
    .goto 2022,59.81,71.32
    >>Prends la |cRXP_PICK_perle de verre|r sur la table
    .complete 70058,3
step
    .goto 2022,60.37,73.15
    >>Demande du tissu aux PNJ autour
    .complete 70058,2

-- ===== Vol à dos de dragon (indispensable pour la suite) =====
step
    .goto 2022,58.37,67.12
    >>Parle à |cRXP_FRIENDLY_Andestrasz|r
    .complete 68795,1
step
    .goto 2022,57.66,66.89
    .turnin 68795 >>Rends Vol dynamique
    .accept 65118 >>Accepte Comment planer avec votre Dragon
step
    .goto 2022,57.48,61.28
    >>Passe dans les anneaux en planant. En cas d'échec, utilise la montre de bronze pour revenir au départ
    .complete 65118,2
    .use 188134
step
    .goto 2022,57.38,59.17
    >>Pose-toi dans la zone cible
    .complete 65118,3
step
    .goto 2022,57.46,59.09
    .turnin 65118 >>Rends Comment planer avec votre Dragon
step
    .goto 2022,57.67,66.90
    .accept 65120 >>Accepte Comment faire un piqué avec votre Dragon
step
    .goto 2022,57.43,59.98
    >>Passe dans les anneaux en piqué
    .complete 65120,2
    .use 188139
step
    .goto 2022,57.40,59.03
    >>Pose-toi dans la zone cible
    .complete 65120,3
step
    .goto 2022,57.47,59.09
    .turnin 65120 >>Rends Comment faire un piqué avec votre Dragon
step
    .goto 2022,57.65,66.88
    .accept 65133 >>Accepte Comment profiter de votre élan avec votre Dragon
step
    .goto 2022,57.43,60.03
    >>Passe dans les anneaux en gardant ton élan
    .complete 65133,2
    .use 188169
step
    .goto 2022,57.45,59.09
    >>Pose-toi dans la zone cible
    .complete 65133,3
step
    .goto 2022,57.47,59.10
    .turnin 65133 >>Rends Comment profiter de votre élan avec votre Dragon
step
    .goto 2022,57.65,66.88
    .accept 77345 >>Accepte Forcer l’allure
step
    .goto 2022,57.43,60.03
    >>Passe dans les anneaux en utilisant la poussée quand le message apparaît
    .complete 77345,2
step
    .goto 2022,57.45,59.09
    >>Pose-toi dans la zone cible
    .complete 77345,3
step
    .goto 2022,57.47,59.10
    .turnin 77345 >>Rends Forcer l’allure
step
    .goto 2022,57.68,66.91
    .accept 68796 >>Accepte L’observatoire du guet du Firmament
step
    .goto 2022,57.76,66.75
    >>Parle à |cRXP_FRIENDLY_Celormu|r pour lancer la course
    .complete 68796,1
step
    .goto 2022,73.24,55.56
    >>Vole jusqu'à l'observatoire de Cime-du-Ciel
    .complete 68796,2
step
    .goto 2022,75.17,54.97
    .turnin 68796 >>Rends L’observatoire du guet du Firmament
    .accept 68797 >>Accepte Une nouvelle paire de cornes
    .accept 68798 >>Accepte Les talents de vol dynamique et vous
step
    .goto 2022,74.11,57.94
    >>Rejoins |cRXP_FRIENDLY_Glensera|r dans l'observatoire
    .complete 68797,1
step
    .goto 2022,74.03,58.13
    >>Monte sur le tapis à cinq côtés derrière elle et clique dessus
    .complete 68797,2
step
    .goto 2022,74.56,56.97
    >>Parle à |cRXP_FRIENDLY_Lithragosa|r et ouvre l'arbre des talents de vol
    .complete 68798,1
    .complete 68798,2
step
    .goto 2022,73.25,52.11
    >>Parle à |cRXP_FRIENDLY_Celormu|r
    .complete 68798,3
step
    .goto 2022,75.15,55.06
    .turnin 68797 >>Rends Une nouvelle paire de cornes
    .turnin 68798 >>Rends Les talents de vol dynamique et vous
    .accept 68799 >>Accepte Retour au sanctuaire de l’Essence rubis
step
    .goto 2022,62.35,73.02,40 >>Reviens au sanctuaire : pierre de foyer ou vol jusqu'à Alexstrasza
step
    .goto 2022,62.35,73.02
    .turnin 68799 >>Rends Retour au sanctuaire de l’Essence rubis
step
    .goto 2022,60.88,69.37
    >>Ramasse les plumes rubis autour du bassin
    .complete 70058,1
step
    .goto 2022,61.44,70.15
    .turnin 70058 >>Rends Un ami mal en point
step
    .goto 2022,61.60,68.69
    >>Demande à |cRXP_FRIENDLY_Elion|r pourquoi elle reste ici
    .complete 66115,3
step
    .goto 2022,62.78,70.43
    >>Demande à |cRXP_FRIENDLY_Zahkrana|r comment soigner les œufs
    .complete 66115,4
step
    .goto 2022,62.35,73.01
    >>Parle à |cRXP_FRIENDLY_Alexstrasza|r
    .turnin 66115 >>Rends Le mandat des rouges
step
    .goto 2022,62.18,70.56
    >>Parle à |cRXP_FRIENDLY_Amella|r
    .accept 70061 >>Accepte Entraînement aérien
step
    .goto 2022,61.09,71.46
    >>Monte sur le dragonnet rubis et tue les trois cibles
    .complete 70061,1
    .complete 70061,4
    .complete 70061,3
    .complete 70061,2
step
    .goto 2022,62.34,72.80
    .turnin 70061 >>Rends Entraînement aérien
step
    .goto 2022,62.35,73.01
    >>Parle à |cRXP_FRIENDLY_Alexstrasza|r
    .accept 66931 >>Accepte Qui fait tout ce raffut ?
step
    .goto 2022,59.35,72.65
    >>Va voir ce qui se passe au bassin près d'Akxall
    .complete 66931,1
step
    .goto 2022,59.49,72.66
    >>Parle à |cRXP_FRIENDLY_Selistra|r
    .turnin 66931 >>Rends Qui fait tout ce raffut ?
    .accept 66116 >>Accepte La menace principale

-- ===== Bassins de la Vie rubis =====
step
    .goto 2022,60.19,66.46
    >>Plane jusqu'à |cRXP_FRIENDLY_Akora|r en contrebas
    .turnin 70351 >>Rends Fête en plein air
    .accept 66827 >>Accepte Les fleurs de notre labeur
step
    .goto 2022,59.60,64.86
    >>Fais tomber les fruits avec le râteau, ramasse cosses et fleurs
    .complete 66827,1
    .complete 66827,2
    .complete 66827,3
    .use 193826
step
    .goto 2022,60.27,66.54
    >>Range fleurs, fruits et graines dans les paniers
    .complete 66827,4
    .complete 66827,5
    .complete 66827,6
step
    .goto 2022,60.16,66.43
    .turnin 66827 >>Rends Les fleurs de notre labeur
    .accept 66828 >>Accepte Au creux du creux
step
    .goto 2022,65.35,63.69
    >>Rejoins |cRXP_FRIENDLY_Keshki|r au creux des grenouilles
    .turnin 66828 >>Rends Au creux du creux
    .accept 66830 >>Accepte Affaire de bufflaciens !
step
    .goto 2022,67.25,64.11
    >>Utilise le bocal de lucioles sur les grenouilles malmenées, puis ramasse-les
    .complete 66830,1
    .use 193918
step
    .goto 2022,65.35,63.69
    .turnin 66830 >>Rends Affaire de bufflaciens !
    .accept 66831 >>Accepte Ma place est aux côtés des grenouilles
step
    .goto 2022,60.23,66.45
    >>Reviens près d'|cRXP_FRIENDLY_Akora|r et ouvre la caisse pour libérer les grenouilles
    .complete 66831,1
step
    .goto 2022,60.18,66.38
    .turnin 66831 >>Rends Ma place est aux côtés des grenouilles
step
    .goto 2022,55.25,63.45
    >>Parle à |cRXP_FRIENDLY_Vaeros|r
    .turnin 66997 >>Rends Direction de la nourricerie
    .accept 66734 >>Accepte Pas touche aux abeilles
    .accept 66735 >>Accepte Juste les pointes
step
    #completewith Abeilles
    >>Taille les arbustes lumineux
    .complete 66735,1
step
    .goto 2022,55.72,64.46
    >>Attrape les abeilles avec l'objet de quête
    .complete 66734,1
    .use 193064
step
    #label Abeilles
    .goto 2022,57.13,70.35
    >>Utilise le bouton d'action pour relâcher les abeilles dans leur nouvelle maison
    .complete 66734,2
step
    .goto 2022,57.19,64.47
    >>Finis de tailler les arbustes
    .complete 66735,1
step
    .goto 2022,55.26,63.48
    .turnin 66735 >>Rends Juste les pointes
    .turnin 66734 >>Rends Pas touche aux abeilles
step
    .goto 2022,55.19,63.68
    >>Parle à |cRXP_FRIENDLY_Adazius|r
    .accept 66737 >>Accepte Un meilleur commencement
step
    .goto 2022,55.64,64.63
    >>Clique sur les tas de terre autour du bassin
    .complete 66737,1
step
    .goto 2022,53.43,58.40
    >>Traverse la rivière en planant jusqu'à |cRXP_FRIENDLY_Dazakros|r
    .turnin 66879 >>Rends Chaos chez les trotte-bois
    .accept 66892 >>Accepte Dilemme diluvien
    .accept 66893 >>Accepte Réhabilitation emplumée
step
    #completewith Deluge
    >>Soigne les foulegrues blessés avec la potion
    .complete 66893,1
    .use 194434
step
    #label Deluge
    .goto 2022,51.49,58.30
    >>Tue les |cRXP_ENEMY_élémentaires d'eau|r
    .complete 66892,1
step
    .goto 2022,52.61,57.95
    >>Finis de soigner les foulegrues
    .complete 66893,1
    .use 194434
step
    .goto 2022,53.42,58.36
    .turnin 66892 >>Rends Dilemme diluvien
    .turnin 66893 >>Rends Réhabilitation emplumée
step
    .goto 2022,55.20,63.70
    .turnin 66737 >>Rends Un meilleur commencement

-- ===== Contre-attaque au sud =====
step
    .goto 2022,59.41,75.92
    >>Rejoins |cRXP_FRIENDLY_Lethanak|r au sud du sanctuaire
    .complete 66116,2
step
    .goto 2022,59.41,75.89
    .turnin 66116 >>Rends La menace principale
    .accept 66118 >>Accepte Assaut basaltique
step
    .goto 2022,60.99,79.21
    >>Tue les |cRXP_ENEMY_falaises enragées|r
    .complete 66118,1
step
    .goto 2022,59.41,75.89
    >>Parle à |cRXP_FRIENDLY_Lethanak|r et à |cRXP_FRIENDLY_Selistra|r
    .turnin 66118 >>Rends Assaut basaltique
    .accept 66122 >>Accepte Proto-combat
    .accept 66121 >>Accepte Évacuation des œufs
step
    #completewith OeufsEvac
    >>Tue les |cRXP_ENEMY_proto-dragons|r
    .complete 66122,1
step
    .goto 2022,56.10,81.30
    >>Sauve l'œuf de bronze
    .complete 66121,1
step
    .goto 2022,54.98,81.01
    >>Sauve l'œuf rubis
    .complete 66121,4
step
    .goto 2022,55.32,83.24
    >>Sauve l'œuf d'émeraude
    .complete 66121,3
step
    #label OeufsEvac
    .goto 2022,57.32,83.23
    >>Sauve l'œuf azur
    .complete 66121,2
step
    .goto 2022,56.13,80.88
    >>Finis les |cRXP_ENEMY_proto-dragons|r
    .complete 66122,1
step
    .goto 2022,53.68,80.17
    >>Parle à |cRXP_FRIENDLY_Selistra|r
    .turnin 66122 >>Rends Proto-combat
    .turnin 66121 >>Rends Évacuation des œufs
    .accept 66123 >>Accepte Qu’on leur coupe la tête !
step
    .goto 2022,53.55,82.68
    >>Tue |cRXP_ENEMY_Jadzigeth|r
    .complete 66123,1
step
    .goto 2022,53.68,80.15
    .turnin 66123 >>Rends Qu’on leur coupe la tête !
    .accept 66124 >>Accepte Une sortie réussie

-- ===== Camp de base de l'Écaille-de-dragon =====
step
    .goto 2022,48.48,78.86
    >>Parle au transporteur sur la route
    .accept 66963 >>Accepte Livraison retardée
step
    .goto 2022,48.54,82.68
    >>Parle à |cRXP_FRIENDLY_Wulferd|r au camp de base
    .turnin 66963 >>Rends Livraison retardée
    .accept 66524 >>Accepte Protographie amateur
step
    .goto 2022,45.91,81.45
    >>Parle à |cRXP_FRIENDLY_Iyali|r
    .accept 69897 >>Accepte « Devoir » sur le comportement
    .accept 69898 >>Accepte Étude carnivore
step
    .goto 2022,46.13,78.51
    >>Retrouve |cRXP_FRIENDLY_Selistra|r à la couveuse sauvage
    .complete 66124,1
step
    .goto 2022,46.15,78.52
    .turnin 66124 >>Rends Une sortie réussie
step
    .goto 2022,46.09,78.28
    >>Parle à |cRXP_FRIENDLY_Alexstrasza|r
    .accept 66079 >>Accepte Irion attend
step
    #completewith Photos
    >>Tue les |cRXP_ENEMY_bêtes de rivière|r pour leur viande
    .complete 69898,1
step
    .goto 2022,45.11,77.35
    >>Photographie un dragonnet qui apprend à voler
    .complete 66524,2
    .use 192465
step
    .goto 2022,44.07,78.04
    >>Photographie un proto-drake qui attrape un poisson
    .complete 66524,3
    .use 192465
step
    .goto 2022,42.56,79.34
    >>Caresse les dragonnets endormis
    .complete 69897,1
step
    #label Photos
    .goto 2022,43.38,82.70
    >>Photographie un œuf de proto-dragon
    .complete 66524,1
    .use 192465
step
    .goto 2022,39.03,83.23
    >>Parle à |cRXP_FRIENDLY_Wulferd|r et au PNJ à côté
    .turnin 66524 >>Rends Protographie amateur
    .accept 66525 >>Accepte Protographie de compétition
    .accept 66526 >>Accepte Préservons la vie sauvage
step
    #completewith Concurrence
    >>Tue les |cRXP_ENEMY_primalistes|r de la petite île qui capturent les proto-dragons
    .complete 66526,1
step
    .goto 2022,39.06,82.30
    >>Photographie un proto-drake imprégné
    .complete 66525,2
    .use 192465
step
    #label Concurrence
    .goto 2022,38.28,80.78
    >>Photographie un œuf de proto-dragon imprégné
    .complete 66525,1
    .use 192465
step
    .goto 2022,38.30,80.50
    >>Finis de libérer les proto-dragons
    .complete 66526,1
step
    .goto 2022,39.08,83.27
    .turnin 66526 >>Rends Préservons la vie sauvage
    .turnin 66525 >>Rends Protographie de compétition
    .accept 66527 >>Accepte Protographie professionnelle
step
    .goto 2022,38.77,84.05
    >>Passe d'un projecteur à l'autre jusqu'à ce que Wulferd soit prêt
    .complete 66527,1
    .complete 66527,2
step
    .goto 2022,39.02,83.24
    .turnin 66527 >>Rends Protographie professionnelle
    .accept 66528 >>Accepte Le roi sans couronne
step
    .goto 2022,39.12,83.98
    >>Examine les trois os du squelette
    .complete 66528,1
    .complete 66528,2
    .complete 66528,3
step
    .goto 2022,39.08,83.27
    .turnin 66528 >>Rends Le roi sans couronne
    .accept 66529 >>Accepte Un millier de mots
step
    .goto 2022,38.75,83.61
    >>Photographie le PNJ près du squelette
    .complete 66529,1
    .use 192465
step
    .goto 2022,38.72,83.69
    .turnin 66529 >>Rends Un millier de mots
step
    .goto 2022,47.68,77.68
    >>Finis la viande des |cRXP_ENEMY_bêtes de rivière|r
    .complete 69898,1
step
    .goto 2022,45.92,81.45
    >>Fais ton rapport à |cRXP_FRIENDLY_Iyali|r
    .complete 69897,2
step
    .goto 2022,45.92,81.45
    .turnin 69897 >>Rends « Devoir » sur le comportement
    .turnin 69898 >>Rends Étude carnivore
    .accept 69899 >>Accepte Recherches secrètes
step
    .goto 2022,45.92,81.45
    >>Écoute Iyali, ouvre la boîte, puis convaincs-le d'accepter ton aide
    .complete 69899,1
    .complete 69899,2
    .complete 69899,3
    .complete 69899,4
step
    .goto 2022,45.95,81.49
    .turnin 69899 >>Rends Recherches secrètes
    .accept 69900 >>Accepte Identifier la source
    .accept 69901 >>Accepte Place aux pros
step
    #completewith Expert
    >>Tue |cRXP_ENEMY_Trakhan|r
    .complete 69900,1
step
    #label Expert
    .goto 2022,43.45,82.98
    >>Trouve les experts. Le premier est sur une corniche en hauteur
    .complete 69901,1
step
    .goto 2022,44.54,80.29
    >>Tue |cRXP_ENEMY_Trakhan|r
    .complete 69900,1
step
    .goto 2022,45.95,81.50
    .turnin 69900 >>Rends Identifier la source
    .turnin 69901 >>Rends Place aux pros
    .accept 69902 >>Accepte De la théorie à la pratique
step
    .goto 2022,45.91,81.44
    >>Clique sur le dragonnet, puis donne-lui un nom
    .complete 69902,1
    .complete 69902,2
step
    .goto 2022,45.96,81.50
    .turnin 69902 >>Rends De la théorie à la pratique

-- ===== Rempart d'Obsidienne =====
step
    .goto 2022,42.47,66.82
    >>Vole au nord jusqu'à |cRXP_FRIENDLY_Wrathion|r
    .turnin 66079 >>Rends Irion attend
step
    .goto 2022,42.47,66.82
    >>Parle au commandant d'écailles
    .accept 72241 >>Accepte Les leçons de notre passé
    .complete 72241,1
step
    .goto 2022,42.46,66.80
    .turnin 72241 >>Rends Les leçons de notre passé
    .accept 66048 >>Accepte Plans et calculs parfaits
    .accept 66078 >>Accepte Entraînement tranchant
step
    #completewith PlansFin
    >>Invite les |cRXP_FRIENDLY_vengeurs et assassins Serres-Noires|r du coin à se battre avec toi
    .complete 66078,1
step
    .goto 2022,42.41,66.06
    >>Consulte |cRXP_FRIENDLY_Fao|r puis clique sur les plans dans sa tente
    .complete 66048,1
step
    .goto 2022,42.83,66.85
    >>Consulte |cRXP_FRIENDLY_Bazentus|r
    .complete 66048,4
step
    .goto 2022,43.76,67.30
    >>Interroge |cRXP_FRIENDLY_Edres|r sur ses recherches
    .complete 66048,2
step
    #label PlansFin
    .goto 2022,42.29,69.29
    >>Parle à |cRXP_FRIENDLY_Kavia|r puis regarde dans sa longue-vue
    .complete 66048,3
step
    .goto 2022,42.61,67.45
    >>Finis de tester les Serres-Noires
    .complete 66078,1
step
    .goto 2022,42.47,66.85
    >>Parle à |cRXP_FRIENDLY_Wrathion|r (attends la fin du dialogue)
    .turnin 66048 >>Rends Plans et calculs parfaits
    .turnin 66078 >>Rends Entraînement tranchant
    .accept 65956 >>Accepte Coup de serre
    .accept 65957 >>Accepte Héroïsme superflu
step
    #completewith Heros
    >>Perturbe les défenses djaradines. Le bouton d'action appelle des renforts
    .complete 65956,1
step
    .goto 2022,35.53,68.52
    >>Tue la |cRXP_ENEMY_perceuse|r en haut de la tour (évite le cercle orange)
    .complete 65957,1
step
    .goto 2022,34.82,66.91
    >>Tue |cRXP_ENEMY_Olphis|r
    .complete 65957,3
step
    #label Heros
    .goto 2022,35.59,60.85
    >>Tue |cRXP_ENEMY_Modak|r en haut de la tour
    .complete 65957,2
step
    .goto 2022,36.73,63.14
    >>Finis de perturber les défenses
    .complete 65956,1
step
    .goto 2022,33.98,61.30
    >>Parle à |cRXP_FRIENDLY_Wrathion|r
    .turnin 65957 >>Rends Héroïsme superflu
    .turnin 65956 >>Rends Coup de serre
    .accept 65939 >>Accepte Le courage de ses convictions
    .complete 65939,1

-- ===== Citadelle d'Obsidienne =====
step
    .goto 2022,30.55,60.89
    >>Avance pour entrer dans la citadelle
    .complete 65939,2
step
    .goto 2022,29.15,58.80
    >>Parle à |cRXP_FRIENDLY_Wrathion|r
    .accept 66044 >>Accepte À l’assaut des remparts
    .complete 66044,1
step
    #completewith Murailles
    >>Tue les |cRXP_ENEMY_forces qalashi|r
    .complete 65939,3
step
    .goto 2022,26.80,59.88
    >>Détruis l'arbalète de siège sud. Clique sur Wrathion pour passer d'une arbalète à l'autre
    .complete 66044,2
step
    .goto 2022,29.50,61.05
    >>Détruis l'arbalète de siège est
    .complete 66044,3
step
    .goto 2022,27.75,56.44
    >>Détruis l'arbalète de siège nord
    .complete 66044,4
step
    #label Murailles
    .goto 2022,26.41,58.79
    >>Tue le |cRXP_ENEMY_champion|r
    .complete 66044,5
step
    .goto 2022,26.57,58.74
    >>Finis les |cRXP_ENEMY_forces qalashi|r
    .complete 65939,3
step
    .goto 2022,26.45,58.76
    .turnin 65939 >>Rends Le courage de ses convictions
    .turnin 66044 >>Rends À l’assaut des remparts
    .accept 66049 >>Accepte Pierre de vœu d’obsidienne
step
    .goto 2022,27.30,62.57
    >>Rejoins |cRXP_FRIENDLY_Wrathion|r à la pierre de serment et interroge-le
    .complete 66049,1
step
    .goto 2022,27.60,63.29
    >>Examine la pierre de serment
    .complete 66049,2
step
    .goto 2022,27.30,62.57
    .turnin 66049 >>Rends Pierre de vœu d’obsidienne
step
    .goto 2022,27.26,62.80
    >>Parle à |cRXP_FRIENDLY_Bazentus|r
    .accept 66055 >>Accepte Un passé en morceaux
step
    .goto 2022,27.08,60.79
    >>Entre dans les caveaux sous la citadelle
    .complete 66055,1
step
    .goto 2022,24.97,54.61
    >>Ramasse les fragments de pierre de serment dans les caveaux
    .complete 66055,2
step
    .goto 2022,27.26,62.80
    .turnin 66055 >>Rends Un passé en morceaux
    .accept 66056 >>Accepte Forger un nouvel avenir
step
    .goto 2022,24.64,60.87
    >>Active la forge
    .complete 66056,1
step
    .goto 2022,24.40,60.16
    >>Ramasse le charbon des tas de la salle (certains s'animent)
    .complete 66056,2
step
    .goto 2022,24.67,61.10
    .turnin 66056 >>Rends Forger un nouvel avenir
    .accept 66354 >>Accepte L’étincelle
step
    .goto 2022,24.62,60.92
    >>Pose les fragments sur la forge, attends, puis ramasse les morceaux reformés
    .complete 66354,1
    .complete 66354,2
    .complete 66354,3
step
    .goto 2022,24.68,61.12
    .turnin 66354 >>Rends L’étincelle
    .accept 66057 >>Accepte Rétablir la foi
step
    .goto 2022,27.31,62.59
    >>Parle à |cRXP_FRIENDLY_Wrathion|r et pars avec lui vers le trône
    .complete 66057,1
    .complete 66057,2
step
    .goto 2022,25.10,56.41
    >>Approche-toi de Wrathion et Sabellian
    .complete 66057,3
step
    .goto 2022,24.41,55.48
    >>Parle à |cRXP_FRIENDLY_Wrathion|r et à |cRXP_FRIENDLY_Sabellian|r
    .turnin 66057 >>Rends Rétablir la foi
    .accept 66780 >>Accepte Royales prétentions
    .accept 66779 >>Accepte Héritier présomptif
step
    .goto 2022,24.33,57.71
    >>Parle à |cRXP_FRIENDLY_Bazentus|r
    .complete 66779,2
step
    .goto 2022,24.32,58.89
    >>Parle à |cRXP_FRIENDLY_Baskilian|r
    .complete 66779,1
step
    .goto 2022,25.12,56.25
    >>Parle à |cRXP_FRIENDLY_Edress|r (une fois pour chaque quête)
    .complete 66779,3
    .complete 66780,3
step
    .goto 2022,26.43,54.66
    >>Parle à |cRXP_FRIENDLY_Kavia|r
    .complete 66780,1
step
    .goto 2022,25.02,55.18
    >>Parle à |cRXP_FRIENDLY_Left|r et |cRXP_FRIENDLY_Right|r
    .complete 66780,2
step
    .goto 2022,24.42,55.49
    .turnin 66780 >>Rends Royales prétentions
step
    .goto 2022,24.28,55.86
    .turnin 66779 >>Rends Héritier présomptif
    .accept 65793 >>Accepte Vol du chariot noir

-- ===== Retour au sanctuaire et fin de zone =====
step
    .goto 2022,43.85,66.42
    >>Parle à |cRXP_FRIENDLY_Sabellian|r près du chariot pour lancer l'escorte
    .complete 65793,2
step
    .goto 2022,52.48,66.89
    >>Escorte le chariot. Reste près de lui, sinon il s'arrête
    .complete 65793,3
step
    .goto 2022,57.95,67.30
    >>Parle à |cRXP_FRIENDLY_Sabellian|r. Le dragon à côté te monte en haut
    .turnin 65793 >>Rends Vol du chariot noir
    .accept 66785 >>Accepte Dernière des garde-œufs
step
    .goto 2022,61.60,68.71
    >>Parle à |cRXP_FRIENDLY_Elion|r
    .turnin 66785 >>Rends Dernière des garde-œufs
    .accept 66788 >>Accepte Un bel avenir pour les œufs
step
    .goto 2022,61.41,68.41
    >>Ramasse les tas de feuilles rouges, arrache les mauvaises herbes vertes, puis polis la garde rubis
    .complete 66788,1
    .complete 66788,2
    .complete 66788,3
step
    .goto 2022,61.60,68.72
    .turnin 66788 >>Rends Un bel avenir pour les œufs
    .accept 65791 >>Accepte La Lieuse-de-Vie en action
step
    .goto 2022,62.35,73.02
    >>Parle à |cRXP_FRIENDLY_Alexstrasza|r
    .turnin 65791 >>Rends La Lieuse-de-Vie en action
    .accept 65794 >>Accepte Une vocation de soins
step
    .goto 2022,62.35,73.02
    >>Regarde la cinématique de la pierre de serment rubis
    .complete 65794,1
step
    .goto 2022,61.57,68.54
    .turnin 65794 >>Rends Une vocation de soins
    .accept 65795 >>Accepte Étape des steppes
step
    #label FinRivage
    .goto 2022,48.31,88.63
    >>Suis la route au sud jusqu'à l'avant-poste d'Écaille-Rubis et parle à l'ambassadrice. La suite est dans les plaines d'Ohn'ahran
    .turnin 65795 >>Rends Étape des steppes
]])
