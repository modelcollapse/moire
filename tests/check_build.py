"""Check generated Max graphs and the timing contracts relied on by JS tests."""
from pathlib import Path
import collections
import json
import math
import re
import sys
import importlib.util
import tempfile
import copy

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
target_order = re.findall(r'^range\("([^"]+)"', (ROOT / 'moire.lfo.targets.js').read_text(), re.M)
legacy_order = json.loads((ROOT / 'tests/fixtures/lfo-order-1.5.1.json').read_text())['names']
assert target_order == legacy_order + ['Echo_Return', 'Spring_Return'], 'Every saved legacy LFO index must remain stable; only append the two new returns'
assert not any(name.endswith(('_AudioMute', '_Solo')) for name in target_order), 'Track state must stay outside dice and rhythm target enumeration'


def state_control(name, handler_text, receiver):
    """Toggle activation is outlet 0; outlet 2 reports mouse hover, not state."""
    control = byname[name]
    handler = one(handler_text)
    assert B[control]['maxclass'] == 'textbutton' and B[control]['mode'] == 1
    assert (control, 0, handler, 0) in E, f'{name}: toggle state must use outlet 0, not mouse-hover outlet 2'
    assert not targets(control, 2), f'{name}: mouse-hover outlet must not control instrument state'
    wire(handler, 0, receiver, 0)


# Pattern edits are explicit actions, excluded from kit/pattern persistence.
autopattr = one('autopattr')
for name, command in [('pattern_clear','erase'),('pattern_undo','undoclear')]:
    control = byname[name]
    assert B[control]['maxclass'] == 'textbutton' and B[control]['mode'] == 0
    assert B[control].get('ignoreclick') == 1, 'Pattern actions begin unavailable before selection/load'
    handler = one(command)
    wire(control, 0, handler, 0); wire(handler, 0, pattern, 0)
    assert not targets(control, 2), 'Pattern action may not use hover outlet'
    wire(autopattr, 1, control, 0)
edit_slot = byname['pattern_slot']
assert B[edit_slot]['minimum'] == 0 and B[edit_slot]['maximum'] == 99
wire(edit_slot,0,one('prepend select'),0); wire(one('prepend select'),0,pattern,0)
wire(autopattr,1,edit_slot,0)
assert 'pattern_slot' not in pattern_names and not any(name.startswith('pattern_') for name in pattern_names)
status = B[byname['pattern_status']]
assert status['maxclass'] == 'comment'
pattern_rect = B[pattern]['presentation_rect']
for name in ['pattern_slot','pattern_status','pattern_clear','pattern_undo']:
    box = B[byname[name]]
    assert box['presentation_rect'][1] >= pattern_rect[1] + pattern_rect[3], 'Pattern toolbar must not overlap squares'

state_control('chain_on', 'prepend chainon', pattern)
state_control('midi_map', 'prepend learn', one('js moire.map.js'))
for lfo_index in range(8):
    state_control(f'lfo_on{lfo_index + 1}', f'prepend on {lfo_index}', one('js moire.lfo.js 8'))
wire(one('receive moire_lfo'), 0, one('js moire.lfo.js 8'), 0)

# The native startup probe reproduced a discarded direct loadbang clock. Its
# proven fix schedules that clock after low-priority patch initialization.
startup_delay = one('delay 400')
startup_defer = one('deferlow')
startup_sources = [(a, ao) for a, ao, b, bi in E if b == startup_delay and bi == 0]
assert startup_sources == [(startup_defer, 0)], 'Startup defaults must use the proven low-priority boundary'
assert any(B[a].get('text') == 'loadbang' for a, ao, b, bi in E if b == startup_defer and bi == 0)

# Evaluate the generated Max expression instead of another copy of its formula.
# A stale stopped counter must stay inside the actual visual outline when its
# rhythm length shrinks, including a temporarily zero denominator.
rhythm_bars = 0
for expr_id, expr_box in B.items():
    expression = expr_box.get('text', '')
    if not expression.startswith('expr ') or '$i1' not in expression or '$i2' not in expression:
        continue
    bar_routes = [b for b, bi in targets(expr_id, 0) if B[b].get('text', '').startswith('prepend bar ')]
    if not bar_routes:
        continue
    assert len(bar_routes) == 1
    fill_name = B[bar_routes[0]]['text'].split()[2]
    fill_rect = B[byname[fill_name]]['presentation_rect']
    outlines = [b['presentation_rect'][2] for b in B.values() if b.get('maxclass') == 'panel' and b.get('presentation') and b.get('border') == 1 and b.get('presentation_rect', [])[:2] == fill_rect[:2] and b['presentation_rect'][3] == fill_rect[3]]
    assert outlines, 'Every rhythm fill needs a visible width bound'
    bound = max(outlines)
    for denominator in (0, 1, 2, 3, 7, 16, 32, 64):
        previous = 0
        for counter in (-100, -1, 0, 1, 2, 6, 15, 31, 63, 1000, 2147483647):
            native_math = expression[5:].replace('\\,', ',').replace('$i1', str(counter)).replace('$i2', str(denominator))
            width = eval(native_math, {'__builtins__': {}}, {'min': min, 'max': max})
            assert math.isfinite(width) and 1 <= width <= bound, f'Rhythm bar escapes {bound}px after length change: {counter}/{denominator} -> {width}'
            assert width >= previous, 'Progress remains monotone until its visual bound'
            previous = width
    rhythm_bars += 1
assert rhythm_bars == 11, f'Expected all eleven rhythm progress bars, checked {rhythm_bars}'

# Every MIDI control belongs to the same bottom Settings fold, including the old
# always-visible input and controller mode row. Moving UI must not change MIDI routes.
layout = next(i for i, b in B.items() if b.get('text', '').startswith('js moire.layout.js '))
layout_args = B[layout]['text'].split()[2:]
sections = {layout_args[i]: (float(layout_args[i + 1]), float(layout_args[i + 2])) for i in range(0, len(layout_args), 3)}
assert len(layout_args) == 3 * len(sections), 'Each folding section must have one unambiguous body'
assert 'settings' in sections and 'midi' not in sections
settings_top, settings_height = sections['settings']
steps_top, steps_height = sections['steps']
assert settings_top > steps_top + steps_height, 'Settings must sit below Steps'
settings_button = one('⚙ SETTINGS +')
toggle_settings = one('toggle settings')
wire(settings_button, 0, toggle_settings, 0)
wire(toggle_settings, 0, layout, 0)
# textbutton text takes one symbol: keep the multiword gear label quoted.
assert ids('text "⚙ SETTINGS +"') and ids('text "⚙ SETTINGS −"'), 'Settings label must survive native fold updates as one symbol'
assert not targets(settings_button, 2), 'Settings opens on click, not pointer hover'
assert B[settings_button]['presentation_rect'][1] < settings_top
wire(one('hide settings'), 0, layout, 0)
assert not ids('hide midi'), 'The old inline MIDI fold must be removed'
map_js = one('js moire.map.js')
input_menu = next(a for a, ao, b, bi in E if b == one('prepend input'))
target_menu = next(b for b, bi in targets(map_js, 3))
status = next(b for b, bi in targets(map_js, 0))
mode_button = next(i for i, b in B.items() if b.get('annotation', '').startswith('BitStream voice buttons:'))
activity = next(i for i, b in B.items() if b.get('annotation', '').startswith('MIDI light:'))
map_clear = next(i for i in ids('Clear') if B[i].get('annotation', '').startswith('Remove the mapping'))
settings_controls = [input_menu, target_menu, status, mode_button, activity, byname['midi_map'], map_clear, one('Clear all')]
settings_controls += [i for i, b in B.items() if b.get('presentation') and b.get('text') in ('MIDI', 'Input', 'Buttons', 'Map', 'Control')]
for control in settings_controls:
    x, y, width, height = B[control]['presentation_rect']
    assert settings_top <= y and y + height <= settings_top + settings_height, f'{B[control].get("text", control)} escapes Settings fold'
wire(input_menu, 1, one('prepend input'), 0)
wire(map_js, 2, input_menu, 0)
wire(one('prepend input'), 0, map_js, 0)
assert 'Button_mode' in byname, 'Keep the saved controller button mode name'
wire(input_menu, 1, one('alloff'), 0)
wire(one('alloff'), 0, perf, 0)
assert not ids('Peak L / R'), 'Output meters replace the rapidly updating numeric readouts'
output_meters = [b for b in B.values() if b.get('maxclass') == 'meter~' and b.get('presentation') and b['presentation_rect'][1] < 72]
assert len(output_meters) == 2, 'Keep both stereo Output meters'
assert B['lim']['text'] == 'limi~ 2 @preamp -9. @threshold -1.5 @release 150. @dcblock 1', 'Visual cleanup must preserve limiter safety'

# Spatial is another view of the same eight native Pan/Level controls. It must
# round-trip native state and explicitly hand manual gestures to the existing
# LFO engine, with polling following the actual layout state.
spatial_view = byname['spatial_view']
spatial_bridge = byname['spatial_control']
spatial_button = byname['spatial_button']
assert B[spatial_view]['maxclass'] == 'jsui' and B[spatial_view]['filename'] == 'moire.spatial.js'
assert B[spatial_view]['parameter_enable'] == 0, 'The view must not introduce a second saved mixer state'
assert B[spatial_bridge]['text'] == 'js moire.spatial.control.js'
assert B[spatial_bridge]['numoutlets'] == 2
assert targets(spatial_view, 0) == [(spatial_bridge, 0)], 'Gestures must go through the native-control bridge'
assert targets(spatial_bridge, 0) == [(spatial_view, 0)], 'Readback must return to the exact visible Spatial view'
assert targets(spatial_bridge, 1) == [(one('js moire.lfo.js 8'), 0)], 'Explicit Spatial edits must reach the production LFO bases'
spatial_top, spatial_height = sections['spatial']
mix_top, mix_height = sections['mix']
lfo_top, lfo_height = sections['lfo']
assert mix_top + mix_height < spatial_top and spatial_top + spatial_height < lfo_top
x, y, width, height = B[spatial_view]['presentation_rect']
assert spatial_top <= y and y + height <= spatial_top + spatial_height, 'Spatial view escapes its fold body'
assert B[spatial_button]['presentation_rect'][1] < spatial_top
wire(spatial_button, 0, one('toggle spatial'), 0)
wire(one('autopattr'), 1, spatial_button, 0)
wire(one('toggle spatial'), 0, layout, 0)
assert not targets(spatial_button, 2), 'Spatial opens on click, not pointer hover'
spatial_default = one('hide spatial')
wire(spatial_default, 0, layout, 0)
assert any(B[a].get('text') == 'delay 600' for a, ao, b, bi in E if b == spatial_default), 'Spatial must open folded through the existing startup sequence'
fold_route = next(b for b, bi in targets(layout, 0) if B[b].get('text', '').startswith('route '))
fold_names = B[fold_route]['text'].split()[1:]
assert set(fold_names) == set(sections), 'Every actual fold must report its state'
spatial_visible = next(b for b, bi in targets(fold_route, fold_names.index('spatial')) if B[b].get('text') == 'prepend visible')
assert targets(spatial_visible, 0) == [(spatial_bridge, 0)], 'Hidden Spatial must stop its own polling, not another JS instance'

fx_view = byname['fxpad_view']; fx_bridge = byname['fxpad_control']; fx_button = byname['fxpad_button']
assert B[fx_view]['maxclass'] == 'jsui' and B[fx_view]['filename'] == 'moire.fxpad.js'
assert B[fx_view]['parameter_enable'] == 0
assert B[fx_bridge]['text'] == 'js moire.fxpad.control.js'
assert targets(fx_view, 0) == [(fx_bridge, 0)] and targets(fx_bridge, 0) == [(fx_view, 0)]
assert targets(fx_bridge, 1) == [(one('js moire.lfo.js 8'), 0)]
fx_top, fx_height = sections['fx']
assert spatial_top + spatial_height < fx_top and fx_top + fx_height < lfo_top, 'Global FX belongs between Spatial and LFOs'
fx_rect = B[fx_view]['presentation_rect']
assert fx_top <= fx_rect[1] and fx_rect[1] + fx_rect[3] <= fx_top + fx_height
wire(fx_button, 0, one('toggle fx'), 0); wire(one('toggle fx'), 0, layout, 0)
wire(one('autopattr'), 1, fx_button, 0)
assert not targets(fx_button, 2)
wire(one('hide fx'), 0, layout, 0)
fx_visible = next(b for b, bi in targets(fold_route, fold_names.index('fx')) if B[b].get('text') == 'prepend visible')
assert targets(fx_visible, 0) == [(fx_bridge, 0)]
for fx in ('Echo', 'Spring'):
    dial = byname[fx + '_Return']; value = B[dial]['saved_attribute_attributes']['valueof']
    assert B[dial]['maxclass'] == 'live.dial' and value['parameter_mmin'] == 0 and value['parameter_mmax'] == 1
    assert value['parameter_initial'] == [1.], 'Return 1 must preserve the existing wet level'
    dial_rect = B[dial]['presentation_rect']
    assert fx_top <= dial_rect[1] and dial_rect[1] + dial_rect[3] <= fx_rect[1], 'Native return controls must not overlap the XY pad'
    ramp = byname[fx + '_return_ramp']; coefficient = targets(dial, 0)
    assert len(coefficient) == 1 and B[coefficient[0][0]]['text'] == 'pack f 10'
    wire(coefficient[0][0], 0, ramp, 0)
    assert B[ramp]['text'] == 'line~ 1.'
    for side in 'LR':
        wet_gate = byname[fx + '_return_' + side]
        wire(ramp, 0, wet_gate, 1)
        assert {B[b].get('text') for b, bi in targets(wet_gate, 0)} == {f'send~ bryan_bus{side}', f'send~ stem_{fx.lower()}{side}'}, 'Master and recorded FX must share the return gain'
        wet_source = next(a for a, ao, b, bi in E if b == wet_gate and bi == 0)
        assert B[wet_source]['text'].startswith('tapout~') if fx == 'Echo' else B[wet_source]['text'] == 'onepole~ 3800'
    assert fx + '_Return' not in pattern_names, 'Whole-mix FX returns stay out of rhythm patterns'

main_boxes = json.loads((ROOT / 'Moire.maxpat').read_text())['patcher']['boxes']
draw_order = [item['box']['id'] for item in main_boxes]
record_overlay = [i for i, b in B.items() if b.get('varname', '').startswith('recdlg')]
assert record_overlay and all(draw_order.index(i) < draw_order.index(spatial_view) for i in record_overlay), 'Record choices must remain above the new Spatial panel'

for v, mid in zip('ABCDEFGH', ('obj-15', 'obj-237', 'obj-254', 'obj-342', 'obj-364', 'obj-554', 'obj-33', 'obj-70')):
    pan = byname[v + '_Pan']; level = byname[v + '_Level']
    for control, kind, limits, initial in ((pan, 'live.dial', (-1., 1.), [0.]), (level, 'live.slider', (-70., 6.), [-12.])):
        assert B[control]['maxclass'] == kind and B[control]['presentation'], f'{v}: preserve the original native mixer control'
        value = B[control]['saved_attribute_attributes']['valueof']
        assert (value['parameter_mmin'], value['parameter_mmax']) == limits, f'{v}: native control range changed'
        assert value['parameter_initial'] == initial, f'{v}: opening the new view must not change sound defaults'
    assert v + '_Pan' in pattern_names and v + '_Level' not in pattern_names, 'Preserve existing pattern Pan/Level recall semantics'
    assert B[byname[v + '_Stereo']]['minimum'] == 0 and B[byname[v + '_Stereo']]['maximum'] == 1
    gains = [b for b, bi in targets(level, 0) if B[b]['maxclass'] == 'live.gain~']
    assert len(gains) == 1, f'{v}: Level must drive its existing single native gain stage'
    for suffix in ('AudioMute', 'Solo'):
        button = byname[v + '_' + suffix]
        assert B[button]['maxclass'] == 'textbutton' and B[button]['mode'] == 1 and B[button]['outputmode'] == 1
        change_route = targets(button, 0)
        assert len(change_route) == 1 and B[change_route[0][0]]['text'] == 'changed'
        wire(change_route[0][0], 0, byname['mixer_control'], 0)
        assert not targets(button, 2), 'Mute/Solo uses actual activation, not pointer hover'
        assert v + '_' + suffix not in pattern_names
        assert not ids(f'range {v}_{suffix} 0 1 1'), 'Do not add track state to shared dice/LFO rhythm targets'
        assert any(B[a].get('text') == '0' for a, ao, b, bi in E if b == button), 'Neutral defaults must be explicit'
    clear_button = byname[v + '_ClearSample']; clear_route = targets(clear_button, 0)
    assert B[clear_button]['mode'] == 0 and not targets(clear_button, 2)
    wire(one('autopattr'), 1, clear_button, 0)   # a saved action value must never clear a recalled sample
    assert len(clear_route) == 1 and B[clear_route[0][0]]['text'] == '0', 'Clear must emit numeric empty state'
    wire(clear_route[0][0], 0, one('pattr sample' + v), 0)
    wire(one('pattr sample' + v), 0, one('js moire.name.js ' + v), 0)
    assert not any(B[a].get('text') == 'set 0' for a, ao, b, bi in E if b == one('pattr sample' + v)), 'Silent pattr reset leaves stale sample state'
    ramp = byname[v + '_audibility_ramp']
    assert B[ramp]['text'] == 'line~ 1.'
    gate_pack = targets(one('receive audibility_' + v), 0)
    assert len(gate_pack) == 1 and B[gate_pack[0][0]]['text'] == 'pack f 10'
    wire(gate_pack[0][0], 0, ramp, 0)
    for ch, side in enumerate('LR'):
        gate = byname[v + '_audibility_' + side]
        wire(ramp, 0, gate, 1); wire(gate, 0, gains[0], ch)
        signal_inputs = [(a, ao) for a, ao, b, bi in E if b == gains[0] and bi == ch and B[a].get('outlettype', [])[ao:ao + 1] == ['signal']]
        assert signal_inputs == [(gate, 0)], 'Every signal input to the fader must pass its independent audio gate'
    assert {B[b].get('text') for b, bi in targets(pan, 0)} == {'expr min(1.\\,1.-$f1)', 'expr min(1.\\,1.+$f1)'}, 'Spatial must retain the existing stereo balance law'
    for ch, side in enumerate('LR'):
        wire(gains[0], ch, one(f'send~ stem_{v}{side}'), 0)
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
    assert V['clear-receive']['text'] == f'receive vclear_{v}' and V['clear-release']['text'] == '0 5'
    assert ('clear-receive', 0, 'clear-release', 0) in VE and ('clear-release', 0, 'env', 0) in VE, 'Clear releases the existing envelope and its normal free/sleep completion'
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

# A collective compiler first opens a real source copy. Missing configuration
# files there produce an unavailable-pattern state in the captured interface.
spec = importlib.util.spec_from_file_location('moire_stage_check', ROOT / 'tools/build_standalone.py')
standalone = importlib.util.module_from_spec(spec)
spec.loader.exec_module(standalone)
with tempfile.TemporaryDirectory(prefix='moire-stage-check-') as directory:
    standalone.BUILD = Path(directory)
    stage_report = standalone.stage()
    staged = standalone.BUILD / 'source'
    for name in ('moire.kits.json', 'moire.patterns.json', 'moire.map.json'):
        assert (staged / name).read_bytes() == (ROOT / name).read_bytes(), f'Compiler source data missing or changed: {name}'
    staged_patch = json.loads((staged / 'Moire.maxpat').read_text())
    assert standalone.required_scripts(staged_patch) == standalone.required_scripts(json.loads((ROOT / 'Moire.maxpat').read_text()))
    assert Path(stage_report['compiler']).is_file()
    assert not Path(stage_report['collective']).exists(), 'Staging must not accept a stale collective'

# Real Max status messages can grow to their live text width; interactive
# controls and all positions must retain their explicit layout geometry.
geometry_source=json.loads((ROOT / 'Moire.maxpat').read_text())
status_id=next(b['box']['id'] for b in geometry_source['patcher']['boxes']
               if b['box'].get('maxclass')=='message' and b['box'].get('text')=='set'
               and b['box'].get('ignoreclick')==1 and b['box'].get('presentation'))
geometry_compiled=copy.deepcopy(geometry_source)
for entry in geometry_compiled['patcher']['boxes']:
    b=entry['box'];rect=b.get('presentation_rect')
    if rect and b.get('maxclass') in ('panel','meter~'):
        minimum=4 if b['maxclass']=='panel' else 12
        rect[2]=max(minimum,rect[2]);rect[3]=max(minimum,rect[3])
status_box=next(b['box'] for b in geometry_compiled['patcher']['boxes'] if b['box']['id']==status_id)
status_box['presentation_rect'][2]=614
standalone.verify_presentation(geometry_source,geometry_compiled)
for fault in ('interactive','compiled_interactive','position','overflow'):
    expected=copy.deepcopy(geometry_source);actual=copy.deepcopy(geometry_compiled)
    target=next(b['box'] for b in actual['patcher']['boxes'] if b['box']['id']==status_id)
    if fault=='interactive':
        next(b['box'] for b in expected['patcher']['boxes'] if b['box']['id']==status_id)['ignoreclick']=0
    elif fault=='compiled_interactive':target['ignoreclick']=0
    elif fault=='position':target['presentation_rect'][0]+=1
    else:target['presentation_rect'][2]=5000
    try:standalone.verify_presentation(expected,actual)
    except ValueError:pass
    else:raise AssertionError('Presentation guard accepted '+fault+' corruption')

print(f'Generated graph passed: {len(B)} main objects, {len(E)} wires, eight compatible stereo players; timing, persistence and compiler-source data verified.')
