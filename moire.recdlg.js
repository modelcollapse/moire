// Moiré: the Rec choice row. Empty (draws nothing, ignores clicks) until "show 1"; then Record  [Mix] [Mix + stems] [Cancel].
// Out: choose mix | choose stems | choose cancel
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
autowatch = 1; inlets = 1; outlets = 1;
var on = 0, B = [["mix", "Mix", 84, 72], ["stems", "Mix + stems", 164, 120], ["cancel", "Cancel", 292, 80]];
function show(v) { on = v ? 1 : 0; mgraphics.redraw(); }
function sc() { return (box.rect[3] - box.rect[1]) / 24; }
function paint() {
  if (!on) return;
  var s = sc(), h = box.rect[3] - box.rect[1];
  mgraphics.set_source_rgba(1, 1, 1, 1); mgraphics.rectangle(0, 0, 380 * s, h); mgraphics.fill();
  mgraphics.select_font_face("Helvetica Bold"); mgraphics.set_font_size(12.5 * s); mgraphics.set_source_rgba(0, 0, 0, 1);
  mgraphics.move_to(0, h / 2 + 4.5 * s); mgraphics.show_text("Record");
  mgraphics.select_font_face("Helvetica"); mgraphics.set_font_size(12 * s);
  for (var i = 0; i < B.length; i++) {
    var x = B[i][2] * s, w = B[i][3] * s;
    mgraphics.set_source_rgba(0, 0, 0, 1); mgraphics.set_line_width(1);
    mgraphics.rectangle(x + 0.5, 1.5, w - 1, h - 3); mgraphics.stroke();
    var m = mgraphics.text_measure(B[i][1]); mgraphics.move_to(x + (w - m[0]) / 2, h / 2 + 4 * s); mgraphics.show_text(B[i][1]);
  }
}
function onclick(x, y) {
  if (!on) return;
  var s = sc();
  for (var i = 0; i < B.length; i++) if (x >= B[i][2] * s && x <= (B[i][2] + B[i][3]) * s) { on = 0; mgraphics.redraw(); outlet(0, "choose", B[i][0]); return; }
}
onclick.local = 1;
