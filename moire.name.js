// Moiré sample name. Argument: voice letter (js moire.name.js A).
// In: a file path or numeric 0 (empty) from pattr sampleX; "loaded" from buffer~.
// Out 0: sample-button text. Out 1: buffer clear/sizeinsamps/replace. Out 2: channels.
// Stop existing poly voices first, then change shared sample memory after 20 ms.
// Generation guards keep an old Clear/load/check from changing a newer selection.
include("moire.paths.js");
autowatch = 1; inlets = 1; outlets = 3;
var MAXLEN = 10;   // compact sample button beside Clear; saved paths remain complete
var voice = jsarguments.length > 1 ? String(jsarguments[1]) : "A";
var G = new Global("moire_samples");   // the file each voice holds now (patterns store it)
var PENDING = new Global("moire_sample_pending");
var generation = Math.floor(Number(PENDING[voice + '_epoch']) || 0), alive = true, change = null, checks = [], replacing = false, last = 0;
if (!isFinite(Number(PENDING[voice + '_epoch']))) PENDING[voice + '_epoch'] = generation;
function owns(epoch) { return Number(PENDING[voice + '_epoch']) === epoch; }
function cancelTasks() {
  if (change) { change.cancel(); change = null; }
  for (var i = 0; i < checks.length; i++) checks[i].cancel();
  checks = [];
}
function beginChange() {
  generation = Math.max(generation, Math.floor(Number(PENDING[voice + '_epoch']) || 0)) + 1;
  PENDING[voice + '_epoch'] = generation;
  cancelTasks();
  replacing = false;
  PENDING[voice] = 1;
  messnamed("vclear_" + voice, "bang");   // every active note fades and frees itself
  return generation;
}
function emptyBuffer() {
  outlet(1, "clear");
  outlet(1, "sizeinsamps", 0);
}
function clearSample() {
  var epoch = beginChange();
  G[voice] = null;
  last = 1;
  outlet(0, "text", "choose…");
  outlet(2, 1);
  change = new Task(function () {
    if (!alive || epoch !== generation || !owns(epoch)) return;
    change = null;
    emptyBuffer();
    PENDING[voice] = 0;
  }, this);
  change.schedule(20);
}
function handle(path) {
  if (typeof path !== "string" || !/\.(wav|wave|aif|aiff|flac|mp3|m4a)$/i.test(path)) return;
  var epoch = beginChange(), resolved = moire_sample_path(path, this.patcher);
  G[voice] = moire_sample_key(path);
  var base = path.replace(/^.*[\/:]/, "").replace(/\.[^.]+$/, "");
  var shortName = base.length > MAXLEN ? base.slice(0, MAXLEN - 1) + "…" : base;
  outlet(0, "text", shortName);
  change = new Task(function () {
    if (!alive || epoch !== generation || !owns(epoch)) return;
    change = null;
    // A failed replacement must not leave the preceding sample audible.
    emptyBuffer();
    replacing = true;
    outlet(1, "replace", resolved);
    if (!alive || epoch !== generation || !owns(epoch)) return;
    // buffer~ completion and the two delayed checks share the current epoch.
    // A completion during Clear is ignored because replacing is false.
    scheduleCheck(epoch, 150, false);
    scheduleCheck(epoch, 800, true);
  }, this);
  change.schedule(20);
}
function scheduleCheck(epoch, delay, finalCheck) {
  var t = new Task(function () { readChannels(epoch, finalCheck); }, this);
  checks.push(t);
  t.schedule(delay);
}
function readChannels(epoch, finalCheck) {
  if (!alive || epoch !== generation || !owns(epoch) || !replacing || !G[voice]) return;
  var n = 2;
  try {
    var b = new Buffer("sample" + voice);
    if (!(b.framecount() > 0) || !(b.length() > 0)) { if (finalCheck) PENDING[voice] = 0; return; }
    n = b.channelcount();
  } catch (e) { if (finalCheck) PENDING[voice] = 0; return; }
  PENDING[voice] = 0;
  n = n >= 2 ? 2 : 1;
  if (n != last) post("Moiré voice " + voice + ": " + (n == 1 ? "mono file, played on both sides" : "stereo file") + "\n");
  last = n;
  outlet(2, n);   // 1 = feed the left channel to the right side too
}
function loaded() { readChannels(generation); }
function anything() {
  var a = arrayfromargs(arguments);
  handle(messagename == "symbol" ? String(a[0]) : [messagename].concat(a).join(" "));
}
function msg_int(v) { if (v === 0) clearSample(); }
function msg_float(v) { if (v === 0) clearSample(); }
function notifydeleted() {
  var owned = owns(generation);
  alive = false;
  cancelTasks();
  generation++;
  // An old document's late deletion must not clear a newer owner's pending
  // state. Normal close releases its own cache and invalidates queued notes.
  if (owned) { PENDING[voice + '_epoch'] = generation; PENDING[voice] = 0; G[voice] = null; }
}
cancelTasks.local = beginChange.local = emptyBuffer.local = clearSample.local = 1;
handle.local = scheduleCheck.local = readChannels.local = owns.local = 1;
