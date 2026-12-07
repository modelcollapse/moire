// Momentary dub throws. UI and MIDI holds combine; releases restore the send knobs.
autowatch = 1; inlets = 1; outlets = 0;
include('moire.dice.mutes.js');
var MODE = 0, SHIFT = 0, DOWN = {}, UI = {}, MIDI = {};
function key(v, fx) { return v + '_' + fx; }
function publish(v, fx) { var k = key(v, fx); messnamed('throw_' + fx + '_' + v, UI[k] || MIDI[k] ? 1 : 0); }
function hold(v, fx, x) {
  if (!/^[A-H]$/.test(v) || (fx != 'echo' && fx != 'spring')) return;
  UI[key(v, fx)] = x > 0; publish(v, fx);
}
function value(o) { var x = o.getvalueof(); return x instanceof Array ? x[0] : x; }
function flip(name) { var o = this.patcher.getnamed(name); if (o) o.message('int', value(o) > 0 ? 0 : 1); }
function button(v, x) {
  if (!/^[A-H]$/.test(v)) return;
  if (x <= 0) { var old = DOWN[v]; delete DOWN[v]; if (old == 'echo' || old == 'spring') { MIDI[key(v, old)] = false; publish(v, old); } return; }
  if (DOWN[v]) return; // debounce repeated nonzero MIDI values
  DOWN[v] = 'action';
  if (SHIFT) { var f = this.patcher.getnamed(v + '_FilterType'); if (f) f.message('int', (Number(value(f)) + 1) % 3); return; }
  if (MODE == 1 || MODE == 2) { var fx = MODE == 1 ? 'echo' : 'spring'; DOWN[v] = fx; MIDI[key(v, fx)] = true; publish(v, fx); return; }
  if (MODE == 3) return flip(v + '_Lock');
  for (var i = 0; i < MUTES.length; i++) if ((v == 'A' && /^t[234]$/.test(MUTES[i])) || MUTES[i].indexOf('mute_' + v + '_') == 0) { flip(MUTES[i]); return; }
}
function mode(x) { alloff(); MODE = Math.max(0, Math.min(3, Math.round(x))); }
function shift(x) { SHIFT = x > 0; }
function transport(x) { if (!x) { alloff(); SHIFT = 0; } }
function alloff() { DOWN = {}; UI = {}; MIDI = {}; for (var i = 0; i < 8; i++) { publish('ABCDEFGH'[i], 'echo'); publish('ABCDEFGH'[i], 'spring'); } }
function notifydeleted() { alloff(); }
