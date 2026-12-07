const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const path = require('node:path');
const root = path.resolve(__dirname, '..');
function runtime(file, extras = {}) {
  const controls = {}, events = [];
  const context = {
    Array, Math: Object.create(Math),
    patcher: { filepath: root + '/Moire.maxpat', getnamed: k => controls[k] },
    messnamed: (...args) => events.push(['send', ...args]),
    outlet: (...args) => events.push(['out', ...args]),
    moire_home: () => root + '/',
    post() {}, ...extras
  };
  context.Math.random = () => 0.8;
  vm.createContext(context);
  context.include = filename => {
    if (filename !== 'moire.paths.js') vm.runInContext(fs.readFileSync(path.join(root, filename), 'utf8'), context, { filename });
  };
  vm.runInContext(fs.readFileSync(path.join(root, file), 'utf8'), context, { filename: file });
  function control(k, value) {
    controls[k] = { value, writes: [], getvalueof() { return this.value; }, message(type, v) { this.value = v; this.writes.push([type, v]); } };
    return controls[k];
  }
  return { c: context, controls, events, control };
}
function close(a, b) { assert.ok(Math.abs(a - b) < 1e-8, `${a} != ${b}`); }
function lastSend(r, name) { return r.events.filter(e => e[0] === 'send' && e[1] === name).at(-1)?.[2]; }

{
  const buffers = Object.fromEntries([..."ABCDEFGH"].map(v => ['sample' + v, { length: 1000, frames: 48000 }]));
  const r = runtime('moire.trim.js', { Buffer: function (name) { const b = buffers[name]; this.length = () => b.length; this.framecount = () => b.frames; } });
  for (const v of 'ABCDEFGH') {
    r.control(v + '_SampleStart', 0.25); r.control(v + '_SampleLength', 0.5); r.control(v + '_Pitch', 12); r.control(v + '_Reverse', 1);
  }
  // Legacy rhythm fields must never be read as sample positions or durations.
  r.control('E_Start', 31); r.control('F_Start', 27); r.control('C_Length', 32);
  for (const v of 'ABCDEFGH') {
    r.events.length = 0; r.c.hit(v);
    assert.deepEqual(r.events.map(e => e.slice(0, 2)), [['send', 'vpos_' + v], ['send', 'vrate_' + v], ['send', 'vtime_' + v], ['out', 0], ['send', 'played_' + v]]);
    close(lastSend(r, 'vpos_' + v), 750 - 1000 / 48000);
    close(lastSend(r, 'vrate_' + v), -2);
    close(lastSend(r, 'vtime_' + v), 250);
    assert.equal(r.events[3][2], v, 'dispatch follows all parameter latches');
  }
  r.events.length = 0; r.controls.A_SampleStart.value = -10; r.controls.A_SampleLength.value = 8; r.controls.A_Pitch.value = -99; r.controls.A_Reverse.value = 0;
  assert.deepEqual(r.events, [], 'changing controls does not alter notes already playing');
  r.c.hit('A'); close(lastSend(r, 'vpos_A'), 0); close(lastSend(r, 'vrate_A'), 0.5); close(lastSend(r, 'vtime_A'), 2000);
  r.events.length = 0; r.controls.A_SampleStart.value = 0.9; r.controls.A_SampleLength.value = 0.8; r.c.hit('A'); close(lastSend(r, 'vtime_A'), 200);
  r.events.length = 0; r.controls.A_SampleStart.value = 1; r.c.hit('A'); assert.equal(r.events.length, 0, 'no span remains at end of buffer');
  r.controls.A_SampleStart.value = 0; buffers.sampleA.length = 0; r.c.hit('A'); assert.equal(r.events.length, 0, 'empty buffer does not dispatch');
  buffers.sampleA.length = 1000; buffers.sampleA.frames = 0; r.c.hit('A'); assert.equal(r.events.length, 0, 'unknown frame count does not dispatch');
  r.c.hit('Z'); assert.equal(r.events.length, 0, 'invalid voice does not dispatch');
  assert.equal(r.controls.E_Start.value, 31); assert.equal(r.controls.F_Start.value, 27); assert.equal(r.controls.C_Length.value, 32);
  assert.equal(typeof r.c.Task, 'undefined', 'trim creates no polling task');
}
{
  const r = runtime('moire.performance.js');
  for (const v of 'ABCDEFGH') { r.control(v + '_Lock', 0); r.control(v + '_FilterType', 0); r.control(v + '_AudioMute', 0); }
  const rhythmMutes = runtime('moire.dice.mutes.js').c.MUTES;
  for (const m of rhythmMutes) r.control(m, 1);
  for (const v of 'ABCDEFGH') for (const fx of ['echo', 'spring']) {
    r.c.hold(v, fx, 1); assert.equal(lastSend(r, `throw_${fx}_${v}`), 1);
    r.c.hold(v, fx, 0); assert.equal(lastSend(r, `throw_${fx}_${v}`), 0);
  }
  r.c.mode(1); r.c.hold('A', 'echo', 1); r.c.button('A', 127); r.c.hold('A', 'echo', 0);
  assert.equal(lastSend(r, 'throw_echo_A'), 1, 'MIDI keeps send open after UI release');
  r.c.shift(1); r.c.button('A', 0); assert.equal(lastSend(r, 'throw_echo_A'), 0, 'release still clears original effect after encoder changes');
  r.c.shift(0); r.c.button('A', 127); r.c.hold('A', 'echo', 1); r.c.button('A', 0);
  assert.equal(lastSend(r, 'throw_echo_A'), 1, 'UI keeps send open after MIDI release');
  r.c.mode(2); assert.equal(lastSend(r, 'throw_echo_A'), 0, 'mode change clears held UI/MIDI sends');
  r.c.button('A', 1); assert.equal(lastSend(r, 'throw_spring_A'), 1);
  r.c.transport(0); assert.equal(lastSend(r, 'throw_spring_A'), 0, 'stop clears held sends'); assert.equal(r.c.SHIFT, 0);
  r.c.mode(3);
  for (const v of 'ABCDEFGH') {
    r.c.button(v, 127); assert.equal(r.controls[v + '_Lock'].value, 1);
    r.c.button(v, 100); r.c.button(v, 1); assert.equal(r.controls[v + '_Lock'].writes.length, 1, 'repeat nonzero values are debounced');
    r.c.button(v, 0); r.c.button(v, 127); assert.equal(r.controls[v + '_Lock'].value, 0); r.c.button(v, 0);
  }
  r.c.shift(1); r.c.button('A', 127); r.c.button('A', 127); assert.equal(r.controls.A_FilterType.value, 1); assert.equal(r.controls.A_Lock.value, 0);
  r.c.button('A', 0); r.c.button('A', 127); assert.equal(r.controls.A_FilterType.value, 2); r.c.button('A', 0);
  r.c.shift(0); r.c.mode(0);
  for (const v of 'ABCDEFGH') {
    r.c.button(v, 127); r.c.button(v, 127);
    assert.equal(r.controls[v + '_AudioMute'].value, 1, 'mode 0 mutes the entire track');
    assert.equal(r.controls[v + '_AudioMute'].writes.length, 1, 'held MIDI buttons do not toggle repeatedly');
    r.c.button(v, 0); r.c.button(v, 127); r.c.button(v, 0);
    assert.equal(r.controls[v + '_AudioMute'].value, 0);
  }
  for (const name of rhythmMutes) { assert.equal(r.controls[name].value, 1); assert.equal(r.controls[name].writes.length, 0, 'audio mute leaves every rhythm lane unchanged'); }
  r.c.hold('H', 'spring', 1); r.c.notifydeleted(); assert.equal(lastSend(r, 'throw_spring_H'), 0, 'closing patch clears holds');
}
{
  const kits = { pattrstorage: { slots: { 1: { data: Object.fromEntries([..."ABCDEFGH"].map(v => ['sample' + v, ['new-' + v + '.wav']])) } } } };
  for (const lockedVoice of 'ABCDEFGH') {
    const r = runtime('moire.dice.js', {
      Dict: function () { this.import_json = () => {}; this.stringify = () => JSON.stringify(kits); },
      Global: function () { return Object.fromEntries([..."ABCDEFGH"].map(v => [v, 'old-' + v + '.wav'])); }
    });
    for (const name of Object.keys(r.c.R)) r.control(name, -123);
    for (const v of 'ABCDEFGH') { r.control(v + '_Lock', v === lockedVoice ? 1 : 0); for (let n = 1; n <= 32; n++) r.control(v + String(n).padStart(2, '0'), n % 2); }
    for (const mute of r.c.MUTES) r.control(mute, 0);
    const ownNames = Object.keys(r.controls).filter(n => r.c.owner(n) === lockedVoice || n.startsWith(lockedVoice) && /^[A-H]\d\d$/.test(n));
    const before = Object.fromEntries(ownNames.map(n => [n, r.controls[n].value]));
    r.c.bang();
    for (const name of ownNames) { assert.equal(r.controls[name].value, before[name], `${lockedVoice} lock preserves ${name}`); assert.equal(r.controls[name].writes.length, 0); }
    assert.equal(r.events.filter(e => e[1] === 'dice_sample_' + lockedVoice).length, 0, `${lockedVoice} sample remains locked`);
    assert.equal(r.events.filter(e => e[0] === 'send').length, 7, 'unlocked voices still get sounds');
    assert.equal(r.controls.BPM.writes.length, 1, 'global tempo still rolls');
    r.events.length = 0; r.c.voice(lockedVoice); assert.equal(r.events.length, 0, 'small die respects lock');
    const unlocked = lockedVoice === 'A' ? 'B' : 'A'; r.c.voice(unlocked);
    assert.equal(r.events.length, 1); assert.equal(r.events[0][1], 'dice_sample_' + unlocked);
  }
}
console.log('Trim, momentary throws, MIDI modes, and all voice locks passed.');
