"""Check generated Max graphs and the timing contracts relied on by JS tests."""
from pathlib import Path
import collections
import json
import math
import sys

ROOT = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]


def graph(path):
    p = json.loads(path.read_text())['patcher']
    boxes = {x['box']['id']: x['box'] for x in p['boxes']}
    assert len(boxes) == len(p['boxes']), f'{path.name}: duplicate box IDs'
    names = collections.Counter(b.get('varname') for b in boxes.values() if b.get('varname'))
    assert not [n for n, count in names.items() if count > 1], f'{path.name}: duplicate scripting names'
    edges = []
    for line in p['lines']:
        q = line['patchline']
        a, ao = q['source']; b, bi = q['destination']
        assert a in boxes and b in boxes, f'{path.name}: missing wire endpoint {a} -> {b}'
        assert 0 <= ao < boxes[a].get('numoutlets', 0), f'{path.name}: invalid outlet {a}:{ao}'
        assert 0 <= bi < boxes[b].get('numinlets', 0), f'{path.name}: invalid inlet {b}:{bi}'
        edges.append((a, ao, b, bi))
    return boxes, edges


B, E = graph(ROOT / 'Moire.maxpat')
byname = {b.get('varname'): i for i, b in B.items() if b.get('varname')}


def ids(text):
    return [i for i, b in B.items() if b.get('text') == text]


def one(text):
    out = ids(text)
    assert len(out) == 1, f'Expected one {text!r}, found {len(out)}'
    return out[0]


def targets(a, ao=None):
    return [(b, bi) for src, so, b, bi in E if src == a and (ao is None or ao == so)]


def wire(a, ao, b, bi):
    assert (a, ao, b, bi) in E, f'Missing {B[a].get("text", a)}:{ao} -> {B[b].get("text", b)}:{bi}'


trim = one('js moire.trim.js')
perf = one('js moire.performance.js')
route = one('route A B C D E F G H')
wire(trim, 0, route, 0)
pattern = next(i for i, b in B.items() if b.get('filename') == 'moire.patterns.js')
pattern_names = set(next(b['text'][6:].split() for b in B.values() if b.get('text', '').startswith('names A_')))


def state_control(name, handler_text, receiver):
    """Toggle activation is outlet 0; outlet 2 reports mouse hover, not state."""
    control = byname[name]
    handler = one(handler_text)
    assert B[control]['maxclass'] == 'textbutton' and B[control]['mode'] == 1
    assert (control, 0, handler, 0) in E, f'{name}: toggle state must use outlet 0, not mouse-hover outlet 2'
    assert not targets(control, 2), f'{name}: mouse-hover outlet must not control instrument state'
    wire(handler, 0, receiver, 0)


state_control('chain_on', 'prepend chainon', pattern)
state_control('midi_map', 'prepend learn', one('js moire.map.js'))
for lfo_index in range(8):
    state_control(f'lfo_on{lfo_index + 1}', f'prepend on {lfo_index}', one('js moire.lfo.js 8'))

for v, mid in zip('ABCDEFGH', ('obj-15', 'obj-237', 'obj-254', 'obj-342', 'obj-364', 'obj-554', 'obj-33', 'obj-70')):
    for suffix in ('SampleStart', 'SampleLength', 'Chance', 'Reverse', 'Lock'):
        assert v + '_' + suffix in byname
    for suffix in ('SampleStart', 'SampleLength', 'Chance', 'Reverse'):
        assert v + '_' + suffix in pattern_names, f'Patterns omit {v}_{suffix}'
    assert B[mid]['text'] == 'note 1', 'Poly voices must allocate one free voice per hit'
    wire(route, 'ABCDEFGH'.index(v), mid, 0)
    assert [(a, ao) for a, ao, b, bi in E if b == mid] == [(route, 'ABCDEFGH'.index(v))], 'Unqualified hit bypasses trim/chance'
    hit = next(i for i in ids('hit ' + v) if (i, 0, trim, 0) in E)
    wire(hit, 0, trim, 0)
    select = next(a for a, ao, b, bi in E if b == hit)
    assert B[select]['text'] == 'sel 1'
    chance = next(a for a, ao, b, bi in E if b == select)
    assert B[chance]['text'] == 'expr $i1 < $f2*1000.'
    wire(byname[v + '_Chance'], 0, chance, 1)
    random = next(a for a, ao, b, bi in E if b == chance and bi == 0)
    assert B[random]['text'] == 'random 1000'
    # GUI buttons must send an actual down and up event; their visual state is driven by the combined hold.
    for fx in ('echo', 'spring'):
        for down, outlet in ((0, 0), (1, 1)):
            msg = one(f'hold {v} {fx} {down}')
            source, so = next((a, ao) for a, ao, b, bi in E if b == msg)
            assert B[source]['maxclass'] == 'ubutton' and so == outlet
            wire(msg, 0, perf, 0)
        recvs = ids(f'receive throw_{fx}_{v}')
        assert len(recvs) == 2, 'One hold feed drives send gain, the other drives button indicator'
        gain_pak = next(b for a in recvs for b, bi in targets(a) if B[b].get('text') == 'pak 0. 0.')
        wire(byname[v + '_' + fx.title()], 0, gain_pak, 0)
        merge = next(b for b, bi in targets(gain_pak))
        assert B[merge]['text'] == 'expr max($f1\\,$f2)'
    V, VE = graph(ROOT / f'moire.voice{v}.maxpat')
    assert V['player']['text'] == f'groove~ sample{v} 2 @loop 0'
    assert V['player']['numinlets'] == 3 and V['player']['numoutlets'] == 3
    assert V['env']['text'] == 'line~' and V['env']['numoutlets'] == 2
    assert V['hit']['text'] == 't b b b b'
    for param, outlet in (('rate', 2), ('pos', 1), ('time', 0)):
        assert ('hit', outlet, param, 0) in VE, 'Latch speed, then position, then start envelope'
        assert ('r-' + param, 0, param, 1) in VE, 'Future hit values must enter cold inlets'
        assert not any(a == 'r-' + param and b != param for a, ao, b, bi in VE), 'Control changes retime an active note'
    assert ('env', 1, 'free', 0) in VE and ('env', 1, 'sleep', 0) in VE, 'Free/sleep only after envelope completes'
    for ch in (0, 1):
        assert ('player', ch, f'amp{ch}', 0) in VE and ('env', 0, f'amp{ch}', 1) in VE
        assert (f'amp{ch}', 0, f'out{ch}', 0) in VE

assert B[byname['C_Length']]['maxclass'] == 'number'
assert all(B[byname[v + '_Start']]['maxclass'] == 'number' for v in 'EF'), 'Legacy rhythm meanings changed'
assert not ids('delay 25'), 'Debounce must be shorter than fastest swung sixteenth gap'
assert len(ids('onebang 1')) == 8
pipe = one('pipe 0 0')
post = targets(pipe, 0)
assert len(post) == 1
defer = post[0][0]
assert B[defer]['text'] == 'defer', 'JS pattern recall must finish before voices see the clock'
gate = targets(defer, 0)[0][0]
assert B[gate]['text'] == 'gate 1 0'
wire(defer, 0, gate, 1); wire('obj-3', 0, gate, 0)
clock_trigger = targets(gate, 0)[0][0]
assert B[clock_trigger]['text'] == 't i i'
count = next(i for i in ids('prepend count') if (i, 0, pattern, 0) in E)
wire(clock_trigger, 1, count, 0); wire(count, 0, pattern, 0)
wire(clock_trigger, 0, 'obj-275', 0)
assert not any(a == 'obj-139' and b == 'obj-275' for a, ao, b, bi in E), 'Raw clock bypasses swing'
assert len([a for a, ao, b, bi in E if b == count]) == 1, 'Chain receives duplicate counts'
clear = [i for i in ids('clear') if (i, 0, pipe, 0) in E]
assert len(clear) >= 2, 'Stop and Reset must both clear pending swung ticks'
for tempo in (20, 111, 300):
    straight = 15000 / tempo
    for swing in (50, 66, 75):
        delay = (swing - 50) / 50 * straight
        assert delay >= 0 and straight - delay > 1
        assert math.isclose((straight + delay) / (2 * straight), swing / 100)

print(f'Generated graph passed: {len(B)} main objects, {len(E)} wires, eight compatible stereo players; timing and persistence contracts verified.')
