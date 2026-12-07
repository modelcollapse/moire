// Moiré LFOs: eight LFOs (count = first argument), each can move any knob, level or rhythm number in the patch (by its scripting name).
// The LFO swings around the value the control had when the LFO was switched on or retargeted, and puts it back when switched off.
// In: on i 0/1 | target i name | shape i k | rate i k | depth i 0..1 | bpm n | targets name lo hi int ... (from the build)
autowatch = 1; inlets = 1; outlets = 1;
var N = (jsarguments.length > 1 ? jsarguments[1] : 8), BEATS = [32, 16, 8, 4, 2, 1, 0.5, 0.25];   // 8 bars ... 1/16
var L = [], bpm = 111, R = {};
for (var i = 0; i < N; i++) L.push({ on: 0, target: "", shape: 0, rate: 3, depth: 0.5, phase: 0, base: null, held: 0, from: 0, to: 0 });
var ORDER = [];   // menu order of the targets (the LFO target menus list them the same way, after "none")
function range(name, lo, hi, isint) { R[name] = { lo: lo, hi: hi, isint: isint }; ORDER.push(name); }
include("moire.lfo.targets.js");
function get(name) {
  var o = this.patcher.getnamed(name); if (!o) { post("Moiré LFO: can't find " + name + "\n"); return null; }
  var v = o.getvalueof(); v = (v instanceof Array) ? v[0] : v; v = Number(v);
  if (isNaN(v)) { post("Moiré LFO: no value from " + name + "\n"); return null; }
  return v;
}
var LAST = {};
var PRESET_PREPARING = 0;
function put(name, v) {   // whole-number controls (buttons, menus, rhythm numbers) only hear about real changes
  var o = this.patcher.getnamed(name); if (!o) return; var r = R[name];
  if (r && r.isint) { var n = Math.round(v); if (LAST[name] === n) return; LAST[name] = n; o.message("int", n); } else o.message("float", v);
}
function capture(l) { if (l.target && R[l.target]) { delete LAST[l.target]; l.base = get(l.target); } }
function restore(l) { if (l.target && l.base !== null && R[l.target]) { delete LAST[l.target]; put(l.target, l.base); } l.base = null; }
// Release old captured centres before kit/Reset writes any new native values.
// Native On/Target outlets may fire during recall: defer their captures until
// sync reads the final panel, without changing saved UI, target order or phase.
function preparepreset() {
  PRESET_PREPARING = 1;
  for (var i = 0; i < N; i++) {
    if (L[i].on) restore(L[i]);
    L[i].on = 0; L[i].base = null;
  }
}
// Explicit Spatial / X/Y FX gestures move the captured centre without disabling a route.
// Level accepts the full native fader range; the existing LFO swing range is unchanged.
function manualbase(name, value) {
  if (!R[name] || typeof value !== "number" || !isFinite(value)) return;
  var lo, hi;
  if (/^[A-H]_(Pan|Level)$/.test(name)) {
    lo = /_Pan$/.test(name) ? -1 : -70; hi = /_Pan$/.test(name) ? 1 : 6;
  } else if (name === "Echo_Return" || name === "Spring_Return") {
    lo = 0; hi = 1;
  } else return;
  value = Math.max(lo, Math.min(hi, value));
  for (var i = 0; i < N; i++) {
    if (L[i].on && L[i].target === name) L[i].base = value;
  }
  delete LAST[name];
}
function on(i, v) { var l = L[i]; if (!l || PRESET_PREPARING) return; if (v && !l.on) { l.on = 1; capture(l); } else if (!v && l.on) { l.on = 0; restore(l); outlet(0, "show", i, 0); } }
function target(i) {
  var l = L[i]; if (!l) return; var name = arrayfromargs(arguments).slice(1).join(" ");
  if (PRESET_PREPARING) { l.target = (name == "none" ? "" : name); l.base = null; return; }
  if (l.on) restore(l); l.target = (name == "none" ? "" : name); if (l.on) capture(l);
}
function shape(i, k) { if (L[i]) L[i].shape = k; }
function rate(i, k) { if (L[i]) L[i].rate = Math.max(0, Math.min(BEATS.length - 1, k)); }
function depth(i, v) { if (L[i]) L[i].depth = v; }
function bpm_(v) {}
function msg_float(v) {}
function anything() { if (messagename == "bpm") bpm = arrayfromargs(arguments)[0] || bpm; }
function wave(l, ph) {
  switch (l.shape) {
    case 0: return Math.sin(ph * 2 * Math.PI);                 // sine
    case 1: return ph < 0.5 ? ph * 4 - 1 : 3 - ph * 4;           // triangle
    case 2: return ph * 2 - 1;                                   // saw up
    case 3: return ph < 0.5 ? 1 : -1;                            // square
    case 4: return l.held;                                       // random, held for one cycle
    default: return l.from + (l.to - l.from) * (0.5 - 0.5 * Math.cos(ph * Math.PI));   // drift: smooth random
  }
}
var last = Date.now(), beat = 0;
function tick() {
  var now = Date.now(), dt = Math.min(0.2, (now - last) / 1000); last = now;
  if (PRESET_PREPARING) return;
  for (var i = 0; i < N; i++) {
    var l = L[i]; if (!l.on || !l.target) continue;
    if (l.base === null) { capture(l); if (l.base === null) continue; }
    var r = R[l.target]; if (!r) continue;
    l.phase += dt * (bpm / 60) / BEATS[l.rate];
    if (l.phase >= 1) { l.phase -= Math.floor(l.phase); l.held = Math.random() * 2 - 1; l.from = l.to; l.to = Math.random() * 2 - 1; }
    // swing the full depth even when the control sits near an end: slide the centre inward so nothing gets clipped flat
    var amp = l.depth * (r.hi - r.lo) / 2, c = Math.max(r.lo + amp, Math.min(r.hi - amp, l.base));
    var w = wave(l, l.phase), v = c + w * amp;
    try { put(l.target, Math.max(r.lo, Math.min(r.hi, v))); } catch (e) { post("Moiré LFO " + (i + 1) + ": " + e + "\n"); }
    outlet(0, "show", i, (w + 1) / 2);
  }
}
// read every LFO's switch, target, shape, speed and depth back from the panel, so the engine always matches what you see
// (after the patch opens, a kit loads, or this script reloads)
function sync() {
  PRESET_PREPARING = 0;
  var bo = this.patcher.getnamed("BPM"); if (bo) { var b = Number(bo.getvalueof()); if (b > 0) bpm = b; }
  for (var i = 0; i < N; i++) {
    var p = this.patcher, n = i + 1, l = L[i];
    var tm = p.getnamed("lfo_target" + n), sh = p.getnamed("lfo_shape" + n), rt = p.getnamed("lfo_rate" + n), dp = p.getnamed("lfo_depth" + n), on_ = p.getnamed("lfo_on" + n);
    var val = function (o) { if (!o) return null; var v = o.getvalueof(); return Number((v instanceof Array) ? v[0] : v); };
    var k = val(tm); var name = (k > 0 && ORDER[k - 1]) ? ORDER[k - 1] : "";
    if (name != l.target) { if (l.on) restore(l); l.target = name; if (l.on) capture(l); }
    if (val(sh) !== null) l.shape = val(sh); if (val(rt) !== null) l.rate = val(rt); if (val(dp) !== null) l.depth = val(dp);
    var o = val(on_); if (o !== null && !isNaN(o)) on(i, o ? 1 : 0);
  }
}
function loadbang() { var st = new Task(sync, this); st.schedule(700); }
var t = new Task(tick, this); t.interval = 30; t.repeat();
var st0 = new Task(sync, this); st0.interval = 500; st0.repeat();   // keep checking: the panel is the truth
function notifydeleted() { t.cancel(); st0.cancel(); }
