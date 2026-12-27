if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : speedrun guerrier Armes, Horde, quêtes de région et donjons mélangés. Partie 1, 53-55.
-- Suite : Horde-Speedrun-Guerrier-Donjons2.lua, puis le mont Hyjal jusqu'au 60. Avant 53 : première
-- moitié de Horde-Speedrun-Guerrier.lua (Azshara, Un'Goro), qui s'arrête là où ce guide commence.
-- Étapes reprises des guides de région et de donjon (mêmes données QuestieDB), recalibrées pour un joueur
-- seul dehors et un groupe de 5 dedans. Non testé en jeu.
-- XP : 53 à 60 demande 1 316 800 (metabot.gg et Icy Veins, total 50-60 de Wowhead). Niveaux simulés étape par
--   étape avec l'XP des quêtes de QuestieDB, +20 % de kills dehors, et 8 000 à 28 000 par instance : estimation
--   tirée des runs notées par ForeverDungeonJournal (Zul'Farrak : 16 000 à 31 000). Arrivée vers 54,8.
-- Principe : un donjon n'est fait que chargé de ses quêtes. En XP de monstres seule, Zul'Farrak a donné
--   430 à 510 xp/min : c'est l'XP des quêtes de donjon qui paie le trajet et le groupe.
-- Itinéraire : Gangrebois -> Pierrêche, Terres foudroyées (quête de guerrier) -> Temple englouti -> Kargath ->
--   Steppes ardentes -> Profondeurs (passage 1) -> Orgrimmar (Thrall) -> Berceau-de-l'Hiver.
-- Le Temple est le moins rentable : gardé pour la quête de guerrier, l'essence d'Eranikus et les réaux.
-- Coupées :
--   Temple : 1424, 1429, 1444, 1445 (chaîne de niveau 43-44, XP au plancher, ~270 trolls), 1446 (rendu dans les
--   Hinterlands), 3380, 3444, 3446, 3447 (Marvon : Féralas, Tanaris, Cabestan puis Tanaris), 3520, 3527, 4787
--   (Mosh'aru : 3528 et 4146 restent proposées si elles sont déjà au journal) ;
--   Profondeurs : 4062, 4063, 7201 (longs farms), 4201 (Azshara et Un'Goro), 97197 (Mulgore), 4083 (minage),
--   4122, 4121, 4132 (Grark en forteresse élite, puis un troisième passage) ;
--   Terres foudroyées et reste des régions : voir Horde-Speedrun-Guerrier.lua.
RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde Warrior
#name 53-55 Speedrun Guerrier Donjons
#displayname [FDP] Speedrun guerrier donjons, partie 1 (53-55)
#version 1
#group Guide FDP (Horde)
#subgroup Speedrun
#next 55-59 Speedrun Guerrier Donjons

-- ===== Départ : règles du guide =====
step
    >>Ce guide mélange les quêtes de région (la base de l'XP) et les donjons, chacun fait une seule fois avec toutes ses quêtes utiles
    >>|cRXP_WARN_Une étape de donjon te bloque (pas de groupe, objet pas tombé) ? Passe-la : les rendus se sautent si la quête n'est pas finie|r
    >>Cherche ton groupe avant d'arriver au donjon, pendant les quêtes. Garde 15 places libres dans ton journal
    +J'ai compris

-- ===== Gangrebois : Mort-bois et sanctuaire d'Émeraude =====
step
    #completewith SPArriveeGrifleur
    .goto Felwood,50.93,85.01,40 >>Depuis le poste de Bois-brisé (Ashenvale), prends la route du nord jusqu'au sud de Gangrebois
    .isQuestAvailable 8460
step
    #label SPArriveeGrifleur
    .goto Felwood,50.93,85.01
    >>Parle à |cRXP_FRIENDLY_Grifleur|r, le furbolg au bord de la route
    .accept 8460 >>Accepte Allié des Grumegueules
    .target 11554
step
    .goto Felwood,48.30,90.50
    >>Tue les |cRXP_ENEMY_Guerriers|r, |cRXP_ENEMY_Guides|r et |cRXP_ENEMY_Jardiniers Mort-bois|r au sud-ouest de Grifleur
    .complete 8460,1 --Guerrier Mort-bois (6)
    .complete 8460,2 --Guide Mort-bois (6)
    .complete 8460,3 --Jardinier Mort-bois (6)
    .mob 7153
    .mob 7155
    .mob 7154
step
    .goto Felwood,50.93,85.01
    >>Retourne voir |cRXP_FRIENDLY_Grifleur|r
    .turnin 8460 >>Rends Allié des Grumegueules
    .accept 8462 >>Accepte Parler à Nafien
    .target 11554
step
    .goto Felwood,51.21,82.11
    >>Dans le sanctuaire d'Émeraude, parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 5155 >>Accepte Les forces de Jaedenar
    .target 10922
step
    .goto Felwood,50.89,81.62
    >>Parle à |cRXP_FRIENDLY_Taronn Redfeather|r
    .accept 5156 >>Accepte Enquête sur la corruption
    .target 10921
step
    .goto Felwood,51.35,81.51
    >>Parle à |cRXP_FRIENDLY_Eridan Bluewind|r
    .turnin 3942 >>Rends Les souvenirs de Linken
    .target 9116
    .isOnQuest 3942
step
    .goto Felwood,46.75,83.13
    >>Parle à |cRXP_FRIENDLY_Maybess Riverbreeze|r, à l'ouest du sanctuaire
    .accept 4102 >>Accepte Purifie Gangrebois
    .target 9529

-- ===== Gangrebois : poste de la Vénéneuse et Jaedenar =====
step
    #completewith SPArriveeVeneneuse
    .goto Felwood,34.44,53.96,40 >>Suis la route vers le nord-ouest jusqu'au poste de la Vénéneuse
step
    #label SPArriveeVeneneuse
    .goto Felwood,34.44,53.96
    >>Parle à |cRXP_FRIENDLY_Brakkar|r
    .fp Bloodvenom Post >>Prends le point de vol du poste de la Vénéneuse
    .target 11900
step
    .goto Felwood,34.21,52.34
    >>Parle à |cRXP_FRIENDLY_Winna Hazzard|r
    .turnin 6605 >>Rends Une étrange personne
    .target 9996
    .isOnQuest 6605
step
    .goto Felwood,34.21,52.34
    >>Parle à |cRXP_FRIENDLY_Winna Hazzard|r
    .accept 4505 >>Accepte Puits de la corruption
    .target 9996
step
    .goto Felwood,34.80,52.73
    >>Parle à |cRXP_FRIENDLY_Dreka'Sur|r
    .accept 6162 >>Accepte La dernière bataille d'un mari
    .target 9620
step
    .goto Felwood,38.00,61.50
    >>Au sud du poste, tue les |cRXP_ENEMY_Molosses|r, |cRXP_ENEMY_Gardiennes|r, |cRXP_ENEMY_Adeptes|r et |cRXP_ENEMY_Sectateurs de Jaedenar|r. |cRXP_WARN_N'entre pas encore dans la grotte de Shadow Hold|r
    .complete 5155,1 --Molosse de Jaedenar (4)
    .complete 5155,2 --Gardienne de Jaedenar (4)
    .complete 5155,3 --Adepte de Jaedenar (6)
    .complete 5155,4 --Sectateur de Jaedenar (6)
    .mob 7125
    .mob 7113
    .mob 7115
    .mob 7112
step
    .goto Felwood,32.32,66.56
    >>Va au puits de lune corrompu des satyres Jadefeu, au sud-ouest, et utilise le |cRXP_LOOT_Flacon renforcé|r dessus
    .complete 4505,1 --Flacon rempli
    .use 12566
step
    .goto Felwood,34.21,52.34
    >>Retourne voir |cRXP_FRIENDLY_Winna Hazzard|r
    .turnin 4505 >>Rends Puits de la corruption
    .accept 4506 >>Accepte Sabres corrompus
    .target 9996
step
    .goto Felwood,32.32,66.56,10
    >>Retourne au puits de lune corrompu et utilise le |cRXP_LOOT_Panier à chaton de Winna|r pour libérer le chaton
    .use 12565
    .isOnQuest 4506
step
    .goto Felwood,34.21,52.34
    >>Le |cRXP_FRIENDLY_Sabre corrompu|r te suit : ramène-le à |cRXP_FRIENDLY_Winna Hazzard|r. Si ce n'est pas fait, utilise le panier au bord du puits
    .complete 4506,1
    .turnin 4506 >>Rends Sabres corrompus
    .use 12565
    .target 9996

-- ===== Gangrebois : val de la Balafre et nord =====
step
    .goto Felwood,42.06,47.31
    >>À l'est du poste, clique sur la |cRXP_PICK_Statue de Malorne|r
    .accept 86612 >>Accepte Le colifichet du seigneur cerf
step
    .goto Felwood,44.20,40.90
    >>Dans le val de la Balafre, tue les |cRXP_ENEMY_Bêtes|r et les |cRXP_ENEMY_Horreurs d'entropie|r
    .complete 5156,1 --Bête d'entropie (2)
    .complete 5156,2 --Horreur d'entropie (2)
    .mob 9878
    .mob 9879
step
    .goto Felwood,41.03,41.96
    >>Explore les cratères du val de la Balafre
    .complete 5156,3 --Explorer les cratères
step
    .goto Felwood,57.80,22.20
    >>Au nord, tue les |cRXP_ENEMY_Ecorcheurs|r et |cRXP_ENEMY_Déchireurs Crochebois|r pour leur |cRXP_LOOT_Ambre de sang|r
    >>|cRXP_WARN_~19 kills|r
    .complete 4102,1 --Ambre de sang (15)
    .mob 7100
    .mob 7101
step
    #completewith SPArriveeNafien
    .goto Felwood,64.77,8.13,30 >>Suis la route vers le nord jusqu'à l'entrée du repaire des Grumegueules
    .isOnQuest 8462
step
    #label SPArriveeNafien
    .goto Felwood,64.77,8.13
    >>Parle à |cRXP_FRIENDLY_Nafien|r devant le tunnel
    .turnin 8462 >>Rends Parler à Nafien
    .accept 8461 >>Accepte Les Mort-bois du nord
    .target 15395
step
    .goto Felwood,62.50,7.50
    >>Dans le village Mort-bois à l'ouest, tue les |cRXP_ENEMY_Protecteurs|r, |cRXP_ENEMY_Vengeurs|r et |cRXP_ENEMY_Chamans Mort-bois|r
    .complete 8461,1 --Protecteur Mort-bois (6)
    .complete 8461,2 --Vengeur Mort-bois (6)
    .complete 8461,3 --Chaman Mort-bois (6)
    .mob 7156
    .mob 7157
    .mob 7158
step
    .goto Felwood,64.77,8.13
    >>Retourne voir |cRXP_FRIENDLY_Nafien|r
    .turnin 8461 >>Rends Les Mort-bois du nord
    .target 15395

-- ===== Gangrebois : retour au sud et eau de Jaedenar =====
step
    #completewith SPRetourGreta
    .goto Felwood,51.21,82.11,40 >>Redescends la route jusqu'au sanctuaire d'Émeraude, tout au sud
step
    #label SPRetourGreta
    .goto Felwood,51.21,82.11
    >>Parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5155 >>Rends Les forces de Jaedenar
    .accept 5157 >>Accepte Recueillir de l'eau souillée
    .target 10922
step
    .goto Felwood,50.89,81.62
    >>Parle à |cRXP_FRIENDLY_Taronn Redfeather|r
    .turnin 5156 >>Rends Enquête sur la corruption
    .target 10921
step
    .goto Felwood,46.75,83.13
    >>Parle à |cRXP_FRIENDLY_Maybess Riverbreeze|r
    .turnin 4102 >>Rends Purifie Gangrebois
    .target 9529
step
    .goto Felwood,48.23,94.28
    >>Au sud, tue le |cRXP_ENEMY_Seigneur Ror|r et prends sa |cRXP_LOOT_Griffe|r. |cRXP_WARN_Un seul Ror, attends sa réapparition si quelqu'un l'a tué|r
    .complete 6162,1 --Griffe du Seigneur Ror
    .mob 9464
    .unitscan 9464
step
    .goto Felwood,35.17,59.79
    >>Au centre de Jaedenar, utilise la |cRXP_LOOT_Gourde vide|r sur le puits de lune corrompu
    .complete 5157,1 --Eau de Puits de lune corrompue
    .use 12922
step
    .goto Felwood,51.21,82.11
    >>Retourne voir |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5157 >>Rends Recueillir de l'eau souillée
    .accept 5158 >>Accepte À la recherche de soutien spirituel
    .target 10922
step
    .goto Felwood,34.80,52.73
    >>Au poste de la Vénéneuse, parle à |cRXP_FRIENDLY_Dreka'Sur|r
    .turnin 6162 >>Rends La dernière bataille d'un mari
    .target 9620
step
    .goto Felwood,34.21,52.34
    >>Parle à |cRXP_FRIENDLY_Winna Hazzard|r
    .turnin 86612 >>Rends Le colifichet du seigneur cerf
    .target 9996
step
    .goto Felwood,34.44,53.96
    >>Parle à |cRXP_FRIENDLY_Brakkar|r
    .fly Ratchet >>Vole vers Cabestan. |cRXP_WARN_Profites-en pour passer chez ton entraîneur à Orgrimmar si besoin|r
    .target 11900
    .isOnQuest 5158
step
    .goto The Barrens,65.83,43.78
    >>Au sud de Cabestan, sur la côte, parle à |cRXP_FRIENDLY_Islen Waterseer|r
    .turnin 5158 >>Rends À la recherche de soutien spirituel
    .accept 5159 >>Accepte L'eau purifiée retourne à Gangrebois
    .target 5901
step
    .goto The Barrens,63.08,37.16
    >>Parle à |cRXP_FRIENDLY_Bragok|r
    .fly Bloodvenom Post >>Vole vers le poste de la Vénéneuse
    .target 16227
    .isOnQuest 5159
step
    .goto Felwood,51.21,82.11
    >>Rejoins le sanctuaire d'Émeraude et parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5159 >>Rends L'eau purifiée retourne à Gangrebois
    .accept 5165 >>Accepte En calmant les flammes de protection
    .target 10922

-- ===== Gangrebois : Shadow Hold =====
step
    #completewith SPFinShadowHold
    >>Les |cRXP_ENEMY_Massacreurs|r, |cRXP_ENEMY_Tisseuses d'ombre|r, |cRXP_ENEMY_Démonistes|r et |cRXP_ENEMY_Légionnaires de Jaedenar|r peuvent lâcher une |cRXP_LOOT_Clé rouge sang|r. Utilise-la pour lancer la quête
    .collect 13140,1,5202,1
    .accept 5202 >>Accepte Une étrange clé rouge
    .use 13140
    .mob 7114
    .mob 7118
    .mob 7120
    .mob 9862
step
    .goto Felwood,36.48,55.19
    >>Entre dans la grotte de Shadow Hold, à Jaedenar, et utilise l'|cRXP_LOOT_Eau de Puits de lune purifiée|r sur les quatre braseros. Tue les gardes autour : c'est ici que tombe la |cRXP_LOOT_Clé rouge sang|r
    .complete 5165,1 --Brasero de la Douleur (36.3,56.3)
    .complete 5165,4 --Brasero de la Haine (36.5,55.2)
    .complete 5165,3 --Brasero de la Souffrance (36.7,53.3)
    .complete 5165,2 --Brasero de la Malice (37.7,52.7)
    .use 12906
step
    .goto Felwood,36.21,55.47
    >>Parle à |cRXP_FRIENDLY_Arko'narin capturée|r, près du Brasero de la Douleur
    .turnin 5202 >>Rends Une étrange clé rouge
    .accept 5203 >>Accepte Sauvetage à Jaedenar
    .target 11016
    .isOnQuest 5202
step
    .goto Felwood,36.21,55.47
    >>Parle à |cRXP_FRIENDLY_Arko'narin capturée|r, près du Brasero de la Douleur
    .accept 5203 >>Accepte Sauvetage à Jaedenar
    .target 11016
    .isQuestTurnedIn 5202
step
    .goto Felwood,36.21,55.47
    >>Escorte |cRXP_FRIENDLY_Arko'narin|r jusqu'à son équipement puis hors de Shadow Hold. Protège-la, elle est fragile. |cRXP_WARN_Point d'arrivée non vérifié en jeu|r
    .complete 5203,1
    .isOnQuest 5203
step
    .goto Felwood,51.21,82.11
    >>Retourne au sanctuaire et parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5165 >>Rends En calmant les flammes de protection
    .target 10922
step
    .goto Felwood,51.21,82.11
    >>Parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 5242 >>Accepte Un coup final
    .target 10922
    .xp <53,1
step
    .goto Felwood,51.35,82.01
    >>Parle à |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5203 >>Rends Sauvetage à Jaedenar
    .target 11019
    .isQuestComplete 5203
step
    .goto Felwood,51.35,82.01
    >>Parle à |cRXP_FRIENDLY_Jessir Moonbow|r
    .accept 5204 >>Accepte Le châtiment de la Lumière
    .target 11019
    .isQuestTurnedIn 5203
    .xp <53,1
step
    .goto Felwood,38.30,50.50
    >>Retourne dans Shadow Hold et tue la succube |cRXP_ENEMY_Rakaiah|r
    .complete 5204,1 --Rakaiah
    .mob 9518
    .isOnQuest 5204
step
    .goto Felwood,38.50,50.41
    >>Fouille le |cRXP_FRIENDLY_Cadavre de Trey Lightforge|r, juste à côté
    .turnin 5204 >>Rends Le châtiment de la Lumière
    .accept 5385 >>Accepte Les restes de Trey Lightforge
    .target 11020
    .isQuestComplete 5204
step
    .goto Felwood,38.50,50.41
    >>Fouille le |cRXP_FRIENDLY_Cadavre de Trey Lightforge|r, juste à côté
    .accept 5385 >>Accepte Les restes de Trey Lightforge
    .target 11020
    .isQuestTurnedIn 5204
step
    .goto Felwood,38.80,46.80
    >>Au fond de la grotte, tue |cRXP_ENEMY_Moora|r, |cRXP_ENEMY_Salia|r et le |cRXP_ENEMY_Seigneur des ténèbres Fel'dan|r, et prends sa |cRXP_LOOT_Tête|r. |cRXP_WARN_Niveaux 52 à 57 : tire-les un par un, garde Représailles pour Fel'dan (57)|r
    .complete 5242,1 --Moora
    .complete 5242,2 --Salia
    .complete 5242,3 --Tête du Seigneur des ténèbres Fel'dan
    .mob 9861
    .mob 9860
    .mob 9517
    .isOnQuest 5242
step
    .goto Felwood,36.21,55.47
    >>Sur le chemin de la sortie, parle à |cRXP_FRIENDLY_Arko'narin capturée|r
    .turnin 5202 >>Rends Une étrange clé rouge
    .accept 5203 >>Accepte Sauvetage à Jaedenar
    .target 11016
    .isOnQuest 5202
step
    .goto Felwood,36.21,55.47
    >>Sur le chemin de la sortie, parle à |cRXP_FRIENDLY_Arko'narin capturée|r
    .accept 5203 >>Accepte Sauvetage à Jaedenar
    .target 11016
    .isQuestTurnedIn 5202
step
    .goto Felwood,36.21,55.47
    >>Escorte |cRXP_FRIENDLY_Arko'narin|r jusqu'à son équipement puis hors de Shadow Hold. |cRXP_WARN_Point d'arrivée non vérifié en jeu|r
    .complete 5203,1
    .isOnQuest 5203
step
    .goto Felwood,51.21,82.11
    >>Retourne au sanctuaire et parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5242 >>Rends Un coup final
    .target 10922
    .isQuestComplete 5242
step
    .goto Felwood,51.35,82.01
    >>Parle à |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5385 >>Rends Les restes de Trey Lightforge
    .target 11019
    .isOnQuest 5385
step
    #label SPFinShadowHold
    .goto Felwood,51.35,82.01
    >>Parle à |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5203 >>Rends Sauvetage à Jaedenar
    .target 11019
    .isQuestComplete 5203

-- ===== Marais des Chagrins : Héros déchu et Terres foudroyées =====
step
    #completewith STKarakul
    .goto Swamp of Sorrows,45.16,56.66,40 >>Gangrebois fini. Vole vers Orgrimmar (passe chez ton entraîneur), prends le zeppelin pour Grom'gol et vole à Pierrêche. |cRXP_WARN_Sans ce point de vol : à cheval vers l'est, par le Défilé de Deuillevent|r
    .isQuestAvailable 8425
step
    #label STKarakul
    .goto Swamp of Sorrows,45.16,56.66
    >>Parle à |cRXP_FRIENDLY_Karakul l'aubergiste|r : tu reviendras ici par la pierre de foyer après l'instance
    .home >>Fixe ta pierre de foyer à Pierrêche
    .target 6930
    .isQuestAvailable 8425
step
    .goto Swamp of Sorrows,34.29,66.14
    >>A l'ouest de Pierrêche, à l'entrée des Terres foudroyées, parle au |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .accept 8423 >>Accepte Fraternité entre guerriers
    .target 7572
step
    .goto Blasted Lands,44.40,33.40
    >>Descends dans les Terres foudroyées. Tue les |cRXP_ENEMY_Sangliers infernaux|r
    .complete 8423,1 --Sanglier infernal (7)
    .mob 5993
    .isOnQuest 8423
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Retourne voir le |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .turnin 8423 >>Rends Fraternité entre guerriers
    .accept 8424 >>Accepte La guerre contre les liges d'ombre
    .target 7572
step
    .goto Blasted Lands,64.48,33.27
    >>Au nord-est des Terres foudroyées, tue les |cRXP_ENEMY_Sectateurs|r, |cRXP_ENEMY_Nervis|r et |cRXP_ENEMY_Adeptes liges d'ombre|r
    .complete 8424,1 --Adepte lige d'ombre
    .complete 8424,2 --Sectateur lige d'ombre
    .complete 8424,3 --Nervi lige d'ombre
    .mob 6004
    .mob 6005
    .mob 6006
    .isOnQuest 8424
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Retourne voir le |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .turnin 8424 >>Rends La guerre contre les liges d'ombre
    .accept 8425 >>Accepte Plumes vaudou
    .target 7572

-- ===== Temple englouti =====
step
    >>À partir d'ici, garde tous tes |cRXP_LOOT_Réaux de Terremine ternis|r : un par boss et par jour (plafond : 165)
    >>Il t'en faut 150 au niveau 60 pour la cape et l'anneau de Baie-du-Butin (guide Prépa 60)
    +J'ai compris
step
    #sticky
    >>Dans l'eau du niveau inférieur, tue les |cRXP_ENEMY_Vers des boues|r, |cRXP_ENEMY_Limons saturés|r et |cRXP_ENEMY_Rôdeurs des Abysses|r pour la |cRXP_LOOT_Brume atal'ai|r
    .complete 4146,1 --Brume atal'ai (5)
    .mob 5226
    .mob 5228
    .mob 8384
    .isOnQuest 4146
step
    #label STEntreeTemple
    .goto Swamp of Sorrows,69.80,53.80,20 >>Va au bassin des Larmes, à l'est du Marais des Chagrins, plonge vers le temple englouti et entre dans l'instance
    .isOnQuest 8425
    >>|cRXP_WARN_C'est le donjon le moins rentable en XP du guide : si le groupe tarde, passe-le et file à Kargath|r
    >>|cRXP_WARN_Pas de groupe après 15 min de recherche ? Passe les étapes de l'instance et continue la route, les rendus se sautent tout seuls|r
step
    >>Remonte au niveau supérieur et tue les six trolls des balcons (|cRXP_ENEMY_Zolo|r, |cRXP_ENEMY_Balafreur|r, |cRXP_ENEMY_Loro|r, |cRXP_ENEMY_Hukku|r, |cRXP_ENEMY_Zul'Lor|r, |cRXP_ENEMY_Mijan|r) pour les |cRXP_LOOT_Plumes vaudou|r
    .complete 8425,1 --Plume vaudou ambre
    .complete 8425,2 --Plume vaudou bleue
    .complete 8425,3 --Plume vaudou verte
    .mob 5712
    .mob 5713
    .mob 5714
    .mob 5715
    .mob 5716
    .mob 5717
    .isOnQuest 8425
step
    >>Remplis l'|cRXP_LOOT_Oeuf d'Hakkar|r auprès des |cRXP_ENEMY_Gardes de sang Hakkar'i|r pour invoquer l'|cRXP_ENEMY_Avatar d'Hakkar|r, puis tue-le. |cRXP_WARN_Déroulé non vérifié en jeu (note de ForeverDungeonJournal)|r
    .complete 3528,1 --Oeuf d'Hakkar rempli
    .use 10465
    .mob 8438
    .mob 8443
    .isOnQuest 3528
step
    >>Passe les dragons verts et tue l'|cRXP_ENEMY_Ombre d'Eranikus|r au fond de son antre. Ramasse l'|cRXP_LOOT_Essence d'Eranikus|r et utilise-la pour lancer la quête
    .collect 10454,1,3373,1
    .accept 3373 >>Accepte L'Essence d'Eranikus
    .use 10454
    .mob 5709
step
    >>Place l'essence dans le |cRXP_PICK_Réceptacle d'essence|r de l'antre. Si un objet te propose une quête, accepte-la
    .turnin 3373 >>Rends L'Essence d'Eranikus
    .isOnQuest 3373
step
    .hs >>Utilise ta pierre de foyer pour Pierrêche
    .isOnQuest 8425

-- ===== Marais des Chagrins : rendus =====
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Parle au |cRXP_FRIENDLY_Héros déchu de la Horde|r
    .turnin 8425 >>Rends Plumes vaudou
    .target 7572
    .isQuestComplete 8425
step
    #completewith STItharius
    .goto Swamp of Sorrows,13.67,71.72,40 >>Va voir |cRXP_FRIENDLY_Itharius|r, à l'extrême ouest du Marais des Chagrins
    .isQuestTurnedIn 3373
step
    #label STItharius
    .goto Swamp of Sorrows,13.67,71.72
    >>Parle à |cRXP_FRIENDLY_Itharius|r. |cRXP_WARN_QuestieDB fait venir de lui l'objet qui lance cette quête : prends-la ici si tu ne l'as pas déjà|r
    .accept 3374 >>Accepte L'Essence d'Eranikus
    .turnin 3374 >>Rends L'Essence d'Eranikus
    .target 5353
    .isQuestTurnedIn 3373
step
    .goto Swamp of Sorrows,13.67,71.72
    >>Parle à |cRXP_FRIENDLY_Itharius|r
    .accept 3512 >>Accepte Par les mots d'Eranikus. |cRXP_WARN_Garde-la : elle se rend à Berceau-de-l'Hiver, en Kalimdor|r
    .target 5353
    .isQuestTurnedIn 3374

-- ===== Kargath : prises =====
step
    #completewith BRDArriveeKargath
    .goto Badlands,3.99,44.78,40 >>Va à Kargath, à l'ouest des Terres ingrates (vol depuis Pierrêche)
    .isQuestAvailable 4004
step
    #label BRDArriveeKargath
    .goto Badlands,3.99,44.78
    >>Parle à |cRXP_FRIENDLY_Gorrik|r
    .fp Kargath >>Prends le point de vol de Kargath
    .target 2861
step
    .goto Badlands,2.82,45.86
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Shul'kar|r : chaque passage se termine par la pierre de foyer
    .home >>Fixe ta pierre de foyer à Kargath
    .target 9356
step
    .goto Badlands,3.33,48.26
    >>Parle à |cRXP_FRIENDLY_Thunderheart|r
    .accept 3906 >>Accepte Discordance des flammes
    .target 9084
step
    .goto Badlands,2.90,47.76
    >>Parle à l'|cRXP_FRIENDLY_Ombremage Vivian Lagrave|r
    .accept 4134 >>Accepte La recette perdue de Thunderbrew
    .target 9078
step
    .goto Badlands,3.74,47.43
    >>Lis l'|cRXP_PICK_affiche de recherche|r (WANTED) près du chef de guerre
    .accept 4081 >>Accepte TUER A VUE : nains Sombrefer
step
    .goto Badlands,3.36,48.06
    >>Parle à |cRXP_FRIENDLY_Thal'trak Proudtusk|r
    .accept 3821 >>Accepte Le Rocher des Cognepeurs
    .target 9082
step
    .goto Badlands,3.02,47.81
    >>Parle à la |cRXP_FRIENDLY_Hiérophante Theodora Mulvadania|r
    .accept 4061 >>Accepte La révolte des machines
    .target 9079

-- ===== Steppes ardentes : Crête de la flamme et le centre =====
step
    #completewith BRDArriveeCrete
    .goto Burning Steppes,65.69,24.22,40 >>Vole vers la Crête de la flamme, à l'est des Steppes ardentes
    .isQuestAvailable 4726
step
    #label BRDArriveeCrete
    .goto Burning Steppes,65.69,24.22
    >>Parle à |cRXP_FRIENDLY_Vahgruk|r
    .fp Flame Crest >>Prends le point de vol de la Crête de la flamme
    .target 13177
step
    .goto Burning Steppes,65.15,23.91
    >>Parle à |cRXP_FRIENDLY_Maxwort Uberglint|r
    .accept 4123 >>Accepte Le Coeur de la montagne
    .target 9536
step
    .goto Burning Steppes,66.06,21.95
    >>Parle à |cRXP_FRIENDLY_Yuka Screwspigot|r
    .accept 4136 >>Accepte Ribbly Screwspigot
    .target 9544
step
    .goto Burning Steppes,65.15,23.91
    >>Parle à |cRXP_FRIENDLY_Maxwort Uberglint|r
    .accept 4296 >>Accepte Tablette des Sept
    .target 9536
step
    .goto Burning Steppes,65.24,24.00
    >>Parle à |cRXP_FRIENDLY_Tinkee Steamboil|r
    .accept 4726 >>Accepte L'essence de rejeton
    .target 10267
step
    .goto Burning Steppes,66.06,21.95
    >>Parle à |cRXP_FRIENDLY_Yuka Screwspigot|r
    .turnin 4324 >>Rends Yuka Screwspigot
    .target 9544
    .isOnQuest 4324
step
    .goto Burning Steppes,60.79,38.50
    >>Tue les |cRXP_ENEMY_Ravageurs de guerre|r pour leurs |cRXP_LOOT_Fragments d'élémentaire fracturés|r. Les |cRXP_ENEMY_Grands élémentaires d'obsidienne|r en donnent rarement
    >>|cRXP_WARN_~20 kills|r
    .complete 4061,1 --Fragment d'élémentaire fracturé (10)
    .mob 7039
    .mob 7032
    .isOnQuest 4061
step
    .goto Burning Steppes,54.12,40.76
    >>Clique sur la |cRXP_PICK_Tablette des Sept|r pour obtenir la |cRXP_LOOT_Transcription de la tablette|r.
    .complete 4296,1 --Transcription de la tablette

-- ===== Steppes ardentes : est et Cyrus =====
step
    .goto Burning Steppes,79.95,45.40
    >>Trouve la dépouille de |cRXP_FRIENDLY_Sha'ni Proudtusk|r au pied du Rocher des Cognepeurs
    .turnin 3821 >>Rends Le Rocher des Cognepeurs
    .accept 3822 >>Accepte Krom'Grul
    .target 9136
step
    .goto Burning Steppes,79.66,47.43
    >>Tue |cRXP_ENEMY_Krom'Grul|r dans les grottes du Rocher des Cognepeurs et ramasse l'|cRXP_LOOT_Anneau de nez de Sha'ni|r. |cRXP_WARN_Un seul Krom'Grul : attends sa réapparition si quelqu'un l'a tué|r
    .complete 3822,1 --Anneau de nez de Sha'ni
    .mob 8977
    .unitscan 8977
step
    .goto Burning Steppes,86.00,31.50
    >>Utilise le |cRXP_LOOT_Draco-Incarcinatrix 900|r sur un |cRXP_ENEMY_Rejeton noir|r, tue-le puis ramasse l'|cRXP_PICK_Essence de rejeton|r qui apparaît.
    .complete 4726,1 --Essence de rejeton (8)
    .use 12284
    .mob 7047
step
    .goto Burning Steppes,95.09,31.56
    >>Parle à |cRXP_FRIENDLY_Cyrus Therepentous|r
    .accept 4023 >>Accepte Un goût de flammes
    .target 9459
    .isQuestAvailable 3481
    >>|cRXP_WARN_Le drake est un élite 54. Pas à l'aise seul ? Passe cette quête et la suivante|r
step
    .goto Burning Steppes,94.40,31.80
    >>Tue le |cRXP_ENEMY_Drake noir frénétique|r, à côté de Cyrus, pour le |cRXP_LOOT_Cuir de dragon noir|r. |cRXP_WARN_Élite 54, taux de butin inconnu|r
    .complete 4023,1 --Cuir de dragon noir
    .mob 9461
    .isOnQuest 4023
step
    .goto Burning Steppes,95.09,31.56
    >>Retourne voir |cRXP_FRIENDLY_Cyrus Therepentous|r
    .turnin 4023 >>Rends Un goût de flammes
    .accept 4024 >>Accepte Un goût de flammes
    .target 9459
    .isQuestComplete 4023
step
    .goto Burning Steppes,95.09,31.56
    >>Retourne voir |cRXP_FRIENDLY_Cyrus Therepentous|r
    .accept 4024 >>Accepte Un goût de flammes
    .target 9459
    .isQuestTurnedIn 4023

-- ===== Steppes ardentes : rendus =====
step
    .goto Burning Steppes,65.15,23.91
    >>Retourne voir |cRXP_FRIENDLY_Maxwort Uberglint|r
    .turnin 4296 >>Rends Tablette des Sept
    .target 9536
step
    .goto Burning Steppes,65.24,24.00
    >>Retourne voir |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4726 >>Rends L'essence de rejeton
    .accept 4808 >>Accepte Felnok Steelspring
    .target 10267

-- ===== Mont Rochenoire : Franclorn et Pyron =====
step
    .goto Burning Steppes,28.96,28.93
    >>Entre dans le Mont Rochenoire par l'ouest des Steppes ardentes. |cRXP_FRIENDLY_Franclorn Forgewright|r est un fantôme sur la plateforme centrale, au-dessus de la lave
    >>|cRXP_WARN_Il faut être un fantôme pour le voir : meurs dans la lave, libère ton esprit et reviens jusqu'à lui. Ressuscite ensuite à ton corps|r
    .accept 3801 >>Accepte Héritage Sombrefer
    .turnin 3801 >>Rends Héritage Sombrefer
    .accept 3802 >>Accepte Héritage Sombrefer
    .target 8888
step
    >>Descends par les chaînes jusqu'au portail des Profondeurs de Rochenoire et tue le |cRXP_ENEMY_Grand seigneur Pyron|r, dans la carrière juste devant le portail (élite 52). |cRXP_WARN_Seul : potion et Représailles. Sinon tue-le avec un joueur qui attend au portail|r
    .complete 3906,1 --Grand seigneur Pyron
    .mob 9026
step
    .hs >>Utilise ta pierre de foyer pour Kargath
    .isQuestComplete 3906
step
    .goto Badlands,3.33,48.26
    >>Parle à |cRXP_FRIENDLY_Thunderheart|r
    .turnin 3906 >>Rends Discordance des flammes
    .accept 3907 >>Accepte Discordance des flammes
    .target 9084
    .isQuestComplete 3906
step
    .goto Badlands,3.33,48.26
    >>Parle à |cRXP_FRIENDLY_Thunderheart|r
    .accept 3907 >>Accepte Discordance des flammes
    .target 9084
    .isQuestTurnedIn 3906
step
    .goto Badlands,5.96,47.73
    >>Parle à |cRXP_FRIENDLY_Galamav le Tireur d'élite|r
    .accept 3981 >>Accepte Le commandant Gor'shak
    .target 9081
    .isQuestTurnedIn 3906
step
    .goto Badlands,3.02,47.81
    >>Parle à la |cRXP_FRIENDLY_Hiérophante Theodora Mulvadania|r
    .turnin 4061 >>Rends La révolte des machines
    .target 9079
    .isQuestComplete 4061
step
    .goto Badlands,3.36,48.06
    >>Parle à |cRXP_FRIENDLY_Thal'trak Proudtusk|r
    .turnin 3822 >>Rends Krom'Grul
    .target 9082

-- ===== Profondeurs de Rochenoire : premier passage =====
step
    #completewith BRDEntreeBRD1
    .goto Searing Gorge,34.84,30.87,40 >>Retourne à Kargath et vole vers la Halte du Thorium (Gorge des Vents brûlants)
    .isOnQuest 4081
step
    #label BRDEntreeBRD1
    .goto Searing Gorge,34.80,83.80,20 >>Va au sud jusqu'à l'entrée du Mont Rochenoire, descends jusqu'au portail et entre dans les Profondeurs de Rochenoire. |cRXP_WARN_Groupe de 5 conseillé|r
    .isOnQuest 4081
    >>|cRXP_WARN_Pas de groupe après 15 min de recherche ? Passe les étapes de l'instance et continue la route, les rendus se sautent tout seuls|r
step
    #sticky
    >>Tue les nains |cRXP_ENEMY_Ragenclume|r pendant tout le passage
    .complete 4081,1 --Garde Ragenclume (15)
    .complete 4081,2 --Gardien Ragenclume (10)
    .complete 4081,3 --Fantassin Ragenclume (5)
    .mob 8891
    .mob 8890
    .mob 8892
    .isOnQuest 4081
step
    #sticky
    >>Garde les |cRXP_LOOT_Clés du coffret à relique|r des nains Ragenclume (~1 sur 8). Avec 12 clés, ouvre les 12 |cRXP_PICK_Coffrets à relique|r de la chambre forte (The Vault), près du bloc de détention : la |cRXP_ENEMY_Sentinelle Doomgrip|r et ses golems apparaissent. Tue-les puis ouvre le |cRXP_PICK_Coffre-fort secret|r
    >>|cRXP_WARN_~95 nains pour les 12 clés : finis au deuxième passage (partie 2)|r
    .complete 4123,1 --Le Coeur de la montagne
    .mob 9476
    .isOnQuest 4123
step
    >>Dans le bloc de détention (Detention Block), tue le |cRXP_ENEMY_Grand Interrogateur Gerstahn|r pour la |cRXP_LOOT_Clé de la prison|r (un voleur peut crocheter), ouvre la cellule de |cRXP_FRIENDLY_Gor'shak|r et parle-lui
    .turnin 3981 >>Rends Le commandant Gor'shak
    .accept 3982 >>Accepte Que se passe-t-il ?
    .target 9020
    .mob 9018
    .isOnQuest 3981
step
    >>Dans le bloc de détention (Detention Block), tue le |cRXP_ENEMY_Grand Interrogateur Gerstahn|r pour la |cRXP_LOOT_Clé de la prison|r (un voleur peut crocheter), ouvre la cellule de |cRXP_FRIENDLY_Gor'shak|r et parle-lui
    .accept 3982 >>Accepte Que se passe-t-il ?
    .target 9020
    .mob 9018
    .isQuestTurnedIn 3981
step
    >>Défends |cRXP_FRIENDLY_Gor'shak|r contre les vagues de nains
    .complete 3982,1 --Défendre Gor'shak
    .isOnQuest 3982
step
    >>Parle à |cRXP_FRIENDLY_Gor'shak|r
    .turnin 3982 >>Rends Que se passe-t-il ?
    .accept 4001 >>Accepte Que se passe-t-il ?
    .target 9020
    .isQuestComplete 3982
step
    >>Parle à |cRXP_FRIENDLY_Gor'shak|r
    .accept 4001 >>Accepte Que se passe-t-il ?
    .target 9020
    .isQuestTurnedIn 3982
step
    >>Ouvre la cellule voisine de |cRXP_FRIENDLY_Kharan Mighthammer|r et écoute son récit
    .complete 4001,1 --Kharan Mighthammer
    .target 9021
    .isOnQuest 4001
step
    +Va à l'Anneau de la Loi (Ring of Law) : le |cRXP_ENEMY_Juge Supérieur Grimstone|r lance des vagues puis un boss au hasard. Tue-les pour ouvrir la suite. Coche pour continuer
    .isOnQuest 3802
    >>Butin utile : |cRXP_LOOT_Cotte d'anneaux de gladiateur sauvage|r si le boss est |cRXP_ENEMY_Gorosh le Derviche|r
step
    >>Continue vers l'Enclume noire (Black Anvil) et tue |cRXP_ENEMY_Fineous Darkvire|r, qui patrouille devant la salle d'Incendius, pour |cRXP_LOOT_Souillefer|r
    .complete 3802,1 --Souillefer
    .mob 9056
    .isOnQuest 3802
step
    >>Tue le |cRXP_ENEMY_Seigneur Incendius|r sur l'Enclume noire et ramasse la |cRXP_LOOT_Tablette de Kurniya|r
    .complete 3907,1 --Seigneur Incendius
    .complete 3907,2 --Tablette de Kurniya
    .mob 9017
    .isOnQuest 3907
step
    >>Tue |cRXP_ENEMY_Bael'Gar|r, le géant de lave près de la Forge noire (Black Forge), puis utilise le |cRXP_LOOT_Cuir de dragon noir altéré|r sur son corps
    .complete 4024,1 --Essence féerique enchâssée
    .use 11231
    .mob 9016
    .isOnQuest 4024
step
    >>Retourne au-dessus de l'Anneau de la Loi et pose Souillefer sur le |cRXP_PICK_Monument de Franclorn Forgewright|r. Tu reçois la |cRXP_LOOT_Clé d'Ombreforge|r
    .turnin 3802 >>Rends Héritage Sombrefer
    .isQuestComplete 3802
step
    >>Au Grim Guzzler, achète une |cRXP_LOOT_Chope de bière sombrefer|r à |cRXP_FRIENDLY_Plugger Spazzring|r et donne-la au |cRXP_FRIENDLY_Soldat Rocknot|r
    .accept 4295 >>Accepte La bière de Rocknot
    .complete 4295,1 --Chope de bière sombrefer
    .turnin 4295 >>Rends La bière de Rocknot
    .target 9499
    .target 9503
step
    >>Dans la taverne du Grim Guzzler, casse les tonneaux de lager Thunderbrew pour faire venir |cRXP_ENEMY_Hurley Blackbreath|r et ses compères, puis ramasse la |cRXP_LOOT_Recette perdue de la Thunderbrew|r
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
    #label BRDFinBRD1
    .hs >>Sors et utilise ta pierre de foyer pour Kargath
    .isQuestAvailable 4082

-- ===== Kargath : rendus =====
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
    .turnin 4081 >>Rends TUER A VUE : nains Sombrefer
    .target 9077
    .isQuestComplete 4081
step
    .goto Badlands,3.94,46.73
    >>Lis l'affiche |cRXP_PICK_TUER A VUE|r
    .accept 4082 >>Accepte TUER A VUE : Officiers de haut rang Sombrefer
    .isQuestTurnedIn 4081

-- ===== Orgrimmar : Thrall =====
step
    #completewith BRDThrall
    .goto Orgrimmar,31.73,37.82,40 >>Va à Orgrimmar : vol vers Undercity ou Grom'gol puis zeppelin. Thrall est dans la Vallée de la Sagesse
    .isOnQuest 4001
step
    #label BRDThrall
    .goto Orgrimmar,31.73,37.82
    >>Parle à |cRXP_FRIENDLY_Thrall|r
    .turnin 4001 >>Rends Que se passe-t-il ?
    .accept 4002 >>Accepte Les Royaumes de l'est
    .turnin 4002 >>Rends Les Royaumes de l'est
    .accept 4003 >>Accepte Un sauvetage royal
    .target 4949
    .isQuestComplete 4001
step
    .goto Orgrimmar,31.73,37.82
    >>Parle à |cRXP_FRIENDLY_Thrall|r
    .accept 4002 >>Accepte Les Royaumes de l'est
    .turnin 4002 >>Rends Les Royaumes de l'est
    .accept 4003 >>Accepte Un sauvetage royal
    .target 4949
    .isQuestTurnedIn 4001
step
    >>À Orgrimmar : passe chez ton entraîneur, puis à l'hôtel des ventes
    >>|cRXP_LOOT_Gantelets diablosaures|r (~13 po) et |cRXP_LOOT_Jambières diablosaures|r (~28 po, à porter au niveau 55) : le meilleur achat de ta prépa 60. Porte les deux ensemble
    +C'est fait
    .isQuestAvailable 5082

-- ===== Berceau-de-l'Hiver : tunnel et Donova =====
step
    #completewith SPArriveeTunnel
    .goto Felwood,34.44,53.96,40 >>Vole vers le poste de la Vénéneuse
    .isQuestAvailable 5082
step
    #completewith SPArriveeTunnel
    .goto Felwood,64.77,8.13,30 >>Va au nord du Gangrebois, à l'entrée du repaire des Grumegueules (vol vers le poste de la Vénéneuse si besoin)
    .isQuestAvailable 5082
step
    #label SPArriveeTunnel
    .goto Winterspring,27.73,34.50,30 >>Traverse le tunnel jusqu'au Berceau-de-l'Hiver. |cRXP_WARN_Sous Neutre avec les Grumegueules, les furbolgs du tunnel peuvent t'attaquer : traverse sur ta monture sans t'arrêter|r
    .isQuestAvailable 5082
step
    .goto Winterspring,27.73,34.50
    >>Parle à |cRXP_FRIENDLY_Salfa|r à la sortie du tunnel
    .accept 8464 >>Accepte Les Tombe-hiver s'agitent
    .target 11556
    .isQuestTurnedIn 8461
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r près des sources chaudes
    .turnin 3908 >>Rends C'est un Secret pour tout le monde
    .target 9298
    .isOnQuest 3908
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 980 >>Rends Les nouvelles sources
    .target 9298
    .isOnQuest 980
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r
    .accept 4842 >>Accepte Sources étranges
    .target 9298
    .isQuestTurnedIn 980
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5082 >>Accepte La menace des Tombe-hiver
    .target 9298
step
    #completewith SPFinCampsOuest
    >>Ramasse le |cRXP_LOOT_Flacon d'eau de feu vide|r s'il tombe d'un furbolg Tombe-hiver
    >>|cRXP_WARN_Utilise l'objet pour lancer la quête|r
    .collect 12771,1,5083,1
    .accept 5083 >>Accepte L'eau de feu de Tombe-hiver
    .use 12771
step
    .goto Winterspring,31.80,36.30
    >>Au nord de Donova, tue les |cRXP_ENEMY_Guides|r, |cRXP_ENEMY_Protecteurs|r et |cRXP_ENEMY_Totémiques Tombe-hiver|r
    .complete 5082,1 --Guide Tombe-hiver (8)
    .complete 5082,2 --Protecteur Tombe-hiver (8)
    .complete 5082,3 --Totémique Tombe-hiver (8)
    .mob 7442
    .mob 7440
    .mob 7441
step
    #label SPFinCampsOuest
    .goto Winterspring,40.60,43.40
    >>Finis au camp à l'est de Donova. |cRXP_WARN_Peu de protecteurs à l'ouest : attends leur réapparition ou finis-les au village Tombe-hiver (67,35)|r
    .complete 5082,1 --Guide Tombe-hiver (8)
    .complete 5082,2 --Protecteur Tombe-hiver (8)
    .complete 5082,3 --Totémique Tombe-hiver (8)
    .mob 7442
    .mob 7440
    .mob 7441
step
    .goto Winterspring,31.27,45.16
    >>Retourne voir |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5082 >>Rends La menace des Tombe-hiver
    .turnin -5083 >>Rends L'eau de feu de Tombe-hiver
    .target 9298
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5084 >>Accepte Corrompu
    .target 9298
    .isQuestTurnedIn 5083
step
    .goto Felwood,60.20,5.84
    >>Repasse le tunnel et fouille le |cRXP_PICK_Chaudron des Mort-bois|r, juste à l'ouest de la sortie côté Gangrebois
    .turnin 5084 >>Rends Corrompu
    .accept 5085 >>Accepte Gelée mystère
    .isOnQuest 5084
step
    .goto Felwood,60.20,5.84
    >>Repasse le tunnel et fouille le |cRXP_PICK_Chaudron des Mort-bois|r, juste à l'ouest de la sortie côté Gangrebois
    .accept 5085 >>Accepte Gelée mystère
    .isQuestTurnedIn 5084
step
    .goto Winterspring,31.27,45.16
    >>Reviens voir |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5085 >>Rends Gelée mystère
    .target 9298
    .isOnQuest 5085

-- ===== Berceau-de-l'Hiver : Long-guet =====
step
    #completewith SPArriveeLongGuet
    .goto Winterspring,60.47,36.30,40 >>Suis la route vers l'est jusqu'à Long-guet
step
    #label SPArriveeLongGuet
    .goto Winterspring,60.47,36.30
    >>Parle à |cRXP_FRIENDLY_Yugrek|r
    .fp Everlook >>Prends le point de vol de Long-guet
    .target 11139
step
    .goto Winterspring,61.33,36.92
    >>Parle à |cRXP_FRIENDLY_Nami|r
    .turnin 92008 >>Rends Pièces de premier choix
    .target 228216
    .isOnQuest 92008
step
    .goto Winterspring,60.88,37.62
    >>Parle à |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .accept 3783 >>Accepte Yéti ? Y es-tu ?
    .target 10305
step
    .goto Winterspring,61.63,38.61
    >>Parle à |cRXP_FRIENDLY_Felnok Steelspring|r
    .turnin 4808 >>Rends Felnok Steelspring
    .accept 4809 >>Accepte Cornes de Noroît
    .target 10468
    .isOnQuest 4808
step
    .goto Winterspring,61.63,38.61
    >>Parle à |cRXP_FRIENDLY_Felnok Steelspring|r
    .accept 4809 >>Accepte Cornes de Noroît
    .target 10468
    .isQuestTurnedIn 4808
step
    .goto Winterspring,61.36,38.83
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Vizzie|r
    .turnin 93197 >>Rends Rétablissement des communications
    .target 11118
    .isOnQuest 93197
step
    .goto Winterspring,61.36,38.83
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Vizzie|r
    .accept 93406 >>Accepte Livraison décongelée
    .target 11118
    .isQuestTurnedIn 93197
    .xp <56,1
step
    .goto Winterspring,67.81,27.43
    >>Porte le message d'Eranikus à |cRXP_FRIENDLY_Umbranse l'Implorateur d'esprits|r, au nord-est de Long-guet
    .turnin 3512 >>Rends Par les mots d'Eranikus
    .target 8588
    .isOnQuest 3512

-- ===== Berceau-de-l'Hiver : yétis et village Tombe-hiver =====
step
    #completewith SPFinYetisNord
    >>Ramasse le |cRXP_LOOT_Courrier manquant|r sur les yétis
    .complete 93406,1 --Courrier manquant (4)
    .isOnQuest 93406
step
    #label SPFinYetisNord
    .goto Winterspring,59.50,31.80
    >>Tue les |cRXP_ENEMY_Yétis Chardon de glace|r autour de la grotte pour leur |cRXP_LOOT_Fourrure épaisse|r
    >>|cRXP_WARN_~17 kills|r
    .complete 3783,1 --Fourrure épaisse de yéti (10)
    .mob 7458
step
    .goto Winterspring,60.88,37.62
    >>Rentre à Long-guet et parle à |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 3783 >>Rends Yéti ? Y es-tu ?
    .accept 977 >>Accepte Yéti ? Y es-tu ?
    .target 10305
step
    #completewith SPFinEst
    >>Ramasse le |cRXP_LOOT_Courrier manquant|r sur les yétis
    .complete 93406,1 --Courrier manquant (4)
    .isOnQuest 93406
step
    .goto Winterspring,67.20,37.00
    >>Au village Tombe-hiver, à l'est, tue les |cRXP_ENEMY_Chamans|r, |cRXP_ENEMY_Protecteurs|r et |cRXP_ENEMY_Ursas Tombe-hiver|r
    .complete 8464,1 --Chaman Tombe-hiver (8)
    .complete 8464,2 --Protecteur Tombe-hiver (8)
    .complete 8464,3 --Ursa Tombe-hiver (8)
    .mob 7439
    .mob 7440
    .mob 7438
    .isOnQuest 8464
step
    #label SPFinEst
    .goto Winterspring,69.80,40.50
    >>Dans les collines Chardon de glace, tue les |cRXP_ENEMY_Matriarches|r et |cRXP_ENEMY_Patriarches Chardon de glace|r pour leurs |cRXP_LOOT_Cornes|r
    >>|cRXP_WARN_~9 kills, mobs 56-58 : un à la fois|r
    .complete 977,1 --Corne de yéti en parfait état (2)
    .mob 7459
    .mob 7460
step
    .goto Winterspring,60.88,37.62
    >>Rentre à Long-guet et parle à |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 977 >>Rends Yéti ? Y es-tu ?
    .target 10305
step
    .goto Winterspring,61.36,38.83
    >>Parle à l'|cRXP_FRIENDLY_Aubergiste Vizzie|r
    .turnin 93406 >>Rends Livraison décongelée
    .target 11118
    .isQuestComplete 93406

-- ===== Berceau-de-l'Hiver : cornes et gorge =====
step
    .goto Winterspring,48.54,45.16
    >>À l'ouest de Long-guet, tue les |cRXP_ENEMY_Petites Noroît|r pour les |cRXP_LOOT_Cornes intactes de Noroît|r. Les |cRXP_ENEMY_Chimères Noroît|r, à l'est de Long-guet, en donnent aussi
    >>|cRXP_WARN_~29 kills|r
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
    .isQuestComplete 4809
step
    .goto Winterspring,61.63,38.61
    >>Retourne voir |cRXP_FRIENDLY_Felnok Steelspring|r
    .accept 4810 >>Accepte Retourner voir Tinkee
    .target 10468
    .isQuestTurnedIn 4809
step
    .goto Winterspring,59.82,74.25,15
    >>Va jusqu'à la gorge du Murmure noir, au sud
    .complete 4842,1 --Découvrir la gorge du Murmure noir
    .isOnQuest 4842
step
    .goto Winterspring,31.27,45.16
    >>Retourne à l'ouest voir |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 4842 >>Rends Sources étranges
    .turnin -5083 >>Rends L'eau de feu de Tombe-hiver
    .target 9298
    .isQuestComplete 4842
step
    .goto Winterspring,31.27,45.16
    >>Parle à |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5083 >>Rends L'eau de feu de Tombe-hiver
    .target 9298
    .isOnQuest 5083
step
    .goto Winterspring,27.73,34.50
    >>Parle à |cRXP_FRIENDLY_Salfa|r à l'entrée du tunnel
    .turnin 8464 >>Rends Les Tombe-hiver s'agitent
    .target 11556
    .isQuestComplete 8464

-- ===== Fin de la première partie =====
step
    #label FinPartie1
    +|cRXP_WARN_Suite : partie 2 (55-59). Rejoins Orgrimmar (vol du poste de la Vénéneuse) : elle commence à Undercity. Garde ta pierre de foyer sur Kargath|r. Coche pour continuer
]])
