const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const ROOT = path.join(__dirname, '..');
function harness(file, extra = {}) {
  let now = 1000;
  const emitted = [], tasks = [], text = [];
  const graphics = new Proxy({ text_measure: s => [String(s).length * 6, 12], show_text: s => text.push(s) }, {
    get(o, k) { return k in o ? o[k] : () => {}; }
  });
  function Task(fn, context) {
    this.fn = fn; this.context = context; this.running = false;
    this.repeat = () => { this.running = true; };
    this.cancel = () => { this.running = false; };
    tasks.push(this);
  }
  const ctx = vm.createContext({ mgraphics: graphics, box: { rect: [0, 0, 800, 244] }, Task,
    Date: { now: () => now }, outlet: (...a) => emitted.push(a), ...extra });
  ctx.include = n => vm.runInContext(fs.readFileSync(path.join(ROOT, n), 'utf8'), ctx, { filename: n });
  vm.runInContext(fs.readFileSync(path.join(ROOT, file), 'utf8'), ctx, { filename: file });
  return { ctx, emitted, tasks, text, time(n) { now = n; } };
}
function controls() {
  const objects = {}, writes = [];
  for (const name of ['Echo_Return', 'Spring_Return']) objects[name] = {
    current: 1, getvalueof() { return [this.current]; },
    message(type, v) { writes.push([name, type, v]); this.current = v; }
  };
  return { objects, writes, patcher: { getnamed(n) { return objects[n] || null; } } };
}
test('view has no default/open/paint writes and labels global return amounts', () => {
  const h = harness('moire.fxpad.js');
  h.ctx.paint(); assert.equal(h.emitted.length, 0); assert.equal(h.ctx.ready, false);
  h.ctx.source(1, 1); h.ctx.paint();
  assert.equal(h.emitted.length, 0);
  assert.ok(h.text.includes('X · ECHO RETURN  100.0%'));
  assert.ok(h.text.includes('Y · SPRING RETURN  100.0%'));
  assert.ok(h.text.some(s => /Raise Echo\/Spring sends on voices, then blend here/.test(s)));
});
test('click anywhere in the field begins a relative drag without a jump or click write', () => {
  const h = harness('moire.fxpad.js'); h.ctx.source(0.35, 0.7);
  const g = h.ctx.bounds(), x = g.left + 10, y = g.top + 10;
  h.ctx.onclick(x, y); h.ctx.onmouseup(x, y);
  assert.equal(h.emitted.length, 0);
  h.ctx.onclick(x, y); h.ctx.ondrag(x + 30, y, 0);
  assert.equal(h.emitted.length, 1);
  assert.ok(Math.abs(h.emitted[0][2] - (0.35 + 30 / (g.right - g.left))) < 1e-12);
  assert.equal(h.emitted[0][3], 0.7);
  assert.deepEqual(h.emitted[0].slice(-2), [1, 0]);
});
test('20 ms drag throttle flushes the final pointer location once on release', () => {
  const h = harness('moire.fxpad.js'); h.ctx.source(0.2, 0.4);
  const g = h.ctx.bounds(), x = g.left + 50, y = g.top + 40;
  h.ctx.onclick(x, y); h.ctx.ondrag(x + 10, y - 5, 1);
  assert.equal(h.emitted.length, 1);
  h.time(1005); h.ctx.ondrag(x + 20, y - 15, 1); assert.equal(h.emitted.length, 1);
  h.ctx.onmouseup(x + 20, y - 15); assert.equal(h.emitted.length, 2);
  assert.ok(Math.abs(h.emitted[1][2] - (0.2 + 20 / (g.right - g.left))) < 1e-12);
  assert.ok(Math.abs(h.emitted[1][3] - (0.4 + 15 / (g.bottom - g.top))) < 1e-12);
  h.ctx.onmouseup(x + 20, y - 15); assert.equal(h.emitted.length, 2);
});
test('view clamps to 0..1 and rejects nonfinite source or drag input', () => {
  const h = harness('moire.fxpad.js'); h.ctx.source(0.2, 0.3);
  const g = h.ctx.bounds(); h.ctx.onclick(g.left + 5, g.top + 5);
  h.ctx.ondrag(Infinity, 2, 1); assert.equal(h.emitted.length, 0);
  h.ctx.ondrag(10000, -10000, 0); assert.deepEqual(h.emitted.at(-1).slice(2, 4), [1, 1]);
  h.ctx.onclick(g.left + 5, g.top + 5); h.ctx.ondrag(-10000, 10000, 0);
  assert.deepEqual(h.emitted.at(-1).slice(2, 4), [0, 0]);
  h.ctx.source(NaN, 1); h.ctx.source(1, Infinity); h.ctx.source('0.5', 1);
  assert.equal(h.ctx.echo, 0); assert.equal(h.ctx.spring, 0);
});
test('readback stays live while dragging and untouched modulated axes remain untouched', () => {
  const h = harness('moire.fxpad.js'); h.ctx.source(0.4, 0.6); h.ctx.modulation(1, 2);
  const g = h.ctx.bounds(), x = g.left + 40, y = g.top + 40;
  h.ctx.onclick(x, y); h.ctx.source(0.1, 0.25); h.ctx.ondrag(x + 20, y, 0);
  assert.deepEqual(h.emitted.at(-1).slice(-2), [1, 0]); assert.equal(h.ctx.spring, 0.25);
  h.ctx.onclick(x, y); h.ctx.source(0.9, 0.45); h.ctx.ondrag(x, y + 10, 0);
  assert.deepEqual(h.emitted.at(-1).slice(-2), [0, 1]); assert.equal(h.ctx.echo, 0.9);
  h.ctx.paint(); assert.ok(h.text.some(s => /LFO ACTIVE.*ECHO.*SPRING.*drag edits base/.test(s)));
});
test('an unavailable view cannot send gestures until actual source readback returns', () => {
  const h = harness('moire.fxpad.js'); h.ctx.source(0.4, 0.6);
  const g = h.ctx.bounds(); h.ctx.onclick(g.left + 10, g.top + 10); h.ctx.unavailable();
  h.ctx.ondrag(g.right, g.bottom, 0); h.ctx.onclick(g.left, g.top); h.ctx.ondrag(g.right, g.bottom, 0);
  assert.equal(h.emitted.length, 0); assert.equal(h.ctx.ready, false);
});
test('bridge opening/visibility poll actual native values without writes or enabling LFOs', () => {
  const c = controls(), h = harness('moire.fxpad.control.js', { patcher: c.patcher });
  h.ctx.loadbang(); assert.equal(c.writes.length, 0); assert.equal(h.tasks[0].running, false);
  assert.deepEqual(h.emitted.at(-1), [0, 'source', 1, 1]);
  h.ctx.visible(1); assert.equal(h.tasks[0].running, true);
  const n = h.emitted.length; h.ctx.poll(); assert.equal(h.emitted.length, n);
  c.objects.Echo_Return.current = 0.37; h.ctx.poll();
  assert.deepEqual(h.emitted.at(-1), [0, 'source', 0.37, 1]);
  h.ctx.visible(0); assert.equal(h.tasks[0].running, false);
  c.objects.Spring_Return.current = 0.21; h.ctx.visible(1);
  assert.deepEqual(h.emitted.at(-1), [0, 'source', 0.37, 0.21]);
  h.ctx.notifydeleted(); assert.equal(h.tasks[0].running, false); assert.equal(c.writes.length, 0);
  assert.equal(h.emitted.filter(m => m[0] === 1).length, 0);
});
test('bridge native writes and manualbase only affect explicitly edited axes', () => {
  const c = controls(), h = harness('moire.fxpad.control.js', { patcher: c.patcher });
  c.objects.Spring_Return.current = 0.32;
  h.ctx.point(0.5, 1, 1, 0);
  assert.deepEqual(c.writes, [['Echo_Return', 'float', 0.5]]);
  assert.deepEqual(h.emitted.filter(m => m[0] === 1), [[1, 'manualbase', 'Echo_Return', 0.5]]);
  assert.deepEqual(h.emitted.at(-1), [0, 'source', 0.5, 0.32]);
  h.ctx.point(0.1, 0.2, 0, 1);
  assert.deepEqual(c.writes.at(-1), ['Spring_Return', 'float', 0.2]);
  assert.equal(c.objects.Echo_Return.current, 0.5);
  h.ctx.point(4, -2, 1, 1); assert.equal(c.objects.Echo_Return.current, 1); assert.equal(c.objects.Spring_Return.current, 0);
});
test('bridge handles missing controls, invalid input and ancestor patchers without partial writes', () => {
  const c = controls(), h = harness('moire.fxpad.control.js', { patcher: { getnamed() { throw Error('not local'); }, parentpatcher: c.patcher } });
  h.ctx.bang(); assert.deepEqual(h.emitted.at(-1), [0, 'source', 1, 1]);
  h.ctx.point(NaN, 0, 1, 1); h.ctx.point(0, Infinity, 1, 1); h.ctx.point('0', 0, 1, 1);
  delete c.objects.Spring_Return; h.ctx.point(0.2, 0.4, 1, 1);
  assert.equal(c.writes.length, 0); assert.deepEqual(h.emitted.at(-1), [0, 'unavailable']);
});
test('bridge derives FX LFO masks from active target menus without changing assignments', () => {
  const c = controls(), h = harness('moire.fxpad.control.js', { patcher: c.patcher });
  // Target registration also lets this unit run before the generated menu is rebuilt.
  for (const n of ['Echo_Return', 'Spring_Return']) if (h.ctx.ORDER.indexOf(n) < 0) h.ctx.range(n);
  function panel(name, v) { c.objects[name] = { getvalueof: () => v, message() { throw Error('assignment mutation'); } }; }
  panel('lfo_on1', 1); panel('lfo_target1', h.ctx.ORDER.indexOf('Echo_Return') + 1);
  panel('lfo_on2', 1); panel('lfo_target2', h.ctx.ORDER.indexOf('Spring_Return') + 1);
  panel('lfo_on3', 1); panel('lfo_target3', h.ctx.ORDER.indexOf('Echo_Return') + 1);
  h.ctx.poll(); assert.ok(h.emitted.some(m => m[1] === 'modulation' && m[2] === 5 && m[3] === 2));
  assert.equal(c.writes.length, 0);
});
