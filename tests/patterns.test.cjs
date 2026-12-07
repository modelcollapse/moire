const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const path = require('node:path');

const scriptPath = path.resolve(__dirname, '../moire.patterns.js');
const script = fs.readFileSync(scriptPath, 'utf8');
const defaults = { slots: { 1: { E_Grid: 16 }, 2: { E_Grid: 32 }, 4: { E_Grid: 8 } } };
function instrument(saved = defaults) {
  const primary='/instrument/moire.patterns.json', recovery='/instrument/moire.patterns.recovery.json';
  const files = { [primary]: JSON.stringify(saved) }, faults = {};
  let writeCount=0;
  const recalls = [], samples = [], controls = {}, bufferLengths = {};
  const globals = { A: 'hat.wav', E: 'kick.wav' };
  function control(initial) {
    return { value: initial, messages:[], getvalueof() { return this.value; }, setvalueof(v) { this.value = v; }, message(...args) { this.messageArgs = args;this.messages.push(args);if(args[0]==='set')this.value=args[1]; } };
  }
  ['chain_text', 'chain_bars', 'E_Grid', 'pattern_slot', 'pattern_clear', 'pattern_undo', 'pattern_status'].forEach(k => controls[k] = control(0));
  const context = {
    mgraphics: { init() {}, redraw() {} },
    include: () => {}, moire_home: () => '/instrument/',
    moire_sample_key: p => String(p).replace(/^.*?(?=media\/samples\/)/, ''),
    Buffer: function (name) { this.length = () => bufferLengths[name] || 0; },
    patcher: { filepath: '/instrument/Moire.maxpat', getnamed: k => controls[k] },
    arrayfromargs: a => Array.from(a),
    Global: function () { return globals; },
    File: function (name, mode='read', typelist) {
      this.position=0;this.foldername='/instrument';
      const allowed=typelist===undefined?null:(Array.isArray(typelist)?typelist:[typelist]);
      const nativeType=name.endsWith('.json')?'JSON':'TEXT';
      this.isopen=(mode==='write'?!(name===recovery&&faults.backupOpen):Object.hasOwn(files,name))&&(!allowed||allowed.includes(nativeType));
      if(mode==='write'&&name===primary&&faults.exportMode==='throw')throw Error('open failed');
      if(this.isopen&&mode==='write'&&!Object.hasOwn(files,name))files[name]='';
      Object.defineProperty(this,'eof',{get:()=>Buffer.isBuffer(files[name])?files[name].length:Buffer.byteLength(String(files[name]||'')),set:n=>{if(!(name===primary&&faults.exportMode==='silent'))files[name]=Buffer.from(String(files[name]||'')).subarray(0,n).toString('utf8');}});
      this.readstring=()=>{throw Error('Native JSON text chunk reads may split UTF-8; use readbytes');};
      this.readbytes=count=>{if(faults.readStall)return [];const bytes=Buffer.isBuffer(files[name])?files[name]:Buffer.from(files[name],'utf8');const part=Array.from(bytes.subarray(this.position,this.position+count));this.position+=part.length;return part;};
      this.writestring=text=>{if(name===recovery&&faults.backupWrite)throw Error('disk full');writeCount++;if(name===primary&&faults.exportMode==='silent')return;if(name===primary&&faults.exportMode==='partial'){files[name]='{';this.position++;throw Error('disk full after partial write');}files[name]=Buffer.from(files[name]).subarray(0,this.position).toString('utf8')+text;this.position+=Buffer.byteLength(text);};
      this.close=()=>{};
    },
    Dict: function () {
      this.import_json = name => { this.data = files[name]; };
      this.stringify = () => this.data;
      this.parse = text => { this.data = text; };
      this.export_json = name => { writeCount++; if(faults.exportMode==='throw')throw Error('export failed');if(faults.exportMode==='silent')return;files[name]=faults.exportMode==='partial'?'{':this.data; };
    },
    outlet: (outlet, n) => recalls.push(n),
    messnamed: (...args) => samples.push(args),
    post: () => {}, messagename: 'chain'
  };
  vm.createContext(context);
  vm.runInContext(script, context, { filename: scriptPath });
  context.load();
  return { context, recalls, samples, controls, globals, bufferLengths, control, files, faults, primary, recovery, writes:()=>writeCount, saved: () => JSON.parse(files[primary]) };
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
// Clear targets an explicit edit selection, independently of chain playback.
{
  const i=instrument(),p=i.context;
  const writes=i.writes();p.erase();p.undoclear();
  assert.equal(p.selected,0);assert.equal(i.writes(),writes,'disabled startup actions write nothing');
  assert.ok(i.controls.pattern_clear.messages.some(a=>a[0]==='ignoreclick'&&a[1]===1));
  p.select(4);p.chain(1,2,4);p.chainon(1);p.count(0);
  assert.equal(p.cur,1);assert.equal(p.selected,4,'automatic recall does not move edit target');
  const before={live:i.controls.E_Grid.value,recalls:i.recalls.slice(),samples:i.samples.slice(),chain:Array.from(p.CHAIN),bars:p.BARS,ticks:p.CHTICKS,index:p.CI,textWrites:i.controls.chain_text.messages.length,barWrites:i.controls.chain_bars.messages.length};
  p.erase();
  assert.equal(p.cur,1);assert.equal(p.selected,4);assert.ok(!p.P[4]);
  assert.equal(i.controls.E_Grid.value,before.live);assert.deepEqual(i.recalls,before.recalls);assert.deepEqual(i.samples,before.samples);
  assert.deepEqual(Array.from(p.CHAIN),before.chain);assert.equal(p.BARS,before.bars);assert.equal(p.CHTICKS,before.ticks);assert.equal(p.CI,before.index);
  assert.deepEqual(i.saved().chain,[1,2,4],'clearing leaves chain order intact');
  p.undoclear();assert.equal(p.P[4].E_Grid,8);assert.equal(i.controls.E_Grid.value,before.live);assert.deepEqual(i.recalls,before.recalls);assert.equal(i.controls.chain_text.messages.length,before.textWrites);assert.equal(i.controls.chain_bars.messages.length,before.barWrites,'Clear/Undo never sends to native chain controls');
}
{
  const exact={E_Grid:23,precise:Math.PI,nearZero:1e-23,sampleA:0,sampleB:'media/samples/Métronome/音.wav',custom:{nested:[0,{value:null}],bool:true}};
  const i=instrument({slots:{1:exact},chain:[1,1,2],bars:3,legacyNote:'retained'}),p=i.context;
  p.recall(1);const recalls=i.recalls.slice(),samples=i.samples.slice(),n=i.controls.E_Grid.value;
  p.erase();assert.equal(p.cur,0);assert.ok(!p.P[1]);assert.equal(i.controls.E_Grid.value,n);assert.deepEqual(i.recalls,recalls);assert.deepEqual(i.samples,samples);
  assert.deepEqual(i.saved().clearUndo,[{slot:1,pattern:exact}]);assert.equal(i.saved().legacyNote,'retained');
  const reopened=instrument(i.saved());assert.equal(reopened.context.selected,0,'relaunch requires explicit new edit selection');
  reopened.context.undoclear();assert.deepEqual(reopened.saved().slots[1],exact,'Undo survives reopening and preserves every original field');
  assert.deepEqual(reopened.samples,[],'Undo never loads or clears a live sample');assert.deepEqual(reopened.recalls,[]);
  assert.deepEqual(reopened.saved().chain,[1,1,2]);assert.equal(reopened.saved().bars,3);
}
{
  const i=instrument({slots:{1:{E_Grid:1},99:{E_Grid:99}}}),p=i.context;
  for(const n of [-1,100,NaN,Infinity,1.5]){p.select(n);p.store(n);}assert.equal(p.selected,0);
  p.select(99);assert.equal(p.selected,99);p.erase();assert.ok(!i.saved().slots[99]);
  assert.ok(i.controls.pattern_clear.messages.some(a=>a[0]==='text'&&a[1]==='Clear Pattern 99'));
  assert.ok(i.controls.pattern_undo.messages.some(a=>a[0]==='text'&&a[1]==='Undo Clear 99'));
  p.select(1);p.erase();p.undoclear();assert.ok(i.saved().slots[1]);assert.ok(!i.saved().slots[99]);p.undoclear();assert.ok(i.saved().slots[99]);
}
{
  const slots={};for(let n=1;n<=20;n++)slots[n]={E_Grid:n};const i=instrument({slots}),p=i.context;
  for(let n=1;n<=20;n++){p.select(n);p.erase();}
  assert.equal(p.UNDO.length,16,'clear history is bounded');assert.equal(i.saved().clearUndo[0].slot,5);
  for(let n=0;n<16;n++)p.undoclear();assert.equal(Object.keys(i.saved().slots).length,16);p.undoclear();assert.equal(Object.keys(i.saved().slots).length,16);
}
{
  const i=instrument(),p=i.context;p.select(1);p.erase();p.select(2);p.erase();
  i.controls.E_Grid.value=77;p.names('E_Grid'); // production names reloads persisted data, retaining history
  p.store(1);assert.equal(i.saved().slots[1].E_Grid,77);
  assert.deepEqual(i.saved().clearUndo.map(u=>u.slot),[2],'new work invalidates only stale clears of its own slot');
  p.undoclear();assert.equal(i.saved().slots[1].E_Grid,77);assert.equal(i.saved().slots[2].E_Grid,32);
}
for(const mode of ['silent','partial','throw']){
  const i=instrument(),p=i.context,original=i.saved();p.select(1);i.faults.exportMode=mode;p.erase();
  assert.equal(p.P[1].E_Grid,16,mode+': failed save restores previous in-memory slot');assert.equal(p.UNDO.length,0);
  assert.deepEqual(JSON.parse(i.files[i.recovery]),original,'verified recovery precedes every primary modification');
  assert.match(p.statusText,/Save failed/);
  if(mode==='partial'){
    const reopened=instrument();reopened.files[reopened.primary]=i.files[i.primary];reopened.files[reopened.recovery]=i.files[i.recovery];reopened.context.load();
    assert.equal(reopened.context.P[1].E_Grid,16);assert.equal(reopened.context.loadReady,true);assert.match(reopened.context.statusText,/Recovered/);
  }
}
{
  const i=instrument(),p=i.context,original=i.files[i.primary];p.select(1);i.faults.backupOpen=true;p.erase();
  assert.equal(i.files[i.primary],original,'recovery permission failure cannot modify primary');assert.ok(p.P[1]);
  i.faults.backupOpen=false;i.faults.backupWrite=true;p.erase();assert.equal(i.files[i.primary],original,'disk full while preparing recovery cannot modify primary');
}
{
  const i=instrument(),p=i.context;p.select(1);p.erase();i.faults.exportMode='silent';p.undoclear();
  assert.ok(!p.P[1]);assert.equal(p.UNDO.length,1,'failed Undo retains its recovery entry');assert.ok(!i.saved().slots[1]);
}
{
  const i=instrument(),p=i.context;p.select(1);i.files[i.primary]=JSON.stringify({slots:{1:{E_Grid:61}},chain:[2],bars:8});const external=i.files[i.primary];p.erase();
  assert.equal(i.files[i.primary],external,'stale session cannot overwrite subsequent external work');assert.equal(p.P[1].E_Grid,16);assert.match(p.statusText,/Save failed/);
}
{
  const i=instrument({slots:{1:{E_Grid:5}},clearUndo:[{slot:2,pattern:{E_Grid:6}},{slot:1,pattern:{E_Grid:9}},{slot:0,pattern:{}},{slot:4,pattern:null}]});
  i.files[i.recovery]=JSON.stringify({slots:{1:{E_Grid:99}}});i.context.load();assert.equal(i.context.P[1].E_Grid,5,'valid primary wins regardless of recovery content/timestamp');
  assert.deepEqual(Array.from(i.context.UNDO,u=>u.slot),[2],'invalid or occupied Undo targets are rejected');
  i.files[i.primary]='{';delete i.files[i.recovery];i.context.load();const n=i.writes();i.context.select(1);i.context.erase();i.context.undoclear();assert.equal(i.writes(),n,'unreadable documents keep destructive actions disabled');
}
{
  const i=instrument({slots:{1:{E_Grid:1},2:{E_Grid:2}}}),p=i.context;p.select(1);p.erase();p.chain(1,1,2);p.bars(1);p.chainon(1);
  for(let c=0;c<=16;c++)p.count(c);assert.deepEqual(i.recalls,[2,2],'chain skips all repetitions of a cleared slot');
  p.undoclear();for(let c=17;c<=32;c++)p.count(c);assert.deepEqual(i.recalls,[2,2,1],'Undo restores participation at the next normal chain boundary');
}
{
  const i=instrument(),p=i.context;p.select(1);i.faults.readStall=true;const old=i.files[i.primary];p.erase();
  assert.equal(i.files[i.primary],old);assert.ok(p.P[1],'a stalled File reader fails safely without hanging');
}
{
  const i=instrument(),p=i.context;i.files[i.primary]=' '.repeat(16*1024*1024+1);delete i.files[i.recovery];p.load();
  assert.equal(p.loadReady,false,'oversized documents cannot allocate unbounded readback memory or enable writes');
}
{
  const i=instrument({slots:{1:{E_Grid:9}},chain:[],bars:4}),p=i.context;
  const raw='{\n  "slots": {"1": {"E_Grid": 9}},\n  "chain": [], "bars": 4\n}\n';i.files[i.primary]=raw;p.load();
  const writes=i.writes();p.save();p.bars(4);p.chain();
  assert.equal(i.writes(),writes,'unchanged save, bars and chain callbacks do not back up or write');
  assert.equal(i.files[i.primary],raw,'legacy formatting remains byte-for-byte intact');assert.ok(!Object.hasOwn(i.saved(),'clearUndo'));
  i.files[i.primary]=JSON.stringify({slots:{1:{E_Grid:77}}});const external=i.files[i.primary];assert.equal(p.save(),false,'external conflict is checked even before no-op optimization');assert.equal(i.files[i.primary],external);
}
{
  const i=instrument({slots:{1:{E_Grid:9}}}),p=i.context,raw=i.files[i.primary],writes=i.writes();p.save();p.bars(4);p.chain();
  assert.equal(i.files[i.primary],raw,'missing optional default metadata stays omitted');assert.equal(i.writes(),writes);
}
{
  const i=instrument(),p=i.context;
  assert.equal(new p.File(i.primary,'read','TEXT').isopen,false,'native JSON file type is rejected by a TEXT opening filter');
  assert.equal(new p.File(i.primary,'read','JSON').isopen,true);
  assert.equal(new p.File(i.primary,'read').isopen,true);
  assert.equal(p.loadReady,true,'production explicit JSON filenames use no type filter');
  p.select(1);p.erase();p.undoclear();assert.equal(i.saved().slots[1].E_Grid,16,'unfiltered JSON read and write remain compatible');
}
{
  const i=instrument(),p=i.context,token='日本語 café — 😀',long='x'.repeat(2037)+token.repeat(300),wanted={slots:{88:{sampleA:token,precise:Math.PI}},extra:long};
  i.files[i.primary]=JSON.stringify(wanted);p.load();assert.equal(p.loadReady,true);assert.equal(JSON.stringify(p.P[88]),JSON.stringify(wanted.slots[88]));
  p.select(88);p.erase();p.undoclear();assert.equal(i.saved().extra,long);assert.equal(JSON.stringify(i.saved().slots),JSON.stringify(wanted.slots));
  // Every possible split of 2-, 3- and 4-byte codepoints, independently of file size.
  for(const text of ['é','日本語','😀']){const bytes=Buffer.from(text);for(let split=1;split<bytes.length;split++){const state={need:0,code:0,minimum:0};const actual=p.decodeUTF8(Array.from(bytes.subarray(0,split)),state)+p.decodeUTF8(Array.from(bytes.subarray(split)),state);assert.equal(actual,text);assert.equal(state.need,0);}}
  for(const bytes of [[0x80],[0xc0,0x80],[0xe0,0x80,0x80],[0xed,0xa0,0x80],[0xf4,0x90,0x80,0x80],[0xe6,0x28,0xa9]])assert.throws(()=>p.decodeUTF8(bytes,{need:0,code:0,minimum:0}),/UTF-8/);
  i.files[i.primary]=Buffer.from([0x7b,0x22,0x78,0x22,0x3a,0x22,0xe6,0x97]);delete i.files[i.recovery];p.load();assert.equal(p.loadReady,false,'truncated final UTF-8 cannot enable writes');
  i.files[i.primary]='\ufeff'+JSON.stringify({slots:{1:{E_Grid:3}}});p.load();assert.equal(p.loadReady,true,'UTF-8 BOM from legacy editors is accepted');
}
console.log('Pattern chain, clear/Undo, durable recovery and persistence checks passed.');
