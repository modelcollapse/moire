const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const root = path.resolve(__dirname, '..');
const voices = [...'ABCDEFGH'];

function fixture() {
  const controls = {}, events = [], tasks = [], messages = [];
  let mixer, lfo;
  function control(name, value = 0) {
    return controls[name] = {
      value, writes: [], getvalueof() { return this.value; },
      message(type, value) {
        this.value = value; this.writes.push([type, value]);
        if (/_(AudioMute|Solo)$/.test(name)) mixer.changed();
        const route = /^lfo_(on|target|shape|rate|depth)(\d+)$/.exec(name);
        if (lfo && route) {
          const index = Number(route[2]) - 1;
          if (route[1] === 'target') lfo.target(index, value > 0 ? lfo.ORDER[value - 1] : 'none');
          else lfo[route[1]](index, value);
        }
      },
      setvalueof(value) { this.message('float', value); }
    };
  }
  function context(file, extra = {}) {
    const c = {
      Array, Math, isFinite,
      patcher: { getnamed: name => controls[name], filepath: root + '/Moire.maxpat' },
      post() {}, outlet() {},
      messnamed(name, command, ...args) {
        messages.push([name, command, ...args]);
        if (name === 'moire_mixer') mixer[command](...args);
        else if (name === 'moire_lfo') { if (lfo) lfo[command](...args); }
        else events.push([name, command, ...args]);
      },
      Task: function(fn, owner) {
        this.repeat = () => { this.running = true; };
        this.cancel = () => { this.running = false; };
        this.schedule = () => {};
        this.fire = () => fn.call(owner); tasks.push(this);
      },
      ...extra
    };
    vm.createContext(c);
    c.include = name => vm.runInContext(fs.readFileSync(path.join(root, name), 'utf8'), c);
    vm.runInContext(fs.readFileSync(path.join(root, file), 'utf8'), c, { filename: file });
    return c;
  }
  mixer = context('moire.mixer.js');
  for (const v of voices) {
    control(v + '_AudioMute'); control(v + '_Solo'); control(v + '_Level', -12); control(v + '_Pan', 0.2);
  }
  control('Echo_Return', 1); control('Spring_Return', 1);
  const audible = voice => events.filter(e => e[0] === 'audibility_' + voice).at(-1)?.[1];
  function attachLfo() {
    for (let i = 1; i <= 8; i++) for (const [name, value] of Object.entries({ on: 0, target: 0, shape: 0, rate: 3, depth: 0.2 })) control(`lfo_${name}${i}`, value);
    control('BPM', 111);
    lfo = context('moire.lfo.js', { jsarguments: ['moire.lfo.js', 8], arrayfromargs: args => Array.from(args) });
    return lfo;
  }
  return { mixer, controls, events, tasks, messages, context, audible, attachLfo };
}

{
  const r = fixture(); r.mixer.loadbang();
  for (const v of voices) assert.equal(r.audible(v), 1, 'neutral state leaves every voice audible');
  for (const v of voices) {
    r.controls[v + '_AudioMute'].message('int', 1); assert.equal(r.audible(v), 0);
    r.controls[v + '_AudioMute'].message('int', 0); assert.equal(r.audible(v), 1);
  }
  r.controls.B_AudioMute.message('int', 1);
  r.controls.A_Solo.message('int', 1);
  for (const v of voices) assert.equal(r.audible(v), v === 'A' ? 1 : 0);
  r.controls.C_Solo.message('int', 1);
  assert.equal(r.audible('A'), 1); assert.equal(r.audible('C'), 1, 'multiple Solo tracks combine');
  r.controls.A_AudioMute.message('int', 1); assert.equal(r.audible('A'), 0, 'Mute wins even for a Solo track');
  r.controls.A_Solo.message('int', 0); assert.equal(r.audible('C'), 1);
  r.controls.C_Solo.message('int', 0);
  for (const v of voices) assert.equal(r.audible(v), 'AB'.includes(v) ? 0 : 1, 'last Solo off restores prior mute states');
  assert.equal(r.controls.A_AudioMute.value, 1); assert.equal(r.controls.B_AudioMute.value, 1);
  for (const v of voices) {
    assert.deepEqual(r.controls[v + '_Level'].writes, [], 'audibility never changes saved fader levels');
    assert.deepEqual(r.controls[v + '_Pan'].writes, [], 'audibility never changes pan');
  }
  const count = r.events.length; r.mixer.changed(); assert.equal(r.events.length, count, 'steady readback does not flood the signal ramp');
  r.controls.H_Solo.value = 1; r.tasks[0].fire();
  assert.equal(r.audible('H'), 1); assert.equal(r.audible('G'), 0, 'silent native recall is detected by readback');
  r.mixer.notifydeleted(); assert.equal(r.tasks[0].running, false);
}

{
  const r = fixture(); r.mixer.loadbang(); r.events.length = 0;
  r.mixer.begin(); r.mixer.begin();
  r.controls.A_Solo.message('int', 1); r.controls.B_Solo.message('int', 1);
  r.mixer.end(); assert.equal(r.events.length, 0, 'nested batches do not expose partial state');
  r.controls.B_Solo.message('int', 0); r.mixer.end();
  assert.ok(r.events.every(e => e[0] !== 'audibility_A' && e[1] === 0), 'only final union is published');
  r.events.length = 0; r.mixer.begin(); r.mixer.defaults(); assert.equal(r.events.length, 0);
  r.mixer.end(); for (const v of voices) assert.equal(r.audible(v), v === 'A' ? undefined : 1);
  for (const v of voices) assert.equal(r.controls[v + '_Solo'].value, 0);
}

{
  const r = fixture(); r.mixer.loadbang();
  r.controls.H_Solo.message('int', 1); r.controls.A_AudioMute.message('int', 1);
  r.controls.Echo_Return.message('float', 0); r.controls.Spring_Return.message('float', 0.4);
  const stored = { 1: {}, 2: { A_AudioMute: 1, C_Solo: 1, Echo_Return: 0.3, Spring_Return: 0.7 } };
  const kits = r.context('moire.kits.js', {
    outlet(index, command, slot) {
      if (command !== 'recall') return;
      assert.equal(r.events.length, 0, 'legacy defaults must not publish temporary unsoloed audio');
      for (const [name, value] of Object.entries(stored[slot])) r.controls[name].message('float', value);
      assert.equal(r.events.length, 0, 'native kit recall remains inside the same batch');
    }
  });
  kits.slots = [1, 2]; r.events.length = 0; kits.choose(1);
  for (const v of voices) { assert.equal(r.controls[v + '_AudioMute'].value, 0); assert.equal(r.controls[v + '_Solo'].value, 0); }
  assert.equal(r.controls.Echo_Return.value, 1); assert.equal(r.controls.Spring_Return.value, 1, 'old kits retain the original wet level');
  r.events.length = 0; kits.choose(2);
  assert.equal(r.controls.C_Solo.value, 1); assert.equal(r.controls.A_AudioMute.value, 1);
  assert.equal(r.audible('A'), 0); assert.equal(r.audible('B'), 0); assert.equal(r.audible('C'), undefined, 'already audible Solo track needs no redundant coefficient');
  assert.equal(r.controls.Echo_Return.value, 0.3); assert.equal(r.controls.Spring_Return.value, 0.7);
  const count = r.events.length; kits.choose(0); assert.equal(r.events.length, count, 'placeholder kit choice does nothing');
}

{
  const r = fixture(); r.mixer.loadbang();
  for (const v of voices) { r.controls[v + '_AudioMute'].message('int', 1); r.controls[v + '_Solo'].message('int', 1); }
  r.controls.Echo_Return.message('float', 0.2); r.controls.Spring_Return.message('float', 0.1);
  const reset = r.context('moire.reset.js'); reset.SNAP = { A_AudioMute: 1, H_Solo: 1, Echo_Return: 0.2 };
  reset.bang();
  for (const v of voices) {
    assert.equal(r.controls[v + '_AudioMute'].value, 0); assert.equal(r.controls[v + '_Solo'].value, 0); assert.equal(r.audible(v), 1);
    assert.equal(r.controls[v + '_Level'].value, -12);
  }
  assert.equal(r.controls.Echo_Return.value, 1); assert.equal(r.controls.Spring_Return.value, 1);
  assert.equal(r.mixer.batching, 0); assert.ok(r.events.some(e => e[0] === 'moire_clear'), 'Reset keeps the common sample-clear route');
}
console.log('Independent track Mute/Solo, union/last-Solo release, kit defaults, native readback, batching and Reset passed.');

// Integrate real kit, native LFO widget handlers, and the production LFO engine.
// Recall order deliberately puts On before its new target value, reproducing
// native pattr orders where an early capture would otherwise retain stale data.
{
  const r = fixture(), lfo = r.attachLfo();
  const order = Array.from(lfo.ORDER), phases = [];
  for (let i = 0; i < 8; i++) { lfo.L[i].phase = (i + 1) / 10; phases.push(lfo.L[i].phase); }
  const ui = (name, value) => r.controls[name].message('float', value);
  const targetIndex = name => lfo.ORDER.indexOf(name) + 1;
  const kits = r.context('moire.kits.js', {
    outlet(index, command, slot) {
      if (command !== 'recall') return;
      if (slot === 1) {
        // A legacy kit knows no FX return field, but recalls native LFO Off.
        ui('lfo_on1', 0); ui('lfo_target1', targetIndex('A_Pan'));
      } else if (slot === 2) {
        ui('lfo_on1', 1); ui('lfo_target1', targetIndex('Echo_Return')); ui('Echo_Return', 0.74);
      } else if (slot === 3) {
        ui('lfo_on1', 1); ui('lfo_target1', targetIndex('A_Pan')); ui('A_Pan', -0.61);
      } else {
        ui('A_Pan', 0.73); ui('lfo_on1', 1); ui('lfo_target1', targetIndex('B_Pan')); ui('B_Pan', -0.24);
      }
    }
  });
  kits.slots = [1, 2, 3, 4];
  ui('Echo_Return', 0.22); ui('lfo_target1', targetIndex('Echo_Return')); ui('lfo_on1', 1);
  r.controls.Echo_Return.value = 0.57; // the current modulated output differs from its captured centre
  kits.choose(1); lfo.sync();
  assert.equal(r.controls.Echo_Return.value, 1, 'old FX route must release before the legacy neutral return is applied');
  assert.equal(lfo.L[0].on, 0); assert.equal(lfo.L[0].base, null);
  ui('Echo_Return', 0.33); ui('lfo_target1', targetIndex('Echo_Return')); ui('lfo_on1', 1);
  kits.choose(2);
  assert.equal(lfo.L[0].on, 1); assert.equal(lfo.L[0].base, 0.74, 'same active target captures the final new kit value, not its earlier neutral default');
  ui('lfo_on1', 0); assert.equal(r.controls.Echo_Return.value, 0.74);
  ui('A_Pan', 0.19); ui('lfo_target1', targetIndex('A_Pan')); ui('lfo_on1', 1);
  r.controls.A_Pan.value = 0.45;
  kits.choose(3); assert.equal(lfo.L[0].base, -0.61, 'the same fix applies to original voice targets');
  ui('lfo_on1', 0); assert.equal(r.controls.A_Pan.value, -0.61);
  ui('lfo_on1', 1); kits.choose(4);
  assert.equal(r.controls.A_Pan.value, 0.73, 'retargeting during recall must not overwrite a sound control already recalled');
  assert.equal(lfo.L[0].base, -0.24); ui('lfo_on1', 0); assert.equal(r.controls.B_Pan.value, -0.24);
  assert.deepEqual(Array.from(lfo.ORDER), order, 'preset boundaries never alter target menu order');
  assert.deepEqual(Array.from(lfo.L, route => route.phase), phases, 'preset boundaries preserve all oscillator phases');
  assert.equal(lfo.PRESET_PREPARING, 0); assert.equal(r.mixer.batching, 0);
}

{
  const r = fixture(), lfo = r.attachLfo();
  const ui = (name, value) => r.controls[name].message('float', value);
  ui('Echo_Return', 0.21); ui('lfo_target1', lfo.ORDER.indexOf('Echo_Return') + 1); ui('lfo_on1', 1);
  ui('A_Pan', 0.42); ui('lfo_target2', lfo.ORDER.indexOf('A_Pan') + 1); ui('lfo_on2', 1);
  lfo.L[0].phase = 0.37;
  const reset = r.context('moire.reset.js');
  reset.SNAP = { Echo_Return: 0.21, lfo_on1: 1, lfo_on2: 1, A_Pan: 0.42 };
  reset.bang(); lfo.sync();
  assert.equal(r.controls.Echo_Return.value, 1, 'Reset return must survive the later automatic LFO sync');
  assert.equal(r.controls.A_Pan.value, 0);
  for (let i = 0; i < 8; i++) {
    assert.equal(r.controls[`lfo_on${i + 1}`].value, 0, 'Reset leaves every native LFO switch off');
    assert.equal(lfo.L[i].on, 0); assert.equal(lfo.L[i].base, null);
  }
  assert.equal(lfo.L[0].phase, 0.37); assert.equal(lfo.PRESET_PREPARING, 0); assert.equal(r.mixer.batching, 0);
}
console.log('Active FX/voice LFO kit boundaries, arbitrary recall order, new-base restore and Reset neutral defaults passed.');
