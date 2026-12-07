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
const midi = box('midi_map', 50);
const header = box('lfo_header', 80);
const body = box('lfo_depth1', 100);
const bar = box('bar_lfo1', 120);
const steps = box('steps_header', 250);
const nonpresentation = box('helper', 300, 0);
const recdlg = box('recdlg_view', 50);
const objects = [midi, header, body, bar, steps, nonpresentation, recdlg];
objects.forEach((o, i) => o.nextobject = objects[i + 1] || null);
const c = {
  jsarguments: ['moire.layout.js', 'midi', 50, 20, 'lfo', 100, 100],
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

c.hide('midi');
c.hide('lfo');
assert.equal(header.attrs.presentation_rect[1], 60);
assert.equal(steps.attrs.presentation_rect[1], 130, 'multiple folded heights add');
c.show('lfo');
assert.equal(body.attrs.presentation, 1);
assert.equal(body.attrs.presentation_rect[1], 80, 'restoring lower group retains upper group shift');
c.bar('bar_lfo1', 31);
assert.deepEqual(bar.attrs.presentation_rect, [10, 100, 31, 10], 'visible bar follows its current folded layout');
c.show('midi');
for (let i = 0; i < 10; i++) { c.hide('lfo'); c.hide('midi'); c.show('lfo'); c.show('midi'); }
assert.deepEqual(body.attrs.presentation_rect, [10, 100, 40, 10], 'fold cycles do not accumulate coordinate drift');
assert.deepEqual(bar.attrs.presentation_rect, [10, 120, 31, 10]);
assert.deepEqual(steps.attrs.presentation_rect, [10, 250, 40, 10]);
assert.equal(nonpresentation.attrs.presentation, 0, 'patching-only helper remains outside presentation');
assert.deepEqual(recdlg.attrs.presentation_rect, [10, 50, 40, 10], 'record dialog retains independent visibility and placement');
assert.equal(recdlg.attrs.hidden, 0);
console.log('Fold visibility, restoration, section offsets, and progress bars passed.');
