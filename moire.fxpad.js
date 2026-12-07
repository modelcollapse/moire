// Global effects return pad, adapted from the author's Field Kit fk_fx_pad.js.
// The existing effects and their native Return controls own the sound and state.
// In: source <Echo_Return 0..1> <Spring_Return 0..1>
//     modulation <echo LFO bitmask> <spring LFO bitmask> | unavailable
// Out: point <echo> <spring> <editEcho 0/1> <editSpring 0/1>
// Click anywhere in the field, then drag relatively: clicking alone never jumps.
autowatch = 1; inlets = 1; outlets = 1;
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
var ink = { background: [1, 1, 1, 1], surface: [0.985, 0.985, 0.985, 1],
  grid: [0.84, 0.84, 0.84, 1], text: [0, 0, 0, 1], muted: [0.42, 0.42, 0.42, 1] };
var echo = 0, spring = 0, ready = false, echoLfos = 0, springLfos = 0, drag = null;
function clamp(v) { return Math.max(0, Math.min(1, v)); }
function source(x, y) {
  if (typeof x !== 'number' || typeof y !== 'number' || !isFinite(x) || !isFinite(y)) return;
  x = clamp(x); y = clamp(y);
  if (ready && echo === x && spring === y) return;
  echo = x; spring = y; ready = true; mgraphics.redraw();
}
function unavailable() { drag = null; if (ready) { ready = false; mgraphics.redraw(); } }
function modulation(x, y) {
  if (!isFinite(x) || !isFinite(y)) return;
  x = Math.max(0, Math.floor(x)) & 255; y = Math.max(0, Math.floor(y)) & 255;
  if (echoLfos === x && springLfos === y) return;
  echoLfos = x; springLfos = y; mgraphics.redraw();
}
function bounds() {
  var w = Math.max(280, box.rect[2] - box.rect[0]), h = Math.max(180, box.rect[3] - box.rect[1]);
  return { width: w, height: h, left: 58, right: w - 20, top: 68, bottom: h - 30 };
}
function colour(c) { mgraphics.set_source_rgba(c[0], c[1], c[2], c[3]); }
function rectangle(x, y, w, h, c) { colour(c); mgraphics.rectangle(x, y, w, h); mgraphics.fill(); }
function rule(x1, y1, x2, y2, c) { colour(c); mgraphics.set_line_width(1); mgraphics.move_to(x1, y1); mgraphics.line_to(x2, y2); mgraphics.stroke(); }
function label(s, x, y, c, center) {
  colour(c); if (center) x -= mgraphics.text_measure(s)[0] / 2;
  mgraphics.move_to(x, y); mgraphics.show_text(s);
}
function percent(v) { return (v * 100).toFixed(1) + '%'; }
function paint() {
  var g = bounds(), i, x, y;
  rectangle(0, 0, g.width, g.height, ink.background);
  mgraphics.select_font_face('Helvetica'); mgraphics.set_font_size(12);
  label('X · ECHO RETURN  ' + (ready ? percent(echo) : '—'), 14, 24, ink.text);
  var ys = 'Y · SPRING RETURN  ' + (ready ? percent(spring) : '—');
  label(ys, g.width - 16 - mgraphics.text_measure(ys)[0], 24, ink.text);
  mgraphics.set_font_size(10);
  var status = !ready ? 'Waiting for FX return controls' : (echoLfos || springLfos) ?
    'LFO ACTIVE · ' + (echoLfos ? 'ECHO' : '') + (echoLfos && springLfos ? ' + ' : '') + (springLfos ? 'SPRING' : '') + ' · drag edits base' :
    'Raise Echo/Spring sends on voices, then blend here';
  label(status, g.width / 2, 46, ink.muted, true);
  rectangle(g.left, g.top, g.right - g.left, g.bottom - g.top, ink.surface);
  for (i = 0; i <= 4; i++) {
    x = g.left + (g.right - g.left) * i / 4; y = g.top + (g.bottom - g.top) * i / 4;
    rule(x, g.top, x, g.bottom, ink.grid); rule(g.left, y, g.right, y, ink.grid);
  }
  label('100%', 7, g.top + 4, ink.muted); label('0%', 19, g.bottom + 4, ink.muted);
  label('0%', g.left, g.bottom + 20, ink.muted, true);
  label('ECHO →', (g.left + g.right) / 2, g.bottom + 20, ink.text, true);
  label('100%', g.right, g.bottom + 20, ink.muted, true);
  if (!ready) return;
  x = g.left + echo * (g.right - g.left); y = g.bottom - spring * (g.bottom - g.top);
  rule(g.left, y, g.right, y, ink.muted); rule(x, g.top, x, g.bottom, ink.muted);
  colour(ink.text); mgraphics.ellipse(x - 7, y - 7, 14, 14); mgraphics.fill();
}
function onclick(x, y) {
  drag = null; var g = bounds();
  if (!ready || !isFinite(x) || !isFinite(y) || x < g.left || x > g.right || y < g.top || y > g.bottom) return;
  drag = { x: x, y: y, echo: echo, spring: spring, sentEcho: echo, sentSpring: spring, last: -Infinity };
}
function movePad(x, y, force) {
  if (!drag || !isFinite(x) || !isFinite(y)) return;
  var now = Date.now(); if (!force && now - drag.last < 20) return;
  var g = bounds(), a = clamp(drag.echo + (x - drag.x) / (g.right - g.left)),
    b = clamp(drag.spring - (y - drag.y) / (g.bottom - g.top));
  var editEcho = Math.abs(a - drag.sentEcho) > 1e-9, editSpring = Math.abs(b - drag.sentSpring) > 1e-9;
  if (!editEcho && !editSpring) return;
  drag.last = now; drag.sentEcho = a; drag.sentSpring = b;
  source(editEcho ? a : echo, editSpring ? b : spring);
  outlet(0, 'point', a, b, editEcho ? 1 : 0, editSpring ? 1 : 0);
}
function ondrag(x, y, button) { movePad(x, y, !button); if (!button) drag = null; }
function onmouseup(x, y) { movePad(x, y, true); drag = null; }
function onresize() { mgraphics.redraw(); }
clamp.local = bounds.local = colour.local = rectangle.local = rule.local = label.local = percent.local = movePad.local = 1;
