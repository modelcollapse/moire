const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const path = require('node:path');

function box(varname, y, presentation = 1) {
  const attrs = { presentation, presentation_rect: [10, y, 40, 10], hidden: 0 };
  return {
    varname, attrs, nextobject: null, getboxattr: name => attrs[name],
    setboxattr(name, value) {
      assert.equal(arguments.length, 2, 'Maxobj.setboxattr accepts attribute name and one value');
      if (name === 'presentation_rect') {
        assert.ok(Array.isArray(value), 'presentation_rect must receive one array');
        assert.equal(value.length, 4, 'presentation_rect requires x, y, width, height');
        assert.ok(value.every(Number.isFinite), 'presentation_rect coordinates must be finite');
        attrs[name] = Array.from(value);
      } else attrs[name] = value;
    }
  };
}
const mixer = box('mixer_body', 50);
const header = box('lfo_header', 80);
const body = box('lfo_depth1', 100);
const bar = box('bar_lfo1', 120);
const steps = box('steps_header', 250);
const settingsHeader = box('settings_toggle', 280);
const settingsControls = ['midi_input', 'midi_activity', 'Button_mode', 'midi_map', 'midi_target', 'midi_status', 'midi_clear', 'midi_clearall']
  .map((name, index) => box(name, index < 3 ? 300 : 326));
const nonpresentation = box('helper', 400, 0);
const recdlg = box('recdlg_view', 50);
const objects = [mixer, header, body, bar, steps, settingsHeader, ...settingsControls, nonpresentation, recdlg];
objects.forEach((o, i) => o.nextobject = objects[i + 1] || null);
const c = {
  jsarguments: ['moire.layout.js', 'mix', 50, 20, 'lfo', 100, 100, 'settings', 300, 56],
  patcher: { firstobject: objects[0], wind: {} },
  outlet() {}
};
vm.createContext(c);
vm.runInContext(fs.readFileSync(path.resolve(__dirname, '../moire.layout.js'), 'utf8'), c);

c.hide('lfo');
assert.equal(body.attrs.presentation, 0, 'folded native controls leave presentation');
assert.equal(bar.attrs.presentation, 0, 'folded progress bars leave presentation');
assert.equal(body.attrs.hidden, 1);
assert.equal(header.attrs.presentation, 1, 'fold header stays visible');
assert.equal(steps.attrs.presentation_rect[1], 150, 'following section moves into freed space');
const cached = c.objs;
c.bar('bar_lfo1', 27);
assert.equal(bar.attrs.presentation, 0, 'updating a hidden bar does not reveal it');
c.show('lfo');
assert.equal(c.objs, cached, 'show uses original cached objects after their presentation membership was removed');
assert.equal(body.attrs.presentation, 1);
assert.equal(bar.attrs.presentation, 1);
assert.equal(body.attrs.hidden, 0);
assert.deepEqual(body.attrs.presentation_rect, [10, 100, 40, 10]);
assert.deepEqual(bar.attrs.presentation_rect, [10, 120, 27, 10], 'hidden width update appears at original position on show');
assert.equal(steps.attrs.presentation_rect[1], 250);

c.hide('mix');
c.hide('lfo');
assert.equal(header.attrs.presentation_rect[1], 60);
assert.equal(steps.attrs.presentation_rect[1], 130, 'multiple folded heights add');
c.show('lfo');
assert.equal(body.attrs.presentation, 1);
assert.equal(body.attrs.presentation_rect[1], 80, 'restoring lower group retains upper group shift');
c.bar('bar_lfo1', 31);
assert.deepEqual(bar.attrs.presentation_rect, [10, 100, 31, 10], 'visible bar follows its current folded layout');
c.show('mix');
for (let i = 0; i < 10; i++) { c.hide('lfo'); c.hide('mix'); c.show('lfo'); c.show('mix'); }
assert.deepEqual(body.attrs.presentation_rect, [10, 100, 40, 10], 'fold cycles do not accumulate coordinate drift');
assert.deepEqual(bar.attrs.presentation_rect, [10, 120, 31, 10]);
assert.deepEqual(steps.attrs.presentation_rect, [10, 250, 40, 10]);
c.hide('settings');
assert.equal(settingsHeader.attrs.presentation, 1, 'Settings gear remains visible with its contents folded');
assert.equal(settingsHeader.attrs.hidden, 0);
for (const control of settingsControls) {
  assert.equal(control.attrs.presentation, 0, `${control.varname} leaves presentation with Settings`);
  assert.equal(control.attrs.hidden, 1, `${control.varname} is hidden with Settings`);
}
c.hide('lfo'); c.hide('mix');
assert.equal(settingsHeader.attrs.presentation_rect[1], 160, 'Settings footer follows all upper folded sections');
for (let i = 0; i < 10; i++) { c.show('settings'); c.hide('settings'); }
c.show('settings');
assert.equal(settingsControls[0].attrs.presentation_rect[1], 180);
c.show('mix'); c.show('lfo');
for (let i = 0; i < settingsControls.length; i++) {
  assert.equal(settingsControls[i].attrs.presentation, 1);
  assert.equal(settingsControls[i].attrs.hidden, 0);
  assert.deepEqual(settingsControls[i].attrs.presentation_rect, [10, i < 3 ? 300 : 326, 40, 10], 'MIDI settings restore without cumulative drift');
}
assert.equal(nonpresentation.attrs.presentation, 0, 'patching-only helper remains outside presentation');
assert.deepEqual(recdlg.attrs.presentation_rect, [10, 50, 40, 10], 'record dialog retains independent visibility and placement');
assert.equal(recdlg.attrs.hidden, 0);

// Exercise the generated instrument, rather than only the small fixture: every
// combination of its real fold groups must hide whole panels, retain headers,
// preserve the record overlay, and move lower headers by exactly the space freed.
const patch = JSON.parse(fs.readFileSync(path.resolve(__dirname, '../Moire.maxpat'), 'utf8')).patcher;
const definitions = patch.boxes.map(item => item.box);
const layoutDefinition = definitions.find(item => (item.text || '').startsWith('js moire.layout.js '));
const args = layoutDefinition.text.split(' ').slice(2);
const groups = [];
for (let i = 0; i < args.length; i += 3) groups.push({ name: args[i], top: Number(args[i + 1]), height: Number(args[i + 2]) });
assert.deepEqual(groups.map(group => group.name), ['pat', 'mix', 'spatial', 'fx', 'lfo', 'steps', 'settings']);
const nativeObjects = definitions.map(definition => {
  const o = box(definition.varname || '', 0, 0);
  Object.assign(o.attrs, JSON.parse(JSON.stringify(definition)));
  return o;
});
nativeObjects.forEach((o, i) => o.nextobject = nativeObjects[i + 1] || null);
const original = new Map(nativeObjects.filter(o => o.attrs.presentation).map(o => [o, o.attrs.presentation_rect.slice()]));
const overlays = nativeObjects.filter(o => o.varname.startsWith('recdlg'));
const overlayState = overlays.map(o => JSON.stringify(o.attrs));
const named = name => nativeObjects.find(o => o.varname === name);
const headers = [
  nativeObjects.find(o => (o.attrs.annotation || '').startsWith('Show or hide the eight voices.')),
  named('spatial_button'),
  named('fxpad_button'),
  nativeObjects.find(o => (o.attrs.annotation || '').startsWith('Show or hide the eight LFOs.')),
  nativeObjects.find(o => (o.attrs.annotation || '').startsWith('Show or hide the step view.')),
  nativeObjects.find(o => o.attrs.text === '⚙ SETTINGS +')
];
assert.ok(headers.every(Boolean));
const foldEvents = {};
const real = {
  jsarguments: ['moire.layout.js', ...groups.flatMap(group => [group.name, group.top, group.height])],
  patcher: { firstobject: nativeObjects[0], wind: {} },
  outlet(index, name, open) { foldEvents[name] = open; }
};
vm.createContext(real);
vm.runInContext(fs.readFileSync(path.resolve(__dirname, '../moire.layout.js'), 'utf8'), real);
real.layout();
const members = new Map(groups.map(group => [group.name, [...original.keys()].filter(o =>
  !o.varname.startsWith('recdlg') && original.get(o)[1] >= group.top && original.get(o)[1] < group.top + group.height)]));
assert.ok(members.get('spatial').includes(named('spatial_view')));
assert.ok(members.get('fx').includes(named('fxpad_view')));
assert.ok(members.get('fx').includes(named('Echo_Return')) && members.get('fx').includes(named('Spring_Return')));
assert.ok(members.get('settings').includes(named('midi_map')));
for (const name of ['pattern_slot','pattern_status','pattern_clear','pattern_undo']) assert.ok(members.get('pat').includes(named(name)), name+' follows the Patterns fold');
for (const voice of 'ABCDEFGH') {
  assert.ok(members.get('mix').includes(named(`${voice}_Pan`)));
  assert.ok(members.get('mix').includes(named(`${voice}_Level`)));
  assert.ok(members.get('mix').includes(named(`${voice}_AudioMute`)));
  assert.ok(members.get('mix').includes(named(`${voice}_Solo`)));
  assert.ok(members.get('mix').includes(named(`${voice}_ClearSample`)));
}
for (let mask = 0; mask < 1 << groups.length; mask++) {
  // Reverse the application order on alternating passes to expose stale offsets.
  const order = mask % 2 ? groups.slice().reverse() : groups;
  for (const group of order) real.set(group.name, (mask >> groups.indexOf(group)) & 1);
  const closed = groups.filter((group, index) => !(mask & (1 << index)));
  for (const group of groups) {
    const open = mask & (1 << groups.indexOf(group)) ? 1 : 0;
    assert.equal(foldEvents[group.name], open, `${group.name} reports its actual visible state`);
    for (const o of members.get(group.name)) {
      assert.equal(o.attrs.presentation, open, `${group.name} fully shows/hides its native controls`);
      assert.equal(o.attrs.hidden, 1 - open);
    }
  }
  for (const header of headers) {
    const y = original.get(header)[1];
    const freed = closed.filter(group => group.top + group.height <= y).reduce((sum, group) => sum + group.height, 0);
    assert.equal(header.attrs.presentation, 1, 'Fold headers remain reachable in mixed layouts');
    assert.equal(header.attrs.hidden, 0);
    assert.equal(header.attrs.presentation_rect[1], y - freed, 'Header position follows actual heights freed above it');
  }
  overlays.forEach((overlay, index) => assert.equal(JSON.stringify(overlay.attrs), overlayState[index], 'Record dialog stays independent of all fold combinations'));
  assert.ok(real.patcher.wind.size[1] <= 1060, 'Expanded settings remain within the reachable window height limit');
}
for (const group of groups) real.show(group.name);
for (const [o, rectangle] of original) {
  if (!o.varname.startsWith('recdlg')) assert.deepEqual(o.attrs.presentation_rect, rectangle, 'Generated geometry restores after every mixed-fold combination');
}
console.log('Fold visibility, restoration, progress bars, and all 128 generated instrument layouts passed.');
