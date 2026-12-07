// Moiré recording. Rec asks what to record (Mix, or Mix + stems); click Rec again to stop.
// Stems: one stereo WAV per voice (after its fader), the echo return and the spring return, all opened and started together,
// named "Moire <date time> <part>.wav" in Moire/recordings so they line up in any DAW.
// In: click | choose mix|stems|cancel.  Out 0..10: sfrecord~ (mix, A..H, echo, spring).  Out 11: the Rec button label.
include("moire.paths.js");
autowatch = 1; inlets = 1;
var PARTS = ["mix", "A", "B", "C", "D", "E", "F", "G", "H", "echo", "spring"];
outlets = PARTS.length + 2;   // last: the choice row (show 0/1)
var DLG = ["recdlg_bg", "recdlg_t", "recdlg_mix", "recdlg_stems", "recdlg_cancel"], rec = 0, open_ = [];
function two(n) { return (n < 10 ? "0" : "") + n; }
function home() { return moire_home(this.patcher); }

function folder() { return home() + "recordings/"; }
function dialog(show) { outlet(PARTS.length + 1, "show", show ? 1 : 0); }
function label() { outlet(PARTS.length, "text", rec ? "●Rec" : "Rec"); }
function click() {
  if (rec) { for (var i = 0; i < open_.length; i++) outlet(open_[i], 0); rec = 0; open_ = []; post("Moiré recording stopped\n"); label(); return; }
  dialog(1);
}
function choose(what) {
  dialog(0); if (what == "cancel") return;
  var d = new Date(), stamp = "Moire " + d.getFullYear() + "-" + two(d.getMonth() + 1) + "-" + two(d.getDate()) + " " + two(d.getHours()) + two(d.getMinutes()) + two(d.getSeconds());
  open_ = what == "stems" ? [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10] : [0];
  var dir = folder();
  for (var i = 0; i < open_.length; i++) outlet(open_[i], "open", dir + stamp + (open_[i] == 0 ? "" : " " + PARTS[open_[i]]) + ".wav");
  for (var i = 0; i < open_.length; i++) outlet(open_[i], 1);   // start them together, after every file is open
  rec = 1; label(); post("Moiré recording " + (what == "stems" ? "mix + stems" : "mix") + " to " + dir + stamp + "\n");
}
function loadbang() { dialog(0); rec = 0; label(); }
