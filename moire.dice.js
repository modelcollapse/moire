// Moiré dice: a mix of sounds from every kit (each voice keeps its role: A from some kit's A, E from some kit's E ...),
// a new tempo, and new settings for every voice, kept musical.
// Filter mostly open, a little resonance, echo and spring on some voices, a pan spread, pitch on a few voices,
// new rhythm numbers and a few lanes muted. Levels and LFO depths are left alone.
autowatch = 1; inlets = 1; outlets = 0;
var R = {}; function range(name, lo, hi, isint) { R[name] = { lo: lo, hi: hi, isint: isint }; }
include("moire.lfo.targets.js");
include("moire.dice.mutes.js");
function locked(v) { var o = this.patcher.getnamed(v + "_Lock"); if (!o) return false; var x = o.getvalueof(); return ((x instanceof Array) ? x[0] : x) > 0; }
function owner(name) { if (/^t[234]$/.test(name)) return "A"; var m = /^(?:mute_)?([A-H])[_ ]/.exec(name); return m ? m[1] : ""; }   // which voice a control belongs to
function rnd(a, b) { return a + Math.random() * (b - a); }
function pick(a) { return a[Math.floor(Math.random() * a.length)]; }
function put(name, v) { if (owner(name) && locked(owner(name))) return; var o = this.patcher.getnamed(name); if (!o) return; try { if (R[name] && R[name].isint) o.message("int", Math.round(v)); else o.message("float", v); } catch (e) {} }
include("moire.paths.js");
function home() { return moire_home(this.patcher); }
function kits() {   // every kit's sample per voice, from the kit file (moire.kits.json)
  var d = new Dict(); try { d.import_json(home() + "moire.kits.json"); } catch (e) { return null; }
  var sl = JSON.parse(d.stringify()).pattrstorage.slots, out = [];
  for (var k in sl) if (sl[k] && sl[k].data) out.push(sl[k].data);
  return out.length ? out : null;
}
function bang() {
  var V = "ABCDEFGH", K = kits();
  if (K) for (var j = 0; j < V.length; j++) { if (locked(V[j])) continue; var s = pick(K)["sample" + V[j]]; if (s) messnamed("dice_sample_" + V[j], s instanceof Array ? s[0] : s); }
  var bpm = Math.round(rnd(70, 130)), bo = this.patcher.getnamed("BPM"); if (bo) bo.message("int", bpm);
  for (var i = 0; i < V.length; i++) {
    var v = V[i];
    put(v + "_Filter", rnd(0.45, 1));
    put(v + "_Res", Math.random() < 0.6 ? rnd(0, 0.25) : rnd(0.25, 0.6));
    put(v + "_Echo", Math.random() < 0.5 ? 0 : rnd(0.1, 0.5));
    put(v + "_Spring", Math.random() < 0.6 ? 0 : rnd(0.1, 0.4));
    put(v + "_Pan", v == "E" || v == "F" ? 0 : rnd(-0.6, 0.6));          // kick and snare stay centred
    put(v + "_Pitch", Math.random() < 0.7 ? 0 : pick([-12, -7, -5, -2, 3, 5, 7]));
  }
  var on = 0;                                                           // mutes: about one lane in five goes quiet; kick and snare (E, F) rarely
  for (var m = 0; m < MUTES.length; m++) {
    var play = Math.random() > (/^[EF]/.test(MUTES[m]) ? 0.08 : 0.22) ? 1 : 0;
    if (m >= MUTES.length - 4 && on < 4) play = 1;                       // keep at least four lanes playing
    var o = this.patcher.getnamed(MUTES[m]); if (owner(MUTES[m]) && locked(owner(MUTES[m]))) { var cv = o ? o.getvalueof() : 1; on += (cv instanceof Array ? cv[0] : cv) ? 1 : 0; continue; } on += play; if (o) o.message("int", play);
  }
  for (var k in R) {                                                    // rhythm numbers
    if (!R[k].isint || k == "BPM" || /_(Filter|Res|Echo|Spring|Pan|Pitch|Level|FilterType|Stereo|Start|Reverse|Length|Chance|Lock)$|^Swing$|^Echo_time$|^lfo_|^mute_|^t\d+$/.test(k)) continue;
    var hi = Math.min(R[k].hi, /Phrase/.test(k) ? 32 : 16);
    put(k, Math.floor(rnd(R[k].lo, hi + 1)));
  }
}

function voice(v) {   // the small die on each voice: a new sound for that voice only, from any kit, same role
  if (locked(v)) return;
  var K = kits(); if (!K) return;
  var G = new Global("moire_samples"), now = G[v], s = null;
  for (var t = 0; t < 12; t++) { var c = pick(K)["sample" + v]; c = c instanceof Array ? c[0] : c; if (c && c != now) { s = c; break; } }
  if (s) messnamed("dice_sample_" + v, s);
}
