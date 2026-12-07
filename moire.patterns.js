// Moiré patterns: numbered squares across the width. Click = play that pattern. Shift-click = store the current rhythm there (saved at once).
// A pattern holds every voice's rhythm numbers and the E / F steps (names come from the patch: "names ...").
// Black = stored, white = empty, red frame = the pattern now playing. Kept in moire.patterns.json next to the patch.
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
autowatch = 1; inlets = 1; outlets = 1;
include("moire.paths.js");
var N = 16, GAP = 6, SZ = 34, cur = 0, NAMES = [], FILE = "moire.patterns.json", P = {};
var CHAIN = [], BARS = 4, CHON = 0, CI = -1, CHSTARTED = 0, CHTICKS = 0;
function home() { return moire_home(this.patcher); }
function path() { return home() + FILE; }
function load() {
  var d = new Dict();
  try { d.import_json(path()); var j = JSON.parse(d.stringify()); P = j.slots || {}; CHAIN = j.chain || []; BARS = j.bars || 4; } catch (e) { P = {}; }
  show();
}
function show() {   // put the saved chain back in its box and the bars in their number
  var t = this.patcher.getnamed("chain_text"); if (t) { if (CHAIN.length) t.message("set", CHAIN); else t.message("clear"); }
  var b = this.patcher.getnamed("chain_bars"); if (b) b.message("set", BARS);
}
function save() { var d = new Dict(); d.parse(JSON.stringify({ slots: P, chain: CHAIN, bars: BARS })); try { d.export_json(path()); } catch (e) { post("Moiré patterns: could not save " + e + "\n"); } }
function names() { NAMES = arrayfromargs(arguments); load(); mgraphics.redraw(); }
function store(n) {
  var s = {};
  for (var i = 0; i < NAMES.length; i++) { var o = this.patcher.getnamed(NAMES[i]); if (o) { var v = o.getvalueof(); s[NAMES[i]] = (v instanceof Array) ? v[0] : v; } }
  var G = new Global("moire_samples"), V = "ABCDEFGH";
  // New patterns preserve an explicitly empty voice. Old missing keys still
  // retain their original meaning: leave that voice's current sample alone.
  for (var j = 0; j < V.length; j++) s["sample" + V[j]] = G[V[j]] || 0;
  P[n] = s; cur = n; save(); mgraphics.redraw();
}
function recall(n) {
  var s = P[n]; if (!s) return;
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
  cur = n; outlet(0, n); mgraphics.redraw();
}
function sq() { var w = box.rect[2] - box.rect[0], h = box.rect[3] - box.rect[1]; SZ = h - 2; N = Math.max(1, Math.floor((w + GAP) / (SZ + GAP))); return SZ; }   // as many squares as fit the width
function paint() {
  var s = sq(), h = box.rect[3] - box.rect[1], y = (h - s) / 2;
  mgraphics.select_font_face("Helvetica"); mgraphics.set_font_size(Math.round(s * 0.42));
  for (var i = 0; i < N; i++) {
    var x = i * (s + GAP), n = i + 1, on = !!P[n];
    mgraphics.rectangle(x + 0.5, y + 0.5, s - 1, s - 1);
    mgraphics.set_source_rgba(on ? 0 : 1, on ? 0 : 1, on ? 0 : 1, 1); mgraphics.fill_preserve();
    mgraphics.set_source_rgba(0, 0, 0, 1); mgraphics.set_line_width(1); mgraphics.stroke();
    if (n == cur) { mgraphics.set_source_rgba(0.85, 0.1, 0.1, 1); mgraphics.set_line_width(3); mgraphics.rectangle(x + 1.5, y + 1.5, s - 3, s - 3); mgraphics.stroke(); }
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
  for (var t = 0; t < CHAIN.length; t++) { CI = (CI + 1) % CHAIN.length; if (P[CHAIN[CI]]) { recall(CHAIN[CI]); return; } }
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
