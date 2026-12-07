const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const test = require('node:test');

const root = path.resolve(__dirname, '..');
const nameScript = fs.readFileSync(path.join(root, 'moire.name.js'), 'utf8');
const trimScript = fs.readFileSync(path.join(root, 'moire.trim.js'), 'utf8');

function instrument({ autoComplete = true } = {}) {
  let now = 0, serial = 0;
  const tasks = [], events = [], messages = [];
  const globals = { moire_samples: { A: 'old.wav' }, moire_sample_pending: { A: 0 } };
  const buffer = { frames: 96000, channels: 2, zeroed: false, path: 'old.wav' };
  const files = {
    '/instrument/mono.wav': { frames: 4800, channels: 1 },
    '/instrument/stereo.wav': { frames: 9600, channels: 2 },
    '/instrument/media/samples/Kit/late.wav': { frames: 14400, channels: 2 }
  };
  function Task(fn, owner) {
    this.fn = fn; this.owner = owner; this.due = null; this.id = serial++;
    this.schedule = ms => { this.due = now + ms; };
    this.cancel = () => { this.due = null; };
    this.force = () => this.fn.call(this.owner); // Simulate an already-queued stale callback.
    tasks.push(this);
  }
  function Buffer(name) {
    assert.equal(name, 'sampleA');
    this.length = () => buffer.frames / 48;
    this.framecount = () => buffer.frames;
    this.channelcount = () => buffer.channels;
  }
  function Global(name) { return globals[name] || (globals[name] = {}); }
  let context;
  const runtime = {
    jsarguments: ['moire.name.js', 'A'], include() {}, Task, Buffer, Global,
    arrayfromargs: args => Array.from(args), post() {},
    patcher: { filepath: '/instrument/Moire.maxpat', getnamed() { throw new Error('Clear must not edit voice parameters'); } },
    moire_sample_key: p => p.includes('media/samples/') ? p.slice(p.indexOf('media/samples/')) : p,
    moire_sample_path: p => p.startsWith('/') ? p : '/instrument/' + p,
    messnamed: (...args) => messages.push({ at: now, args }),
    outlet: (...args) => {
      events.push({ at: now, args });
      if (args[0] !== 1) return;
      if (args[1] === 'clear') buffer.zeroed = true;
      if (args[1] === 'sizeinsamps') buffer.frames = args[2];
      if (args[1] === 'replace') {
        const file = files[args[2]];
        if (file) { Object.assign(buffer, file, { path: args[2], zeroed: false }); if (autoComplete) context.loaded(); }
      }
    }
  };
  function newName() {
    const next = vm.createContext({ ...runtime });
    vm.runInContext(nameScript, next, { filename: 'moire.name.js' });
    return next;
  }
  context = newName();
  function advance(ms) {
    const end = now + ms;
    for (;;) {
      const next = tasks.filter(t => t.due !== null && t.due <= end).sort((a,b) => a.due - b.due || a.id - b.id)[0];
      if (!next) break;
      now = next.due; next.due = null; next.fn.call(next.owner);
    }
    now = end;
  }
  const trimMessages = [], trimHits = [], trimControls = {};
  const trim = vm.createContext({
    Buffer, Global, Task, Date: { now: () => now }, patcher: { getnamed: n => Object.hasOwn(trimControls, n) ? { getvalueof: () => trimControls[n] } : null },
    messnamed: (...args) => trimMessages.push(args), outlet: (...args) => trimHits.push(args)
  });
  vm.runInContext(trimScript, trim, { filename: 'moire.trim.js' });
  function select(file) { context.messagename = 'symbol'; context.anything(file); }
  return { context, trim, select, advance, tasks, events, messages, globals, buffer, trimMessages, trimHits, trimControls, newName,
    commands: () => events.filter(e => e.args[0] === 1),
    channels: () => events.filter(e => e.args[0] === 2).map(e => e.args[1]) };
}

test('numeric empty from sample pattr stops voices immediately and clears only after the fade', () => {
  const i = instrument();
  i.context.msg_int(0);
  assert.equal(i.globals.moire_samples.A, null);
  assert.equal(i.globals.moire_sample_pending.A, 1);
  assert.deepEqual(i.messages, [{ at: 0, args: ['vclear_A', 'bang'] }]);
  assert.deepEqual(i.events[0].args, [0, 'text', 'choose…']);
  assert.deepEqual(i.channels(), [1]);
  assert.deepEqual(i.commands(), []);
  i.trim.hit('A'); assert.deepEqual(i.trimHits, [], 'old positive frame count cannot dispatch a new note during Clear');
  i.advance(19); assert.equal(i.buffer.frames, 96000);
  i.advance(1);
  assert.deepEqual(i.commands().map(e => e.args), [[1, 'clear'], [1, 'sizeinsamps', 0]]);
  assert.equal(i.buffer.frames, 0);
  assert.equal(i.globals.moire_sample_pending.A, 0);
  i.trim.hit('A'); assert.deepEqual(i.trimHits, [], 'empty native memory does not dispatch a note');
});

test('replacement preserves its desired saved path while waiting and fades before changing memory', () => {
  const i = instrument();
  i.select('media/samples/Kit/late.wav');
  assert.equal(i.globals.moire_samples.A, 'media/samples/Kit/late.wav');
  assert.equal(i.globals.moire_sample_pending.A, 1);
  assert.deepEqual(i.commands(), []);
  i.trim.hit('A'); assert.equal(i.trimHits.length, 0);
  i.advance(20);
  assert.deepEqual(i.commands().map(e => e.args), [[1, 'clear'], [1, 'sizeinsamps', 0], [1, 'replace', '/instrument/media/samples/Kit/late.wav']]);
  assert.equal(i.globals.moire_sample_pending.A, 0);
  assert.equal(i.buffer.frames, 14400);
  assert.deepEqual(i.channels(), [2]);
  assert.deepEqual(i.trimHits, [[0, 'A']], 'the original queued boundary hit enters the existing trim route once ready');
});

test('a Clear followed immediately by a load cannot erase the new sample', () => {
  const i = instrument();
  i.context.msg_int(0); const staleClear = i.tasks[0];
  i.advance(5); i.select('stereo.wav'); i.advance(20);
  assert.equal(i.buffer.path, '/instrument/stereo.wav');
  const commands = i.commands().length;
  staleClear.force(); i.advance(1000);
  assert.equal(i.commands().length, commands);
  assert.equal(i.buffer.frames, 9600);
  assert.equal(i.globals.moire_samples.A, 'stereo.wav');
});

test('a load followed by Clear cannot replace or relabel the cleared voice later', () => {
  const i = instrument();
  i.select('stereo.wav'); const staleLoad = i.tasks[0];
  i.context.msg_int(0); i.advance(20); staleLoad.force(); i.context.loaded(); i.advance(1000);
  assert.equal(i.globals.moire_samples.A, null);
  assert.equal(i.buffer.frames, 0);
  assert.equal(i.commands().some(e => e.args[1] === 'replace'), false);
  assert.deepEqual(i.channels(), [1]);
  assert.deepEqual(i.events.filter(e => e.args[0] === 0).at(-1).args, [0, 'text', 'choose…']);
});

test('superseded load and channel checks are guarded even if already queued', () => {
  const i = instrument();
  i.select('stereo.wav'); i.advance(20);
  const oldChecks = i.tasks.slice(1);
  i.select('mono.wav'); i.advance(20);
  const count = i.channels().length;
  for (const t of oldChecks) t.force();
  assert.equal(i.channels().length, count, 'old metadata callback cannot publish for the new selection');
  i.advance(1000);
  assert.equal(i.buffer.path, '/instrument/mono.wav');
  assert.equal(i.globals.moire_samples.A, 'mono.wav');
  assert.equal(i.channels().at(-1), 1);
});

test('Clear cancels pending metadata and ignores late native completion', () => {
  const i = instrument();
  i.select('stereo.wav'); i.advance(20); const checks = i.tasks.slice(1);
  i.context.msg_int(0); const count = i.channels().length;
  for (const t of checks) t.force();
  i.context.loaded(); i.advance(1000);
  assert.equal(i.channels().length, count);
  assert.equal(i.globals.moire_samples.A, null);
  assert.equal(i.buffer.frames, 0);
});

test('float zero from recalled data uses the same complete empty transition', () => {
  const i = instrument();
  i.context.msg_float(0); i.advance(20);
  assert.equal(i.globals.moire_samples.A, null);
  assert.equal(i.buffer.frames, 0);
  assert.deepEqual(i.messages[0].args, ['vclear_A', 'bang']);
  i.context.msg_int(9); i.context.msg_float(0.5);
  assert.equal(i.messages.length, 1, 'non-empty numeric messages are ignored');
});

test('a missing replacement cannot keep playing the preceding sample', () => {
  const i = instrument();
  i.select('missing.wav'); i.advance(1000); i.context.loaded();
  assert.equal(i.buffer.frames, 0);
  assert.equal(i.globals.moire_sample_pending.A, 0, 'failed reads stop being pending after the final bounded metadata check');
  i.trim.hit('A'); assert.deepEqual(i.trimHits, []);
});

test('deletion cancels all work and stale callbacks cannot change shared sample memory', () => {
  const i = instrument();
  i.select('stereo.wav'); i.context.notifydeleted();
  const events = i.events.length;
  for (const t of i.tasks) t.force(); i.advance(1000);
  assert.equal(i.events.length, events);
  assert.equal(i.globals.moire_sample_pending.A, 0);
});

test('a changed-pattern boundary hit is queued once and latches its original trim and pitch', () => {
  const i = instrument();
  Object.assign(i.trimControls, { A_SampleStart: 0.2, A_SampleLength: 0.3, A_Reverse: 1, A_Pitch: 12 });
  i.select('stereo.wav');
  i.trim.hit('A'); i.trim.hit('A'); i.trim.hit('A');
  assert.deepEqual(i.trimHits, [], 'the previous sample never receives the new pattern hit');
  Object.assign(i.trimControls, { A_SampleStart: 0, A_SampleLength: 1, A_Reverse: 0, A_Pitch: 0 });
  i.advance(20);
  assert.deepEqual(i.trimHits, [[0, 'A']], 'multiple pending hits coalesce to one eligible boundary hit');
  const position = i.trimMessages.find(m => m[0] === 'vpos_A')[1];
  assert.ok(Math.abs(position - (100 - 1 / 48)) < 1e-9);
  assert.deepEqual(i.trimMessages.find(m => m[0] === 'vrate_A'), ['vrate_A', -2]);
  assert.deepEqual(i.trimMessages.find(m => m[0] === 'vtime_A'), ['vtime_A', 30]);
  i.advance(1000); assert.equal(i.trimHits.length, 1, 'completion and delayed metadata checks cannot retrigger the note');
});

test('Clear and replacement epochs invalidate queued hits instead of creating ghost notes', () => {
  const i = instrument();
  i.select('stereo.wav'); i.trim.hit('A');
  const oldEpoch = i.globals.moire_sample_pending.A_epoch;
  i.context.msg_int(0); i.select('mono.wav');
  assert.ok(i.globals.moire_sample_pending.A_epoch > oldEpoch);
  i.advance(1000); assert.deepEqual(i.trimHits, [], 'a pre-Clear hit cannot fire into a later loaded sample');
  i.trim.hit('A'); assert.deepEqual(i.trimHits, [[0, 'A']], 'a fresh hit remains normal after the new load');
});

test('failed loads and deletion bound the on-demand pending-hit task', () => {
  const i = instrument();
  i.select('missing.wav'); i.trim.hit('A'); i.advance(1600);
  assert.deepEqual(i.trimHits, []);
  assert.equal(i.tasks.filter(t => t.due !== null).length, 0, 'no retry polling remains after the bounded wait');
  i.trim.hit('A'); assert.equal(i.tasks.filter(t => t.due !== null).length, 0, 'repeated clock hits on a failed empty file do not restart retry polling');
  i.select('stereo.wav'); i.trim.hit('A'); i.trim.notifydeleted(); i.advance(1000);
  assert.deepEqual(i.trimHits, [], 'deleting trim cancels its pending note');
});

test('pattern empty and pending-path roundtrips use the authoritative numeric pattr transition', () => {
  const i = instrument();
  const files={'/instrument/moire.patterns.json':JSON.stringify({slots:{}})};
  const disk=()=>JSON.parse(files['/instrument/moire.patterns.json']);
  const p = vm.createContext({
    mgraphics: { init() {}, redraw() {} }, include() {},
    moire_home: () => '/instrument/', moire_sample_key: x => String(x),
    patcher: { getnamed: () => null }, arrayfromargs: args => Array.from(args),
    Global: function(name) { return i.globals[name] || (i.globals[name] = {}); },
    Buffer: function() { this.length = () => i.buffer.frames / 48; },
    File: function(name,mode='read',typelist) {
      const allowed=typelist===undefined?null:(Array.isArray(typelist)?typelist:[typelist]);
      this.position=0;this.isopen=(mode==='write'||Object.hasOwn(files,name))&&(!allowed||allowed.includes(name.endsWith('.json')?'JSON':'TEXT'));
      if(this.isopen&&mode==='write'&&!Object.hasOwn(files,name))files[name]='';
      Object.defineProperty(this,'eof',{get:()=>Buffer.byteLength(String(files[name]||'')),set:n=>{files[name]=Buffer.from(files[name]).subarray(0,n).toString('utf8');}});
      this.readstring=()=>{throw Error('Unsafe native text chunk read');};
      this.readbytes=n=>{const b=Buffer.from(files[name]).subarray(this.position,this.position+n);this.position+=b.length;return Array.from(b);};
      this.writestring=s=>{files[name]=Buffer.from(files[name]).subarray(0,this.position).toString('utf8')+s;this.position+=Buffer.byteLength(s);};
      this.close=()=>{};
    },
    messnamed(name, v) {
      if (name !== 'dice_sample_A') return;
      if (typeof v === 'number') i.context.msg_int(v); else i.select(v);
    },
    outlet() {}
  });
  vm.runInContext(fs.readFileSync(path.join(root, 'moire.patterns.js'), 'utf8'), p, { filename: 'moire.patterns.js' });
  p.load();i.context.msg_int(0); p.store(3);
  assert.equal(disk().slots[3].sampleA, 0);
  i.select('stereo.wav'); p.store(4);
  assert.equal(disk().slots[4].sampleA, 'stereo.wav', 'store during replacement retains the desired new path');
  p.recall(3); i.advance(20);
  assert.equal(i.globals.moire_samples.A, null);
  assert.equal(i.buffer.frames, 0, 'empty pattern cannot retain the previous sample data');
  p.recall(4); i.trim.hit('A'); i.advance(20);
  assert.equal(i.globals.moire_samples.A, 'stereo.wav');
  assert.equal(i.buffer.frames, 9600);
  assert.deepEqual(i.trimHits, [[0, 'A']], 'recalled changed file keeps its first boundary hit');
});

test('normal document close releases only its owned sample cache and invalidates queued notes', () => {
  const i = instrument();
  i.select('stereo.wav'); i.trim.hit('A');
  const epoch = i.globals.moire_sample_pending.A_epoch;
  i.context.notifydeleted();
  assert.equal(i.globals.moire_samples.A, null);
  assert.equal(i.globals.moire_sample_pending.A, 0);
  assert.ok(i.globals.moire_sample_pending.A_epoch > epoch);
  i.advance(1000); assert.deepEqual(i.trimHits, [], 'a document-close boundary cannot play its queued note');
});

test('a newer load claims a unique epoch and late old deletion cannot unblock or clear it', () => {
  const i = instrument({ autoComplete: false });
  i.select('stereo.wav');
  const next = i.newName();
  i.select('mono.wav'); // The older owner advances after the new interpreter was created.
  const oldEpoch = i.globals.moire_sample_pending.A_epoch;
  next.messagename = 'symbol'; next.anything('stereo.wav');
  assert.ok(i.globals.moire_sample_pending.A_epoch > oldEpoch, 'the new owner uses the latest shared epoch, not its stale initial counter');
  i.context.notifydeleted();
  assert.equal(i.globals.moire_samples.A, 'stereo.wav');
  assert.equal(i.globals.moire_sample_pending.A, 1);
  i.advance(20); next.loaded();
  assert.equal(i.buffer.path, '/instrument/stereo.wav');
  assert.equal(i.globals.moire_sample_pending.A, 0);
  next.notifydeleted(); assert.equal(i.globals.moire_samples.A, null);
});

test('an older live interpreter cannot apply delayed buffer or metadata changes after handoff', () => {
  const i = instrument({ autoComplete: false });
  i.select('stereo.wav'); const oldChange = i.tasks[0];
  const next = i.newName(); next.messagename = 'symbol'; next.anything('mono.wav');
  i.advance(20); next.loaded();
  const commands = i.commands().length, channels = i.channels().length;
  oldChange.force(); i.context.loaded();
  assert.equal(i.commands().length, commands);
  assert.equal(i.channels().length, channels);
  assert.equal(i.buffer.path, '/instrument/mono.wav');
  assert.equal(i.globals.moire_samples.A, 'mono.wav');
  i.context.notifydeleted(); assert.equal(i.globals.moire_samples.A, 'mono.wav');
});
