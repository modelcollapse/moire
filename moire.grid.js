// Moiré step view (jsui). Eight rows, one per voice, 32 columns.
// A-D, G, H: column = count mod 32. Up to the red line: what each voice played this lap. After the line: what it will play
// (worked out from its numbers, offsets and mutes, so turning a knob redraws what's coming).
// E, F: column = the voice's own step; a black square = this step will play (click to toggle), dot = off.
// One thin red line down the view = the shared clock.
// In:  count n | hit X | pos E k | step E k 0/1 | len E n | start E n | cpos n | dpos n (C's and D's own counters)
// Out: E k 0/1 (a step was clicked) | len E n (shift-click: the clicked step becomes the last step) | start E n (alt-click: the first step)
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
autowatch = 1; inlets = 1; outlets = 1;
var ROWS = "ABCDEFGH", N = 32;
var now = 0, cpos = 0, dpos = 0, hits = {}, prog = { E: [], F: [] }, pos = { E: -1, F: -1 }, len = { E: N, F: N }, start = { E: 1, F: 1 }, col = -1;
for (var r = 0; r < 8; r++) { hits[ROWS[r]] = []; for (var c = 0; c < N; c++) hits[ROWS[r]][c] = 0; }
for (var c = 0; c < N; c++) { prog.E[c] = 0; prog.F[c] = 0; }
// ---- forecast: will voice v play j steps from now? (same rules as the patch) ----
function val(n, d) { var o = this.patcher.getnamed(n); if (!o) return d; var x = o.getvalueof(); x = Number((x instanceof Array) ? x[0] : x); return isNaN(x) ? d : x; }
function md(a, b) { b = Math.max(1, Math.round(b)); return ((a % b) + b) % b; }
var P = {};
function readall() {   // once per paint: every number and mute the forecast needs
  var n = ["A_Cycle1", "A_Cycle2", "A_Cycle3", "B_Every", "B_Offset", "G_Every", "G_Offset", "H_Every", "H_Offset", "C_Lane1", "C_Lane2", "C_Length", "D_Phrase", "D_Every1", "D_Every2"];
  for (var i = 0; i < n.length; i++) P[n[i]] = val(n[i], 1);
  var m = ["t2", "t3", "t4", "mute_B_Every", "mute_C_Lane_1", "mute_C_Lane_2", "mute_D_Phrase", "mute_G_Every", "mute_H_Every"];
  for (var i = 0; i < m.length; i++) P[m[i]] = val(m[i], 1);
}
function will(v, j) {
  var n = now + j;
  switch (v) {
    case "A": return (P.t2 && md(n, P.A_Cycle1) == 0) || (P.t3 && md(n, P.A_Cycle2) == 0) || (P.t4 && md(n, P.A_Cycle3) == 0);
    case "B": return P.mute_B_Every && md(n, P.B_Every) == md(P.B_Offset, P.B_Every);
    case "G": return P.mute_G_Every && md(n, P.G_Every) == md(P.G_Offset, P.G_Every);
    case "H": return P.mute_H_Every && md(n, P.H_Every) == md(P.H_Offset, P.H_Every);
    case "C": var c = md(cpos + j, P.C_Length + 1); return (P.mute_C_Lane_1 && md(c, P.C_Lane1) == 0) || (P.mute_C_Lane_2 && md(c, P.C_Lane2) == 0);
    case "D": var x = dpos + j; return P.mute_D_Phrase && (md(x, P.D_Every1) == 0 || md(md(x, P.D_Phrase), P.D_Every2) == 0);
  }
  return false;
}
function editable(v) { return v == "E" || v == "F"; }
function count(n) {
  now = n; col = ((n % N) + N) % N;
  for (var r = 0; r < 8; r++) { var v = ROWS[r]; if (!editable(v)) hits[v][col] = 0; }
  mgraphics.redraw();
}
function pos_(v, k) {}
function anything() {
  var a = arrayfromargs(arguments);
  if (messagename == "hit") {
    var v = String(a[0]);
    var c = editable(v) ? pos[v] : col;
    if (c >= 0 && c < N) hits[v][c] = 1;
  } else if (messagename == "pos") {
    var v = String(a[0]), k = a[1];
    if (editable(v) && k >= 0 && k < N) { pos[v] = k; hits[v][k] = 0; }
  } else if (messagename == "len") {
    var v = String(a[0]);
    if (editable(v)) len[v] = Math.max(1, Math.min(N, a[1]));
  } else if (messagename == "cpos") { cpos = a[0]; return;
  } else if (messagename == "dpos") { dpos = a[0]; return;
  } else if (messagename == "start") {
    var v = String(a[0]);
    if (editable(v)) start[v] = Math.max(1, Math.min(N, a[1]));
  } else if (messagename == "step") {
    var v = String(a[0]);
    if (editable(v)) prog[v][a[1]] = a[2] ? 1 : 0;
  }
  mgraphics.redraw();
}
function geom() {
  var w = box.rect[2] - box.rect[0], h = box.rect[3] - box.rect[1];
  var s = w / 1024;                       // 1 at house-style size, 1.25 full screen
  var lab = 36 * s, top = 18 * s;
  return { w: w, h: h, s: s, lab: lab, top: top, cw: (w - lab) / N, rh: (h - top) / 8 };
}
function paint() {
  var g = geom(), s = g.s;
  mgraphics.set_source_rgba(1, 1, 1, 1); mgraphics.rectangle(0, 0, g.w, g.h); mgraphics.fill();
  nowline();   // behind the squares
  readall();
  mgraphics.select_font_face("Helvetica");
  // step numbers every 4
  mgraphics.set_font_size(11 * s); mgraphics.set_source_rgba(0.4, 0.4, 0.4, 1);
  for (var c = 0; c < N; c += 4) { mgraphics.move_to(g.lab + c * g.cw + 2 * s, 12 * s); mgraphics.show_text(String(c + 1)); }
  var sq = Math.min(g.cw, g.rh) * 0.62;   // square cells, never squashed
  for (var r = 0; r < 8; r++) {
    var v = ROWS[r], y0 = g.top + r * g.rh, cy = y0 + g.rh / 2;
    mgraphics.set_font_size(13 * s); mgraphics.set_source_rgba(0, 0, 0, 1);
    mgraphics.select_font_face("Helvetica Bold");
    mgraphics.move_to(4 * s, cy + 4.5 * s); mgraphics.show_text(v);
    mgraphics.select_font_face("Helvetica");
    var here = editable(v) ? pos[v] : col;
    var end = editable(v) ? len[v] : N, first = editable(v) ? Math.min(start[v], end) - 1 : 0;
    for (var c = first; c < end; c++) {
      var cx = g.lab + c * g.cw + g.cw / 2, x = cx - sq / 2, y = cy - sq / 2;
      var hit = editable(v) ? prog[v][c] : (c <= col ? hits[v][c] : will(v, c - col));   // E, F: will play; others: played up to the line, will play after it
      if (hit) { mgraphics.set_source_rgba(0, 0, 0, 1); mgraphics.rectangle(x, y, sq, sq); mgraphics.fill(); }
      else { mgraphics.set_source_rgba(0.55, 0.55, 0.55, 1); mgraphics.rectangle(cx - 1.5 * s, cy - 1.5 * s, 3 * s, 3 * s); mgraphics.fill(); }

    }
    if (editable(v) && first > 0) {   // step start: a black bar before the first step
      var sx = g.lab + first * g.cw - 1.5 * s;
      mgraphics.set_source_rgba(0, 0, 0, 1); mgraphics.rectangle(sx, y0 + 2 * s, 3 * s, g.rh - 4 * s); mgraphics.fill();
      mgraphics.set_font_size(11 * s); mgraphics.set_source_rgba(0.4, 0.4, 0.4, 1);
      var t_ = "start " + (first + 1), m_ = mgraphics.text_measure(t_); mgraphics.move_to(sx - m_[0] - 5 * s, cy + 4 * s); mgraphics.show_text(t_);
    }
    if (editable(v) && end < N) {   // step end: a black bar after the last step, only when the loop is shortened
      var ex = g.lab + end * g.cw - 1.5 * s;
      mgraphics.set_source_rgba(0, 0, 0, 1); mgraphics.rectangle(ex, y0 + 2 * s, 3 * s, g.rh - 4 * s); mgraphics.fill();
      if (end < N) {
        mgraphics.set_font_size(11 * s); mgraphics.set_source_rgba(0.4, 0.4, 0.4, 1);
        mgraphics.move_to(ex + 7 * s, cy + 4 * s); mgraphics.show_text("end " + end);
      }
    }
  }
}
function nowline() {   // the shared clock: one thin red line down the whole view
  var g = geom(), s = g.s; if (col < 0) return;
  var cx = g.lab + col * g.cw + g.cw / 2;
  mgraphics.set_source_rgba(0.85, 0.1, 0.1, 1); mgraphics.rectangle(cx - 1 * s, g.top, 2 * s, g.h - g.top); mgraphics.fill();
}
function onclick(x, y, but, cmd, shift, capslock, option, ctrl) {
  var g = geom();
  var r = Math.floor((y - g.top) / g.rh), c = Math.floor((x - g.lab) / g.cw);
  if (r < 0 || r > 7 || c < 0 || c >= N) return;
  var v = ROWS[r];
  if (!editable(v)) return;
  if (shift) { len[v] = c + 1; outlet(0, "len", v, c + 1); mgraphics.redraw(); return; }
  if (option) { start[v] = Math.min(c + 1, len[v]); outlet(0, "start", v, start[v]); mgraphics.redraw(); return; }
  if (c >= len[v] || c < start[v] - 1) return;
  prog[v][c] = prog[v][c] ? 0 : 1;
  outlet(0, v, c, prog[v][c]);
  mgraphics.redraw();
}
onclick.local = 1;
