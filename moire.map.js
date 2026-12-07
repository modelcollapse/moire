// Moiré MIDI: input choice and map mode (MIDI learn). Saved in moire.map.json next to the patch.
// In:  input <name> | inputsready | cc <value> <number> <channel> | learn 0/1 | pick <name> | clear | clearall
// Out 0: status text (set ...)   Out 1: to every ctlin (port <name>)   Out 2: to the input menu (setsymbol <name>)
include("moire.paths.js");
autowatch = 1; inlets = 1; outlets = 4;   // out 3: to the map target menu
var R = {}; function range(name, lo, hi, isint) { R[name] = { lo: lo, hi: hi, isint: isint }; }
include("moire.lfo.targets.js");
var LABEL = {}; function label(name, text) { LABEL[name] = text; }
include("moire.map.labels.js");
var FILE = "moire.map.json", d = new Dict("moire_map"), mapping = 0, tgt = "", pend = null;
function home() { return moire_home(this.patcher); }

function path() { return home() + FILE; }
function load() { MM = null; try { d.import_json(path()); } catch (e) { post("Moiré map: could not read " + path() + " " + e + "\n"); } if (!d.contains("maps")) d.replace("maps", new Dict()); }
function save() { if (MM) d.replace("maps", MM); try { d.export_json(path()); } catch (e) { post("Moiré map: could not save " + e + "\n"); } }
var MM = null;
function maps() { if (MM) return MM; var m = d.get("maps"); if (!m || typeof m.getkeys != "function") { m = new Dict(); d.replace("maps", m); } MM = m; return m; }
function status(t) { outlet(0, ["set"].concat(String(t).replace(/,/g, " –").split(" "))); }
function nice(n) { return LABEL[n] || n; }
function describe() {
  if (mapping) return status(tgt ? "Now move a knob or fader for " + nice(tgt) : "Map mode: pick a control – then move a knob or fader");
  var m = maps(), k = m.getkeys(); if (!k) return status("No controls mapped yet. Turn on Map to add one.");
  if (!(k instanceof Array)) k = [k];
  if (mapping) return status(tgt ? "Now move a knob or fader for " + nice(tgt) : "Map mode: pick a control – then move a knob or fader");
  status(k.length + " mapped: " + k.slice(0, 4).map(function (x) { return x.replace(/^ch(\d+)cc(\d+)$/, "CC $2") + " → " + nice(m.get(x)); }).join(" · ") + (k.length > 4 ? " …" : ""));
}
function button(v) { var o = this.patcher.getnamed("midi_map"); if (o) o.message("set", v); }
function loadbang() { load(); outlet(3, "set", 0); describe(); }
load();
function inputsready() {
  if (!d.contains("input")) { outlet(2, "insert", 0, "Choose", "MIDI", "input…"); outlet(2, "set", 0); status("Pick your MIDI input (until then Moiré listens to every input)"); return; }
  { var n = d.get("input"); outlet(2, "setsymbol", n); outlet(1, "port", n); status("MIDI input: " + n);
    var again = new Task(function () { outlet(2, "setsymbol", n); }, this); again.schedule(1500); } }   // the menu may still be filling the first time
function input() {
  var n = arrayfromargs(arguments).join(" "); if (!n || n.indexOf("Choose") == 0) return;
  d.replace("input", n); save(); outlet(1, "port", n); status("MIDI input: " + n);
}
function learn(v) { mapping = v ? 1 : 0; pend = null; if (!mapping) { tgt = ""; outlet(3, "set", 0); } post("Moiré map mode " + (mapping ? "on" : "off") + "\n"); describe(); }
function pick() { var n = arrayfromargs(arguments).join(" "); tgt = (n == "none" || n == "0") ? "" : n; if (tgt && !mapping) { mapping = 1; button(1); } post("Moiré map target " + (tgt || "none") + "\n"); if (tgt && pend) return bind(pend[0], pend[1]); describe(); }
function clear() {
  if (!tgt) return status("Pick a control first, then Clear removes its mapping");
  var m = maps(), k = m.getkeys() || []; if (!(k instanceof Array)) k = [k];
  for (var i = 0; i < k.length; i++) if (m.get(k[i]) == tgt) m.remove(k[i]);
  save(); status("Cleared " + nice(tgt));
}
function clearall() { MM = new Dict(); d.replace("maps", MM); save(); status("All mappings cleared"); }
function bind(num, ch) {
  var key = "ch" + ch + "cc" + num, m = maps();
  var k = m.getkeys() || []; if (!(k instanceof Array)) k = [k];
  for (var i = 0; i < k.length; i++) if (m.get(k[i]) == tgt) m.remove(k[i]);   // one control per target
  m.replace(key, tgt);
  var p = /^A_(.+)$/.exec(tgt), V = "BCDEFGH", n = 1;
  if (p && num + 7 <= 127) for (var j = 0; j < 7; j++) {   // Voice A learned: patch B–H to the next 7 CCs
    var t = V[j] + "_" + p[1]; if (!R[t]) continue;
    k = m.getkeys() || []; if (!(k instanceof Array)) k = [k];
    for (var i = 0; i < k.length; i++) if (m.get(k[i]) == t) m.remove(k[i]);
    m.replace("ch" + ch + "cc" + (num + j + 1), t); n++;
  }
  save(); post("Moiré mapped CC " + num + (n > 1 ? "–" + (num + n - 1) : "") + " → " + tgt + (n > 1 ? " (A–H)" : "") + "\n");
  status(n > 1 ? "Mapped CC " + num + "–" + (num + n - 1) + " → " + nice(tgt).replace(/^A /, "") + " on voices A–H. Move fader 8 to check"
               : "Mapped CC " + num + " → " + nice(tgt) + ". Move another knob or pick another control");
  tgt = ""; pend = null; outlet(3, "set", 0);
}
function cc(v, num, ch) {
  var key = "ch" + ch + "cc" + num, m = maps();
  if (mapping && tgt) return bind(num, ch);
  if (mapping) { pend = [num, ch]; return status("Heard CC " + num + " – now pick the control it should move"); }
  if (!m.contains(key)) return;
  var name = m.get(key), r = R[name], o = this.patcher.getnamed(name); if (!r || !o) return;
  var lo = r.lo, hi = r.hi; if (/_Level$/.test(name)) { lo = -70; hi = 6; }   // match the level slider's full travel
  var x = lo + (hi - lo) * v / 127;
  if (r.isint) o.message("int", Math.round(x)); else o.message("float", x);
}
