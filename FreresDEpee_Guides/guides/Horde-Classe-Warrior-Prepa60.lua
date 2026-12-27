if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : équipement à réunir de 49 à 60 pour un guerrier Armes, Horde, donjons à 5 surtout.
-- Point de départ : liste « Pre-BiS Arms » de WoWSims Forever v1.0.139 (licence MIT, github.com/wowsims/forever).
-- Choix refaits au simulateur (wowsimcli 1.0.139, orc niveau 60, talents et rotation Armes de WoWSims, boss 63,
--   3 min, marge ±1). DPS cumulé, à talents et niveau égaux, sans buff / avec buffs courants (élixirs de force et
--   d'agilité supérieures, bocal à poissons et meule du camp), cri de guerre compris, sans buff de raid :
--   équipement d'un guerrier niveau 51 pris comme départ 263 / 291, + Maraudon 268 / 296, + Rochenoire 275 / 304,
--   + diablosaure 292 / 322, + pic, Scholomance, Hache-tripes et Stratholme 343 / 376, + collier de Tirion 348 / 381,
--   + réaux 358 / 392, + ceinture 368 / 403, + tous les enchantements 400 / 440. Liste WoWSims enchantée : 442 / 487.
--   Les gains cités plus bas et dans le guide sont ceux avec buffs. Les choix sont les mêmes sans.
-- Ordre : niveau requis, puis DPS gagné par po dépensée. Une étape finit quand l'objet est dans les sacs ou porté.
-- Taux de butin : ForeverLevelingBiS. Prix : hôtel des ventes EU Normal, Horde, relevés fin décembre 2026.
-- Écarts avec la liste WoWSims, et DPS perdu objet par objet :
-- - Fléau du tréant au lieu de Destin (647, ~410 po, -23), Masque du Condamné au lieu du Heaume Coeur-de-lion
--   (12640, ~435 po, -13), Cotte d'anneaux de gladiateur sauvage au lieu de la Tunique grumegueule (252484,
--   ~234 po, -4) : proposés à la fin, si l'or suit.
-- - Anneau de noirepierre au lieu de l'Anneau de Don Julio (19325, réputation exaltée d'Alterac, -5), Bottes du
--   Déchirevent au lieu des Bottes d'héroïsme (226857, longue suite de quêtes T0.5 dès 58, -1).
-- - Rune de capitaine de la garde (7862, Hinterlands) au lieu de la Plaque de Blackhand (4974) : même DPS.
-- - Pouvoir des Grumegueules (~62 po) ou Sangle des vaillants (100 réaux) : même DPS.
-- - Sanguinaire (19107, vallée d'Alterac) : ~1 DPS sur l'équipement de départ, laissé.
-- Réaux de Terremine ternis : règles et prix de ForeverDungeonJournal (un par boss et par jour dès le Temple
--   englouti, plafond 165). Pix Xizzix : QuestieDB.
-- Tirion : 5542 à 5848 sont dans le guide Stratholme, 5861, 5862 et 5944 (coupées des autres guides) sont ici.
-- Pas de quête d'XP ici : les guides de donjon les couvrent. Entrées : ForeverDungeonJournal. Non testé en jeu.

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde Warrior
#name 49-60 Prépa 60 Armes
#displayname [FDP] Guerrier : prépa 60 Armes (49-60)
#version 1
#group Guide FDP (Horde)
#subgroup Classe

-- ===== Dès 49 : Maraudon =====
step
    .xp 49 >>Monte au niveau 49
step
    >>Ce guide réunit ton équipement Armes pour le 60. Chaque étape se valide quand tu as l'objet
    >>|cRXP_WARN_Pas de chance au butin, ou déjà mieux ? Passe l'étape et reviens plus tard|r
    >>Prends en même temps les quêtes de chaque donjon avec son guide [FDP]
    +J'ai compris
step
    >>Garde tous tes |cRXP_LOOT_Réaux de Terremine ternis|r : un par boss et par jour, à partir du Temple englouti (plafond : 165)
    >>Il t'en faut 150 au niveau 60 pour la cape et l'anneau de Baie-du-Butin
    >>|cRXP_WARN_Ne les dépense pas avant|r
    +J'ai compris
step
    .goto Desolace,29.10,62.50
    >>Maraudon : tue la |cRXP_ENEMY_Princesse Theradras|r, le dernier boss
    >>Ramasse l'|cRXP_LOOT_Anneau de noirepierre|r (~25 %)
    .collect 17713,1 --Anneau de noirepierre
    .mob 12201

-- ===== Dès 52 : Profondeurs de Rochenoire =====
step
    .xp 52 >>Monte au niveau 52
step
    #completewith CotteGladiateur
    >>Pendant tes passages, tue le |cRXP_ENEMY_Gardien Stilgiss|r et ramasse les |cRXP_LOOT_Espauliers du Sombre gardien|r (~19 %)
    >>Petit gain : ne reviens pas exprès pour eux
    .collect 22241,1 --Espauliers du Sombre gardien
    .mob 9041
step
    #label CotteGladiateur
    .goto 1427,34.80,84.00
    >>Profondeurs de Rochenoire : fais l'arène (Cercle de la loi) et tue |cRXP_ENEMY_Gorosh le Derviche|r
    >>Ramasse la |cRXP_LOOT_Cotte d'anneaux de gladiateur sauvage|r (~12 %)
    >>|cRXP_WARN_Le boss de l'arène est tiré au sort parmi six : passe l'étape si ça traîne|r
    .collect 11726,1 --Cotte d'anneaux de gladiateur sauvage
    .mob 9027

-- ===== 53-55 : ensemble diablosaure, le meilleur achat =====
step
    .xp 53 >>Monte au niveau 53
step
    .goto Orgrimmar,55.84,64.81
    >>Achète les |cRXP_LOOT_Gantelets diablosaures|r à l'hôtel des ventes (~13 po)
    .collect 15063,1 --Gantelets diablosaures
    .target 8724
step
    .goto Orgrimmar,55.84,64.81
    >>Achète les |cRXP_LOOT_Jambières diablosaures|r à l'hôtel des ventes (~28 po, niveau 55 pour les porter)
    >>|cRXP_WARN_Porte les deux pièces ensemble : c'est le bonus d'ensemble qui rapporte le plus|r
    .collect 15062,1 --Jambières diablosaures
    .target 8724

-- ===== 56-58 : pic Rochenoire, Scholomance, Hache-tripes, Stratholme =====
step
    .xp 56 >>Monte au niveau 56
step
    .goto 1427,34.80,84.00
    >>Bas du pic Rochenoire : tue le |cRXP_ENEMY_Seigneur Wyrmthalak|r, le dernier boss
    >>Ramasse le |cRXP_LOOT_Coeur de Wyrmthalak|r (bijou)
    .collect 22321,1 --Coeur de Wyrmthalak
    .mob 9568
step
    .goto Western Plaguelands,69.70,73.20
    >>Scholomance : invoque |cRXP_ENEMY_Kirtonos le Héraut|r au brasero du porche et tue-le
    >>Ramasse les |cRXP_LOOT_Bottes du Déchirevent|r
    >>|cRXP_WARN_L'invocation demande du Sang des innocents : vérifie qu'un joueur du groupe en a|r
    .collect 13967,1 --Bottes du Déchirevent
    .mob 10506
step
    .goto Eastern Plaguelands,27.70,10.40
    >>Stratholme, grande porte : tue |cRXP_ENEMY_Le Condamné|r, le fantôme sur la place après l'entrée
    >>Ramasse le |cRXP_LOOT_Masque du Condamné|r (~21 %)
    .collect 13404,1 --Masque du Condamné
    .mob 10516
step
    .goto Eastern Plaguelands,27.70,10.40
    >>Stratholme, grande porte : tue |cRXP_ENEMY_Timmy le Cruel|r
    >>Ramasse les |cRXP_LOOT_Protège-bras du sadique|r (~21 %)
    .collect 13400,1 --Protège-bras du sadique
    .mob 10808
step
    .xp 58 >>Monte au niveau 58
step
    .goto Feralas,59.00,45.00
    >>Hache-tripes nord : tue le roi Gordok en laissant ses gardes en vie, puis ouvre le coffre du tribut
    >>Ramasse le |cRXP_LOOT_Fléau du tréant|r : c'est ta plus grosse amélioration gratuite
    >>|cRXP_WARN_Annonce au groupe que tu viens pour la hache. Épargne aussi le capitaine Kromcrush : le tribut est meilleur|r
    >>Encore mieux (~+7 DPS) : la |cRXP_LOOT_Lame noire de Shahram|r, sur le |cRXP_ENEMY_général Drakkisath|r au Sommet du pic Rochenoire. Si tu l'as déjà, passe l'étape
    .collect 18538,1 --Fléau du tréant

-- ===== Collier : suite de Tirion Fordring =====
step
    .goto Eastern Plaguelands,5.16,35.57
    >>La |cRXP_LOOT_Marque de Fordring|r (collier) vient de la suite de quêtes de |cRXP_FRIENDLY_Tirion Fordring|r
    >>Fais-la avec le guide [FDP] Stratholme, de Chiens-démons jusqu'à De l'amour et de la famille, puis reviens ici
    +J'ai rendu De l'amour et de la famille
    .target 1855
    .isQuestAvailable 5848
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Parle à |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5861 >>Accepte Trouver Myranda
    .target 1855
    .isQuestTurnedIn 5848
step
    .goto Western Plaguelands,50.79,77.85
    >>Parle à |cRXP_FRIENDLY_Myranda la Mégère|r, près de la tombe d'Uther
    .turnin 5861 >>Rends Trouver Myranda
    .accept 5862 >>Accepte Le subterfuge écarlate
    .target 11872
    .isQuestTurnedIn 5848
step
    .goto Western Plaguelands,42.02,14.79
    >>Reparle à |cRXP_FRIENDLY_Myranda|r pour recevoir l'illusion écarlate, puis monte à l'Âtreval
    >>Parle à |cRXP_FRIENDLY_Taelan Fordring|r dans le donjon de Mardenholde
    >>|cRXP_WARN_Viens en groupe : l'escorte qui suit finit par un gros combat|r
    .turnin 5862 >>Rends Le subterfuge écarlate
    .target 11872
    .target 1842
    .isOnQuest 5862
step
    .goto Western Plaguelands,42.02,14.79
    >>Parle à |cRXP_FRIENDLY_Taelan Fordring|r quand tout le groupe est prêt
    .accept 5944 >>Accepte En rêves
    .target 1842
    .isQuestTurnedIn 5862
step
    .goto Western Plaguelands,53.86,24.32
    >>Escorte |cRXP_FRIENDLY_Taelan Fordring|r hors de l'Âtreval
    .complete 5944,1 --Rédemption ?
    .isOnQuest 5944
step
    .goto Western Plaguelands,53.95,24.45
    >>Parle à |cRXP_FRIENDLY_Tirion Fordring|r, arrivé sur place. Prends la |cRXP_LOOT_Marque de Fordring|r
    .turnin 5944 >>Rends En rêves
    .target 12126
    .isOnQuest 5944

-- ===== 60 : réaux de Terremine =====
step
    .xp 60 >>Monte au niveau 60
step
    .goto Stranglethorn Vale,28.52,75.86
    >>Parle à |cRXP_FRIENDLY_Pix Xizzix|r à Baie-du-Butin
    >>Prends d'abord la |cRXP_LOOT_Fourrure du hurleur|r (cape, 75 réaux)
    .collect 272414,1 --Fourrure du hurleur
    .target 227853
step
    .goto Stranglethorn Vale,28.52,75.86
    >>Prends ensuite la |cRXP_LOOT_Chevalière de coupe-gorge|r (anneau, 75 réaux)
    .collect 272408,1 --Chevalière de coupe-gorge
    .target 227853
step
    .goto Orgrimmar,55.84,64.81
    >>Ceinture : achète |cRXP_LOOT_Pouvoir des Grumegueules|r à l'hôtel des ventes (~62 po)
    >>|cRXP_WARN_Sans or : la Sangle des vaillants (100 réaux chez Pix Xizzix) fait le même DPS. Passe alors l'étape|r
    .collect 19044,1 --Pouvoir des Grumegueules
    .target 8724

-- ===== Enchantements, puis gros achats =====
step
    >>Fais enchanter l'arme d'abord : |cRXP_LOOT_Croisé|r rapporte ~15 DPS à lui seul, plus que presque toutes les pièces
    >>|cRXP_WARN_Sur l'arme que tu gardes : l'enchantement est perdu si tu en changes|r
    +Mon arme a l'enchantement Croisé
step
    >>Fais enchanter le reste, du plus rentable au moins rentable :
    >>Gants +10 Force, poignets +9 Force, plastron +4 à toutes les caractéristiques
    >>Collier +5 Force, bottes +7 Agilité, cape +5 Agilité
    >>Casque et jambes : |cRXP_LOOT_Arcanum de rapidité|r, un par pièce (quête Libram de Rapidité, Hache-tripes)
    +Mes pièces sont enchantées
step
    #label FinPrepa60
    >>Tu es prêt pour les raids. S'il te reste de l'or, dans cet ordre :
    >>1. |cRXP_LOOT_Destin|r, épée à deux mains (~410 po, ~+17 DPS). Il faudra refaire Croisé dessus
    >>2. |cRXP_LOOT_Heaume Coeur-de-lion|r (~435 po, ~+11 DPS). Un forgeron 300 qui a le plan peut le faire avec ~385 po de matériaux
    >>3. |cRXP_LOOT_Tunique grumegueule|r (~234 po, ~+5 DPS)
    +Guide terminé
]])
