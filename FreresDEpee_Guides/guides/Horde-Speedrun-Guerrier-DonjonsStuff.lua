if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : donjons et équipement, guerrier Armes, Horde, 53-60, pour un joueur seul qui rejoint des groupes.
-- Dehors, seules les quêtes qui ouvrent ou nourrissent un donjon sont gardées. Étapes reprises des guides de donjon
-- et du speedrun donjons (Horde-Speedrun-Guerrier-Donjons1 et 2). Non testé en jeu.
-- Équipement : butin des donjons 50-60 et de leurs quêtes passé au simulateur (tools/sim_upgrades.py, WoWSims
--   Forever 1.0.140, niveau 54, talents Armes par défaut, combat de 1 min, marge ±1 environ), un par un, sur l'équipement
--   porté par un guerrier de niveau 54 (Kang le décapiteur, Rune de capitaine de la garde). Les gains ne s'additionnent
--   pas et changent avec l'équipement. Taux de butin : ForeverLevelingBiS, absents pour beaucoup de boss.
-- Bijoux à utiliser : l'Essence d'Eranikus enchaînée a 10 min de recharge et le Messager du boulet de canon 5 min.
--   Leur gain vaut pour un combat de 1 min où ils sont prêts, bien moins en moyenne sur un donjon entier.
--   Simulés sur 10 min : Coeur de Wyrmthalak +6,6, Main de justice +4,3, Messager +2,5, Essence 0.
--   Hors budget à l'hôtel des ventes (~430 po pièce) : Destinée (647, ~+24) et Heaume Coeur-de-lion (12640, ~+14).
-- XP : les quêtes ne suffisent pas jusqu'au 60, d'où les étapes « enchaîne jusqu'au niveau N » (16 000 à 31 000 xp
--   par run de Zul'Farrak dans le journal de ForeverDungeonJournal). Plus lent que le speedrun, mieux équipé.
-- Laissés : Stratholme (Masque du Condamné : la Visière de fureur est meilleure), Fléau du tréant (meilleure arme de la liste au
--   niveau 60, ~+16 contre ~+12, renvoyé au guide Prépa 60), Plaque de Blackhand (4974, Sommet du pic en raid).
-- Coupées : Aurius (5122, 5125 : même instance pour les deux côtés de Stratholme), quêtes à élites dehors (4122, 4121, 4132, 6135, 6136, 6163), tour des Maleterres de l'Est (5542 à 5848),
--   5281, 5282 (Egan), 5529, 5212, 5213, 7703, 5518, 5525 (Hache-tripes nord), et les coupes du speedrun donjons.
RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde Warrior
#name 53-60 Donjons et Stuff Guerrier
#displayname [FDP] Guerrier : donjons et équipement (53-60)
#version 1
#group Guide FDP (Horde)
#subgroup Classe
#next 49-60 Prépa 60 Armes

-- ===== Départ : règles du guide =====
step
    >>Ce guide enchaîne les donjons, avec leurs quêtes et l'équipement à viser. Dehors, il ne garde que les quêtes qui servent un donjon
    >>Tu joues seul : rejoins des groupes en dégâts. Les gains en DPS cités sont simulés avec l'équipement d'un guerrier Armes niveau 54, un objet à la fois
    >>|cRXP_WARN_Garde tes Réaux de Terremine ternis : un par boss et par jour, 150 au niveau 60 pour la cape et l'anneau de Baie-du-Butin|r
    +|cRXP_WARN_Vide ton journal : abandonne les vieilles quêtes que tu ne feras plus. Garde celles du Temple (4146, 3528)|r. Coche une fois fait

-- ===== Marais des Chagrins : quête de guerrier (deux objets garantis au Temple) =====
step
    #completewith STKarakul
    .goto Swamp of Sorrows,45.16,56.66,40 >>Vole vers Orgrimmar (passe chez ton entraîneur), prends le zeppelin pour Grom'gol et vole à Pierrêche. |cRXP_WARN_Sans ce point de vol : à cheval vers l'est, par le Défilé de Deuillevent|r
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
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en dégâts. Pas de groupe ? Charge le guide « 53-55 Speedrun Guerrier Donjons » (ou 55-59) et fais ses quêtes dehors en attendant|r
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
    >>Choisis la |cRXP_LOOT_Visière de fureur|r (casque, ~+5 DPS)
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
    >>Équipement à viser : Temple englouti
    >>|cRXP_LOOT_Visière de fureur|r (casque, ~+5 DPS), donnée par les plumes vaudou : c'est ta priorité
    >>|cRXP_LOOT_Essence d'Eranikus enchaînée|r (bijou à utiliser, recharge 10 min), donnée par la quête de l'Ombre d'Eranikus. Pour un boss court seulement : ~+18 DPS sur 1 min, rien sur 10 min
    +|cRXP_WARN_Quête pas finie ? Retourne au Temple, ces deux objets sont garantis|r. Coche pour continuer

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

-- ===== Steppes ardentes : quêtes des Profondeurs =====
step
    #completewith BRDArriveeCrete
    .goto Burning Steppes,65.69,24.22,40 >>Vole vers la Crête de la flamme, à l'est des Steppes ardentes
    .isQuestAvailable 4136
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
    .goto Burning Steppes,66.06,21.95
    >>Parle à |cRXP_FRIENDLY_Yuka Screwspigot|r
    .turnin 4324 >>Rends Yuka Screwspigot
    .target 9544
    .isOnQuest 4324
step
    #completewith BRDCyrus
    .goto Burning Steppes,95.09,31.56,40 >>Va voir |cRXP_FRIENDLY_Cyrus Therepentous|r, tout à l'est des Steppes ardentes
    .isQuestAvailable 4024
step
    #label BRDCyrus
    .goto Burning Steppes,95.09,31.56
    >>Parle à |cRXP_FRIENDLY_Cyrus Therepentous|r. |cRXP_WARN_Le Drake noir frénétique (élite) rôde à côté|r
    .accept 4022 >>Accepte Un goût de flammes
    .turnin 4022 >>Rends Un goût de flammes
    .accept 4024 >>Accepte Un goût de flammes
    .target 9459
    .isQuestTurnedIn 3481
step
    .goto Burning Steppes,95.09,31.56
    >>Parle à |cRXP_FRIENDLY_Cyrus Therepentous|r
    .accept 4023 >>Accepte Un goût de flammes
    .target 9459
    .isQuestAvailable 3481
    >>|cRXP_WARN_Suite en deux quêtes pour les Spallières en peau de wyrm (~+3 DPS). Le drake est un élite 54 : pas à l'aise seul ? Passe|r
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

-- ===== Profondeurs de Rochenoire : premier passage =====
step
    #completewith BRDEntreeBRD1
    .goto Searing Gorge,34.84,30.87,40 >>Retourne à Kargath et vole vers la Halte du Thorium (Gorge des Vents brûlants)
    .isOnQuest 4081
step
    #label BRDEntreeBRD1
    .goto Searing Gorge,34.80,83.80,20 >>Va au sud jusqu'à l'entrée du Mont Rochenoire, descends jusqu'au portail et entre dans les Profondeurs de Rochenoire. |cRXP_WARN_Groupe de 5 conseillé|r
    .isOnQuest 4081
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en dégâts. Pas de groupe ? Charge le guide « 53-55 Speedrun Guerrier Donjons » (ou 55-59) et fais ses quêtes dehors en attendant|r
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
step
    >>Équipement à viser : Profondeurs, début
    >>|cRXP_LOOT_Cotte d'anneaux de gladiateur sauvage|r (torse, ~+5 DPS) : |cRXP_ENEMY_Gorosh le Derviche|r, ~12 %, un boss sur six dans l'arène
    >>|cRXP_LOOT_Espauliers du Sombre gardien|r (~+2 DPS) : |cRXP_ENEMY_Gardien Stilgiss|r, ~19 %
    +|cRXP_WARN_Ne refais pas de passage exprès : tu y retournes pour l'empereur|r. Coche pour continuer

-- ===== Orgrimmar : Thrall et hôtel des ventes =====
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
    >>Achète à l'hôtel des ventes les |cRXP_LOOT_Gantelets diablosaures|r (~13 po) et les |cRXP_LOOT_Jambières diablosaures|r (~28 po, à porter au niveau 55). Porte les deux ensemble pour le bonus
    +C'est fait
    .isQuestAvailable 4004
step
    >>Facultatif : Maraudon, pour l'|cRXP_LOOT_Anneau de noirepierre|r (~+4 DPS, ~25 %) sur la |cRXP_ENEMY_Princesse Theradras|r. Rejoins un groupe qui va droit au dernier boss
    +|cRXP_WARN_Peu d'XP à ton niveau : deux essais au plus|r. Coche pour continuer

-- ===== Profondeurs de Rochenoire : l'empereur =====
step
    #completewith BRDEntreeBRD2
    .goto Searing Gorge,34.84,30.87,40 >>Prends le zeppelin pour Undercity ou Grom'gol, vole à Kargath, puis à la Halte du Thorium
    .isOnQuest 4003
step
    #label BRDEntreeBRD2
    .goto Searing Gorge,34.80,83.80,20 >>Entre à nouveau dans les Profondeurs de Rochenoire. |cRXP_WARN_Groupe de 5 conseillé|r
    .isOnQuest 4003
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en dégâts. Pas de groupe ? Charge le guide « 53-55 Speedrun Guerrier Donjons » (ou 55-59) et fais ses quêtes dehors en attendant|r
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
step
    >>Équipement à viser : Profondeurs, empereur
    >>|cRXP_LOOT_Main de justice|r (bijou, ~+4 DPS tout le temps) : |cRXP_ENEMY_Empereur Dagran Thaurissan|r
    >>|cRXP_LOOT_Cotte d'anneaux de gladiateur sauvage|r (torse, ~+5 DPS) : |cRXP_ENEMY_Gorosh le Derviche|r, ~12 %, un boss sur six dans l'arène
    +|cRXP_WARN_Pas tombé ? Refais le donjon si tu y gagnes encore de l'XP, sinon continue|r. Coche pour continuer
step
    .xp 55 >>Enchaîne les Profondeurs jusqu'au niveau 55, requis pour les quêtes du Pic Rochenoire

-- ===== Bas du pic Rochenoire : prises =====
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .accept 4903 >>Accepte Ordre du chef de guerre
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
    #label PICKibler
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
    #label PICEntreePic
    .goto Eastern Kingdoms,48.95,63.89,20 >>Va au Mont Rochenoire (au nord des Steppes ardentes), monte jusqu'à l'entrée du Pic Rochenoire et entre dans l'instance avec ton groupe
    .isOnQuest 4903
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en dégâts. Pas de groupe ? Charge le guide « 53-55 Speedrun Guerrier Donjons » (ou 55-59) et fais ses quêtes dehors en attendant|r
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
    >>Choisis les |cRXP_LOOT_Spallières en peau de wyrm|r (épaules, ~+3 DPS)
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
    >>Choisis les |cRXP_LOOT_Poignes de fer de Voone|r (gants, ~+2 DPS), ou le |cRXP_LOOT_Corset d'Omokk|r (ceinture, ~+2 DPS) si tu portes les diablosaures
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .accept 4941 >>Accepte Sagesse d'Eitrigg
    .target 9077
    .isQuestTurnedIn 4903
step
    >>Équipement à viser : Bas du pic
    >>|cRXP_LOOT_Coeur de Wyrmthalak|r (bijou, niveau 56, ~+7 DPS tout le temps : le meilleur bijou du guide) : |cRXP_ENEMY_Seigneur Wyrmthalak|r, dernier boss
    >>|cRXP_LOOT_Ceinturon de tireur d'élite|r (niveau 56, ~+4 DPS) : |cRXP_ENEMY_Urok Hurleruine|r, invoqué avec la quête de Warosh
    +|cRXP_WARN_Pas tombé ? Refais le donjon si tu y gagnes encore de l'XP, sinon continue|r. Coche pour continuer
step
    .xp 56 >>Enchaîne le Bas du pic jusqu'au niveau 56, requis pour Hache-tripes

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

-- ===== Hache-tripes : ailes est et ouest =====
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
step
    .goto Kalimdor,43.84,67.41,20 >>Va à Hache-tripes, au centre de Féralas, et entre dans l'aile est
    .isOnQuest 7441
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en dégâts. Pas de groupe ? Charge le guide « 53-55 Speedrun Guerrier Donjons » (ou 55-59) et fais ses quêtes dehors en attendant|r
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
    .goto Kalimdor,42.98,67.73,20 >>Entre dans l'aile ouest (Clé en croissant)
    .isOnQuest 7481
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
step
    >>Équipement à viser : Hache-tripes
    >>|cRXP_LOOT_Arc du satyre|r (~+2 DPS) : |cRXP_ENEMY_Zevrim Thornhoof|r, aile est
    >>|cRXP_LOOT_Gantelets de précision|r (~+2 DPS) : |cRXP_ENEMY_Illyanna Ravenoak|r, aile ouest, si tu n'as pas les diablosaures
    +|cRXP_WARN_Pas tombé ? Refais le donjon si tu y gagnes encore de l'XP, sinon continue|r. Coche pour continuer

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

-- ===== Undercity, Barricade et Caer Darrow =====
step
    #completewith SCHEva
    .goto Undercity,63.90,44.08,60 >>Prends le zeppelin d'Orgrimmar pour Undercity, puis suis la route de l'est jusqu'à la Barricade
    .isQuestAvailable 5341
    .isNotOnQuest 5341
step
    .goto Tirisfal Glades,83.06,71.60
    >>Parle à |cRXP_FRIENDLY_Alexi Barov|r
    .accept 5341 >>Accepte Fortune de la famille Barov
    .target 11022
step
    #completewith SCHEva
    .goto Western Plaguelands,70.22,73.71,40 >>Va à Caer Darrow, l'île du lac au sud-est des Maleterres de l'Ouest
step
    #label SCHEva
    .goto Western Plaguelands,70.22,73.71
    >>Parle à |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5382 >>Accepte Docteur Theolen Krastinov, le boucher
    .target 11216

-- ===== Scholomance : premier passage =====
step
    .goto Western Plaguelands,69.40,72.80,15 >>Entre dans Scholomance, sous le château de Caer Darrow, avec ton groupe. |cRXP_WARN_Il faut la clé squelette sur un membre du groupe (chaîne de la clé : guide FDP de Scholomance)|r
    .isOnQuest 5382
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en dégâts. Pas de groupe ? Charge le guide « 53-55 Speedrun Guerrier Donjons » (ou 55-59) et fais ses quêtes dehors en attendant|r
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
    >>|cRXP_WARN_Ton groupe est parti ? Fais-le à la prochaine run de Scholomance|r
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
    >>|cRXP_WARN_Ton groupe est parti ? Fais-le à la prochaine run de Scholomance|r
step
    .goto Western Plaguelands,70.22,73.71
    >>Parle à |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin 5384 >>Rends Kirtonos le héraut
    .target 11216
    .isQuestComplete 5384
step
    .xp 57 >>Enchaîne Scholomance (et Stratholme) jusqu'au niveau 57, requis pour la chaîne de Ras Murmegivre, qui finit par une épée à deux mains garantie
step
    .goto Western Plaguelands,70.57,74.11
    >>Parle au |cRXP_FRIENDLY_Magistrat Marduke|r
    .accept 5461 >>Accepte L'humain, Ras Murmegivre
    .target 11286
step
    >>Équipement à viser : Scholomance
    >>|cRXP_LOOT_Cuirasse de la pierre tombale|r (torse, niveau 57, ~+3 DPS) : |cRXP_ENEMY_Sombre Maître Gandling|r, si tu n'as pas la cotte de gladiateur
    >>|cRXP_LOOT_Bottes du Déchirevent|r (~+2 DPS) : |cRXP_ENEMY_Kirtonos le Héraut|r
    +|cRXP_WARN_Pas tombé ? Refais le donjon si tu y gagnes encore de l'XP, sinon continue|r. Coche pour continuer

-- ===== Livre du souvenir : Stromgarde =====
step
    .goto Tirisfal Glades,83.06,71.60
    >>Passe par la Barricade et parle à |cRXP_FRIENDLY_Alexi Barov|r
    .turnin 5341 >>Rends Fortune de la famille Barov
    .target 11022
    .isQuestComplete 5341
step
    #completewith SCHSouvenirScholo
    .goto Arathi Highlands,27.60,66.00,40 >>Va aux ruines de Stromgarde, au sud-ouest des Hautes-terres d'Arathi (à cheval par Moulin-de-Tarren et le Mur de Thoradin)
    .isOnQuest 5461
step
    #label SCHSouvenirScholo
    .goto Arathi Highlands,27.60,66.00
    >>Fouille les ruines de Stromgarde et ramasse le |cRXP_PICK_Livre du souvenir|r (plusieurs emplacements possibles dans la ville)
    .complete 5461,1 --Livre du souvenir
    .isOnQuest 5461
step
    #completewith SCHMardukeScholo1
    .goto Western Plaguelands,70.57,74.11,40 >>Retourne à Caer Darrow
    .isQuestComplete 5461
step
    #label SCHMardukeScholo1
    .goto Western Plaguelands,70.57,74.11
    >>Parle au |cRXP_FRIENDLY_Magistrat Marduke|r
    .turnin 5461 >>Rends L'humain, Ras Murmegivre
    .accept 5462 >>Accepte Le moribond, Ras Murmegivre
    .target 11286
    .isQuestComplete 5461
step
    .goto Western Plaguelands,70.57,74.11
    >>Parle au |cRXP_FRIENDLY_Magistrat Marduke|r
    .accept 5462 >>Accepte Le moribond, Ras Murmegivre
    .target 11286
    .isQuestTurnedIn 5461

-- ===== Chapelle de l'Espoir de Lumière =====
step
    #completewith SCHLeonidScholo1
    .goto Eastern Plaguelands,71.89,48.29,40 >>Va à la chapelle de l'Espoir de Lumière
    .isOnQuest 5462
step
    #label SCHLeonidScholo1
    .goto Eastern Plaguelands,71.89,48.29
    >>Parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r, dans la chapelle
    .turnin 5462 >>Rends Le moribond, Ras Murmegivre
    .accept 5463 >>Accepte Le cadeau de Menethil
    .target 11036
step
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

-- ===== Stratholme, côté vivant =====
step
    #sticky
    >>Ouvre les |cRXP_PICK_Caisses de fournitures|r dans les rues pour l'|cRXP_LOOT_Eau sacrée de Stratholme|r. Certaines lâchent des rats ou des insectes
    >>|cRXP_WARN_Pas toutes les caisses en ont : partagez-les. Finis côté mort-vivant si besoin|r
    .complete 5243,1 --Eau sacrée de Stratholme (5)
    .isOnQuest 5243
step
    #label STREntreeVivant
    .goto Eastern Plaguelands,26.52,10.36,20 >>Va à la porte principale de Stratholme, au nord des Maleterres de l'est, et entre dans l'instance
    .isOnQuest 5251
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en dégâts. Pas de groupe ? Charge le guide « 53-55 Speedrun Guerrier Donjons » (ou 55-59) et fais ses quêtes dehors en attendant|r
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
    >>Tue le |cRXP_ENEMY_Grand croisé Dathrohan|r, qui devient |cRXP_ENEMY_Balnazzar|r, dernier boss du côté vivant, et ramasse la |cRXP_LOOT_Tête de Balnazzar|r. Garde-la : elle lance sa quête une fois L'archiviste rendue
    .collect 13250,1 --Tête de Balnazzar
    .mob 10812
    .mob 10813
    .isQuestAvailable 5262

-- ===== Chapelle, entre les deux côtés =====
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
step
    >>Équipement à viser : Stratholme, côté vivant
    >>|cRXP_LOOT_Fléau démoniaque|r (épée à deux mains, ~+11 DPS) : |cRXP_ENEMY_Balnazzar|r. Niveau 58 pour la porter, garde-la dans ton sac en attendant
    >>|cRXP_LOOT_Messager du boulet de canon|r (bijou à utiliser, niveau 56, ~+11 DPS sur 1 min, ~+3 sur 10 min) : |cRXP_ENEMY_Maître canonnier Willey|r
    +|cRXP_WARN_Pas tombé ? Refais le donjon si tu y gagnes encore de l'XP, sinon continue|r. Coche pour continuer

-- ===== Stratholme, côté mort-vivant =====
step
    #label STREntreeMort
    .goto Eastern Plaguelands,41.45,17.74,20 >>Va à l'entrée de service de Stratholme, au nord-est de la ville, et entre dans l'instance
    .isOnQuest 5263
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
    >>Dans la salle du baron, trouve le |cRXP_PICK_Don de Menethil|r, une rune de terre impie au sol. Pose-y le |cRXP_LOOT_Livre du souvenir|r, puis reprends la quête qui apparaît
    .accept 5464 >>Accepte Le cadeau de Menethil
    .isQuestTurnedIn 5463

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
    >>Parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r
    .turnin 5464 >>Rends Le cadeau de Menethil
    .accept 5465 >>Accepte Souvenir lié
    .target 11036
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Parle à |cRXP_FRIENDLY_Leonid Barthalomew le Révéré|r. |cRXP_WARN_Eau sacrée pas finie : ouvre d'autres caisses lors d'une prochaine run, puis reviens|r
    .turnin 5243 >>Rends Les demeures du Sacré
    .target 11036
    .isQuestComplete 5243
step
    >>Équipement à viser : Stratholme, côté mort-vivant
    >>|cRXP_LOOT_Jambières de vaillance|r (~+2 DPS, ~11 %), |cRXP_LOOT_Cape du baron noir|r (~+2 DPS, ~15 %) et |cRXP_LOOT_Lame runique du baron Rivendare|r (~+8 DPS) : |cRXP_ENEMY_Baron Rivendare|r
    +|cRXP_WARN_Pas tombé ? Refais le donjon si tu y gagnes encore de l'XP, sinon continue|r. Coche pour continuer

-- ===== Scholomance : Ras Murmegivre =====
step
    #completewith SCHMardukeScholo2
    .goto Western Plaguelands,70.57,74.11,40 >>Retourne à Caer Darrow
    .isOnQuest 5465
step
    #label SCHMardukeScholo2
    .goto Western Plaguelands,70.57,74.11
    >>Parle au |cRXP_FRIENDLY_Magistrat Marduke|r
    .turnin 5465 >>Rends Souvenir lié
    .accept 5466 >>Accepte La Liche, Ras Murmegivre
    .target 11286
step
    .goto Western Plaguelands,69.40,72.80,15 >>Entre de nouveau dans Scholomance avec ton groupe
    .isOnQuest 5466
step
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
    >>Choisis la |cRXP_LOOT_Lame de guerre de Caer Darrow|r (épée à deux mains, ~+10 DPS) si tu n'as pas le Fléau démoniaque

-- ===== Jusqu'au 60 =====
step
    .xp 60 >>Enchaîne Stratholme et Scholomance jusqu'au 60, là où il te manque un objet. |cRXP_WARN_Marre des donjons ? Le guide Mont Hyjal donne ~374 000 xp de quêtes|r
step
    #label FinDonjonsStuff
    +|cRXP_WARN_Niveau 60. La suite est dans le guide Prépa 60 Armes : Fléau du tréant à Hache-tripes, réaux de Baie-du-Butin et enchantements|r. Coche pour continuer
]])
