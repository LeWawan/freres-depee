"""Rank gear upgrades with the wowsims Forever simulator (https://github.com/wowsims/forever). Warrior only.

    python3 -I tools/sim_upgrades.py setup                     # once: wowsimcli and its data, in .cache/wowsims/
    python3 -I tools/sim_upgrades.py setup --level 53          # once per level below 60: needs go and protoc
    WOW_ADDONS=... python3 -I tools/sim_upgrades.py base       # DPS of the gear you wear
    WOW_ADDONS=... python3 -I tools/sim_upgrades.py scan --slot hands --max-price 10
    WOW_ADDONS=... python3 -I tools/sim_upgrades.py item 10277:12727 10369

`item` takes itemID or itemID:suffixID. `scan` reads the auction house scan the CheapUpgrades addon
saved: per slot, the --top best on stat weights and the best value for its price, then simmed.
Each item is simmed bare, as you buy it, and with the enchant you have on that slot now.

Worn gear, level and scan come from CheapUpgrades' SavedVariables, written on /reload or logout.
The addons don't save talents, so without --base the Arms preset of wowsims is used, cut to the
points your level has. No raid buffs, only the ones in BUFFS and CONSUMABLES. --base takes the JSON
export of the simulator's page (Export > JSON): its gear, talents, buffs, rotation and encounter
replace all of that, and it runs at level 60 like the page.

wowsims only knows level 60. `setup --level` builds a copy for another level, see sim_build.py for
what it approximates; it is used when it matches the character's level, or the one given by --level.
WOWSIMCLI=<path> uses another wowsimcli. Error reports to wowsims, which carry the setup, are off.
"""
import argparse, copy, glob, hashlib, io, json, math, os, re, subprocess, sys, tempfile, urllib.request, zipfile

VERSION = 'v1.0.140'
CACHE = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '.cache', 'wowsims', VERSION)
RELEASE = f'https://github.com/wowsims/forever/releases/download/{VERSION}/'
RAW = f'https://raw.githubusercontent.com/wowsims/forever/{VERSION}/'
DATA = {'db.json': 'assets/database/db.json', 'arms.apl.json': 'ui/specs/warrior/dps/apls/arms.apl.json'}

SLOTS = ['head', 'neck', 'shoulder', 'back', 'chest', 'wrist', 'hands', 'waist', 'legs', 'feet',
         'finger1', 'finger2', 'trinket1', 'trinket2', 'mainhand', 'offhand', 'ranged']
GAME_SLOTS = [1, 2, 3, 15, 5, 9, 10, 6, 7, 8, 11, 12, 13, 14, 16, 17, 18]  # inventory slot of each entry above
# db.json item type -> the slots it can go in; weapons (13) are handled in slots_for
TYPE_SLOTS = {1: [0], 2: [1], 3: [2], 4: [3], 5: [4], 6: [5], 7: [6], 8: [7], 9: [8], 10: [9],
              11: [10, 11], 12: [12, 13], 14: [16]}
WARRIOR, MAINHAND, OFFHAND, TWO_HAND = 1, 14, 15, 4
MORTAL_STRIKE = {12294, 21551, 21552, 21553}
ARMS_TALENTS = '30303213132215201-05050005012-1'  # ArmsTalents, ui/specs/warrior/dps/presets.ts
# Pre-BiS Arms weights of the same file, by Stat number. They only pick what gets simmed.
WEIGHTS = {0: 2.2, 1: 1.76, 14: 1, 17: 5.03, 18: 2.32, 19: 1.29, 20: .46, 21: 1.57}
DPS_WEIGHT = 16.71
# A campfire gives nothing by itself: the Fish Bowl placed at it gives +8% to all stats.
BUFFS = {'campFishBowl': True}
# Elixirs of Greater Strength and of the Mongoose. Dense Sharpening Stone, and Dense Weightstone in the
# second field: each only takes on its own kind of weapon, so one of the two applies.
CONSUMABLES = {'elixirIds': [9206, 13452], 'mhImbueId': 12404, 'mhWeaponImbueId': 12643}


# --- game files ---------------------------------------------------------------------------------

def parse_link(link):
    """Item link or item string -> (itemID, enchantID, [bonus IDs])."""
    f = re.search(r'item:([-\d:]*)', link)[1].split(':') + [''] * 13
    n = int(f[12] or 0)
    return int(f[0]), int(f[1] or 0), [int(b) for b in f[13:13 + n] if b]


def block(text, key, start=0):
    """The body of `["key"] = { ... }` in a SavedVariables file: tables end on a `}` line."""
    m = re.compile(r'^\s*\["%s"\] = \{\s*$' % re.escape(key), re.M).search(text, start)
    if not m:
        return None
    depth, pos = 1, m.end() + 1
    while depth:
        end = text.find('\n', pos)
        line = text[pos:end if end >= 0 else len(text)].strip()
        depth += line.endswith('{') - (line in ('}', '},'))
        if not depth or end < 0:
            return text[m.end() + 1:pos]
        pos = end + 1


def worn_links(body):
    """The `equipped` table -> {inventory slot: link}."""
    out, n = {}, 0
    for line in filter(None, map(str.strip, body.splitlines())):
        m = re.match(r'\[(\d+)\] = ', line)
        if m:
            slot = int(m[1])
        else:
            n += 1
            slot = n
        if 'item:' in line:
            out[slot] = line
    return out


def saved_character(name):
    """(name, level, worn links, scan entries) of the last played character, or of `name`."""
    addons = os.environ.get('WOW_ADDONS') or sys.exit('WOW_ADDONS non défini : chemin du dossier AddOns du client Forever')
    found = []
    for path in glob.glob(os.path.join(glob.escape(addons), '../../WTF/Account/*/SavedVariables/CheapUpgrades.lua')):
        text = open(path, encoding='utf-8', errors='replace').read()
        chars, scans = block(text, 'chars') or '', block(text, 'scans') or ''
        for realm in re.findall(r'^\["([^"]+)"\] = \{$', chars, re.M):
            body = block(chars, realm)
            for char in re.findall(r'^\["([^"]+)"\] = \{$', body, re.M):
                one = block(body, char)
                if not one or '["equipped"] = {' not in one or (name and name != char):
                    continue
                if '["class"] = "WARRIOR"' not in one:
                    continue
                when = int(re.search(r'\["time"\] = (\d+)', one)[1])
                level = int(re.search(r'\["level"\] = (\d+)', one)[1])
                scan = re.findall(r'^"(item:[^"#]*)#(\d+)"', block(scans, realm) or '', re.M)
                found.append((when, char, level, worn_links(block(one, 'equipped')), scan))
    if not found:
        sys.exit('Aucun guerrier trouvé dans les sauvegardes de CheapUpgrades')
    return max(found, key=lambda f: f[0])[1:]


def french_names():
    path = os.path.join(os.environ.get('WOW_ADDONS', ''), 'ForeverLevelingBiS/Data/Names_frFR.lua')
    if not os.path.exists(path):
        return {}
    return {int(i): n for i, n in re.findall(r'\[(\d+)\]="((?:[^"\\]|\\.)*)"', open(path, encoding='utf-8').read())}


# --- simulator ----------------------------------------------------------------------------------

def fetch(url):
    with urllib.request.urlopen(url, timeout=120) as r:
        return r.read()


def setup(level):
    os.makedirs(CACHE, exist_ok=True)
    for name, path in DATA.items():
        with open(os.path.join(CACHE, name), 'wb') as f:
            f.write(fetch(RAW + path))
    if not os.environ.get('WOWSIMCLI'):
        name = 'wowsimcli_linux_amd64.zip'
        data = fetch(RELEASE + name)
        sums = dict(reversed(l.split()) for l in fetch(RELEASE + 'checksums.txt').decode().splitlines() if l.strip())
        if hashlib.sha256(data).hexdigest() != sums.get(name):
            sys.exit(f'{name} : somme de contrôle incorrecte')
        cli = os.path.join(CACHE, 'wowsimcli')
        with open(cli, 'wb') as f:
            f.write(zipfile.ZipFile(io.BytesIO(data)).read('wowsimcli'))
        os.chmod(cli, 0o755)
    if level != 60:
        sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves it out
        import sim_build
        sim_build.build(VERSION, level, CACHE, fetch)
    print('Simulateur prêt :', os.path.normpath(CACHE))


def load(name):
    path = os.path.join(CACHE, name)
    if not os.path.exists(path):
        sys.exit('Lance d\'abord : python3 -I tools/sim_upgrades.py setup')
    return json.load(open(path, encoding='utf-8'))


def cut_talents(talents, level):
    """The talent string without the points a level below 60 lacks, taken from the end."""
    out, extra = list(talents), sum(map(int, talents.replace('-', ''))) - (level - 9)
    for i in range(len(out) - 1, -1, -1):
        if out[i] != '-' and extra > 0:
            cut = min(int(out[i]), extra)
            out[i], extra = str(int(out[i]) - cut), extra - cut
    return ''.join(out)


def default_settings(equipment, level=60):
    """A Troll Arms warrior alone against a mob of their level for a minute."""
    stats = [0] * 45
    # CreatureArmorMaxLevel, sim/core/base_stats_auto_gen.go
    stats[27] = 3566 if level == 60 else load('armor.json')[str(level)]
    return {
        'player': {
            'name': 'Player', 'race': 'RaceTroll', 'class': 'ClassWarrior', 'equipment': equipment,
            'talentsString': cut_talents(ARMS_TALENTS, level), 'profession1': 'Blacksmithing', 'profession2': 'Mining',
            'reactionTimeMs': 150, 'reactionTimeMaxMs': 350, 'distanceFromTarget': 25,
            'consumables': CONSUMABLES, 'buffs': {},
            'dpsWarrior': {'options': {'classOptions': {
                'queueDelay': 250, 'useBattleShout': True, 'defaultStance': 'WarriorStanceBattle', 'stanceSnapshot': True}}},
        },
        'raidBuffs': BUFFS,
        'encounter': {
            'duration': 60, 'durationVariation': 5, 'executeProportion20': .2, 'executeProportion35': .35,
            'targets': [{'level': level, 'stats': stats, 'minBaseDamage': 100, 'swingSpeed': 2, 'tankIndex': -1}],
        },
    }


def raid_request(settings, equipment, iterations, seed):
    """What the page sends for its settings (individualSimRequest, cmd/wowsimcli/cmd/sim_request.go)."""
    player = copy.deepcopy(settings['player'])
    player['name'] = 'Player'
    player['equipment'] = equipment
    if not (player.get('rotation') or {}).get('priorityList'):
        player['rotation'] = load('arms.apl.json')  # the page builds the simple rotations itself, the CLI can't
    party = {'players': [player] + [{}] * 4, 'buffs': settings.get('partyBuffs') or {}}
    return {
        'raid': {'parties': [party] + [{}] * 4, 'numActiveParties': 5, 'buffs': settings.get('raidBuffs') or {},
                 'debuffs': settings.get('debuffs') or {}, 'tanks': settings.get('tanks') or [],
                 'targetDummies': settings.get('targetDummies') or 0},
        'encounter': settings['encounter'],
        'simOptions': {'iterations': iterations, 'randomSeed': seed},
        'type': 'SimTypeIndividual',
    }


def cli_path(level):
    return os.path.join(CACHE, 'wowsimcli' if level == 60 else f'wowsimcli-{level}')


def simulate(request, level=60):
    """(DPS, standard error, Mortal Strike casts a fight)."""
    cli = os.environ.get('WOWSIMCLI') or cli_path(level)
    if not os.path.exists(cli):
        sys.exit('Lance d\'abord : python3 -I tools/sim_upgrades.py setup')
    with tempfile.TemporaryDirectory() as tmp:
        path = os.path.join(tmp, 'request.json')
        with open(path, 'w') as f:
            json.dump(request, f)
        run = subprocess.run([cli, 'sim', '--infile', path], capture_output=True, text=True, env={**os.environ, 'DO_NOT_TRACK': '1'})
    if run.returncode:
        sys.exit('wowsimcli : ' + run.stderr[-2000:])
    result = json.loads(run.stdout)
    if (result.get('error') or {}).get('message'):
        sys.exit('wowsimcli : ' + result['error']['message'][:2000])
    me = result['raidMetrics']['parties'][0]['players'][0]
    n = result['iterationsDone']
    casts = sum(t['casts'] for a in me['actions'] if a['id'].get('spellId') in MORTAL_STRIKE for t in a['targets'])
    return me['dps']['avg'], me['dps']['stdev'] / math.sqrt(n), casts / n


# --- items --------------------------------------------------------------------------------------

class Items:
    def __init__(self, db):
        self.items = {i['id']: i for i in db['items']}
        self.suffixes = {s['id']: s for s in db['randomSuffixes']}
        self.french = french_names()

    def spec(self, item_id, bonuses=(), enchant=0):
        out = {'id': item_id}
        suffix = next((b for b in bonuses if b in self.suffixes), 0)
        if suffix:
            out['randomSuffix'] = suffix
        if enchant:
            out['enchant'] = enchant
        return out

    def name(self, spec):
        i = spec['id']
        suffix = self.suffixes.get(spec.get('randomSuffix'))
        return (self.french.get(i) or self.items[i]['name']) + (f' ({suffix["name"]})' if suffix else '')

    def ep(self, spec):
        if spec.get('id') not in self.items:
            return 0
        s = self.items[spec['id']]['scalingOptions']['0']
        total = sum(WEIGHTS.get(int(k), 0) * v for k, v in s.get('stats', {}).items())
        suffix = self.suffixes.get(spec.get('randomSuffix'))
        if suffix:
            total += sum(WEIGHTS.get(k, 0) * round(v * s['randPropPoints'] / 10000)
                         for k, v in enumerate(suffix['unitStats']['stats']))
        return total + DPS_WEIGHT * (s.get('unroundedDps', 0) if self.items[spec['id']]['type'] == 13 else 0)

    def slot(self, item_id, gear):
        """The slot the item would take, the weaker one for rings and trinkets, or None if it doesn't fit."""
        item = self.items.get(item_id)
        if not item or (item.get('classAllowlist') and WARRIOR not in item['classAllowlist']):
            return None
        slots = TYPE_SLOTS.get(item['type'], [])
        if item['type'] == 13 and item.get('handType') == TWO_HAND and not gear[OFFHAND].get('id'):
            slots = [MAINHAND]  # one-handers need a pair: not compared with a two-hander
        if item['type'] == 14 and item.get('rangedWeaponType') not in (1, 2, 3, 4):
            slots = []
        return min(slots, key=lambda s: self.ep(gear[s])) if slots else None


def gear_from_worn(items, worn):
    gear, unknown = [], []
    for slot in GAME_SLOTS:
        item_id, enchant, bonuses = parse_link(worn[slot]) if slot in worn else (0, 0, [])
        if item_id and item_id not in items.items:
            unknown.append(item_id)
        gear.append(items.spec(item_id, bonuses, enchant) if item_id in items.items else {})
    if unknown:
        print('Objets portés inconnus du simulateur, ignorés :', *unknown)
    return gear


def scan_candidates(items, gear, scan, level, max_copper, slot_name, top):
    cheapest = {}
    for link, price in scan:
        item_id, _, bonuses = parse_link(link)
        slot, price = items.slot(item_id, gear), int(price)
        if slot is None or price > max_copper or items.items[item_id].get('reqLvl', 0) > level:
            continue
        if slot_name and not SLOTS[slot].startswith(slot_name):
            continue
        spec = items.spec(item_id, bonuses)
        key = item_id, spec.get('randomSuffix', 0)
        if key not in cheapest or price < cheapest[key][2]:
            cheapest[key] = slot, spec, price
    by_slot = {}
    for c in sorted(cheapest.values(), key=lambda c: c[2]):
        gain = items.ep(c[1]) - items.ep(gear[c[0]])
        # same weighted stats and no effect: the sim would give the same DPS, keep the cheapest
        twin = c[1]['id'] if items.items[c[1]['id']].get('itemEffects') else round(gain, 1)
        if gain > 0:
            by_slot.setdefault(c[0], {}).setdefault(twin, (gain, c))
    out = []
    for found in by_slot.values():
        ranked = sorted(found.values(), key=lambda f: -f[0])
        bargain = max(ranked, key=lambda f: f[0] / max(f[1][2], 1))
        out += [c for _, c in ranked[:top] + ([] if bargain in ranked[:top] else [bargain])]
    return out


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('command', choices=['setup', 'base', 'scan', 'item'])
    p.add_argument('items', nargs='*', help='itemID or itemID:suffixID')
    p.add_argument('--base', help='JSON export of the simulator page')
    p.add_argument('--talents', help='talent string, such as ' + ARMS_TALENTS)
    p.add_argument('--level', type=int, help='simulated level, default: the character\'s if built, else 60')
    p.add_argument('--char', help='character name, default: the last played')
    p.add_argument('--slot', default='', help='only this slot: ' + ', '.join(SLOTS))
    p.add_argument('--max-price', type=float, default=10, help='gold, default 10')
    p.add_argument('--top', type=int, default=3, help='items simmed per slot, default 3')
    p.add_argument('--iterations', type=int, default=20000)
    p.add_argument('--seed', type=int, default=1)
    a = p.parse_args()
    if a.level and not 52 <= a.level <= 60:
        sys.exit('--level : de 52 à 60')
    if a.command == 'setup':
        return setup(a.level or 60)
    if a.base and a.level not in (None, 60):
        sys.exit('--base simule au niveau 60, comme la page')
    if a.talents and not re.fullmatch(r'[0-5]{0,17}-[0-5]{0,18}-[0-5]{0,18}', a.talents):
        sys.exit(f'{a.talents} : talents attendus sous la forme {ARMS_TALENTS}')

    items = Items(load('db.json'))
    level, scan, sim_level = 60, [], 60
    if not a.base or a.command == 'scan':
        name, level, worn, scan = saved_character(a.char)
    if a.base:
        settings = json.load(open(a.base, encoding='utf-8'))
        if 'player' not in settings or not (settings.get('encounter') or {}).get('targets'):
            sys.exit(f'{a.base} : ce n\'est pas un export JSON complet de la page du simulateur')
        gear = (settings['player'].get('equipment') or {}).get('items', [])
        gear = [g or {} for g in gear] + [{}] * (len(SLOTS) - len(gear))
        source = os.path.basename(a.base)
    else:
        gear = gear_from_worn(items, worn)
        sim_level = a.level or level
        if not os.path.exists(cli_path(sim_level)):
            hint = f'python3 -I tools/sim_upgrades.py setup --level {sim_level}'
            if a.level:
                sys.exit('Lance d\'abord : ' + hint)
            print('Simulé au niveau 60. Pour ton niveau :', hint)
            sim_level = 60
        settings = default_settings({'items': gear}, sim_level)
        source = f'{name}, niveau {level}, ' + ('talents donnés' if a.talents else 'talents Armes par défaut de wowsims')
    if a.talents:
        settings['player']['talentsString'] = a.talents

    def sim(g):
        return simulate(raid_request(settings, {'items': g}, a.iterations, a.seed), sim_level)

    dps, err, casts = sim(gear)
    print(f'{source}\nDPS simulé au niveau {sim_level} : {dps:.1f} ± {1.96 * err:.1f} ({casts:.1f} Frappes mortelles par combat)')
    if a.command == 'base':
        return

    if a.command == 'scan':
        found = scan_candidates(items, gear, scan, level, a.max_price * 10000, a.slot, a.top)
    else:
        found = []
        for text in a.items:
            item_id, _, suffix = text.partition(':')
            slot = items.slot(int(item_id), gear)
            if slot is None:
                sys.exit(f'{text} : objet inconnu du simulateur, ou qui ne remplace rien de porté')
            if suffix and int(suffix) not in items.suffixes:
                sys.exit(f'{text} : suffixe inconnu')
            found.append((slot, items.spec(int(item_id), [int(suffix)] if suffix else []), 0))

    rows = []
    for slot, spec, price in found:
        enchant = gear[slot].get('enchant', 0)
        gains = []
        for e in (0, enchant) if enchant else (0,):
            new = list(gear)
            new[slot] = {**spec, 'enchant': e} if e else spec
            d, e2, _ = sim(new)
            gains.append((d - dps, 1.96 * math.hypot(err, e2)))
        rows.append((gains, price, slot, spec))
    rows.sort(key=lambda r: -r[0][0][0])
    print(f'\n{"emplacement":<11}{"nu":>14}{"même ench.":>14}{"prix":>9}{"po/DPS":>8}  objet')
    for gains, price, slot, spec in rows:
        cells = [f'{g:+.1f} ± {m:.1f}' for g, m in gains] + ['='] * (2 - len(gains))
        gain, margin = gains[0]
        ratio = f'{price / 10000 / gain:.2f}' if price and gain > margin else '-'
        cost = f'{price / 10000:.2f}' if price else '-'
        print(f'{SLOTS[slot]:<11}{cells[0]:>14}{cells[1]:>14}{cost:>9}{ratio:>8}  {items.name(spec)} [{spec["id"]}'
              + (f':{spec["randomSuffix"]}]' if 'randomSuffix' in spec else ']'))


if __name__ == '__main__':
    main()
