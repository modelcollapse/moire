const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const path = require('node:path');

const scriptPath = path.resolve(__dirname, '../moire.patterns.js');
const script = fs.readFileSync(scriptPath, 'utf8');
const defaults = { slots: { 1: { E_Grid: 16 }, 2: { E_Grid: 32 }, 4: { E_Grid: 8 } } };
function instrument(saved = defaults) {
  let disk = JSON.stringify(saved);
  const recalls = [], samples = [], controls = {}, bufferLengths = {};
  const globals = { A: 'hat.wav', E: 'kick.wav' };
  function control(initial) {
    return { value: initial, getvalueof() { return this.value; }, setvalueof(v) { this.value = v; }, message(...args) { this.messageArgs = args; } };
  }
  ['chain_text', 'chain_bars', 'E_Grid'].forEach(k => controls[k] = control(0));
  const context = {
    mgraphics: { init() {}, redraw() {} },
    include: () => {}, moire_home: () => '/instrument/',
    moire_sample_key: p => String(p).replace(/^.*?(?=media\/samples\/)/, ''),
    Buffer: function (name) { this.length = () => bufferLengths[name] || 0; },
    patcher: { filepath: '/instrument/Moire.maxpat', getnamed: k => controls[k] },
    arrayfromargs: a => Array.from(a),
    Global: function () { return globals; },
    File: function () { this.isopen = true; this.foldername = '/instrument'; this.close = () => {}; },
    Dict: function () {
      this.import_json = () => { this.data = disk; };
      this.stringify = () => this.data;
      this.parse = text => { this.data = text; };
      this.export_json = () => { disk = this.data; };
    },
    outlet: (outlet, n) => recalls.push(n),
    messnamed: (...args) => samples.push(args),
    post: () => {}, messagename: 'chain'
  };
  vm.createContext(context);
  vm.runInContext(script, context, { filename: scriptPath });
  context.load();
  return { context, recalls, samples, controls, globals, bufferLengths, control, saved: () => JSON.parse(disk) };
}

{
  const i = instrument(), p = i.context;
  p.chain(1, 1, 4, 2); p.bars(1); p.chainon(1);
  for (let c = 0; c <= 64; c++) p.count(c);
  assert.deepEqual(i.recalls, [1, 1, 4, 2, 1], 'repeated entries retain their full duration and chain loops');
}
{
  const i = instrument(), p = i.context;
  p.chain(1, 4, 2); p.bars(8); p.chainon(1);
  for (let c = 0; c <= 256; c++) p.count(c % 64);
  assert.deepEqual(i.recalls, [1, 4, 2], 'four-bar voice resets do not shorten eight-bar chain entries');
}
{
  const i = instrument(), p = i.context;
  p.chain(99, 4, 98, 2); p.bars(1); p.chainon(1);
  for (let c = 7; c < 16; c++) p.count(c);
  assert.deepEqual(i.recalls, [], 'enabling midbar waits for next bar');
  for (let c = 16; c <= 48; c++) p.count(c);
  assert.deepEqual(i.recalls, [4, 2, 4], 'empty slots are skipped');
  p.chainon(0); p.count(64);
  assert.deepEqual(i.recalls, [4, 2, 4], 'chain off leaves pattern unchanged');
}
{
  const i = instrument(), p = i.context;
  p.chain(1, 1, 4, 2); p.bars(3);
  const saved = i.saved();
  assert.deepEqual(saved.chain, [1, 1, 4, 2]);
  assert.equal(saved.bars, 3);
  const reopened = instrument(saved);
  assert.deepEqual(reopened.controls.chain_text.messageArgs.slice(0, 1), ['set']);
  assert.equal(reopened.controls.chain_bars.messageArgs[1], 3);
  reopened.context.chainon(1); reopened.context.count(0);
  assert.deepEqual(reopened.recalls, [1], 'saved chain resumes from first entry after explicit enable');
}
{
  const i = instrument(), p = i.context;
  const values = { C_Length: 13, E_Start: 5, F_Start: 7, C_SampleLength: 0.4, E_SampleStart: 0.25, F_Chance: 0.7, E_Reverse: 1 };
  for (const [k, v] of Object.entries(values)) i.controls[k] = i.control(v);
  p.names(...Object.keys(values)); p.store(5);
  for (const k of Object.keys(values)) i.controls[k].value = -1;
  p.recall(5);
  for (const [k, v] of Object.entries(values)) assert.equal(i.controls[k].value, v, `${k} recalls independently`);
  assert.deepEqual(i.samples, [...'ABCDEFGH'].map(v => ['dice_sample_' + v, ({ A: 'hat.wav', E: 'kick.wav' })[v] || 0]), 'new patterns recall saved sounds and explicit empty slots');
  for (const [k, v] of Object.entries(values)) assert.equal(i.saved().slots[5][k], v, `${k} is persisted`);
}
{
  const sample = 'media/samples/Kit/kick.wav';
  const i = instrument({ slots: { 1: { sampleE: sample } } });
  i.globals.E = '/different/install/' + sample;
  i.bufferLengths.sampleE = 500;
  i.context.recall(1); i.context.recall(1);
  assert.deepEqual(i.samples, [], 'repeated chain entry preserves the loaded buffer and its tails');
  i.bufferLengths.sampleE = 0;
  i.context.recall(1);
  assert.deepEqual(i.samples, [['dice_sample_E', sample]], 'cleared sample buffer reloads even when remembered path matches');
  i.bufferLengths.sampleE = 500; i.globals.E = 'other-kick.wav';
  i.context.recall(1);
  assert.equal(i.samples.length, 2, 'different samples still load');
}
{
  const i = instrument(), p = i.context;
  i.globals.A = null;
  p.store(6);
  assert.equal(i.saved().slots[6].sampleA, 0, 'a cleared sample is stored as numeric zero');
  assert.equal(i.saved().slots[6].sampleE, 'kick.wav');
  i.globals.A = 'replacement.wav'; i.bufferLengths.sampleA = 400;
  p.recall(6);
  assert.deepEqual(i.samples.find(x => x[0] === 'dice_sample_A'), ['dice_sample_A', 0], 'empty recall uses the numeric pattr Clear route');
}
{
  const i = instrument({ slots: { 1: { E_Grid: 13 } } });
  i.context.recall(1);
  assert.deepEqual(i.samples, [], 'legacy missing sample keys still leave current samples alone');
  assert.equal(i.globals.A, 'hat.wav');
}
console.log('Pattern chain and persistence checks passed.');
