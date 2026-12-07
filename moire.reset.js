// Moiré global reset: back to how Moiré opens. A few seconds after opening it remembers every named control
// (knobs, levels, rhythm numbers, mutes, steps, filter types, LFO settings, tempo). Reset puts them all back,
// empties every voice and clears the Kit menu. Kits and patterns saved on disk are not touched.
autowatch = 1; inlets = 1; outlets = 1;
var SNAP = null, KINDS = { "live.dial": 1, "live.slider": 1, "number": 1, "flonum": 1, "umenu": 1, "toggle": 1, "textbutton": 1 };
var SKIP = /^(rec_button|recdlg|dice|midi_map|bar_)/;
function each(fn) {
  var o = this.patcher.firstobject;
  while (o) {
    var n = o.varname;
    if (n && KINDS[o.maxclass] && !SKIP.test(n)) {
      if (o.maxclass != "textbutton" || o.getattr("mode") == 1) fn(n, o);   // toggles only; never fire Store, Save, Clear...
    }
    o = o.nextobject;
  }
}
function remember() {
  SNAP = {};
  each(function (n, o) { var v = o.getvalueof(); SNAP[n] = (v instanceof Array) ? v[0] : v; });
  var c = 0; for (var k in SNAP) c++; post("Moiré reset: remembered " + c + " controls\n");
}
function bang() {
  if (!SNAP) SNAP = {};
  messnamed("moire_performance", "alloff");
  messnamed("moire_clear", "bang");     // every voice empty
  outlet(0, "kitclear");                // Kit menu back to "Choose a kit…"
  for (var n in SNAP) { var o = this.patcher.getnamed(n); if (!o) continue; try { o.setvalueof(SNAP[n]); } catch (e) {} }
  // the knobs always go to their fixed starting points, whatever was on screen when Moiré opened
  var V = "ABCDEFGH", K = { Filter: 1, Res: 0, Echo: 0, Spring: 0, Pan: 0, Pitch: 0, Level: -12, SampleStart: 0, SampleLength: 1, Chance: 1, Reverse: 0, Lock: 0 };
  for (var i = 0; i < V.length; i++) for (var k in K) { var d = this.patcher.getnamed(V[i] + "_" + k); if (d) d.message("float", K[k]); }
  post("Moiré reset: everything back to the start\n");
}
var rt = new Task(remember, this); rt.schedule(2500);
function notifydeleted() { rt.cancel(); }
