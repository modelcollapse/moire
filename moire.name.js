// Moiré sample name. Argument: voice letter (js moire.name.js A).
// In:  a file path (from pattr sampleX), or "loaded" when buffer~ sampleX has finished reading.
// Out 0: "text <short name>" for the sample button.  Out 1: "replace <path>" for buffer~.  Out 2: channel count (1 or 2).
include("moire.paths.js");
autowatch = 1; inlets = 1; outlets = 3;
var MAXLEN = 16;
var voice = jsarguments.length > 1 ? String(jsarguments[1]) : "A";
var G = new Global("moire_samples");   // the file each voice holds now (patterns store it)
function handle(path) {
  if (!/\.(wav|wave|aif|aiff|flac|mp3|m4a)$/i.test(path)) return;
  G[voice] = moire_sample_key(path);
  var base = path.replace(/^.*[\/:]/, "").replace(/\.[^.]+$/, "");
  var shortName = base.length > MAXLEN ? base.slice(0, MAXLEN - 1) + "…" : base;
  outlet(1, "replace", moire_sample_path(path, this.patcher));
  outlet(0, "text", shortName);
  // check the channel count once the file is in, without relying on buffer~'s done-bang
  for (var i = 0; i < checks.length; i++) { checks[i].cancel(); checks[i].schedule(i == 0 ? 150 : 800); }
}
var last = 0;
function loaded() {
  var n = 2;
  try { n = new Buffer("sample" + voice).channelcount(); } catch (e) {}
  n = n >= 2 ? 2 : 1;
  if (n != last) post("Moiré voice " + voice + ": " + (n == 1 ? "mono file, played on both sides" : "stereo file") + "\n");
  last = n;
  outlet(2, n);   // 1 = feed the left channel to the right side too
}
var checks = [new Task(loaded, this), new Task(loaded, this)];
function anything() {
  var a = arrayfromargs(arguments);
  handle(messagename == "symbol" ? String(a[0]) : [messagename].concat(a).join(" "));
}
function msg_int(v) { if (v == 0) G[voice] = null; }    // pattr sends 0 when empty: nothing to load
function msg_float(v) { }
