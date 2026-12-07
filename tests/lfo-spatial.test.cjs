const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const values = { A_Pan: .2, A_Level: -12, B_Pan: -.5, BPM: 119, Echo_Return: 1, Spring_Return: 1 };
const writes = [];
const c = {
  jsarguments: ['moire.lfo.js', 8],
  patcher: { getnamed(name) { return name in values ? {
    getvalueof() { return values[name]; },
    message(type, value) { writes.push([name, type, value]); values[name] = value; }
  } : null; } },
  Task: function() { this.repeat = this.cancel = this.schedule = function() {}; },
  include() {}, outlet() {}, post() {}, arrayfromargs(args) { return Array.from(args); }
};
vm.createContext(c);
vm.runInContext(fs.readFileSync(path.resolve(__dirname, '../moire.lfo.js'), 'utf8'), c);
c.range('A_Pan', -1, 1, 0); c.range('A_Level', -40, 6, 0); c.range('B_Pan', -1, 1, 0);
c.target(0, 'A_Pan'); c.target(1, 'A_Pan'); c.target(2, 'A_Level'); c.target(3, 'B_Pan');
for (let i = 0; i < 4; i++) c.on(i, 1);
c.L[0].phase = .37; c.L[0].depth = .23;
const before = c.L.map(l => ({ on: l.on, target: l.target, phase: l.phase, depth: l.depth }));
const writesBefore = writes.length;
c.manualbase('A_Pan', -.75);
assert.equal(c.L[0].base, -.75); assert.equal(c.L[1].base, -.75, 'all matching routes share explicit manual centre');
assert.equal(c.L[3].base, -.5, 'other voices untouched');
assert.equal(writes.length, writesBefore, 'base hook does not write controls; bridge owns explicit native edit');
for (let i = 0; i < 8; i++) assert.deepEqual({ on:c.L[i].on,target:c.L[i].target,phase:c.L[i].phase,depth:c.L[i].depth },before[i]);
c.manualbase('A_Level', -65);
assert.equal(c.L[2].base, -65, 'quiet native values must not be clamped to the narrower LFO swing range');
c.on(2, 0); assert.equal(values.A_Level, -65, 'turning LFO off restores the spatial base exactly');
c.on(0, 0); c.on(1, 0); assert.equal(values.A_Pan, -.75);
c.on(0, 1); c.manualbase('A_Pan', 4); assert.equal(c.L[0].base, 1);
c.manualbase('A_Pan', -4); assert.equal(c.L[0].base, -1);
for (const value of [NaN, Infinity, -Infinity, undefined, '0.5']) c.manualbase('A_Pan', value);
assert.equal(c.L[0].base, -1, 'invalid input ignored');
c.manualbase('BPM', 200); assert.equal(values.BPM,119,'hook is limited to spatial targets');
const inactiveBase = c.L[2].base;
c.manualbase('A_Level', -22); assert.equal(c.L[2].base, inactiveBase,'inactive route is not armed or altered');
assert.equal(c.R.A_Level.lo, -40, 'existing modulation range preserved');
console.log('Spatial edits preserve LFO routes, update matching bases, validate native bounds and restore quiet levels.');

c.range('Echo_Return', 0, 1, 0); c.range('Spring_Return', 0, 1, 0);
c.target(4, 'Echo_Return'); c.target(5, 'Spring_Return'); c.on(4, 1); c.on(5, 1);
c.manualbase('Echo_Return', .38);
assert.equal(c.L[4].base, .38); assert.equal(c.L[5].base, 1, 'Echo-only gesture leaves Spring base intact');
c.manualbase('Spring_Return', .64); c.on(4, 0); c.on(5, 0);
assert.equal(values.Echo_Return,.38); assert.equal(values.Spring_Return,.64);
c.on(4,1);c.manualbase('Echo_Return',2);assert.equal(c.L[4].base,1);
c.manualbase('Echo_Return',-1);assert.equal(c.L[4].base,0);
c.on(4,0);assert.equal(values.Echo_Return,0);
console.log('Whole-mix FX gestures preserve LFO routes, isolate axes, clamp and restore return gains.');
