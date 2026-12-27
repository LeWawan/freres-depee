if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : donjons et équipement, prêtre (soin d'abord, Ombre en second), Horde, 51-60, pour un joueur seul qui
-- rejoint des groupes. Pendant prêtre de Horde-Speedrun-Guerrier-DonjonsStuff.lua : mêmes donjons dans le même ordre
-- dès les Profondeurs, donc jouable avec un guerrier qui suit le sien. Non testé en jeu.
-- Équipement : butin des donjons et récompenses des quêtes notés avec les poids « holy » et « shadow » niveaux 55-59 de
--   ForeverLevelingBiS (ModelWeights), sans simulateur, sans bonus d'ensemble ni effets à déclenchement. À emplacement
--   égal, la meilleure pièce est citée en premier. Taux de butin : ForeverLevelingBiS, absents pour beaucoup de boss.
-- Hôtel des ventes : prix EU Normal, Horde, relevés le 27 décembre 2026 (Goldwright). L'ensemble en tisse-terrestre coûte
--   2 à 4 po la pièce et bat la Collerette de dévot (Scholomance) et la Couronne de Caer Darrow : ces deux têtes sont
--   laissées. Hors budget : étoffe lunaire (115 à 360 po pièce), Bâton des bois luminescent (812, ~250 po).
-- XP : les quêtes ne suffisent pas jusqu'au 60, d'où les étapes « enchaîne jusqu'au niveau N ».
-- Coupées : 4022, 4023, 4024 (Cyrus : drake élite 54 pour une ceinture moins bonne que celle à 4 po), 8254 (envoi
--   facultatif vers Ogtinc), 5122, 5125 (Aurius), 4122, 4121, 4132, 6135, 6136, 6163 (élites dehors), 5542 à 5848
--   (Maleterres de l'Est), 5281, 5282, 5529, 5212, 5213, 7703, 5518, 5525 (Hache-tripes nord), 4201, 4062, 4063, 7201,
--   et les coupes du speedrun donjons guerrier.
RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde Priest
#name 51-60 Donjons et Stuff Prêtre
#displayname [FDP] Prêtre : donjons et équipement (51-60)
#version 1
#group Guide FDP (Horde)
#subgroup Classe

-- ===== Départ : règles du guide =====
step
    .xp 51 >>Monte au niveau 51
step
    >>Ce guide enchaîne les donjons, avec leurs quêtes et l'équipement à viser. Dehors, il ne garde que les quêtes qui servent un donjon
    >>Rejoins les groupes en soigneur, même avec des talents Ombre : tu trouveras bien plus vite
    >>Pour chaque donjon, « Soin » est ta priorité et « Ombre » sert à jouer dehors. À emplacement égal, la meilleure pièce est citée en premier
    >>|cRXP_WARN_Garde tes Réaux de Terremine ternis : un par boss et par jour|r
    +|cRXP_WARN_Vide ton journal : abandonne les vieilles quêtes que tu ne feras plus. Garde celles du Temple (4146, 3528)|r. Coche une fois fait
step
    >>Achète à l'hôtel des ventes d'Orgrimmar, pour ~16 po en tout :
    >>|cRXP_LOOT_Gilet en tisse-fantôme|r (~5 po), |cRXP_LOOT_Corde en tisse-terrestre|r (~4 po), |cRXP_LOOT_Bottes en tisse-terrestre|r (~4 po), |cRXP_LOOT_Gants en tisse-terrestre|r (~3 po)
    >>|cRXP_WARN_Déjà mieux sur une pièce ? Ne la remplace pas|r
    +C'est fait

-- ===== Azshara : quête de prêtre (finit au Temple) =====
step
    #completewith STOgtinc
    .goto Azshara,42.40,42.62,40 >>Passe chez ton entraîneur, puis vole d'Orgrimmar à Valormok, en Azshara
    .isQuestAvailable 8255
step
    #label STOgtinc
    .goto Azshara,42.40,42.62
    >>Va au sommet des falaises au nord-est des ruines d'Eldarath. Parle à |cRXP_FRIENDLY_Ogtinc|r
    .accept 8255 >>Accepte Courser les coursiers
    .target 8405
step
    .goto Azshara,50.74,25.64
    >>Tue les |cRXP_ENEMY_Coursiers Sabots-de-mousse|r pour les |cRXP_LOOT_Glandes de coursier en bonne santé|r
    .complete 8255,1 --Glande de coursier en bonne santé (4)
    .mob 8761
    .isOnQuest 8255
step
    .goto Azshara,42.40,42.62
    >>Retourne voir |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8255 >>Rends Courser les coursiers
    .accept 8256 >>Accepte L'ichor de non-mort
    .target 8405
step
    .goto Azshara,16.57,69.40
    >>A l'ouest, tue les |cRXP_ENEMY_Apparitions|r et les |cRXP_ENEMY_Jeunes liches bien-nées|r pour un |cRXP_LOOT_Ichor de non-mort|r
    .complete 8256,1 --Ichor de non-mort
    .mob 6116
    .mob 6117
    .isOnQuest 8256
step
    .goto Azshara,42.40,42.62
    >>Retourne voir |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8256 >>Rends L'ichor de non-mort
    .accept 8257 >>Accepte Le sang de Morphaz
    .target 8405

-- ===== Marais des Chagrins : trajet =====
step
    #completewith STKarakul
    .goto Swamp of Sorrows,45.16,56.66,40 >>Vole vers Orgrimmar, prends le zeppelin pour Grom'gol et vole à Pierrêche. |cRXP_WARN_Sans ce point de vol : à cheval vers l'est, par le Défilé de Deuillevent|r
    .isQuestAvailable 8257
step
    #label STKarakul
    .goto Swamp of Sorrows,45.16,56.66
    >>Parle à |cRXP_FRIENDLY_Karakul l'aubergiste|r : tu reviendras ici par la pierre de foyer après l'instance
    .home >>Fixe ta pierre de foyer à Pierrêche
    .target 6930
    .isQuestAvailable 8257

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
    .isOnQuest 8257
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en soigneur. Pas de groupe ? Charge un guide de région de ton niveau et fais ses quêtes en attendant|r
step
    >>Remonte au niveau supérieur. Le groupe tue les six trolls des balcons pour ouvrir la salle de |cRXP_ENEMY_Jammal'an le prophète|r, puis Jammal'an
    +|cRXP_ENEMY_Jammal'an|r est mort. Coche pour continuer
    .mob 5710
    .isOnQuest 8257
step
    >>Remplis l'|cRXP_LOOT_Oeuf d'Hakkar|r auprès des |cRXP_ENEMY_Gardes de sang Hakkar'i|r pour invoquer l'|cRXP_ENEMY_Avatar d'Hakkar|r, puis tue-le. |cRXP_WARN_Déroulé non vérifié en jeu (note de ForeverDungeonJournal)|r
    .complete 3528,1 --Oeuf d'Hakkar rempli
    .use 10465
    .mob 8438
    .mob 8443
    .isOnQuest 3528
step
    >>Passe les dragons verts et tue |cRXP_ENEMY_Morphaz|r pour le |cRXP_LOOT_Sang de Morphaz|r
    .complete 8257,1 --Sang de Morphaz
    .mob 5719
    .isOnQuest 8257
step
    >>Tue l'|cRXP_ENEMY_Ombre d'Eranikus|r au fond de son antre. Ramasse l'|cRXP_LOOT_Essence d'Eranikus|r et utilise-la pour lancer la quête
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
    .isOnQuest 8257

-- ===== Marais des Chagrins : rendus =====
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
    >>Soin : |cRXP_LOOT_Etreinte du serpent des vents|r (robe) sur l'|cRXP_ENEMY_Ombre d'Hakkar|r. |cRXP_WARN_Il faut un joueur qui a l'Oeuf d'Hakkar, donc la quête Le dieu Hakkar|r
    >>Soin : |cRXP_LOOT_Kilt du prophète atal'ai|r (~28 %), |cRXP_LOOT_Gants du prophète atal'ai|r et |cRXP_LOOT_Habit du prophète atal'ai|r sur |cRXP_ENEMY_Jammal'an le prophète|r, |cRXP_LOOT_Oeil de dragon|r (collier) sur l'|cRXP_ENEMY_Ombre d'Eranikus|r
    >>Ombre et soin : |cRXP_LOOT_Bâton d'Hakkar|r sur l'|cRXP_ENEMY_Avatar d'Hakkar|r
    +|cRXP_WARN_Pas tombé ? Refais le donjon si tu y gagnes encore de l'XP, sinon continue|r. Coche pour continuer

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
    >>Descends par les chaînes jusqu'au portail des Profondeurs de Rochenoire et tue le |cRXP_ENEMY_Grand seigneur Pyron|r, dans la carrière juste devant le portail (élite 52). |cRXP_WARN_Ne le tente pas seul : fais-toi aider par un joueur qui attend au portail|r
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
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en soigneur. Pas de groupe ? Charge un guide de région de ton niveau et fais ses quêtes en attendant|r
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
    >>Soin : |cRXP_LOOT_Pantalon du grand concepteur|r sur |cRXP_ENEMY_Fineous Darkvire|r (~27 %) : excellent, tu le gardes jusqu'au 60
    >>Soin : |cRXP_LOOT_Mantelet de l'espoir perdu|r sur le |cRXP_ENEMY_Seigneur Roccor|r, |cRXP_LOOT_Protège-mains loyaux de Verek|r (poignets) sur |cRXP_ENEMY_Verek|r, |cRXP_LOOT_Marteau de béatitude|r au combat des Sept, ou dans le Coffre sombre de la chambre forte |cRXP_WARN_(les sources se contredisent)|r
    >>Ombre : |cRXP_LOOT_Fût de brassomancie|r (tête) sur |cRXP_ENEMY_Plugger Spazzring|r, |cRXP_LOOT_Bottes de concentration|r sur le |cRXP_ENEMY_Seigneur golem Argelmach|r (~36 %)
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
    >>Achète à l'hôtel des ventes le |cRXP_LOOT_Mantelet en tisse-terrestre|r (~2 po, niveau 52), si tu n'as pas celui de l'espoir perdu
    >>Pas eu le pantalon de |cRXP_ENEMY_Fineous Darkvire|r ? Prends les |cRXP_LOOT_Jambières en tisse-terrestre|r (soin, ~4 po, niveau 53) ou le |cRXP_LOOT_Pantalon en tisse-fantôme|r (Ombre, ~3 po, niveau 53)
    +C'est fait
    .isQuestAvailable 4004
step
    #completewith STGreta
    .goto Felwood,51.21,82.11,40 >>Vole d'Orgrimmar au sanctuaire d'Emeraude, au sud du Gangrebois
    .isQuestComplete 8257
step
    #label STGreta
    .goto Felwood,51.21,82.11
    >>Parle à |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 8257 >>Rends Le sang de Morphaz
    .target 10922
    .isQuestComplete 8257
    >>Récompenses : |cRXP_LOOT_Chapelet béni|r (bijou de soin) et |cRXP_LOOT_Bâton de malheur|r (baguette d'Ombre). |cRXP_WARN_Si le jeu te fait choisir, prends le chapelet pour soigner|r

-- ===== Profondeurs de Rochenoire : l'empereur =====
step
    #completewith BRDEntreeBRD2
    .goto Searing Gorge,34.84,30.87,40 >>Rentre à Orgrimmar, prends le zeppelin pour Undercity ou Grom'gol, vole à Kargath, puis à la Halte du Thorium
    .isOnQuest 4003
step
    #label BRDEntreeBRD2
    .goto Searing Gorge,34.80,83.80,20 >>Entre à nouveau dans les Profondeurs de Rochenoire. |cRXP_WARN_Groupe de 5 conseillé|r
    .isOnQuest 4003
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en soigneur. Pas de groupe ? Charge un guide de région de ton niveau et fais ses quêtes en attendant|r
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
    >>Soin : |cRXP_LOOT_Bâton guide de sagesse|r et |cRXP_LOOT_Sceptre royal de Thaurissan|r (main gauche) sur l'|cRXP_ENEMY_Empereur Dagran Thaurissan|r. |cRXP_WARN_Garde le sceptre : il ira avec une arme à une main plus tard|r
    >>Soin : |cRXP_LOOT_Pantalon du grand concepteur|r sur |cRXP_ENEMY_Fineous Darkvire|r (~27 %), |cRXP_LOOT_Mantelet de l'espoir perdu|r sur le |cRXP_ENEMY_Seigneur Roccor|r, |cRXP_LOOT_Bijou de connaissance|r (bijou) sur l'|cRXP_ENEMY_Ambassadeur Cinglefouet|r
    >>Ombre : |cRXP_LOOT_Robe de la couronne royale|r sur l'|cRXP_ENEMY_Empereur|r
    +|cRXP_WARN_Pas tombé ? Refais le donjon si tu y gagnes encore de l'XP, sinon continue|r. Coche pour continuer
step
    .xp 55 >>Enchaîne les Profondeurs jusqu'au niveau 55, requis pour les quêtes du Pic Rochenoire. |cRXP_WARN_C'est le plus long palier du guide : pour varier, fais les guides de région Un'Goro (51-52), Gangrebois (51-54) ou Maleterres de l'Ouest (53-55)|r

-- ===== Bas du pic Rochenoire : prises =====
step
    >>Niveau 55 : |cRXP_WARN_à partir d'ici, le guide du guerrier « donjons et équipement » fait les mêmes donjons dans le même ordre. Joue avec un guerrier de ton niveau si tu en as un|r
    +J'ai compris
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
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en soigneur. Pas de groupe ? Charge un guide de région de ton niveau et fais ses quêtes en attendant|r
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
    .goto Badlands,5.88,47.63
    >>Vole vers Kargath et parle à |cRXP_FRIENDLY_Lexlort|r
    .turnin 4983 >>Rends Rapport de reconnaissance de Bijou
    .target 9080
    .isOnQuest 4983
    >>Choisis les |cRXP_LOOT_Gants de Librevent|r (soin)
step
    .goto Badlands,5.96,47.73
    >>Parle à |cRXP_FRIENDLY_Galamav le Tireur d'élite|r
    .turnin 4724 >>Rends La maîtresse de meute
    .target 9081
    .isQuestComplete 4724
    >>Choisis la |cRXP_LOOT_Robe d'Astoria|r, surtout utile en Ombre
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .turnin 4903 >>Rends Ordre du chef de guerre
    .accept 4941 >>Accepte Sagesse d'Eitrigg
    .target 9077
    .isQuestComplete 4903
    >>Choisis les |cRXP_LOOT_Menottes de Wyrmthalak|r (poignets de soin)
step
    .goto Badlands,5.81,47.52
    >>Parle au |cRXP_FRIENDLY_Chef de guerre Goretooth|r
    .accept 4941 >>Accepte Sagesse d'Eitrigg
    .target 9077
    .isQuestTurnedIn 4903
step
    >>Équipement à viser : Bas du pic
    >>Soin : |cRXP_LOOT_Jambières du tondeur de loups|r sur |cRXP_ENEMY_Gizrul l'esclavagiste|r, si tu n'as pas celles de |cRXP_ENEMY_Fineous|r. |cRXP_LOOT_Anneau de rosette|r sur |cRXP_ENEMY_Urok Hurleruine|r, invoqué avec la quête de Warosh
    >>Ombre : |cRXP_LOOT_Bâton du refuge|r (niveau 56) sur le |cRXP_ENEMY_Seigneur Wyrmthalak|r, |cRXP_LOOT_Pantalon du voile céleste|r sur le |cRXP_ENEMY_Généralissime Omokk|r, |cRXP_LOOT_Mains de puissance|r sur l'|cRXP_ENEMY_Intendant Zigris|r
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
    >>Choisis l'|cRXP_LOOT_Oeil d'Orgrimmar|r (anneau, puissance des sorts)
step
    >>Achète à l'hôtel des ventes, à porter dès le niveau 56 :
    >>Soin : |cRXP_LOOT_Couronne en tisse-terrestre|r (~3 po). Elle bat les coiffes de donjon : garde-la jusqu'au 60
    >>Ombre : |cRXP_LOOT_Chaperon en gangrétoffe|r (~10 po) et |cRXP_LOOT_Robe en gangrétoffe|r (~14 po)
    +C'est fait
    .isQuestAvailable 7441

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
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en soigneur. Pas de groupe ? Charge un guide de région de ton niveau et fais ses quêtes en attendant|r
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
    >>Choisis la |cRXP_LOOT_Culotte d'incantateur|r, surtout utile en Ombre
step
    .goto Feralas,76.18,43.83
    >>Parle à |cRXP_FRIENDLY_Talo Thornhoof|r
    .turnin 7489 >>Rends Le filet de Lethtendris
    .target 7776
    .isQuestComplete 7489
    >>Choisis le |cRXP_LOOT_Tisse-savoir|r (dague de soin, une main) : garanti, et avec une bonne main gauche il vaut les meilleurs bâtons
step
    .goto Feralas,74.40,44.00
    >>Parle au |cRXP_FRIENDLY_Sage Korolusk|r
    .turnin 7481 >>Rends Légendes elfiques
    .target 14373
    .isQuestComplete 7481
step
    >>Équipement à viser : Hache-tripes
    >>Soin : |cRXP_LOOT_Tisse-savoir|r, donné par la quête du filet : c'est ta priorité. |cRXP_LOOT_Bâtonnet de canalisation de Quel'dorai|r sur |cRXP_ENEMY_Lethtendris|r si tu n'as pas de main gauche
    >>Soin : |cRXP_LOOT_Corde de vigne-fouet|r (ceinture) sur |cRXP_ENEMY_Alzzin le Modeleur|r, aile est. |cRXP_LOOT_Pantalon du Padre|r sur |cRXP_ENEMY_Illyanna Ravenoak|r, aile ouest
    >>Soin et Ombre : |cRXP_LOOT_Cape d'amplification|r sur le |cRXP_ENEMY_Magistère Kalendris|r, aile ouest
    >>Ombre : |cRXP_LOOT_Lame de la Nouvelle lune|r (niveau 57) sur |cRXP_ENEMY_Immol'thar|r, aile ouest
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
    >>Choisis le |cRXP_LOOT_Diadème suprême|r si tu n'as pas la couronne en tisse-terrestre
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
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en soigneur. Pas de groupe ? Charge un guide de région de ton niveau et fais ses quêtes en attendant|r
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
    >>Choisis la |cRXP_LOOT_Rose de Pénélope|r (main gauche de soin) si tu n'as pas le sceptre de l'empereur
step
    .xp 57 >>Enchaîne Scholomance (et Stratholme) jusqu'au niveau 57, requis pour la chaîne de Ras Murmegivre
step
    .goto Western Plaguelands,70.57,74.11
    >>Parle au |cRXP_FRIENDLY_Magistrat Marduke|r
    .accept 5461 >>Accepte L'humain, Ras Murmegivre
    .target 11286
step
    >>Équipement à viser : Scholomance
    >>Soin : |cRXP_LOOT_Bâton de métanoïa|r (niveau 57) sur |cRXP_ENEMY_Jandice Barov|r, |cRXP_LOOT_Drapé tissâme|r (cape) sur |cRXP_ENEMY_Vectus|r, |cRXP_LOOT_Coeur du démon|r (collier) sur |cRXP_ENEMY_Kirtonos le Héraut|r
    >>Ombre : |cRXP_LOOT_Charge du maître|r (bâton, niveau 57) sur le |cRXP_ENEMY_Sombre Maître Gandling|r, |cRXP_LOOT_Pendentif du Noir conseiller|r sur |cRXP_ENEMY_Vectus|r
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
    >>|cRXP_WARN_Inscris-toi à la recherche de groupe dès maintenant, en soigneur. Pas de groupe ? Charge un guide de région de ton niveau et fais ses quêtes en attendant|r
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
    >>Choisis l'|cRXP_LOOT_Anneau du pénitent|r ou, sans mieux sur la tête, la |cRXP_LOOT_Couronne du pénitent|r
step
    >>Équipement à viser : Stratholme, côté vivant
    >>Soin : |cRXP_LOOT_Rédemption|r (bâton) et |cRXP_LOOT_Mantelet de la Croisade écarlate|r sur le |cRXP_ENEMY_Maître canonnier Willey|r : les deux meilleures pièces du guide à leur emplacement
    >>Soin : |cRXP_LOOT_Don des magi elfes|r (une main, niveau 58) sur |cRXP_ENEMY_Balnazzar|r, |cRXP_LOOT_Gants de dévot|r sur l'|cRXP_ENEMY_Archiviste Galford|r (~18 %)
    >>Ombre : |cRXP_LOOT_Livre des morts|r (main gauche, niveau 58) sur |cRXP_ENEMY_Balnazzar|r, |cRXP_LOOT_Idole glaciale de Krân|r (baguette) sur |cRXP_ENEMY_Krân|r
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
    >>Ouvre le |cRXP_PICK_Siège de l'Aube d'argent|r à côté de Maxwell. Choisis le |cRXP_LOOT_Croisé d'argent|r (bâton de soin) si tu n'as pas mieux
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
    >>Soin : |cRXP_LOOT_Robe de l'exalté|r (niveau 58) et |cRXP_LOOT_Pantalon de dévot|r (~11 %) sur le |cRXP_ENEMY_Baron Rivendare|r, |cRXP_LOOT_Chaîne de cou animée|r (niveau 57) sur |cRXP_ENEMY_Ramstein Grandgosier|r
    >>Soin et Ombre : |cRXP_LOOT_Chapeau de feutre cramoisi|r sur le |cRXP_ENEMY_Magistrat Barthilas|r
    >>Ombre : |cRXP_LOOT_Sceptre de l'Impie|r (une main, niveau 58) sur le |cRXP_ENEMY_Baron Rivendare|r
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
    >>Choisis la |cRXP_LOOT_Couronne de Caer Darrow|r si tu n'as pas la couronne en tisse-terrestre

-- ===== Jusqu'au 60 =====
step
    .xp 60 >>Enchaîne Stratholme et Scholomance jusqu'au 60, là où il te manque un objet. |cRXP_WARN_Marre des donjons ? Le guide Mont Hyjal donne ~374 000 xp de quêtes|r
step
    #label FinDonjonsStuffPretre
    >>Niveau 60. Ce qu'il reste à prendre :
    >>|cRXP_LOOT_Sceau de Fordring|r (anneau de soin) : suite de |cRXP_FRIENDLY_Tirion Fordring|r aux Maleterres de l'Est, jusqu'à En rêves
    >>|cRXP_LOOT_Protège-mains gordoks|r (gants) et tribut du roi : Hache-tripes nord
    +Guide terminé
]])
