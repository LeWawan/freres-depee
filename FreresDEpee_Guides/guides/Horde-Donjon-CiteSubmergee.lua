if not RXPGuides then return end -- RestedXP absent : guides ignorés
-- Guide FDP : quêtes Horde de la Cité submergée (donjon Forever, Récif infâme, Strangleronce),
-- toutes classes.
-- Givers : Kin'weelay et Commandant Aggro'gosh (Grom'gol), Krazek (Baie-du-Butin),
-- Mazu'kon (Mulgore).
-- Règle des guides de donjon : aucune quête du donjon n'est sautée.
-- Prérequis inclus : 629 Le Récif infâme, 95748 Les anciennes légendes des Gurubashi et
-- 95770 À la recherche de la cité perdue (copiés de Horde-StranglethornVale.lua, réduits à la
-- chaîne), qui ouvrent 95775 La cité Submergée ; 95773 Des adversaires sous les flots
-- (Aggro'gosh, écrite depuis QuestieDB et FDJ), qui ouvre avec 95770 95776 Le seul bon
-- Écaille-de-mer... Un joueur qui a déjà fait la chaîne passe ces étapes (accept validé si
-- rendue, le reste gardé par .isOnQuest). Suite 96078 rendue à Sen'jin (Durotar).
-- 96774 L'idole des anciens Gurubashi : Mazu'kon, nord-ouest de Mulgore (32.5,20.7), idole
-- lâchée par Deathless Marrow, le prêtre le plus puissant de l'instance (FDJ).
-- 95773 : taux du Trident d'écaille-de-mer inconnu (35 % : ~57 kills en duo).
-- Données : QuestieDB Forever (tools/questiedb.py), XP et taux inconnus pour ces quêtes.
-- Les mobs de l'instance n'ont pas de nom français dans QuestieDB : noms anglais.

RXPGuides.RegisterGuide([[
#classic
#forever
<< Horde
#name 35-40 The Drowned City
#displayname [FDP] Cité submergée (35-40)
#version 1
#group Guide FDP Donjons (Horde)
#subgroup Donjons

-- ===== Mulgore : Mazu'kon =====
step
    #completewith Mazukon
    .goto Mulgore,40.20,17.40,30,0
    .goto Mulgore,32.50,20.66,40 >>Va au nord-ouest de Mulgore : prends le chemin qui monte sur la colline
step
    #label Mazukon
    .goto Mulgore,32.50,20.66
    >>Parle à |cRXP_FRIENDLY_Mazu'kon|r
    .accept 96774 >>Accepte L'idole des anciens Gurubashi
    .target 264074

-- ===== Grom'gol =====
step
    #completewith Kinweelay
    .goto Stranglethorn Vale,32.27,27.71,40 >>Va au camp de base de Grom'gol (zeppelin depuis Orgrimmar ou Undercity)
step
    #label Kinweelay
    .goto Stranglethorn Vale,32.27,27.71
    >>Parle à |cRXP_FRIENDLY_Kin'weelay|r
    .accept 629 >>Accepte Le Récif infâme
    .target 2519

-- ===== Prérequis : chaîne de Kin'weelay =====
step
    .goto Stranglethorn Vale,24.82,23.03
    >>Plonge au Récif infâme et clique sur |cRXP_PICK_Gri'lek le Vagabond|r au fond pour l'|cRXP_LOOT_Eclat de tablette|r
    >>|cRXP_WARN_Surveille ton souffle|r
    .complete 629,1 --Eclat de tablette
    .isOnQuest 629
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Parle à |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 629 >>Rends Le Récif infâme
    .accept 95748 >>Accepte Les anciennes légendes des Gurubashi
    .target 2519
    .isOnQuest 629
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Parle à |cRXP_FRIENDLY_Kin'weelay|r
    .accept 95748 >>Accepte Les anciennes légendes des Gurubashi
    .target 2519
step
    .goto Stranglethorn Vale,22.95,12.02
    >>Monte au nord jusqu'aux ruines de Zul'Kunda. Clique sur la tablette |cRXP_PICK_Chute des Gurubashi|r et fais le frottis de |cRXP_LOOT_La troisième légende des trolls|r
    >>|cRXP_WARN_Si tu n'as pas la peau et le charbon, retourne voir Kin'weelay|r
    .complete 95748,1 --La troisième légende des trolls
    .isOnQuest 95748
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Retourne à Grom'gol et parle à |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 95748 >>Rends Les anciennes légendes des Gurubashi
    .accept 95770 >>Accepte À la recherche de la cité perdue
    .target 2519
    .isOnQuest 95748
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Parle à |cRXP_FRIENDLY_Kin'weelay|r
    .accept 95770 >>Accepte À la recherche de la cité perdue
    .target 2519
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Parle au |cRXP_FRIENDLY_Commandant Aggro'gosh|r
    .accept 95773 >>Accepte Des adversaires sous les flots
    .target 2464
step
    #completewith EntreeCite
    >>Tue les |cRXP_ENEMY_Tirailleurs écaille-de-mer|r pour les |cRXP_LOOT_Tridents d'écaille-de-mer|r
    .complete 95773,1 --Trident d'écaille-de-mer (10)
    .mob 262397
    .isOnQuest 95773
step
    #label EntreeCite
    .goto Stranglethorn Vale,22.43,27.25
    >>Plonge au Récif infâme et trouve l'entrée de la caverne
    >>|cRXP_WARN_N'entre pas encore : il reste des quêtes à prendre|r
    .complete 95770,1 --Trouver l'entrée de la Cité submergée
    .isOnQuest 95770
step
    .goto Stranglethorn Vale,20.50,26.50
    >>Finis les |cRXP_LOOT_Tridents d'écaille-de-mer|r sur les |cRXP_ENEMY_Tirailleurs écaille-de-mer|r, au fond de l'eau près de l'entrée. |cRXP_WARN_Taux inconnu : chacun doit looter ses tridents|r
    .complete 95773,1 --Trident d'écaille-de-mer (10)
    .mob 262397
    .isOnQuest 95773
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Retourne à Grom'gol et parle à |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 95770 >>Rends À la recherche de la cité perdue
    .target 2519
    .isOnQuest 95770
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Parle à |cRXP_FRIENDLY_Kin'weelay|r
    .accept 95775 >>Accepte La cité Submergée
    .target 2519
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Parle au |cRXP_FRIENDLY_Commandant Aggro'gosh|r
    .turnin 95773 >>Rends Des adversaires sous les flots
    .target 2464
    .isOnQuest 95773
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Parle au |cRXP_FRIENDLY_Commandant Aggro'gosh|r
    .accept 95776 >>Accepte Le seul bon Écaille-de-mer…
    .target 2464

-- ===== Baie-du-Butin : Krazek =====
step
    #completewith Krazek
    .goto Stranglethorn Vale,26.95,77.21,40 >>Va à Baie-du-Butin (vol depuis Grom'gol)
step
    #label Krazek
    .goto Stranglethorn Vale,26.95,77.21
    >>Parle à |cRXP_FRIENDLY_Krazek|r, au sommet de l'auberge
    .accept 95789 >>Accepte Sel-augures véreux
    .accept 95791 >>Accepte Le capitaine sel-augure
    .target 773

-- ===== Instance =====
step
    #label EntreeTDC
    .goto Stranglethorn Vale,22.43,27.25,15 >>Retourne à Grom'gol puis plonge au Récif infâme, à l'ouest : l'entrée de la Cité submergée est une caverne sous l'eau
step
    #completewith SortieTDC
    >>Tue les pirates |cRXP_ENEMY_Saltseer|r pour les |cRXP_LOOT_Artéfacts imprégnés de magie vaudoue|r
    .complete 95789,1 --Artéfact imprégné de magie vaudoue (10)
    .mob 259979
    .mob 259981
    .mob 259987
    .mob 260353
    .isOnQuest 95789
step
    >>Utilise le cuir et le charbon sur les quatre |cRXP_PICK_Tablettes d'I'lalai|r pour en faire des empreintes
    .complete 95775,1 --La première tablette d'I'lalai
    .complete 95775,2 --La deuxième tablette d'I'lalai
    .complete 95775,3 --La troisième tablette d'I'lalai
    .complete 95775,4 --La quatrième tablette d'I'lalai
    .isOnQuest 95775
step
    >>Tue 3 |cRXP_ENEMY_Saltseer Coroners|r et le |cRXP_ENEMY_Captain Dreadrise|r
    .complete 95791,1 --Captain Dreadrise
    .complete 95791,2 --Saltseer Coroner (3)
    .mob 260042
    .mob 260353
    .isOnQuest 95791
step
    >>Tue |cRXP_ENEMY_Var'Taka|r
    .complete 95776,1 --Var'Taka
    .mob 258924
    .isOnQuest 95776
step
    >>Tue |cRXP_ENEMY_Deathless Marrow|r, le prêtre le plus puissant de la cité, et ramasse l'|cRXP_LOOT_Idole antique des Gurubashi|r
    .complete 96774,1 --Idole antique des Gurubashi
    .mob 260202
    .isOnQuest 96774
step
    #label SortieTDC
    >>Finis les |cRXP_LOOT_Artéfacts imprégnés de magie vaudoue|r avant de sortir
    .complete 95789,1 --Artéfact imprégné de magie vaudoue (10)
    .isOnQuest 95789

-- ===== Rendus =====
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Retourne à Grom'gol et parle à |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 95775 >>Rends La cité Submergée
    .accept 96078 >>Accepte Une histoire au coin du feu
    .target 2519
    .isOnQuest 95775
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Parle au |cRXP_FRIENDLY_Commandant Aggro'gosh|r
    .turnin 95776 >>Rends Le seul bon Écaille-de-mer…
    .target 2464
    .isOnQuest 95776
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Va à Baie-du-Butin et parle à |cRXP_FRIENDLY_Krazek|r
    .turnin 95789 >>Rends Sel-augures véreux
    .turnin 95791 >>Rends Le capitaine sel-augure
    .target 773
    .isOnQuest 95791
step
    .goto Durotar,56.00,74.70
    >>Va au village de Sen'jin (bateau vers Cabestan, ou zeppelin vers Orgrimmar) et parle à |cRXP_FRIENDLY_Maître Gadrin|r
    .turnin 96078 >>Rends Une histoire au coin du feu
    .target 3188
    .isOnQuest 96078
step
    #label FinCiteSubmergee
    .goto Mulgore,32.50,20.66
    >>Va au nord-ouest de Mulgore et parle à |cRXP_FRIENDLY_Mazu'kon|r
    .turnin 96774 >>Rends L'idole des anciens Gurubashi
    .target 264074
    .isOnQuest 96774
]])
