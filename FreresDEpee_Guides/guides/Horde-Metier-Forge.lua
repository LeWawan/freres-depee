if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : forge 208 à 300, Horde, avec les quêtes de l'Ordre du mithril et la spécialisation.
-- Seuils de couleur : données du jeu, build 1.60.1. Prix : hôtel des ventes EU Normal, Horde, 21/12/2026.
-- - Route la moins chère du calcul parmi les plans achetables, revente comprise. En pa par pièce,
--   matériaux / revente HV : Grande masse noire 245 / 250-275, Rapière éblouissante 260 / 243-279,
--   Heaume orné 272 / 304-375, Bottes en thorium 631 / 154-180, Diadème radieux 771 / 735-808.
-- - Moyennes : 43 rapières (235-260), 10 bottes (260-270), 33 diadèmes (270-300). Le Diadème ne se
--   vend qu'à ~30 par jour : lots de 5. Sous ~4 po pièce, les Jambières en thorium (dès 275,
--   682 pa de matériaux, revente ~175 pa) reviennent moins cher.
-- - Les fabrications demandées par les quêtes servent de points de 208 à 225.
-- - 2771, 2772 et 2773 apprennent le heaume, les bottes et la cuirasse ornés (WhatsTraining, Forever).
-- - Métal : acheté en minerai et fondu (1 minerai = 1 barre), Minage requis. HV du 24/12/2026, minerai / barre en
--   pa : fer 3,8 / 4,0, mithril 11,3 / 12,4, vrai-argent 23,2 / 24,2, thorium 21,2 / 23,7. Acier : 1 barre de fer
--   + 1 charbon, ~8,8 contre 9,4. Les .collect comptent les barres : valides aussi si elles sont achetées.
-- - Fonte, rang de Minage : acier 165, mithril 175, vrai-argent 230, thorium 250. Aucun point à ces rangs.
-- - Minage en parallèle, chaque étape filtrée par le rang : mithril (175) à Strangleronce puis Tanaris jusqu'à 230,
--   sombrefer (230) et petit thorium (245) dans la Gorge des Vents brûlants jusqu'à 250 pour fondre le thorium.
--   Seuils des filons : GatherPath Forever. Positions : QuestieDB. Circuits calculés, non testés en jeu.
-- Coupées :
-- - 7652 à 7659 (plaques impériales, Gadgetzan) : 265 en forge requis, 20 à 60 barres de thorium
--   par plan, et les pièces se revendent bien en dessous de leur coût.
-- - 2751 à 2755 (Orokk Omosh) : quêtes 32-36, plans barbares en fer inutiles à ce niveau.
-- - 5103, 5124, 5126, 5127, 5305, 5306, 5307 : donjons 55-60, plans rares, pas de points.
-- - 7649, 7650, 7651 : livres de Hache-tripes, 300 en forge.
-- - Plans de Magnus Frostwake (Maleterres de l'ouest) : visible seulement après la chaîne de Scholomance.

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 40-60 Forge 208-300
#displayname [FDP] Forge (208-300)
#version 1
#group Guide FDP (Horde)
#subgroup Métiers

-- ===== Orgrimmar : 208 à ~214 avec les pièces de la quête =====
step
    .xp 40 >>Monte au niveau 40, requis pour les quêtes de forge
step
    .skill blacksmithing,208 >>Monte la forge à 208
step
    .goto Orgrimmar,55.84,64.81
    >>Achète à l'hôtel des ventes d'Orgrimmar
    >>Achète aussi 120 |cRXP_LOOT_Minerais de fer|r et 120 |cRXP_LOOT_Charbons|r (charbon : 5 pa chez les marchands de fournitures s'il est plus cher à l'hôtel des ventes)
    >>|cRXP_WARN_Ce guide achète le minerai et le fond : apprends chaque fonte chez un maître des mineurs. Compare quand même avec le prix de la barre|r
    .collect 3486,12 --Silex à aiguiser lourd
    .collect 7966,4 --Silex à aiguiser solide
    .target 8724
    .isQuestAvailable 2756
step
    .goto Orgrimmar,82.35,22.97
    >>Fonds les 120 |cRXP_LOOT_Minerais de fer|r en barres, puis les barres et le |cRXP_LOOT_Charbon|r en acier (Minage 165)
    .collect 3859,120 --Barre d'acier
    .isQuestAvailable 2756
step
    .goto Orgrimmar,82.35,22.97
    >>Parle à |cRXP_FRIENDLY_Saru Steelfury|r (vallée de l'Honneur)
    +Apprends Cuirasse en acier, Heaume en plaques d'acier, Hache lourde en mithril, Grande masse noire et Cuirasse lourde en mithril
    .target 3355
step
    .goto Orgrimmar,82.35,22.97
    >>Fabrique 4 |cRXP_LOOT_Cuirasses en acier|r d'abord, puis 4 |cRXP_LOOT_Heaumes en plaques d'acier|r. Garde-les pour la quête
    .collect 7963,4 --Cuirasse en acier
    .collect 7922,4 --Heaume en plaques d'acier
    .isQuestAvailable 2756
step
    .goto Orgrimmar,80.94,23.32
    >>Parle à |cRXP_FRIENDLY_Aturk l'Enclume|r
    .accept 2756 >>Accepte Les vieilles voies
    .turnin 2756 >>Rends Les vieilles voies
    .target 7792
step
    .goto Orgrimmar,80.45,23.52
    >>Parle à |cRXP_FRIENDLY_Boeuf|r, juste à côté
    .accept 2757 >>Accepte Baie-du-Butin ou la mort !
    .target 7793

-- ===== Spécialisation, au choix =====
step
    #completewith ChoixSpe
    .goto Orgrimmar,79.41,23.74,0
    >>|cRXP_WARN_Forgeron d'armes|r : parle à |cRXP_FRIENDLY_Borgosh Corebender|r
    .accept 5302 >>Accepte La voie du Forgeron d'armes
    .target 11178
    .isNotOnQuest 5301
step << Warrior/Paladin
    #completewith ChoixSpe
    .goto Orgrimmar,79.80,24.06,0
    >>|cRXP_WARN_Armurier|r : parle à |cRXP_FRIENDLY_Okothos Ironrager|r
    .accept 5301 >>Accepte L'art de l'armurier
    .target 11177
    .isNotOnQuest 5302
step
    #label ChoixSpe
    .goto Orgrimmar,79.41,23.74
    >>Choisis ta spécialisation : une seule des deux quêtes est possible. Si aucune n'est proposée, parle d'abord à |cRXP_FRIENDLY_Krathok Moltenfist|r, dans la même forge
    >>Forgeron d'armes : ~27 po de pièces, rendu tout de suite. Armurier : ~21 po, rendu après Gadgetzan
    +|cRXP_WARN_Facultatif : pas besoin de spécialisation pour atteindre 300|r. Coche pour continuer
step
    .goto Orgrimmar,55.84,64.81
    >>Achète 4 |cRXP_LOOT_Epées d'acier lunaire|r à l'hôtel des ventes (~2 po pièce, elles ne donnent plus de points)
    >>Achète aussi 56 |cRXP_LOOT_Minerais de mithril|r et les autres matériaux de l'étape suivante
    .complete 5302,1 --Epée d'acier lunaire (4)
    .target 8724
    .isOnQuest 5302
step
    .goto Orgrimmar,82.35,22.97
    >>Fonds d'abord les 56 |cRXP_LOOT_Minerais de mithril|r (Minage 175)
    >>Fabrique 2 |cRXP_LOOT_Haches lourdes en mithril|r et 2 |cRXP_LOOT_Grandes masses noires|r (56 barres de mithril, 4 citrines, 8 cuirs lourds, 8 oeils ténébreux, 4 cuirs épais, 2 perles noires, 4 silex à aiguiser solides)
    >>Fabrique 4 |cRXP_LOOT_Gigantesques haches en fer|r si tu as le plan, sinon achète-les (~2 po pièce)
    .complete 5302,2 --Gigantesque hache en fer (4)
    .complete 5302,3 --Hache lourde en mithril (2)
    .complete 5302,4 --Grande masse noire (2)
    .isOnQuest 5302
step
    .goto Orgrimmar,79.41,23.74
    >>Parle à |cRXP_FRIENDLY_Borgosh Corebender|r
    .turnin 5302 >>Rends La voie du Forgeron d'armes
    .target 11178
    .isOnQuest 5302

-- ===== Courses pour le voyage : Galvan, Trenton et la montée à 235 =====
step
    .goto Orgrimmar,55.84,64.81
    >>Achète tout pour le voyage à l'hôtel des ventes d'Orgrimmar : Galvan, Trenton et la montée à 235
    >>Achète aussi 314 |cRXP_LOOT_Minerais de mithril|r, 40 |cRXP_LOOT_Minerais de fer|r et 8 |cRXP_LOOT_Minerais de vrai-argent|r
    >>|cRXP_WARN_Minage 230 pour fondre le vrai-argent, sinon achète les barres|r
    .collect 3864,4 --Citrine : Galvan
    .collect 4338,18 --Etoffe de tisse-mage
    .collect 4304,24 --Cuir épais
    .collect 7909,1 --Aigue-marine
    .collect 1210,20 --Oeil ténébreux
    .collect 7971,5 --Perle noire
    .collect 7966,7 --Silex à aiguiser solide
    .collect 12365,24 --Pierre dense
    .target 8724
    .isOnQuest 2757
step
    .goto Orgrimmar,82.35,22.97
    >>Fonds les minerais avant de partir, par lots si tes sacs sont pleins
    .collect 3860,314 --Barre de mithril : Galvan 120, Trenton 114, 5 masses 80
    .collect 3575,40 --Barre de fer : Galvan
    .collect 6037,8 --Barre de vrai-argent : Galvan 5, Trenton 3
    .isOnQuest 2757
step
    .goto Orgrimmar,73.12,26.08
    .skill mining,<200,1
    >>Parle à |cRXP_FRIENDLY_Makaru|r et apprends le rang Artisan de Minage (~5 po). |cRXP_WARN_Sans lui, tu restes bloqué à 225|r
    .maxskill mining,300
    .target 3357

-- ===== Baie-du-Butin : Artisan, puis 235 =====
step
    #completewith McGavan
    .goto Stranglethorn Vale,28.87,75.42,30 >>Va à Baie-du-Butin : zeppelin d'Orgrimmar à Grom'gol puis vol, ou bateau depuis Cabestan. |cRXP_WARN_Garde ton marteau de forgeron sur toi|r
step
    #label McGavan
    .goto Stranglethorn Vale,28.87,75.42
    >>Parle à |cRXP_FRIENDLY_McGavan|r : monte vers la grotte de sortie de Baie-du-Butin et prends le sentier à droite
    .turnin 2757 >>Rends Baie-du-Butin ou la mort !
    .accept 2760 >>Accepte L'Ordre du mithril
    .target 7794
step
    .goto Stranglethorn Vale,28.99,75.56
    >>Parle à |cRXP_FRIENDLY_Brikk Keencraft|r et apprends le rang Artisan (~5 po). |cRXP_WARN_Sans lui, tu restes bloqué à 225|r
    .maxskill blacksmithing,300
    .target 2836
step
    .goto Stranglethorn Vale,28.99,75.56
    >>Parle à |cRXP_FRIENDLY_Brikk Keencraft|r
    +Apprends Camail en mithril et Bottes lourdes en mithril
    .target 2836
step
    .goto Stranglethorn Vale,28.99,75.56
    >>Fabrique les pièces pour Trenton et garde-les. Chacune donne un point jusqu'à 225
    .collect 7931,2 --Camail en mithril
    .collect 7933,2 --Bottes lourdes en mithril
    .collect 7930,2 --Cuirasse lourde en mithril
    .isQuestAvailable 3321
step
    .goto Stranglethorn Vale,28.99,75.56
    >>Fabrique des |cRXP_LOOT_Grandes masses noires|r jusqu'à 225 : un point à chaque fois. Revends-les à l'hôtel des ventes d'Orgrimmar (~2 po 50)
    .skill blacksmithing,225
step
    .goto Stranglethorn Vale,28.99,75.56
    >>Apprends Pierre à aiguiser dense chez |cRXP_FRIENDLY_Brikk Keencraft|r, puis fabrique-en jusqu'à 235 (~16, 1 pierre dense chacune)
    >>|cRXP_WARN_Garde 160 barres de mithril pour Galvan et les pièces ornées|r
    .skill blacksmithing,235
    .target 2836

-- ===== Galvan l'Ancien =====
step
    #completewith Galvan
    .skill mining,<175,1
    >>En remontant Strangleronce, mine les |cRXP_PICK_Gisements de mithril|r et de |cRXP_PICK_vrai-argent|r près de ta route
    .skill mining,230
step
    #label Galvan
    .goto Stranglethorn Vale,50.62,20.48
    >>Parle à |cRXP_FRIENDLY_Galvan l'Ancien|r, au nord de Strangleronce
    .turnin 2760 >>Rends L'Ordre du mithril
    .accept 2761 >>Accepte Ça fond, ça ne fond pas
    .accept 2762 >>Accepte Le vif-argent n'est pas de l'argent
    .accept 2763 >>Accepte L'art de l'imprégnation
    .target 7802
step
    .goto Stranglethorn Vale,50.62,20.48
    >>Donne-lui les barres, puis |cRXP_WARN_apprends les 3 plans ornés reçus|r (jambières, gants, épaulières)
    .turnin 2761 >>Rends Ça fond, ça ne fond pas
    .turnin 2762 >>Rends Le vif-argent n'est pas de l'argent
    .turnin 2763 >>Rends L'art de l'imprégnation
    .target 7802
step
    .goto Stranglethorn Vale,50.62,20.48
    >>Parle à |cRXP_FRIENDLY_Galvan l'Ancien|r
    .accept 2765 >>Accepte Maître Forgeron !
    .turnin 2765 >>Rends Maître Forgeron !
    .accept 2764 >>Accepte Le meilleur disciple de Galvan
    .target 7802

-- ===== Gadgetzan : Trenton Lighthammer =====
step
    #completewith Trenton
    .goto Tanaris,51.41,28.75,40 >>Va à Gadgetzan : bateau de Baie-du-Butin à Cabestan, puis vol
step
    #label Trenton
    .goto Tanaris,51.41,28.75
    >>Parle à |cRXP_FRIENDLY_Trenton Lighthammer|r
    .turnin 2764 >>Rends Le meilleur disciple de Galvan
    .accept 2771 >>Accepte Une tête bien faite sur les épaules
    .accept 2772 >>Accepte Le monde à vos pieds
    .accept 2773 >>Accepte Le gars du mithril
    .target 7804
step
    .goto Tanaris,51.41,28.75
    >>Fabrique à la forge de Gadgetzan une |cRXP_LOOT_Epaulières|r, une |cRXP_LOOT_Jambières|r et une paire de |cRXP_LOOT_Gants ornés en mithril|r
    .complete 2771,1 --Camail en mithril (2)
    .complete 2771,2 --Epaulières ornées en mithril (1)
    .complete 2772,1 --Bottes lourdes en mithril (2)
    .complete 2772,2 --Jambières ornées en mithril (1)
    .complete 2773,1 --Cuirasse lourde en mithril (2)
    .complete 2773,2 --Gants ornés en mithril (1)
step
    .goto Tanaris,51.41,28.75
    >>Parle à |cRXP_FRIENDLY_Trenton Lighthammer|r. Tu apprends le heaume, les bottes et la cuirasse ornés en mithril
    .turnin 2771 >>Rends Une tête bien faite sur les épaules
    .turnin 2772 >>Rends Le monde à vos pieds
    .turnin 2773 >>Rends Le gars du mithril
    .target 7804
step
    .goto Tanaris,51.41,28.75
    >>Attends que |cRXP_FRIENDLY_Trenton Lighthammer|r finisse son travail
    .accept 3321 >>Accepte Est-ce que ceci est à vous ?
    .turnin 3321 >>Rends Est-ce que ceci est à vous ?
    .target 7804

-- ===== Minage jusqu'à 230 : Tanaris =====
step
    #loop
    .goto Tanaris,54.26,24.46,0
    .goto Tanaris,54.26,24.46,50,0
    .goto Tanaris,43.92,25.89,50,0
    .goto Tanaris,36.97,28.15,50,0
    .goto Tanaris,33.41,41.56,50,0
    .goto Tanaris,41.38,57.80,50,0
    .goto Tanaris,31.87,66.72,50,0
    .goto Tanaris,34.67,80.29,50,0
    .goto Tanaris,57.68,70.46,50,0
    .goto Tanaris,62.48,57.28,50,0
    .skill mining,<175,1
    >>Mine les |cRXP_PICK_Gisements de mithril|r de Tanaris jusqu'à 230. Garde le minerai pour les pièces d'armurier et les rapières
    >>|cRXP_WARN_Bloqué à 225 ? Apprends le rang Artisan chez un maître des mineurs|r
    .skill mining,230

-- ===== Orgrimmar : fin de la spécialisation Armurier =====
step
    #completewith RetourOrgrimmar
    .fly Orgrimmar >>Vole vers Orgrimmar
step
    #label RetourOrgrimmar
    .goto Orgrimmar,55.84,64.81,30 >>Va à l'hôtel des ventes d'Orgrimmar et vends tes masses

-- ===== Minage 230 à 250 : Gorge des Vents brûlants =====
step
    .skill mining,<230,1
    .skill mining,250,1
    .xp <45,1
    .goto Orgrimmar,73.12,26.08
    >>Parle à |cRXP_FRIENDLY_Makaru|r et apprends la Fonte du vrai-argent (~1 po). Prends ta pioche
    .train 10098 >>Apprends Fonte du vrai-argent
    .target 3357
step
    .skill mining,<230,1
    .skill mining,250,1
    .xp <45,1
    .goto Searing Gorge,34.84,30.87,40 >>Va à la Halte du Thorium : zeppelin d'Orgrimmar à Grom'gol, vol vers Kargath, puis vol vers la Halte du Thorium. Sans ce point de vol, va à pied depuis Kargath
step
    #loop
    .goto Searing Gorge,32.14,27.05,0
    .goto Searing Gorge,32.14,27.05,50,0
    .goto Searing Gorge,22.49,30.95,50,0
    .goto Searing Gorge,16.88,36.80,50,0
    .goto Searing Gorge,23.08,43.03,50,0
    .goto Searing Gorge,34.19,42.16,50,0
    .goto Searing Gorge,29.82,49.35,50,0
    .goto Searing Gorge,23.67,53.25,50,0
    .goto Searing Gorge,27.75,64.40,50,0
    .goto Searing Gorge,24.94,75.86,50,0
    .goto Searing Gorge,31.42,75.90,50,0
    .goto Searing Gorge,39.85,62.72,50,0
    .goto Searing Gorge,56.01,76.45,50,0
    .goto Searing Gorge,68.09,75.22,50,0
    .goto Searing Gorge,73.68,81.88,50,0
    .goto Searing Gorge,67.41,57.82,50,0
    .goto Searing Gorge,46.21,47.46,50,0
    .goto Searing Gorge,53.87,47.53,50,0
    .goto Searing Gorge,62.52,44.84,50,0
    .goto Searing Gorge,64.68,32.61,50,0
    .goto Searing Gorge,56.03,30.59,50,0
    .goto Searing Gorge,49.26,33.82,50,0
    .goto Searing Gorge,42.72,37.18,50,0
    .goto Searing Gorge,42.09,28.10,50,0
    .skill mining,<230,1
    .xp <45,1
    >>Mine les |cRXP_PICK_Gisements de sombrefer|r jusqu'à 250 : un point à chaque fois. Prends aussi le mithril, le vrai-argent, et le |cRXP_PICK_thorium|r dès 245
    >>Garde le mithril, le vrai-argent et le thorium pour la forge. Vends le |cRXP_LOOT_Minerai de sombrefer|r à l'hôtel des ventes (~40 à 70 pa pièce)
    .skill mining,250
step
    .skill mining,<250,1
    .goto Orgrimmar,73.12,26.08
    >>Rentre à Orgrimmar et parle à |cRXP_FRIENDLY_Makaru|r
    .train 16153 >>Apprends Fonte du thorium (~2 po)
    .target 3357

-- ===== Orgrimmar : pièces d'armurier =====
step << Warrior/Paladin
    .goto Orgrimmar,55.84,64.81
    >>Achète les matériaux des pièces d'armurier
    >>Achète aussi 108 |cRXP_LOOT_Minerais de mithril|r et 18 |cRXP_LOOT_Minerais de vrai-argent|r, moins ce que tu as miné
    >>|cRXP_WARN_Minage 230 pour fondre le vrai-argent, sinon achète les barres|r
    .collect 7966,7 --Silex à aiguiser solide
    .collect 7971,4 --Perle noire
    .collect 4304,8 --Cuir épais
    .collect 7909,2 --Aigue-marine
    .collect 7077,1 --Coeur de feu
    .target 8724
    .isOnQuest 5301
step << Warrior/Paladin
    .goto Orgrimmar,82.35,22.97
    >>Fonds les minerais
    .collect 3860,108 --Barre de mithril
    .collect 6037,18 --Barre de vrai-argent
    .isOnQuest 5301
step << Warrior/Paladin
    .goto Orgrimmar,82.35,22.97
    >>Fabrique les pièces d'armurier : elles donnent aussi des points
    .complete 5301,1 --Heaume orné en mithril (4)
    .complete 5301,2 --Bottes ornées en mithril (2)
    .complete 5301,3 --Cuirasse ornée en mithril (1)
    .isOnQuest 5301
step << Warrior/Paladin
    .goto Orgrimmar,79.80,24.06
    >>Parle à |cRXP_FRIENDLY_Okothos Ironrager|r
    .turnin 5301 >>Rends L'art de l'armurier
    .target 11177
    .isOnQuest 5301

-- ===== 235 à 260 : Rapière éblouissante en mithril =====
step
    .goto Orgrimmar,55.84,64.81
    .skill blacksmithing,260,1
    +Achète et apprends |cRXP_LOOT_Plans : Rapière éblouissante en mithril|r à l'hôtel des ventes (~30 pa)
    .target 8724
step
    #completewith Forge260
    >>Achète par lots de 10 rapières, vends-les, puis recommence
    >>Prends 140 |cRXP_LOOT_Minerais de mithril|r (moins ce que tu as miné) et fonds-les à la forge
    .collect 3860,140 --Barre de mithril
    .collect 1206,20 --Agate mousse
    .collect 1705,20 --Pierre de lune inférieure
    .collect 4338,20 --Etoffe de tisse-mage
    .collect 7909,10 --Aigue-marine
    .collect 7966,10 --Silex à aiguiser solide
step
    #label Forge260
    .goto Orgrimmar,82.35,22.97
    >>Fabrique des |cRXP_LOOT_Rapières éblouissantes en mithril|r jusqu'à 260 (~43) : un point à chaque fois jusqu'à 240, puis de moins en moins
    >>Alterne avec le |cRXP_LOOT_Heaume orné en mithril|r s'il se vend mieux : un point à chaque fois jusqu'à 240, gris à 260
    >>|cRXP_WARN_Revends tout à l'hôtel des ventes (~2 po 50 à 3 po) : cette tranche se rembourse presque|r
    .skill blacksmithing,260

-- ===== 260 à 270 : Bottes en thorium =====
step
    .goto Orgrimmar,55.84,64.81
    .skill blacksmithing,270,1
    +Achète et apprends |cRXP_LOOT_Plans : Bottes en thorium|r à l'hôtel des ventes (~90 pa)
    .target 8724
step
    #completewith Forge270
    >>Achète les matériaux de 10 bottes : prends 200 |cRXP_LOOT_Minerais de thorium|r et fonds-les à la forge
    >>|cRXP_WARN_Minage 250 pour fondre le thorium, sinon achète les barres|r
    .collect 12359,200 --Barre de thorium
    .collect 8170,80 --Cuir robuste
    .collect 11185,40 --Cristal de puissance vert
step
    #label Forge270
    .goto Orgrimmar,82.35,22.97
    >>Fabrique 10 |cRXP_LOOT_Bottes en thorium|r : un point à chaque fois
    .skill blacksmithing,270

-- ===== 270 à 300 : Diadème radieux =====
step
    .goto Orgrimmar,55.84,64.81
    .skill blacksmithing,300,1
    +Achète et apprends |cRXP_LOOT_Plans : Diadème radieux|r à l'hôtel des ventes (~5 po). |cRXP_WARN_Vérifie d'abord le prix du Diadème : sous 4 po pièce, prends plutôt Plans : Jambières en thorium (~1 po, dès 275)|r
    .target 8724
step
    #completewith Forge300
    >>Achète par lots de 5 diadèmes (4 coeurs de feu et 18 barres de thorium pièce) : prends 90 |cRXP_LOOT_Minerais de thorium|r par lot et fonds-les à la forge
    >>|cRXP_WARN_Minage 250 pour fondre le thorium, sinon achète les barres|r
    .collect 7077,20 --Coeur de feu
    .collect 12359,90 --Barre de thorium
step
    #label Forge300
    .goto Orgrimmar,82.35,22.97
    >>Fabrique des |cRXP_LOOT_Diadèmes radieux|r jusqu'à 300 (~33) : un point à chaque fois jusqu'à 290
    >>|cRXP_WARN_Fais 5 diadèmes, vends-les, puis recommence. Le marché n'en absorbe que ~30 par jour|r
    >>S'ils passent sous 4 po pièce, finis avec les |cRXP_LOOT_Jambières en thorium|r (26 barres de thorium, 4 cristaux de puissance rouges)
    .skill blacksmithing,300
]])
