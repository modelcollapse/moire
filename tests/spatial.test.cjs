// Signal routing remains native: verify UI intent and the bridge's exact messages.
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
    this.schedule = () => {};
    tasks.push(this);
  }
  const ctx = vm.createContext({ mgraphics: graphics, box: { rect: [0, 0, 640, 300] },
    Task, Date: { now: () => now },
    outlet: (...args) => emitted.push(args), ...extra });
  ctx.include = name => vm.runInContext(fs.readFileSync(path.join(ROOT, name), 'utf8'), ctx, { filename: name });
  vm.runInContext(fs.readFileSync(path.join(ROOT, file), 'utf8'), ctx, { filename: file });
  return { ctx, emitted, tasks, text, time: n => { now = n; } };
}
function controls() {
  const objects = {}, writes = [];
  for (const voice of 'ABCDEFGH') for (const name of ['Pan', 'Level']) {
    const id = voice + '_' + name;
    objects[id] = { current: name === 'Pan' ? 0 : -18,
      getvalueof() { return [this.current]; },
      message(type, v) { writes.push([id, type, v]); this.current = v; }
    };
  }
  return { objects, writes, patcher: { getnamed(name) { return objects[name] || null; } } };
}
function points(h) { return h.emitted.filter(m => m[1] === 'point'); }
function pointAt(h, i = 0) { return Array.from(h.ctx.trackPosition(h.ctx.tracks[i], h.ctx.bounds())); }
test('opening, readback, paint, selection and empty-pad clicks never write', () => {
  const h = harness('moire.spatial.js');
  assert.equal(h.emitted.length, 0);
  for (let i = 0; i < 8; i++) h.ctx.source(i, (i - 3.5) / 4, -70 + i * 10);
  h.ctx.paint();
  for (const v of 'ABCDEFGH') assert.ok(h.text.includes(v));
  const g = h.ctx.bounds();
  h.ctx.onclick(g.tabLeft + g.tabWidth * 7.5, g.tabTop + 5);
  assert.equal(h.ctx.selected, 7);
  const p = pointAt(h, 7);
  h.ctx.onclick(p[0] + 4, p[1] + 2); h.ctx.onmouseup(p[0] + 4, p[1] + 2);
  h.ctx.onclick(g.left + 3, g.top + 3); h.ctx.onmouseup(g.left + 3, g.top + 3);
  assert.equal(points(h).length, 0);
});
test('A–H tabs choose an overlapping dot without moving any voice', () => {
  const h = harness('moire.spatial.js');
  for (let i = 0; i < 8; i++) h.ctx.source(i, 0, -18);
  const g = h.ctx.bounds();
  h.ctx.onclick(g.tabLeft + g.tabWidth * 3.5, g.tabTop + 4);
  const p = pointAt(h, 3); h.ctx.onclick(...p);
  h.ctx.ondrag(p[0] + 10, p[1], 1);
  assert.equal(points(h)[0][2], 3);
  assert.deepEqual(points(h)[0].slice(-2), [1, 0]);
});
test('relative drag has no click jump, throttles to 20 ms and flushes final release', () => {
  const h = harness('moire.spatial.js'); h.ctx.source(0, 0, -18);
  const p = pointAt(h); h.ctx.onclick(p[0] + 4, p[1] + 2);
  assert.equal(points(h).length, 0);
  h.time(1000); h.ctx.ondrag(p[0] + 14, p[1] + 2, 1);
  assert.equal(points(h).length, 1);
  h.time(1005); h.ctx.ondrag(p[0] + 24, p[1] + 2, 1);
  assert.equal(points(h).length, 1);
  h.ctx.onmouseup(p[0] + 24, p[1] + 2);
  assert.equal(points(h).length, 2);
  const g = h.ctx.bounds();
  assert.ok(Math.abs(points(h)[1][3] - 40 / (g.right - g.left)) < 1e-12);
  assert.equal(points(h)[1][4], -18);
  h.ctx.onmouseup(p[0] + 24, p[1] + 2);
  assert.equal(points(h).length, 2);
});
test('full native range is reachable and invalid input cannot alter the model', () => {
  const h = harness('moire.spatial.js'); h.ctx.source(0, 0, -18);
  const p = pointAt(h); h.ctx.onclick(...p); h.ctx.ondrag(10000, -10000, 0);
  assert.deepEqual(points(h).at(-1).slice(3, 5), [1, 6]);
  const p2 = pointAt(h); h.ctx.onclick(...p2); h.ctx.ondrag(-10000, 10000, 0);
  assert.deepEqual(points(h).at(-1).slice(3, 5), [-1, -70]);
  h.ctx.source(0, NaN, 0); h.ctx.source(0, 0, Infinity); h.ctx.source(8, 0, 0);
  assert.equal(h.ctx.tracks[0].pan, -1); assert.equal(h.ctx.tracks[0].level, -70);
});
test('horizontal and vertical gestures do not capture an untouched modulated axis', () => {
  const h = harness('moire.spatial.js'); h.ctx.source(0, 0, -18); h.ctx.modulation(0, 1, 2);
  let p = pointAt(h); h.ctx.onclick(...p);
  h.ctx.source(0, 0.15, -27); // LFO tick after the drag begins.
  h.ctx.ondrag(p[0] + 30, p[1], 0);
  assert.deepEqual(points(h).at(-1).slice(-2), [1, 0]);
  assert.equal(h.ctx.tracks[0].level, -27);
  p = pointAt(h); h.ctx.onclick(...p); h.ctx.source(0, -0.25, -10);
  h.ctx.ondrag(p[0], p[1] - 12, 0);
  assert.deepEqual(points(h).at(-1).slice(-2), [0, 1]);
  assert.equal(h.ctx.tracks[0].pan, -0.25);
  h.ctx.paint(); assert.ok(h.text.some(s => /LFO ACTIVE.*drag edits base/.test(s)));
});
test('bridge polls all native controls without writing and finds ancestor patchers', () => {
  const c = controls(), h = harness('moire.spatial.control.js', { patcher: { getnamed() { throw Error('not local'); }, parentpatcher: c.patcher } });
  h.ctx.loadbang();
  assert.equal(c.writes.length, 0);
  assert.equal(h.emitted.filter(m => m[1] === 'source').length, 8);
  assert.equal(h.emitted.filter(m => m[0] === 1).length, 0);
  assert.equal(h.tasks[0].running, true);
  const n = h.emitted.length; h.ctx.poll(); assert.equal(h.emitted.length, n);
  c.objects.H_Level.current = -65; c.objects.H_Pan.current = 0.75; h.ctx.poll();
  assert.deepEqual(h.emitted.at(-1), [0, 'source', 7, 0.75, -65]);
  assert.equal(c.writes.length, 0);
});
test('bridge writes only explicitly edited axes through native float routes and rebases LFOs', () => {
  const c = controls(), h = harness('moire.spatial.control.js', { patcher: c.patcher });
  h.ctx.point(0, 0.6, -50, 1, 0);
  assert.deepEqual(c.writes, [['A_Pan', 'float', 0.6]]);
  assert.deepEqual(h.emitted.filter(m => m[0] === 1), [[1, 'manualbase', 'A_Pan', 0.6]]);
  assert.deepEqual(h.emitted.at(-1), [0, 'source', 0, 0.6, -18]);
  h.ctx.point(0, 0, -65, 0, 1);
  assert.deepEqual(c.writes.at(-1), ['A_Level', 'float', -65]);
  assert.deepEqual(h.emitted.filter(m => m[0] === 1).at(-1), [1, 'manualbase', 'A_Level', -65]);
  assert.equal(c.objects.A_Pan.current, 0.6);
  h.ctx.point(0, 8, -100, 1, 1);
  assert.equal(c.objects.A_Pan.current, 1); assert.equal(c.objects.A_Level.current, -70);
});
test('bridge invalid indices, nonfinite input, navigation and missing controls cause no write', () => {
  const c = controls(), h = harness('moire.spatial.control.js', { patcher: c.patcher });
  for (const i of [-1, 8, 0.5, NaN, 'A']) h.ctx.point(i, 0, -18, 1, 1);
  h.ctx.point(0, NaN, 0, 1, 1); h.ctx.point(0, 0, Infinity, 1, 1); h.ctx.select(1);
  delete c.objects.A_Pan; h.ctx.point(0, 0, -18, 1, 1);
  assert.equal(c.writes.length, 0);
  assert.equal(h.emitted.filter(m => m[0] === 1).length, 0);
  assert.ok(h.emitted.some(m => m[1] === 'unavailable' && m[2] === 0));
});
test('visibility pauses readback and showing refreshes actual values; deletion cancels polling', () => {
  const c = controls(), h = harness('moire.spatial.control.js', { patcher: c.patcher });
  h.ctx.visible(1); h.ctx.visible(0); assert.equal(h.tasks[0].running, false);
  c.objects.B_Level.current = -61;
  h.ctx.visible(1); assert.equal(h.tasks[0].running, true);
  assert.ok(h.emitted.some(m => m[1] === 'source' && m[2] === 1 && m[4] === -61));
  h.ctx.notifydeleted(); assert.equal(h.tasks[0].running, false); assert.equal(c.writes.length, 0);
});
test('bridge reports active LFO target masks without changing any LFO control', () => {
  const c = controls(), h = harness('moire.spatial.control.js', { patcher: c.patcher });
  function panel(name, v) { c.objects[name] = { getvalueof: () => v, message() { throw Error('LFO controls must never be written'); } }; }
  panel('lfo_on1', 1); panel('lfo_target1', h.ctx.ORDER.indexOf('A_Pan') + 1);
  panel('lfo_on2', 1); panel('lfo_target2', h.ctx.ORDER.indexOf('A_Level') + 1);
  panel('lfo_on3', 1); panel('lfo_target3', h.ctx.ORDER.indexOf('A_Pan') + 1);
  h.ctx.poll();
  assert.ok(h.emitted.some(m => m[1] === 'modulation' && m[2] === 0 && m[3] === 5 && m[4] === 2));
  assert.equal(c.writes.length, 0);
});
test('Spatial labels selected and unselected Mute/Solo/Quiet states without moving dots', () => {
  const h = harness('moire.spatial.js');
  for (let i = 0; i < 8; i++) h.ctx.source(i, (i - 3.5) / 4, -18);
  const before = pointAt(h, 1);
  h.ctx.audibility(0, 1, 0, 1); h.ctx.audibility(1, 0, 1, 0); h.ctx.audibility(2, 0, 0, 1);
  h.ctx.paint();
  assert.ok(h.text.includes('A · MUTE')); assert.ok(h.text.includes('B · SOLO')); assert.ok(h.text.includes('C · QUIET'));
  assert.ok(h.text.includes('M')); assert.ok(h.text.includes('S')); assert.ok(h.text.includes('Q'));
  h.ctx.select(2); h.ctx.paint(); assert.ok(h.text.some(s => s.startsWith('QUIET (OTHER SOLO)')));
  assert.deepEqual(pointAt(h, 1), before); assert.equal(h.emitted.length, 0);
});
test('Spatial bridge reads all native flags and derives solo-union quiet status without writes', () => {
  const c = controls(), h = harness('moire.spatial.control.js', { patcher: c.patcher });
  function flag(name, current) { c.objects[name] = { current, getvalueof() { return this.current; }, message() { throw Error('Spatial must never change audibility'); } }; }
  for (const v of 'ABCDEFGH') { flag(v + '_AudioMute', 0); flag(v + '_Solo', 0); }
  c.objects.A_AudioMute.current = 1; c.objects.B_Solo.current = 1; c.objects.H_Solo.current = 1;
  h.ctx.poll();
  let statuses = h.emitted.filter(m => m[1] === 'audibility');
  assert.deepEqual(statuses.find(m => m[2] === 0), [0, 'audibility', 0, 1, 0, 1]);
  assert.deepEqual(statuses.find(m => m[2] === 1), [0, 'audibility', 1, 0, 1, 0]);
  assert.deepEqual(statuses.find(m => m[2] === 2), [0, 'audibility', 2, 0, 0, 1]);
  assert.deepEqual(statuses.find(m => m[2] === 7), [0, 'audibility', 7, 0, 1, 0]);
  h.emitted.length = 0; c.objects.B_Solo.current = 0; c.objects.H_Solo.current = 0; h.ctx.poll();
  statuses = h.emitted.filter(m => m[1] === 'audibility');
  assert.ok(statuses.every(m => m[5] === 0)); assert.equal(c.writes.length, 0);
});
