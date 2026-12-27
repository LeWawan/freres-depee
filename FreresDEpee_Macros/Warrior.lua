-- Macros du guerrier. Format en tête de Packs.lua.
-- Simples, d'après skill-capped.com (Forever, Armes PvP) : pas de changement de posture sauf pour
-- la Charge, l'Interception, la Volée de coups et le Désarmement, et pas de macro qui ne ferait qu'un /cast (le sort seul fait pareil). Seulement ce
-- que le sort ne fait pas : auto-attaque, focalisation, armes.

local ns = FreresDEpee

ns.MacroPacks.WARRIOR = {
    { "Guerrier : combat", [[
-- Passe en posture de combat si besoin (1er appui), puis charge ta focalisation si elle est
-- attaquable, sinon ta cible.
### Charge
#showtooltip {spell:100}
/cast [nostance:1] {spell:2457}
/cast [@focus,exists,harm,nodead][] {spell:100}

-- Passe en posture berserker si besoin (1er appui), puis intercepte ta focalisation si elle est
-- attaquable, sinon ta cible.
### Interception
#showtooltip {spell:20252}
/cast [nostance:3] {spell:2458}
/cast [@focus,exists,harm,nodead][] {spell:20252}

-- Coupe l'auto-attaque pour que les coups ne cassent pas la peur.
### Intimidation
#showtooltip {spell:5246}
/stopattack
/cast {spell:5246}

-- Brise-genou sans couper l'auto-attaque.
### Brise-genou
#showtooltip {spell:7373}
/startattack
/cast {spell:7373}

-- Prend aussi l'arme à une main et le bouclier, sans quoi le sort échoue.
@var arme1m = | nom exact de l'arme à une main (main droite)
@var bouclier = | nom exact du bouclier
### Mur protecteur
#showtooltip {spell:871}
/equipslot 16 {arme1m}
/equipslot 17 {bouclier}
/cast {spell:871}
]] },
    { "Guerrier : focus", [[
-- Sur la focalisation sans changer de cible, dans la posture où tu es (sauf Volée et Désarmement). Focalise avec /focus.
-- Volée : passe en posture berserker si besoin (1er appui), puis interrompt ta focalisation si elle est
-- attaquable, sinon ta cible.
### F Volée
#showtooltip {spell:6554}
/cast [nostance:3] {spell:2458}
/cast [@focus,harm,nodead][] {spell:6554}

-- Passe en posture défensive si besoin (1er appui), puis désarme.
### F Désarmement
#showtooltip {spell:676}
/cast [nostance:2] {spell:71}
/cast [@focus] {spell:676}

### F Intimidation
#showtooltip {spell:5246}
/cast [@focus] {spell:5246}

### F Brise-genou
#showtooltip {spell:7373}
/cast [@focus] {spell:7373}
]] },
    { "Guerrier : armes", [[
-- Change d'arme sans changer de posture. L'arme de main droite d'abord, sinon l'échange rate.
@var arme1m = | nom exact de l'arme à une main (main droite)
@var armemg = | nom exact de l'arme de main gauche, en Fureur
@var bouclier = | nom exact du bouclier
@var arme2m = | nom exact de l'arme à deux mains
### Arme + bouclier
#showtooltip
/equipslot 16 {arme1m}
/equipslot 17 {bouclier}

### 2 armes
#showtooltip
/equipslot 16 {arme1m}
/equipslot 17 {armemg}

### Arme 2M
#showtooltip
/equip {arme2m}
]] },
}

-- Sélection Conseillées de /fdp > Macros. 18 macros de personnage au plus dans le jeu :
-- la liste en laisse au moins 6 libres.
ns.MacroSets.WARRIOR = { "Charge", "Interception", "Intimidation", "Brise-genou", "Mur protecteur",
    "F Volée", "F Désarmement", "F Intimidation", "F Brise-genou", "Arme + bouclier", "2 armes", "Arme 2M" }
