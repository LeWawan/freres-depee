# Frères d'Épée

<img src="media/logo.png" alt="Frères d'Épée" width="128" align="right">

*The addon's in-game text is in French. Type `/fdp` to open the options.*

A small leveling companion: it handles the chores for you and shows, for every quest, the whole chain ahead of you. Everything is set in a single window, `/fdp`.

## Auto

- **Sells grey items** at the vendor, one by one, checking each slot again before selling.
- **Repairs** your gear, with guild funds if you want.
- **Accepts resurrections** automatically out of combat.
- **Accepts and turns in quests** automatically (off by default). A quest with a reward choice is never turned in for you.
- **Chat summary**: gold earned, repair cost.
- **Follow me**: two macros (button "Créer les macros Suivez-moi et Suivre" in `/fdp`). "Suivez-moi" (`/fdp suivezmoi`) calls "follow me" to the members who have the addon. They get a raid warning and a "Suivre <name>" button on screen for 30 s: a click on it, or the "Suivre" macro (`/click FreresDEpeeFollow`), follows the caller. The caller hears a sound as soon as one member's addon has received the call. In `/fdp` you can turn the button off, pick its size (small, medium, large) and show it to drag it where you want. The game only allows follow on a key press or click, so it cannot start on its own.

Hold **Shift** while talking to an NPC to pause the automations for that interaction.

## Quest Chain

A panel opens next to the NPC's quest window or the quest log and shows:

- **the full chain** of the quest, step by step, with what is done and what is left;
- **prerequisites**, green when met, red when not;
- **the quest giver** of each step and where to find them;
- **rewards**: XP, reputation, plus gold and items once the game knows them;
- **efficiency**: estimated XP per hour, solo or duo, then your real time once the quest is turned in;
- at an NPC, **every quest** that NPC offers.

Drag the panel by its header. Right-click the header to put it back in place.

## Macros

Everything is in `/fdp` > Macros (`/fdp macros` opens it there): ready-made macros shown as icons, in two tabs.

- **Général**: macros for every class, created in the game's General tab. Food, drink, healthstone, healing and mana potions always point to the best item in your bags for your level, from the item lists of EllesmereUI's Macro Factory, and rewrite themselves when your bags or level change (out of combat). Potions and healthstones fall back on the next one you own. Also trinket 1 and 2, Focus (mouseover, else target), Pierre de foyer (hearthstone), Crâne (skull on your target), Recharger (reload), Postuler and Suivre. Their names start with `FDP` so the addon never rewrites one of your own macros.
- **Your class** (warrior and priest for now): the class packs, grouped by theme, created in the character tab. The warrior macros only do what the spell alone cannot: auto attack, focus, weapon swaps. Only Charge, Intercept, Pummel and focus Disarm change stance: Charge goes to Battle Stance first, Intercept and Pummel to Berserker Stance, Disarm to Defensive Stance, when you are in another one. Charge, Intercept and Pummel hit your focus when it can be attacked, your target otherwise. The priest macros (Holy and Shadow) heal the ally under the mouse without changing target, else your friendly target, else you; they also cast on your focus (Silence, shield, Shackle, Dispel) and stop the current cast for Psychic Scream and Fade.
- Click an icon to tick it, then **Importer (N)**. **Tout**, **Aucune** and **Conseillées** (the recommended set of your class) tick in bulk. Your ticks are remembered.
- Hover an icon to read the macro and its state: new, already there and identical (green check), or already there and about to be replaced (yellow mark). Drag an imported macro straight onto a bar.
- The top right counts the macros of the tab; a warning shows when the new ones do not fit.

**Import / export texte...** opens a text window to import and export macros, one block per macro.

```
### Burst
#showtooltip {spell:12328}
/cast {spell:12328}
/use 13
```

- `### Name` starts a macro (16 characters at most); lines starting with `--` are comments.
- `{spell:ID}` becomes the spell's name in your client's language, so one text works in every locale.
- `{name}` is a variable with any name you like. On import, a form asks for each value, offers your equipment sets as buttons, and remembers it for next time. `@var name = default | help` gives a variable its suggested value and an explanation. The form only opens when a value is missing or the import replaces existing macros. The warrior packs share four weapon variables: `arme1m` (main-hand one-hander), `armemg` (off-hand, for Fury), `bouclier` (shield) and `arme2m` (two-hander).
- `{shields}` becomes the shield category for `[equipped:...]`.
- A macro with the same name is rewritten in place, once the import form has listed it. Otherwise it is created in the character tab.
- **Export** writes your current macros in the same format, ready to share.

## Profiles

Save your action bars as named profiles and switch between them, all in `/fdp` > Profils (`/fdp profil` opens it there). Profiles are kept per character. A profile holds slots 1 to 120, empty ones included. On Retail with EllesmereUI, it also holds the order of the cooldown manager icons (cooldowns, utility, hidden) for the specialization it was saved in.

- Type a name and click **Créer depuis mes barres** (or press Enter) to save the current bars.
- Each profile has its own line with **Charger**, **Màj** (update from the current bars) and **Suppr**. The loaded one is shown in gold, and the window says when your bars have changed since.
- A warrior starts with two profiles, **arms_old** and **fureur_old**: stance pages of the main bar, bottom-left (Shift) and bottom-right (Ctrl) bars, stance keys on the right bar. They are created once; delete them and they stay deleted. The macros they use come from **Conseillées** in the warrior tab of `/fdp` > Macros.
- `/fdp profil charger <name>` loads a profile from a macro or a key bind. `creer`, `maj`, `suppr` and `annuler` work the same way.

Safeguards, kept per talent group since each spec has its own bars:

- Updating a profile other than the loaded one asks first, so bars from another setup never overwrite it by accident.
- Loading while your bars have changed since the last create, update or load asks first, since those changes are saved nowhere.
- Your bars are kept before each load: **Annuler le dernier chargement** puts them back.
- Deleting always asks. A spell, item or macro you no longer have is named in chat and its slot is left as it is.

## Resale

Hover a bind-on-equip piece of gear to see which classes want it, so you know whether it sells well:

- **Revente : intéresse toutes les classes** when every class values its stats;
- otherwise the number of classes out of nine, then one line per class with the specs that value it and how well the stats fit, as a percentage;
- a weapon with no stats lists the classes whose specs value weapon damage, marked **DPS**;
- the number of classes that can't wear it (heavier armor than the class has at the item's level, weapon skills, shields, relics).

A copy that is already soulbound gets nothing, since it can't be sold.

The weights come from **Forever Leveling BiS** at the item's required level, through its public API. This is how well the stats fit each spec, not a best-in-slot rank: the addon only ranks items for your own specs. Without Forever Leveling BiS, nothing is added.

## Modules

**Auto**, **Quest Chain**, **Macros**, **Profiles**, **Guides** and **Resale** are separate addons. Switch any of them off in the game's AddOns list or in the left column of `/fdp`, then reload the interface. `Frères d'Épée` itself is the core they all need, with the `/fdp` window and the saved settings.

## Commands

| Command | Effect |
|---|---|
| `/fdp` | Open or close the options window |
| `/fdp macros` | Open `/fdp` on the macros page |
| `/fdp profil` / `/fdp profil creer\|charger\|maj\|suppr <name>` / `/fdp profil annuler` | Open `/fdp` on the profiles page, or save, load, update or delete a bar profile, or undo the last load |
| `/fdp suivezmoi` (or `appel`) | Call the group to follow you |
| `/click FreresDEpeeFollow` | Follow whoever called within 30 s (the game blocks follow from an addon command, so it goes through a secure button) |
| `/fdp <id>` | Show the chain of quest `<id>` |
| `/fdp duo` / `/fdp solo` | Efficiency calculation mode |
| `/fdp debug` | Explain in chat why the panel shows or not |

## Dependencies

- **Questie** (with QuestieDB) is installed alongside by the CurseForge app: it provides quest chains, prerequisites and quest givers. Without it, the Quest Chain panel only shows what the game knows about the quest.
- **RestedXP Guides** is optional. When installed, the Guide FDP shows up in its menu: a Horde speed route from level 22 to 60, after RestedXP's own 1-22 guide (Stonetalon, Hillsbrad, Ashenvale, Thousand Needles, Alterac, Desolace, Stranglethorn, Arathi, Riverglades, Badlands, Swamp of Sorrows, Stranglethorn again, Dustwallow Marsh, Shen'dralas, Feralas, Tanaris, the Hinterlands, Searing Gorge, Azshara, Un'Goro, Felwood, Burning Steppes, Blasted Lands, Western Plaguelands, Winterspring, Mount Hyjal, Eastern Plaguelands, Silithus), class quest guides for every Horde class, a blacksmithing guide from 208 to 300, warrior speedruns (solo 51-55, 53-59 mixing quests and dungeons, a 53-60 dungeon and gear route for a player joining groups alone, and a four-part 44-60 solo druid route), a 51-60 priest dungeon and gear route, a gear guide to get an Arms warrior ready for 60, and dungeon guides from Ragefire Chasm to Stratholme (Gnomeregan included, reached through Booty Bay), Forever dungeons included. Each dungeon guide picks up every useful quest of the dungeon, with its prerequisite chains even when they start far away; optional breadcrumbs are left out. Without it, the guides are skipped.
- **Forever Leveling BiS** is optional. The Resale module needs it.
- The Auto part works on its own.

## Feedback

Found a bug or have an idea? Leave a comment. For a panel display issue, type `/fdp debug`, repeat the action and paste the `[fdp]` lines from chat in your message.

---

## Development

The core addon lives at the root of this repository and each module in a `FreresDEpee_*` folder; `link.sh` links each of them into the AddOns folder.

```bash
# play the working copy in game: links the repo into the AddOns folder (safe to rerun)
export WOW_ADDONS="/path/to/World of Warcraft/_forever_/Interface/AddOns"
./scripts/link.sh
```

| Path | Content |
|---|---|
| `FreresDEpee.toc`, `Core.lua` | The core: the `/fdp` window, the module list and `ns.Register`, shared through the `FreresDEpee` global. |
| `FreresDEpee_Auto/` | Junk selling, repairs, quest and resurrection automations, follow me call. |
| `FreresDEpee_QuestChain/` | `QuestChain.lua`: the panel. `Profit.lua`: efficiency estimates and recorded runs. |
| `FreresDEpee_Macros/` | `Macros.lua`: import, export and tokens. `Packs.lua`: pack format. `General.lua`: the General tab and its consumable macros kept up to date. One file per class (`Warrior.lua`, `Priest.lua`): its packs and the recommended set. |
| `FreresDEpee_Profiles/` | `Profiles.lua`: saved bar profiles, their safeguards and their `/fdp` page (`build` instead of `rows`). One file per class (`Warrior.lua`): the profiles it starts with. |
| `FreresDEpee_Guides/` | RestedXP guides in `guides/`, registered only when RXPGuides is loaded. |
| `docs/` | RestedXP guide syntax and the handover notes for writing new guides (`guides-handover.md`). |
| `tools/` | `questiedb.py` reads QuestieDB Forever, `lint_guide.py` checks guides against it. Both need `WOW_ADDONS`. |
| `tools/sim_upgrades.py` | Ranks warrior gear upgrades with the wowsims Forever simulator: given items, or the last CheapUpgrades auction scan. Run `setup` once; needs `WOW_ADDONS`. |
| `tools/sim_build.py` | Builds that simulator for a character level from 52 to 59, through `sim_upgrades.py setup --level N`. Needs `go` and `protoc`; its header says what is approximated. |
| `tests/sim_upgrades.py` | Checks how that tool reads saved gear and picks scan items, without the simulator. |
| `tests/smoke.lua` | Loads the core and every module against a fake WoW API, runs the panel through its states, imports a macro pack and builds the windows. |
| `scripts/package.sh` | Builds `dist/FreresDEpee-<version>.zip` for a manual upload. |
| `scripts/link.sh` | Links the core and each module into the game's AddOns folder. |
| `media/` | Logo (SVG source and PNG). |
| `.pkgmeta`, `.github/workflows/` | CI on every push, and a CurseForge and GitHub release on every `v*` tag. |

```bash
lua5.1 tests/smoke.lua .   # smoke test
python3 -I tests/sim_upgrades.py
./scripts/package.sh       # release zip
```

The release workflow needs `## X-Curse-Project-ID` in `FreresDEpee.toc` and a `CF_API_KEY` repository secret to upload to CurseForge.

Quest data comes from QuestieDB at runtime. Nothing from other addons is bundled.

## License

MIT, see [LICENSE](LICENSE).

---

# Version française

Un petit compagnon de route pour le leveling : il fait les corvées à ta place et te montre, pour chaque quête, toute la suite qui t'attend. Tout se règle dans une seule fenêtre, `/fdp`.

## Auto

- **Vente des objets gris** chez le marchand, un par un, en revérifiant chaque emplacement avant de vendre.
- **Réparation** de l'équipement, avec la banque de guilde si tu le veux.
- **Résurrections** acceptées automatiquement hors combat.
- **Quêtes** acceptées et rendues automatiquement (désactivé par défaut). Une quête avec un choix de récompense n'est jamais rendue à ta place.
- **Bilan dans le chat** : or gagné, coût de réparation.
- **Suivez-moi** : deux macros (bouton « Créer les macros Suivez-moi et Suivre » dans `/fdp`). « Suivez-moi » (`/fdp suivezmoi`) envoie l'appel aux membres qui ont l'addon. Ils reçoivent une alerte et un bouton « Suivre <nom> » à l'écran pendant 30 s : un clic dessus, ou la macro « Suivre » (`/click FreresDEpeeFollow`), suit celui qui a appelé. L'appelant entend un son dès que l'addon d'un membre a reçu l'appel. Dans `/fdp`, tu peux couper le bouton, choisir sa taille (petit, moyen, gros) et l'afficher pour le glisser où tu veux. Le jeu n'autorise le suivi que sur une touche ou un clic : il ne peut pas partir tout seul.

Maintiens **Maj (Shift)** en parlant à un PNJ pour suspendre les automatisations le temps d'une interaction.

## Quest Chain

Un panneau s'ouvre à côté de la fenêtre du PNJ ou du journal de quêtes et te montre :

- **la suite complète** de la quête, étape par étape, avec ce qui est fait et ce qui reste ;
- **les prérequis**, en vert s'ils sont remplis, en rouge sinon ;
- **le donneur** de chaque étape et sa position ;
- **les gains** : XP, réputation, et l'argent et les objets dès que le jeu les connaît ;
- **la rentabilité** estimée en XP par heure, en solo ou en duo, puis ton vrai temps une fois la quête rendue ;
- chez un PNJ, **la liste de toutes les quêtes** qu'il donne.

Le panneau se déplace par son en-tête. Un clic droit sur l'en-tête le remet à sa place.

## Macros

Tout est dans `/fdp` > Macros (`/fdp macros` y ouvre directement) : des macros prêtes à l'emploi, en icônes, sur deux onglets.

- **Général** : des macros pour toutes les classes, créées dans l'onglet Général du jeu. Nourriture, boisson, pierre de soins, potions de soins et de mana visent toujours le meilleur objet de tes sacs pour ton niveau, d'après les listes d'objets du Macro Factory d'EllesmereUI, et se réécrivent toutes seules quand tes sacs ou ton niveau changent (hors combat). Potions et pierres de soins passent à la suivante que tu as. Aussi bijou 1 et 2, Focus (sous la souris, sinon ta cible), Pierre de foyer, Crâne (sur ta cible), Recharger (l'interface), Postuler et Suivre. Leur nom commence par `FDP` : l'addon ne réécrit jamais une de tes propres macros.
- **Ta classe** (guerrier et prêtre pour l'instant) : les packs de la classe, groupés par thème, créés dans l'onglet du personnage. Les macros guerrier ne font que ce que le sort seul ne fait pas : auto-attaque, focalisation, changement d'armes. Seules Charge, Interception, Volée de coups et Désarmement (focus) changent de posture : Charge passe d'abord en posture de combat, Interception et Volée de coups en posture berserker, Désarmement en posture défensive, si tu es dans une autre. Charge, Interception et Volée de coups visent ta focalisation si elle est attaquable, sinon ta cible. Les macros prêtre (Sacré et Ombre) soignent l'allié sous la souris sans changer de cible, sinon ta cible alliée, sinon toi ; elles visent aussi ta focalisation (Silence, bouclier, Entraves, Dissipation) et coupent le sort en cours pour Cri psychique et Oubli.
- Clique une icône pour la cocher, puis **Importer (N)**. **Tout**, **Aucune** et **Conseillées** (la sélection conseillée de ta classe) cochent en bloc. Tes choix sont retenus.
- Le survol d'une icône montre la macro et son état : nouvelle, déjà là et identique (coche verte), ou déjà là et sur le point d'être remplacée (marque jaune). Une macro importée se glisse directement sur une barre.
- En haut à droite, le compte des macros de l'onglet ; un avertissement s'affiche quand les nouvelles ne tiennent pas.

**Import / export texte...** ouvre une fenêtre pour importer et exporter des macros en texte, un bloc par macro.

```
### Burst
#showtooltip {spell:12328}
/cast {spell:12328}
/use 13
```

- `### Nom` commence une macro (16 caractères au plus) ; les lignes qui commencent par `--` sont des commentaires.
- `{spell:ID}` devient le nom du sort dans la langue de ton client : un même texte marche partout.
- `{nom}` est une variable, avec le nom que tu veux. À l'import, un formulaire demande chaque valeur, propose tes sets d'équipement en boutons, et la retient pour la fois suivante. `@var nom = défaut | aide` donne à une variable sa valeur proposée et une explication. Le formulaire ne s'ouvre que s'il manque une valeur ou si l'import remplace des macros existantes. Les packs guerrier partagent quatre variables d'armes : `arme1m` (arme à une main, main droite), `armemg` (main gauche, en Fureur), `bouclier` et `arme2m` (arme à deux mains).
- `{shields}` devient la catégorie bouclier pour `[equipped:...]`.
- Une macro du même nom est réécrite sur place, une fois listée dans le formulaire d'import. Sinon elle est créée dans l'onglet du personnage.
- **Exporter** écrit tes macros actuelles dans le même format, prêtes à partager.

## Profils

Enregistre tes barres d'action en profils nommés et passe de l'un à l'autre, le tout dans `/fdp` > Profils (`/fdp profil` y ouvre directement). Les profils sont propres à chaque personnage. Un profil contient les emplacements 1 à 120, vides compris. Sur Retail avec EllesmereUI, il garde aussi l'ordre des icônes du gestionnaire de recharge (temps de recharge, utilitaire, masqués), pour la spécialisation où il a été enregistré.

- Tape un nom et clique sur **Créer depuis mes barres** (ou Entrée) pour enregistrer tes barres actuelles.
- Chaque profil a sa ligne avec **Charger**, **Màj** (mise à jour depuis tes barres actuelles) et **Suppr**. Le profil chargé est en doré, et la fenêtre signale quand tes barres ont changé depuis.
- Un guerrier démarre avec deux profils, **arms_old** et **fureur_old** : pages de posture de la barre principale, barres en bas à gauche (Shift) et en bas à droite (Ctrl), touches de posture de la barre de droite. Ils sont créés une seule fois : supprimés, ils ne reviennent pas. Leurs macros viennent de **Conseillées** dans l'onglet guerrier de `/fdp` > Macros.
- `/fdp profil charger <nom>` charge un profil depuis une macro ou un raccourci. `creer`, `maj`, `suppr` et `annuler` marchent pareil.

Garde-fous, propres à chaque jeu de talents puisque chaque spé a ses barres :

- Mettre à jour un autre profil que celui chargé demande confirmation : des barres venues d'ailleurs ne l'écrasent jamais par accident.
- Charger alors que tes barres ont changé depuis la dernière création, mise à jour ou chargement demande confirmation, car ces changements ne sont enregistrés nulle part.
- Tes barres sont gardées avant chaque chargement : **Annuler le dernier chargement** les remet.
- Supprimer demande toujours confirmation. Un sort, un objet ou une macro que tu n'as plus est signalé dans le chat, et son emplacement reste tel quel.

## Modules

**Auto**, **Quest Chain**, **Macros**, **Profils**, **Guides** et **Revente** sont des addons à part. Coupe celui que tu veux dans la liste des addons du jeu ou dans la colonne de gauche de `/fdp`, puis recharge l'interface. `Frères d'Épée` lui-même est le noyau dont ils ont tous besoin, avec la fenêtre `/fdp` et les réglages enregistrés.

## Commandes

| Commande | Effet |
|---|---|
| `/fdp` | Ouvre ou ferme la fenêtre d'options |
| `/fdp macros` | Ouvre `/fdp` sur la page des macros |
| `/fdp profil` / `/fdp profil creer\|charger\|maj\|suppr <nom>` / `/fdp profil annuler` | Ouvre `/fdp` sur la page des profils, ou crée, charge, met à jour ou supprime un profil de barres, ou annule le dernier chargement |
| `/fdp suivezmoi` (ou `appel`) | Appelle le groupe à te suivre |
| `/click FreresDEpeeFollow` | Suit celui qui a appelé dans les 30 s (le jeu bloque le suivi lancé par une commande d'addon : il passe par un bouton sécurisé) |
| `/fdp <id>` | Affiche la suite de la quête `<id>` |
| `/fdp duo` / `/fdp solo` | Mode de calcul de la rentabilité |
| `/fdp debug` | Explique dans le chat pourquoi le panneau s'affiche ou non |

## Dépendances

- **Questie** (avec QuestieDB) est installé en même temps par l'appli CurseForge : il fournit les données des suites de quêtes, des prérequis et des donneurs. Sans lui, le panneau Quest Chain n'affiche que ce que le jeu sait de la quête.
- **RestedXP Guides** est optionnel. S'il est installé, le Guide FDP apparaît dans son menu : une route Horde rapide du niveau 22 à 60, après le guide 1-22 de RestedXP (Serres-Rocheuses, Hillsbrad, Orneval, Mille pointes, Alterac, Désolace, Strangleronce, Arathi, Rives Claires, Terres ingrates, Marais des Chagrins, Strangleronce encore, Marécage d'Âprefange, Shen'dralas, Féralas, Tanaris, les Hinterlands, Gorge des Vents brûlants, Azshara, Un'Goro, Gangrebois, Steppes ardentes, Terres foudroyées, Maleterres de l'Ouest, Berceau-de-l'Hiver, mont Hyjal, Maleterres de l'Est, Silithus), des guides de quêtes de classe pour toutes les classes Horde, un guide de forge de 208 à 300, des speedruns guerrier (51-55 en solo, 53-59 qui mélange quêtes et donjons, une route 53-60 donjons et équipement pour qui rejoint des groupes seul, et une route druide solo 44-60 en quatre parties), une route prêtre 51-60 donjons et équipement, un guide d'équipement pour préparer le 60 en guerrier Armes, et des guides de donjon du Gouffre de Ragefeu à Stratholme (Gnomeregan compris, par Baie-du-Butin), donjons de Forever compris. Chaque guide de donjon prend toutes les quêtes utiles du donjon, avec leurs chaînes de prérequis même quand elles commencent loin ; les quêtes d'envoi facultatives sont laissées de côté. Sans lui, les guides sont ignorés.
- La partie Auto fonctionne seule.

## Retours

Un bug, une idée ? Laisse un commentaire. Pour un souci d'affichage du panneau, tape `/fdp debug`, refais l'action et colle les lignes `[fdp]` du chat dans ton message.
