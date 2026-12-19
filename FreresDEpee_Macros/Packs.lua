-- Packs de macros par classe, au format d'import de /fdp macros (voir Macros.lua) :
--   ### Nom                         début d'une macro (16 caractères au plus)
--   -- texte                        commentaire, ignoré
--   @var nom = défaut | aide         déclare une variable : valeur proposée et explication
--   {nom}                           valeur de la variable, demandée à l'import puis retenue
--   {spell:ID}                      nom du sort dans la langue du client
--   {shields}                       catégorie « Boucliers » dans la langue du client, pour [equipped:...]
--
-- Une classe = un fichier (Warrior.lua...), ajouté au .toc après celui-ci, qui remplit :
--   ns.MacroPacks.CLASSE = { { "Titre", [[texte]] }, ... }   les macros, par thème
--   ns.MacroSets.CLASSE  = { "Nom", ... }                    celles du bouton Importer les macros <classe>
-- (CLASSE : WARRIOR, MAGE... comme UnitClass). 18 macros de personnage au plus dans le jeu.

local ns = FreresDEpee

ns.MacroPacks, ns.MacroSets = {}, {}
