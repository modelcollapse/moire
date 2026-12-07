// Moiré stereo field. Adapted from this project's Performance 8 / Field Kit jsui.
// This is a view of existing voice controls, not a second mixer or DSP stage.
// In: source <0..7> <pan -1..1> <level -70..6 dB> | unavailable <0..7>
//     modulation <0..7> <pan LFO bitmask> <level LFO bitmask> | select <0..7>
//     audibility <0..7> <mute 0/1> <solo 0/1> <quiet due to other solo 0/1>
// Out: point <0..7> <pan> <dB> <editPan 0/1> <editLevel 0/1>
//      select <0..7> (navigation only; the bridge ignores it)
// A click selects without moving. Dragging uses a relative offset, is throttled
// to 20 ms, and flushes the last pointer position on release. No load defaults.
autowatch = 1; inlets = 1; outlets = 1;
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
var ink = { background: [1, 1, 1, 1], surface: [0.985, 0.985, 0.985, 1],
  grid: [0.84, 0.84, 0.84, 1], text: [0, 0, 0, 1], muted: [0.42, 0.42, 0.42, 1] };
var tracks = [], selected = 0, drag = null;
for (var i = 0; i < 8; i++) tracks.push({ pan: 0, level: 0, ready: false, panLfos: 0, levelLfos: 0, mute: false, solo: false, quiet: false });
function clamp(v, lo, hi) { return Math.max(lo, Math.min(hi, v)); }
function validIndex(i) { return typeof i === 'number' && isFinite(i) && i >= 0 && i < 8 && i === Math.floor(i); }
function source(i, pan, level) {
  if (!validIndex(i) || typeof pan !== 'number' || typeof level !== 'number' || !isFinite(pan) || !isFinite(level)) return;
  var t = tracks[i]; pan = clamp(pan, -1, 1); level = clamp(level, -70, 6);
  if (t.ready && t.pan === pan && t.level === level) return;
  t.pan = pan; t.level = level; t.ready = true; mgraphics.redraw();
}
function unavailable(i) {
  if (!validIndex(i)) return;
  if (drag && drag.index === i) drag = null;
  if (tracks[i].ready) { tracks[i].ready = false; mgraphics.redraw(); }
}
function modulation(i, pan, level) {
  if (!validIndex(i) || !isFinite(pan) || !isFinite(level)) return;
  pan = Math.max(0, Math.floor(pan)) & 255; level = Math.max(0, Math.floor(level)) & 255;
  if (tracks[i].panLfos === pan && tracks[i].levelLfos === level) return;
  tracks[i].panLfos = pan; tracks[i].levelLfos = level; mgraphics.redraw();
}
function select(i) { if (validIndex(i) && selected !== i) { selected = i; mgraphics.redraw(); } }
function audibility(i, mute, solo, quiet) {
  if (!validIndex(i) || !isFinite(mute) || !isFinite(solo) || !isFinite(quiet)) return;
  var t = tracks[i]; mute = mute > 0; solo = solo > 0; quiet = quiet > 0;
  if (t.mute === mute && t.solo === solo && t.quiet === quiet) return;
  t.mute = mute; t.solo = solo; t.quiet = quiet; mgraphics.redraw();
}
function voiceStatus(t) { return t.mute ? (t.solo ? 'MUTE + SOLO' : 'MUTE') : t.solo ? 'SOLO' : t.quiet ? 'QUIET' : ''; }
function bounds() {
  var w = Math.max(240, box.rect[2] - box.rect[0]), h = Math.max(180, box.rect[3] - box.rect[1]);
  return { width: w, height: h, left: 48, right: w - 20, top: 88, bottom: h - 30,
    tabLeft: 12, tabTop: 6, tabHeight: 25, tabWidth: (w - 24) / 8, radius: 11 };
}
function trackPosition(t, g) { return [g.left + (t.pan + 1) * 0.5 * (g.right - g.left), g.bottom - (t.level + 70) / 76 * (g.bottom - g.top)]; }
function colour(c) { mgraphics.set_source_rgba(c[0], c[1], c[2], c[3]); }
function textLabel(s, x, y, c, center) {
  colour(c); if (center) x -= mgraphics.text_measure(s)[0] / 2;
  mgraphics.move_to(x, y); mgraphics.show_text(s);
}
function rectangle(x, y, w, h, c) { colour(c); mgraphics.rectangle(x, y, w, h); mgraphics.fill(); }
function rule(x1, y1, x2, y2, c) { colour(c); mgraphics.set_line_width(1); mgraphics.move_to(x1, y1); mgraphics.line_to(x2, y2); mgraphics.stroke(); }
function panText(v) { return Math.abs(v) < 0.0005 ? 'CENTER' : (Math.abs(v) * 100).toFixed(1) + '% ' + (v < 0 ? 'L' : 'R'); }
function levelText(v) { return (v > 0 ? '+' : '') + v.toFixed(1) + ' dB'; }
function marker(i, g) {
  if (!tracks[i].ready) return;
  var p = trackPosition(tracks[i], g), r = g.radius;
  var dim = tracks[i].mute || tracks[i].quiet, outline = dim ? ink.muted : ink.text;
  colour(i === selected ? outline : ink.background);
  mgraphics.ellipse(p[0] - r, p[1] - r, 2 * r, 2 * r); mgraphics.fill_preserve();
  colour(outline); mgraphics.set_line_width(i === selected ? 2 : 1); mgraphics.stroke();
  textLabel('ABCDEFGH'[i], p[0], p[1] + 4, i === selected ? ink.background : outline, true);
  var flag = tracks[i].mute ? 'M' : tracks[i].solo ? 'S' : tracks[i].quiet ? 'Q' : '';
  if (flag) { mgraphics.set_font_size(9); textLabel(flag, p[0] + 12, p[1] - 8, outline); mgraphics.set_font_size(12); }
}
function paint() {
  var g = bounds(), t = tracks[selected], i, x, y;
  rectangle(0, 0, g.width, g.height, ink.background);
  mgraphics.select_font_face('Helvetica'); mgraphics.set_font_size(12);
  for (i = 0; i < 8; i++) {
    x = g.tabLeft + i * g.tabWidth;
    rectangle(x + 2, g.tabTop, g.tabWidth - 4, g.tabHeight, i === selected ? ink.text : ink.background);
    var tag = voiceStatus(tracks[i]);
    textLabel('ABCDEFGH'[i] + (tag ? ' · ' + tag : ''), x + g.tabWidth / 2, g.tabTop + 17,
      i === selected ? ink.background : tracks[i].ready ? ink.text : ink.muted, true);
    if (i !== selected) rule(x + 2, g.tabTop + g.tabHeight, x + g.tabWidth - 2, g.tabTop + g.tabHeight, ink.grid);
  }
  mgraphics.set_font_size(12);
  textLabel('VOICE ' + 'ABCDEFGH'[selected], 14, 52, ink.text);
  textLabel('PAN  ' + (t.ready ? panText(t.pan) : '—'), g.width * 0.44, 52, ink.text, true);
  var lv = 'LEVEL  ' + (t.ready ? levelText(t.level) : '—');
  textLabel(lv, g.width - 16 - mgraphics.text_measure(lv)[0], 52, ink.text);
  mgraphics.set_font_size(10);
  var status = !t.ready ? 'Waiting for voice controls' : (t.panLfos || t.levelLfos) ?
    'LFO ACTIVE · ' + (t.panLfos ? 'PAN' : '') + (t.panLfos && t.levelLfos ? ' + ' : '') + (t.levelLfos ? 'LEVEL' : '') + ' · drag edits base' :
    'Drag a dot · X PAN · Y LEVEL';
  if (t.ready && voiceStatus(t)) status = (t.quiet && !t.mute ? 'QUIET (OTHER SOLO)' : voiceStatus(t)) + ' · ' + status;
  textLabel(status, g.width / 2, 71, ink.muted, true);
  rectangle(g.left, g.top, g.right - g.left, g.bottom - g.top, ink.surface);
  for (i = 0; i <= 4; i++) {
    x = g.left + (g.right - g.left) * i / 4;
    rule(x, g.top, x, g.bottom, i === 2 ? ink.muted : ink.grid);
  }
  var db = [6, -12, -36, -70];
  for (i = 0; i < db.length; i++) {
    y = g.bottom - (db[i] + 70) / 76 * (g.bottom - g.top);
    rule(g.left, y, g.right, y, ink.grid);
    textLabel((db[i] > 0 ? '+' : '') + db[i], 7, y + 4, ink.muted);
  }
  textLabel('dB', 7, g.top - 8, ink.muted);
  textLabel('L', g.left, g.bottom + 20, ink.text, true);
  textLabel('CENTER', (g.left + g.right) / 2, g.bottom + 20, ink.muted, true);
  textLabel('R', g.right, g.bottom + 20, ink.text, true);
  mgraphics.set_font_size(12);
  for (i = 0; i < 8; i++) if (i !== selected) marker(i, g);
  marker(selected, g);
}
function nearTrack(i, x, y, g) {
  if (!tracks[i].ready) return false;
  var p = trackPosition(tracks[i], g), dx = p[0] - x, dy = p[1] - y;
  return dx * dx + dy * dy <= 15 * 15;
}
function onclick(x, y) {
  var g = bounds(), i = selected; drag = null;
  if (y >= g.tabTop && y < g.tabTop + g.tabHeight && x >= g.tabLeft && x < g.width - g.tabLeft) {
    select(Math.floor((x - g.tabLeft) / g.tabWidth)); outlet(0, 'select', selected); return;
  }
  if (!nearTrack(i, x, y, g)) for (i = 7; i >= 0; i--) if (nearTrack(i, x, y, g)) break;
  if (i < 0) return;
  select(i); outlet(0, 'select', i);
  drag = { index: i, x: x, y: y, pan: tracks[i].pan, level: tracks[i].level,
    sentPan: tracks[i].pan, sentLevel: tracks[i].level, last: -Infinity };
}
function moveTrack(x, y, force) {
  if (!drag || !isFinite(x) || !isFinite(y)) return;
  var now = Date.now(); if (!force && now - drag.last < 20) return;
  var g = bounds(), pan = clamp(drag.pan + 2 * (x - drag.x) / (g.right - g.left), -1, 1),
    level = clamp(drag.level - 76 * (y - drag.y) / (g.bottom - g.top), -70, 6);
  var editPan = Math.abs(pan - drag.sentPan) > 1e-9, editLevel = Math.abs(level - drag.sentLevel) > 1e-9;
  if (!editPan && !editLevel) return;
  drag.last = now; drag.sentPan = pan; drag.sentLevel = level;
  // A horizontal gesture leaves an independently modulated Level alone, and vice versa.
  var t = tracks[drag.index]; source(drag.index, editPan ? pan : t.pan, editLevel ? level : t.level);
  outlet(0, 'point', drag.index, pan, level, editPan ? 1 : 0, editLevel ? 1 : 0);
}
function ondrag(x, y, button) { moveTrack(x, y, !button); if (!button) drag = null; }
function onmouseup(x, y) { moveTrack(x, y, true); drag = null; }
function onresize() { mgraphics.redraw(); }
clamp.local = validIndex.local = bounds.local = trackPosition.local = 1;
colour.local = textLabel.local = rectangle.local = rule.local = panText.local = levelText.local = 1;
marker.local = nearTrack.local = moveTrack.local = voiceStatus.local = 1;
