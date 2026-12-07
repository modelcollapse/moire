// Moiré kit menu. Talks to pattrstorage (outlet 0) and the Kit umenu (outlet 1).
// In: refresh | slotname n name... | slotname done (from pattrstorage) | choose i (from umenu) | store | recalled n
include("moire.paths.js");
autowatch = 1; inlets = 1; outlets = 2;
var slots = [], names = [], incoming = [], want = 0;
function refresh() { incoming = []; outlet(0, "getslotnamelist", 1); }
function slotname() {
  var a = arrayfromargs(arguments);
  if (a.length && a[0] == "done") { build(); return; }
  if (a.length && typeof a[0] == "number" && a[0] > 0) incoming.push([a[0], a.slice(1).join(" ")]);
}
function build() {
  incoming.sort(function (x, y) { return x[0] - y[0]; });
  slots = []; names = [];
  outlet(1, "clear"); outlet(1, "append", "Choose a kit…");
  for (var i = 0; i < incoming.length; i++) {
    var n = incoming[i][0], nm = incoming[i][1] || ("Kit " + n);
    slots.push(n); names.push(nm); outlet(1, "append", nm);
  }
  outlet(1, "set", want);
}
function choose(i) {
  if (i <= 0 || i > slots.length) return;
  // Old kits have no dedicated Mute/Solo or global-return fields. Establish
  // neutral defaults first, then let saved new fields override them. Suppress
  // intermediate audibility changes while the native pattr recall completes.
  want = i; messnamed('moire_mixer', 'begin');
  try {
    messnamed('moire_lfo', 'preparepreset');
    messnamed('moire_mixer', 'defaults');
    for (var k = 0; k < 2; k++) {
      var o = this.patcher.getnamed(k ? 'Spring_Return' : 'Echo_Return'); if (o) o.message('float', 1);
    }
    outlet(0, "recall", slots[i - 1]);
  } finally {
    try { messnamed('moire_lfo', 'sync'); } finally { messnamed('moire_mixer', 'end'); }
  }
}
function store() {
  var n = 1; for (var i = 0; i < slots.length; i++) n = Math.max(n, slots[i] + 1);
  outlet(0, "store", n); outlet(0, "slotname", n, "My kit " + n);
  want = slots.length + 1; refresh();
}
function step(d) {   // BitStream Back / Forward: previous or next kit
  if (!slots.length) return;
  var i = want + d; if (i < 1) i = slots.length; if (i > slots.length) i = 1;
  outlet(1, "set", i); choose(i);
}
function random() {   // the dice: any kit but the one loaded
  if (!slots.length) return;
  var i = want; while (slots.length > 1 && i == want) i = 1 + Math.floor(Math.random() * slots.length);
  outlet(1, "set", i); choose(i);
}
function next() { step(1); } function prev() { step(-1); }
function clear() { want = 0; outlet(1, "set", 0); }
// pattrstorage also reports its own actions to this object; nothing to do for them
function recall() {} function read() {} function write() {} function writeagain() {}

// Explicit external file so Save/writeagain never targets a read-only collective.
function loadbang() { outlet(0, "read", moire_home(this.patcher) + "moire.kits.json"); }
