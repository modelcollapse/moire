// Moiré patterns: numbered squares across the width. Click = play that pattern. Shift-click = store the current rhythm there (saved at once).
// A pattern holds every voice's rhythm numbers and the E / F steps (names come from the patch: "names ...").
// Black = stored, white = empty, red frame = the pattern now playing. Kept in moire.patterns.json next to the patch.
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
autowatch = 1; inlets = 1; outlets = 1;
include("moire.paths.js");
var N = 16, GAP = 6, SZ = 34, cur = 0, NAMES = [], FILE = "moire.patterns.json", P = {};
var CHAIN = [], BARS = 4, CHON = 0, CI = -1, CHSTARTED = 0, CHTICKS = 0;
// The edit target is independent of the pattern currently playing in a chain.
var selected = 0, UNDO = [], UNDO_LIMIT = 16, statusText = '', notice = '', loadReady = false;
var savedDocument = null, documentMeta = {}, recovered = false, MAX_FILE_BYTES = 16 * 1024 * 1024;
function clone(v) { return JSON.parse(JSON.stringify(v)); }
function object(v) { return v !== null && typeof v === 'object' && !(v instanceof Array); }
function slot(n) { return typeof n === 'number' && isFinite(n) && Math.floor(n) === n && n >= 1 && n <= 99; }
function equal(a, b) {
  if (typeof a !== typeof b) return false;
  if (typeof a === 'number') return isFinite(a) && isFinite(b) && a === b;
  if (a === null || b === null || typeof a !== 'object') return a === b;
  if ((a instanceof Array) !== (b instanceof Array)) return false;
  var ak = Object.keys(a).sort(), bk = Object.keys(b).sort();
  if (ak.join('\n') !== bk.join('\n')) return false;
  for (var i=0;i<ak.length;i++) if (!equal(a[ak[i]],b[ak[i]])) return false;
  return true;
}
function validDocument(j) {
  if (!object(j) || !object(j.slots)) return false;
  for (var k in j.slots) if (!slot(Number(k)) || String(Number(k)) !== k || !object(j.slots[k])) return false;
  return true;
}
// readstring() can return an invalid native string when its byte count splits
// UTF-8. Decode raw bytes incrementally, carrying at most one partial codepoint.
function decodeUTF8(bytes,state) {
  var units=[];
  for(var i=0;i<bytes.length;i++) {
    var b=Number(bytes[i]);if(b<0||b>255||Math.floor(b)!==b)throw 'Invalid input byte';
    if(!state.need) {
      if(b<128)units.push(b);
      else if(b>=194&&b<=223){state.need=1;state.code=b&31;state.minimum=128;}
      else if(b>=224&&b<=239){state.need=2;state.code=b&15;state.minimum=2048;}
      else if(b>=240&&b<=244){state.need=3;state.code=b&7;state.minimum=65536;}
      else throw 'Invalid UTF-8 leading byte';
    } else {
      if(b<128||b>191)throw 'Invalid UTF-8 continuation';
      state.code=(state.code<<6)|(b&63);state.need--;
      if(!state.need) {
        var cp=state.code;
        if(cp<state.minimum||cp>1114111||(cp>=55296&&cp<=57343))throw 'Invalid UTF-8 codepoint';
        if(cp<65536)units.push(cp);
        else {cp-=65536;units.push(55296+(cp>>10),56320+(cp&1023));}
      }
    }
  }
  return units.length?String.fromCharCode.apply(null,units):'';
}
function readFile(name) {
  var f=new File(name,'read');if(!f.isopen)throw 'Cannot open pattern file';
  var parts=[],state={need:0,code:0,minimum:0};
  try {
    if(f.eof>MAX_FILE_BYTES)throw 'Pattern file exceeds 16 MB';
    while(f.position<f.eof) {
      var at=f.position,bytes=f.readbytes(Math.min(2048,f.eof-f.position));
      if(f.position<=at)throw 'Pattern file read stopped';
      parts.push(decodeUTF8(bytes,state));
    }
    if(state.need)throw 'Incomplete UTF-8 codepoint';
  } finally {f.close();}
  var result=parts.join('');if(result.charCodeAt(0)===65279)result=result.slice(1);
  var data=JSON.parse(result);if(!validDocument(data))throw 'Invalid pattern file';
  return {text:result,data:data};
}
function recoveryPath() { return home() + 'moire.patterns.recovery.json'; }
function jsonText(data) { // ASCII JSON keeps chunk boundaries safe for Unicode paths.
  return JSON.stringify(data).replace(/[\u007f-\uffff]/g,function(c){return '\\u'+('000'+c.charCodeAt(0).toString(16)).slice(-4);});
}
function writeFile(name,data) {
  var text=jsonText(data);if(text.length>MAX_FILE_BYTES)throw 'Pattern data exceeds 16 MB';
  var f=new File(name,'write');if(!f.isopen)throw 'Cannot open pattern file for writing';
  try { f.eof=0;for(var i=0;i<text.length;i+=2048)f.writestring(text.slice(i,i+2048)); }
  finally { f.close(); }
  var actual=readFile(name);if(!equal(actual.data,data))throw 'Pattern file write did not verify';return actual;
}
function backupFile(previous) { writeFile(recoveryPath(),previous.data); }
function currentDocument() {
  var j=clone(documentMeta),own=Object.prototype.hasOwnProperty;
  j.slots=P;
  if(own.call(documentMeta,'chain')||CHAIN.length)j.chain=CHAIN;
  if(own.call(documentMeta,'bars')||BARS!==4)j.bars=BARS;
  if(own.call(documentMeta,'clearUndo')||UNDO.length)j.clearUndo=UNDO;
  return j;
}
function updateControls() {
  var canClear = loadReady && slot(selected) && !!P[selected], u = UNDO.length ? UNDO[UNDO.length-1] : null;
  var canUndo = loadReady && !!u && !P[u.slot];
  statusText = selected ? ('Selected: ' + selected + (P[selected] ? ' · stored' : ' · empty')) : 'Select a pattern square or Slot 1–99';
  if (notice) statusText += ' · ' + notice;
  var v = this.patcher.getnamed('pattern_slot'); if(v) v.message('set', selected);
  var st = this.patcher.getnamed('pattern_status'); if(st) { st.message('set', statusText); st.message('annotation', statusText); }
  var names = ['pattern_clear','pattern_undo'], labels = [selected ? 'Clear Pattern ' + selected : 'Clear Pattern', u ? 'Undo Clear ' + u.slot : 'Undo Clear'], enabled = [canClear,canUndo];
  for(var i=0;i<2;i++) { var o=this.patcher.getnamed(names[i]); if(o) { o.message('text',labels[i]); o.message('ignoreclick',enabled[i]?0:1); var c=enabled[i]?0:0.55; o.message('textcolor',c,c,c,1); } }
}
function redraw() { updateControls(); mgraphics.redraw(); }
function select(n) { n=Number(n); if (n!==0&&!slot(n)) return; selected=n; notice=''; redraw(); }
function priorState() { return {p:clone(P),u:clone(UNDO),cur:cur,selected:selected}; }
function rollback(s) { P=s.p;UNDO=s.u;cur=s.cur;selected=s.selected;redraw(); }
function forgetUndo(n) { for(var i=UNDO.length-1;i>=0;i--) if(UNDO[i].slot===n) UNDO.splice(i,1); }
function erase() {
  if(!loadReady || !slot(selected) || !P[selected]) { redraw(); return; }
  var before=priorState(), n=selected;
  UNDO.push({slot:n,pattern:clone(P[n])}); if(UNDO.length>UNDO_LIMIT) UNDO.shift();
  delete P[n]; if(cur===n) cur=0;
  if(!save()) { rollback(before); return; }
  notice='Cleared '+n+'; live rhythm unchanged';redraw();
}
function undoclear() {
  if(!loadReady || !UNDO.length) { redraw();return; }
  var u=UNDO[UNDO.length-1]; if(P[u.slot]) { notice='Undo unavailable: slot '+u.slot+' is occupied';redraw();return; }
  var before=priorState();P[u.slot]=clone(u.pattern);UNDO.pop();
  if(!save()) { rollback(before);return; }
  notice='Restored '+u.slot+'; live rhythm unchanged';redraw();
}
function home() { return moire_home(this.patcher); }
function path() { return home() + FILE; }
function load() {
  loadReady=false;var r;
  try { r=readFile(path());recovered=false;notice=''; }
  catch(e) {
    try { r=readFile(recoveryPath());recovered=true;notice='Recovered previous patterns from backup'; }
    catch(e2) { P={};UNDO=[];savedDocument=null;notice='Pattern file unavailable; saving disabled';show();redraw();return; }
  }
  savedDocument=clone(r.data);documentMeta=clone(r.data);P=clone(r.data.slots);
  CHAIN=r.data.chain instanceof Array?clone(r.data.chain):[];BARS=Math.max(1,Math.min(64,Math.round(Number(r.data.bars)||4)));
  UNDO=[];var history=r.data.clearUndo;
  if(history instanceof Array) for(var i=Math.max(0,history.length-UNDO_LIMIT);i<history.length;i++) {
    var u=history[i];if(object(u)&&slot(u.slot)&&object(u.pattern)&&!P[u.slot]) UNDO.push({slot:u.slot,pattern:clone(u.pattern)});
  }
  loadReady=true;show();redraw();
}
function show() {   // put the saved chain back in its box and the bars in their number
  var t = this.patcher.getnamed("chain_text"); if (t) { if (CHAIN.length) t.message("set", CHAIN); else t.message("clear"); }
  var b = this.patcher.getnamed("chain_bars"); if (b) b.message("set", BARS);
}
function save() {
  if(!loadReady || !savedDocument) { notice='Pattern file unavailable; changes not saved';redraw();return false; }
  try {
    var previous,primaryValid=true;
    try { previous=readFile(path()); }
    catch(e) { if(!recovered) throw e;primaryValid=false;previous=readFile(recoveryPath()); }
    if(!equal(previous.data,savedDocument)) throw 'Pattern file changed outside this session';
    var wanted=currentDocument();
    // Native Set/clear callbacks can repeat unchanged metadata at boot. A
    // verified no-op must preserve the existing bytes and optional legacy keys.
    // A corrupt primary still needs repair even when the recovery data matches.
    if(primaryValid&&equal(previous.data,wanted)) { recovered=false;return true; }
    backupFile(previous);
    var actual=writeFile(path(),wanted);
    savedDocument=clone(actual.data);documentMeta=clone(actual.data);recovered=false;return true;
  } catch(e) { notice='Save failed; current work kept in memory';post('Moiré patterns: '+e+'\n');redraw();return false; }
}
function names() { NAMES = arrayfromargs(arguments); load(); mgraphics.redraw(); }
function store(n) {
  n=Number(n);if(!loadReady||!slot(n))return;var before=priorState();
  var s = {};
  for (var i = 0; i < NAMES.length; i++) { var o = this.patcher.getnamed(NAMES[i]); if (o) { var v = o.getvalueof(); s[NAMES[i]] = (v instanceof Array) ? v[0] : v; } }
  var G = new Global("moire_samples"), V = "ABCDEFGH";
  // New patterns preserve an explicitly empty voice. Old missing keys still
  // retain their original meaning: leave that voice's current sample alone.
  for (var j = 0; j < V.length; j++) s["sample" + V[j]] = G[V[j]] || 0;
  P[n] = s; cur = n; selected=n; forgetUndo(n);
  if(!save()) { rollback(before);return; } notice='Stored '+n;redraw();
}
function recall(n, chained) {
  n=Number(n);if(!slot(n))return;
  if(!chained) { selected=n;notice=''; }
  var s = P[n]; if (!s) { redraw();return; }
  for (var k in s) {
    if (/^sample[A-H]$/.test(k)) {
      var v = k.slice(6), G = new Global("moire_samples"), same = false;
      // Numeric zero follows the same pattr/name Clear route as the UI and kits.
      if (s[k] === 0) { messnamed("dice_sample_" + v, 0); continue; }
      // Repeated chain entries keep the existing buffer ringing; an empty buffer still needs a reload.
      try { same = G[v] && moire_sample_key(G[v]) == moire_sample_key(s[k]) && new Buffer("sample" + v).length() > 0; } catch (e) {}
      if (!same) messnamed("dice_sample_" + v, s[k]);
      continue;
    }
    var o = this.patcher.getnamed(k); if (o) o.setvalueof(s[k]);
  }
  cur = n; outlet(0, n); redraw();
}
function sq() { var w = box.rect[2] - box.rect[0], h = box.rect[3] - box.rect[1]; SZ = h - 2; N = Math.min(99, Math.max(1, Math.floor((w + GAP) / (SZ + GAP)))); return SZ; }   // as many squares as fit the width
function paint() {
  var s = sq(), h = box.rect[3] - box.rect[1], y = (h - s) / 2;
  mgraphics.select_font_face("Helvetica"); mgraphics.set_font_size(Math.round(s * 0.42));
  for (var i = 0; i < N; i++) {
    var x = i * (s + GAP), n = i + 1, on = !!P[n];
    mgraphics.rectangle(x + 0.5, y + 0.5, s - 1, s - 1);
    mgraphics.set_source_rgba(on ? 0 : 1, on ? 0 : 1, on ? 0 : 1, 1); mgraphics.fill_preserve();
    mgraphics.set_source_rgba(0, 0, 0, 1); mgraphics.set_line_width(1); mgraphics.stroke();
    if (n == cur) { mgraphics.set_source_rgba(0.85, 0.1, 0.1, 1); mgraphics.set_line_width(3); mgraphics.rectangle(x + 1.5, y + 1.5, s - 3, s - 3); mgraphics.stroke(); }
    if(n===selected) { mgraphics.set_source_rgba(on?1:0,on?1:0,on?1:0,1);mgraphics.set_line_width(2);mgraphics.move_to(x+4,y+s-5);mgraphics.line_to(x+s-4,y+s-5);mgraphics.stroke(); }
    var t = String(n), m = mgraphics.text_measure(t);
    mgraphics.set_source_rgba(on ? 1 : 0, on ? 1 : 0, on ? 1 : 0, 1);
    mgraphics.move_to(x + (s - m[0]) / 2, y + (s + m[1] * 0.7) / 2); mgraphics.show_text(t);
  }
}
function onclick(x, y, but, cmd, shift) {
  var s = sq(), i = Math.floor(x / (s + GAP)); if (i < 0 || i >= N || x - i * (s + GAP) > s) return;
  if (shift) store(i + 1); else recall(i + 1);
}

function chain() {   // "1 1 4 2" typed in the Chain box
  var a = arrayfromargs(messagename == "chain" ? arguments : arguments).join(" ").split(/[^0-9]+/), c = [];
  for (var i = 0; i < a.length; i++) { var k = parseInt(a[i], 10); if (k >= 1 && k <= 99) c.push(k); }
  CHAIN = c; restartchain(); save(); mgraphics.redraw();
}
function bars(n) { BARS = Math.max(1, Math.min(64, Math.round(n))); save(); }
function restartchain() { CI = -1; CHSTARTED = 0; CHTICKS = 0; }
function chainon(x) { CHON = x ? 1 : 0; restartchain(); }
function nextchain() {
  for (var t = 0; t < CHAIN.length; t++) { CI = (CI + 1) % CHAIN.length; if (P[CHAIN[CI]]) { recall(CHAIN[CI], 1); return; } }
}
function count(c) {   // called before the clock reaches the voices, so the boundary hit uses the new pattern
  if (!CHON || !CHAIN.length) return;
  if (!CHSTARTED) {   // switching Chain on in the middle of a bar waits for the next downbeat
    if (c % 16 != 0) return;
    CHSTARTED = 1; CHTICKS = 0; nextchain(); return;
  }
  // Count elapsed steps independently: Reset (bars) may wrap mCount before a longer chain entry ends.
  CHTICKS++;
  if (CHTICKS >= 16 * BARS) { CHTICKS = 0; nextchain(); }
}
