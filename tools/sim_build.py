"""Build wowsimcli for a character level below 60 (used by `sim_upgrades.py setup --level N`).

wowsims Forever only sims level 60. Its core already reads the character's level for armor, rage, hit
and weapon skill, so the build changes what is fixed:

- CharacterLevel, and the crit an Agility point gives (the game's PlayerExpectedStat table);
- each ability uses the highest rank learned at that level. Rotations name the level 60 ranks: they
  are read as the learned one;
- base attack power, 3 per level for a warrior;
- base Strength, Agility, Stamina, Intellect and Spirit: no table has them below 60, so they are
  drawn on a line from level 1 to 60, a few points off at worst.

Right for warriors only, from level 52: below, the Battle Shout buff would be a rank too high. Needs go and protoc.
"""
import io, json, os, re, shutil, subprocess, sys, tarfile, tempfile

GAMEDATA = 'https://raw.githubusercontent.com/wowsims/gamedata/main/tables/PlayerExpectedStat.txt'
WARRIOR_AT_1 = {'Agility': 20, 'Strength': 23, 'Intellect': 20, 'Spirit': 20, 'Stamina': 22}

LADDER = '''
// Highest rank of l at or below rank i that the character's level has learned. A talent's ranks are one
// spell, so they are never lowered.
func (l Ladder) learned(i int) *Spell {
	for i > 0 && int32(l.ranks[i].SpellLevel) > core.CharacterLevel && l.ranks[i-1].ID != l.ranks[i].ID {
		i--
	}
	return l.ranks[i]
}
'''


def attribute(name, at_60, level):
    first = WARRIOR_AT_1[name]
    return round(first + (at_60 - first) * (level - 1) / 59)


def crit_per_agility(table, level):
    """{ClassID: percent of crit an Agility point gives} at a level."""
    out = {}
    for card in table.split('======='):
        row = dict(l.split() for l in card.splitlines() if len(l.split()) == 2)
        if row.get('Level') == str(level) and row.get('ContentSetID') == '0':
            out[int(row['ClassID'])] = float(row['CritPerAgility']) * 100
    return out


def patch(root, level, table):
    def edit(path, *changes):
        path = os.path.join(root, path)
        text = open(path, encoding='utf-8').read()
        for old, new in changes:
            if text.count(old) != 1:
                sys.exit(f'{path} a changé, à adapter : {old!r}')
            text = text.replace(old, new)
        open(path, 'w', encoding='utf-8').write(text)

    edit('sim/core/constants.go', ('const CharacterLevel = 60\n', f'const CharacterLevel = {level}\n'))
    edit('sim/core/base_stats_auto_gen.go',
         ('var CritPerAgiMaxLevel = map[proto.Class]float64{\n\tproto.Class_ClassUnknown: 0.0,\n\tproto.Class_ClassWarrior: 0.05000000,',
          'var CritPerAgiMaxLevel = map[proto.Class]float64{\n\tproto.Class_ClassUnknown: 0.0,\n'
          f'\tproto.Class_ClassWarrior: {crit_per_agility(table, level)[1]:.8f},'))

    path = os.path.join(root, 'sim/core/base_stats.go')
    text = open(path, encoding='utf-8').read()
    start = text.index('proto.Class_ClassWarrior: {', text.index('var ClassBaseStats'))
    end = text.index('},', start)
    row = re.sub(r'stats\.(Agility|Strength|Intellect|Spirit|Stamina):(\s+)(\d+)',
                 lambda m: f'stats.{m[1]}:{m[2]}{attribute(m[1], int(m[3]), level)}', text[start:end])
    row = re.sub(r'(stats\.AttackPower:\s+)160', lambda m: f'{m[1]}{3 * level - 20}', row)
    open(path, 'w', encoding='utf-8').write(text[:start] + row + text[end:])

    edit('sim/core/spelldata/ladder.go',
         ('\t\tranks[i] = MustFind(id)\n\t}\n\treturn Ladder{ranks: ranks}\n',
          '\t\tranks[i] = MustFind(id)\n\t}\n\tl := Ladder{ranks: ranks}\n'
          '\tfor i, id := range ids {\n\t\tif low := l.learned(i).ID; low != id {\n\t\t\tcore.LearnedRank[id] = low\n\t\t}\n\t}\n\treturn l\n'),
         ('\treturn l.ranks[len(l.ranks)-1]\n', '\treturn l.learned(len(l.ranks) - 1)\n'),
         ('\tfor _, s := range l.ranks {\n\t\tif s.ID == id {\n\t\t\treturn s\n', '\tfor i, s := range l.ranks {\n\t\tif s.ID == id {\n\t\t\treturn l.learned(i)\n'),
         ('// The spell at a rank. Rank 0 is untaken', LADDER.lstrip('\n') + '\n// The spell at a rank. Rank 0 is untaken'))
    # the debuff on the target is a fixed rank of its own, and the rotation counts its stacks
    edit('sim/core/buffs/debuffs_auto_gen.go',
         ('var sunderArmorSpell = spelldata.MustFind(11597)',
          'var sunderArmorSpell = spelldata.Ranked(7386, 7405, 8380, 11596, 11597).Highest()'))
    edit('sim/core/agent.go',
         ('func ProtoToActionID(protoID *proto.ActionID) ActionID {',
          '// Level 60 spell rank -> the one learned at CharacterLevel.\nvar LearnedRank = map[int32]int32{}\n\n'
          'func learnedRank(id int32) int32 {\n\tif low, ok := LearnedRank[id]; ok {\n\t\treturn low\n\t}\n\treturn id\n}\n\n'
          'func ProtoToActionID(protoID *proto.ActionID) ActionID {'),
         ('SpellID: protoID.GetSpellId(),', 'SpellID: learnedRank(protoID.GetSpellId()),'))


def creature_armor(root):
    text = open(os.path.join(root, 'sim/core/base_stats_auto_gen.go'), encoding='utf-8').read()
    return {int(l): float(a) for l, a in re.findall(r'^\t(\d+):\s+\{Health: [\d.]+, Armor: ([\d.]+)', text, re.M)}


def build(version, level, cache, fetch):
    for tool in ('go', 'protoc'):
        if not shutil.which(tool):
            sys.exit(f'{tool} est nécessaire pour compiler le simulateur au niveau {level}')
    print(f'Compilation du simulateur au niveau {level}...')
    with tempfile.TemporaryDirectory(dir=cache) as tmp:
        with tarfile.open(fileobj=io.BytesIO(fetch(f'https://codeload.github.com/wowsims/forever/tar.gz/refs/tags/{version}'))) as tar:
            tar.extractall(tmp, filter='data')
        root = os.path.join(tmp, os.listdir(tmp)[0])
        patch(root, level, fetch(GAMEDATA).decode())
        bin_dir = os.path.join(tmp, 'bin')
        env = {**os.environ, 'GOBIN': bin_dir, 'PATH': bin_dir + os.pathsep + os.environ['PATH']}

        def run(*cmd):
            if subprocess.run(cmd, cwd=root, env=env).returncode:
                sys.exit('Échec : ' + ' '.join(cmd[:3]))
        run('go', 'install', 'google.golang.org/protobuf/cmd/protoc-gen-go')
        run('protoc', '-I=./proto', '--go_out=./sim/core', *sorted('proto/' + f for f in os.listdir(os.path.join(root, 'proto')) if f.endswith('.proto')))
        run('go', 'build', '--tags=with_db', '-o', os.path.join(cache, f'wowsimcli-{level}'), './cmd/wowsimcli')
        with open(os.path.join(cache, 'armor.json'), 'w') as f:
            json.dump(creature_armor(root), f)
