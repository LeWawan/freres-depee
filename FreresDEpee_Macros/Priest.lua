-- Macros du prêtre, Sacré et Ombre. Format en tête de Packs.lua.
-- Même règle que le guerrier : pas de macro qui ne ferait qu'un /cast. Seulement ce que le sort ne
-- fait pas : soigner à la souris sans changer de cible, viser la focalisation, couper un sort en cours.
-- Soins à la souris : l'allié sous la souris, sinon ta cible si elle est alliée, sinon toi.

local ns = FreresDEpee

ns.MacroPacks.PRIEST = {
    { "Prêtre : sacré", [[
### Bouclier
#showtooltip {spell:17}
/cast [@mouseover,help,nodead][help,nodead][@player] {spell:17}

### Rénovation
#showtooltip {spell:139}
/cast [@mouseover,help,nodead][help,nodead][@player] {spell:139}

### Soins rapides
#showtooltip {spell:2061}
/cast [@mouseover,help,nodead][help,nodead][@player] {spell:2061}

### Soins sup.
#showtooltip {spell:2060}
/cast [@mouseover,help,nodead][help,nodead][@player] {spell:2060}

-- Focalisation intérieure (gratuite, hors temps de recharge global) puis Soins supérieurs :
-- le gros soin sans coût en mana.
### Focal. + Soins
#showtooltip {spell:14751}
/cast {spell:14751}
/cast [@mouseover,help,nodead][help,nodead][@player] {spell:2060}

-- Dissipe la magie sur ce qui est sous la souris (allié ou ennemi), sinon ta cible, sinon toi.
### Dissipation
#showtooltip {spell:527}
/cast [@mouseover,exists,nodead][exists,nodead][@player] {spell:527}

### Guérison
#showtooltip {spell:528}
/cast [@mouseover,help,nodead][help,nodead][@player] {spell:528}

### Robustesse
#showtooltip {spell:1243}
/cast [@mouseover,help,nodead][help,nodead][@player] {spell:1243}
]] },
    { "Prêtre : ombre", [[
-- Pose la Douleur sous la souris sans changer de cible : un deuxième ennemi se dote sans perdre le premier.
### Douleur
#showtooltip {spell:589}
/cast [@mouseover,harm,nodead][] {spell:589}

-- Baguette. Le ! empêche un second appui de couper le tir.
### Baguette
#showtooltip {spell:5019}
/cast !{spell:5019}

-- Coupe le sort en cours : la peur part tout de suite.
### Cri psychique
#showtooltip {spell:8122}
/stopcasting
/cast {spell:8122}

-- Coupe le sort en cours : Oubli part tout de suite.
### Oubli
#showtooltip {spell:586}
/stopcasting
/cast {spell:586}

-- Quitte la Forme d'Ombre et lance Soins rapides, sur l'allié sous la souris ou sur toi.
### Sortir ombre
#showtooltip {spell:2061}
/cancelaura {spell:15473}
/cast [@mouseover,help,nodead][@player] {spell:2061}
]] },
    { "Prêtre : focus", [[
-- Sur la focalisation sans changer de cible. Focalise avec /focus.
-- Coupe le sort en cours pour interrompre à temps.
### F Silence
#showtooltip {spell:15487}
/stopcasting
/cast [@focus,harm,nodead][] {spell:15487}

-- Le tank en focalisation : bouclier sans le cibler.
### F Bouclier
#showtooltip {spell:17}
/cast [@focus,help,nodead][help,nodead][@player] {spell:17}

### F Entraves
#showtooltip {spell:9484}
/cast [@focus,harm,nodead][] {spell:9484}

### F Dissipation
#showtooltip {spell:527}
/cast [@focus,exists,nodead][] {spell:527}
]] },
}

-- Sélection Conseillées de /fdp > Macros : 13 au plus, pour laisser des places sur les 18.
ns.MacroSets.PRIEST = { "Bouclier", "Rénovation", "Soins rapides", "Soins sup.", "Focal. + Soins",
    "Dissipation", "Guérison", "Douleur", "Baguette", "Cri psychique", "Oubli", "F Silence", "F Bouclier" }
