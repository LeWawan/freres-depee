"""Offline checks of tools/sim_upgrades.py: python3 -I tests/sim_upgrades.py"""
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'tools'))
import sim_upgrades as S

assert S.parse_link('|cnIQ2:|Hitem:14846:927:::::::53:1491:::::::::|h[x]|h|r') == (14846, 927, [])
assert S.parse_link('item:11996::::::::53:1491::1:1:12720:1:28:5247:::::') == (11996, 0, [12720])

saved = '["a"] = {\n["equipped"] = {\n"|Hitem:1::::|h",\nnil,\n"|Hitem:3::::|h",\n[18] = "|Hitem:18::::|h",\n},\n["bags"] = {\n"|Hitem:9::::|h",\n},\n},\n'
assert sorted(S.worn_links(S.block(S.block(saved, 'a'), 'equipped'))) == [1, 3, 18]
assert S.block(saved, 'missing') is None


def item(i, kind, strength, **more):
    return {'id': i, 'name': str(i), 'type': kind, 'scalingOptions': {'0': {'randPropPoints': 18, 'stats': {'0': strength}}}, **more}


stats = [6666, 6666] + [0] * 38
items = S.Items({'items': [item(1, 7, 10), item(2, 7, 20), item(3, 7, 20), item(4, 7, 30, reqLvl=60), item(5, 7, 12),
                           item(6, 7, 0), item(7, 7, 90, classAllowlist=[2]), item(8, 11, 5), item(9, 11, 1), item(10, 11, 7)],
                 'randomSuffixes': [{'id': 12727, 'name': 'of the Tiger', 'unitStats': {'stats': stats}}]})
gear = [{} for _ in S.SLOTS]
gear[6], gear[10], gear[11] = {'id': 1, 'enchant': 927}, {'id': 8}, {'id': 9}
assert items.slot(10, gear) == 11, 'the weaker ring is replaced'
assert items.slot(7, gear) is None, 'paladin only'
assert round(items.ep({'id': 6, 'randomSuffix': 12727}), 2) == round(12 * 2.2 + 12 * 1.76, 2)

scan = [('item:2', '500'), ('item:2', '300'), ('item:3', '400'), ('item:4', '1'), ('item:5', '1'), ('item:10', '100'), ('item:7', '1')]
picked = lambda **k: [(c[1]['id'], c[2]) for c in S.scan_candidates(items, gear, scan, 53, k.get('price', 1000), 'hands', k.get('top', 1))]
assert picked() == [(2, 300), (5, 1)], 'cheapest twin, plus the best value; not level 60 or paladin gloves'
assert picked(price=200) == [(5, 1)]

assert S.cut_talents(S.ARMS_TALENTS, 60) == S.ARMS_TALENTS
assert S.cut_talents(S.ARMS_TALENTS, 53) == '30303213132215201-05050002000-0'

import sim_build as B
card = 'Level 53\nClassID 1\nContentSetID %d\nCritPerAgility %s\n'
table = card % (7, '0.9') + '=======\n' + card % (0, '0.000575')
assert {c: round(v, 6) for c, v in B.crit_per_agility(table, 53).items()} == {1: .0575}
assert B.attribute('Strength', 120, 60) == 120 and B.attribute('Strength', 120, 1) == 23
print('sim_upgrades: OK')
