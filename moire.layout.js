// Moiré layout: folding sections. Arguments: name top height, name top height, ... (presentation pixels, as built, all open).
// Each section's body (top .. top+height) hides when folded, and everything below moves up by its height. The window follows.
// Messages: toggle <name> | show <name> | hide <name> | bar <scripting name> <width> (a progress bar: new width, kept where its section is now).
// Out: <name> 0/1 after each change.
autowatch = 1; inlets = 1; outlets = 1;
var S = {}, order = [], PAD = 72, objs = null, placed = 0;
for (var i = 1; i + 2 < jsarguments.length; i += 3) { S[jsarguments[i]] = { top: jsarguments[i + 1], h: jsarguments[i + 2], open: 1 }; order.push(jsarguments[i]); }
function collect() {
  objs = [];
  var o = this.patcher.firstobject;
  while (o) { if (o.getboxattr("presentation") && String(o.varname).indexOf("recdlg") != 0) {   // the Rec choice box shows and hides itself
 var r = o.getboxattr("presentation_rect"); if (r) objs.push({ o: o, r: r.slice(0) }); } o = o.nextobject; }
}
function place(y) {   // [shift, hide] for something built at height y
  var shift = 0, hide = 0;
  for (var k = 0; k < order.length; k++) {
    var s = S[order[k]]; if (s.open) continue;
    if (y >= s.top - 0.5 && y < s.top + s.h - 0.5) hide = 1;
    else if (y >= s.top + s.h - 0.5) shift += s.h;
  }
  return [shift, hide];
}
var BARS = {};
function bar(name, w) {
  if (!objs) collect();
  var e = BARS[name];
  if (!e) { for (var i = 0; i < objs.length; i++) if (objs[i].o.varname == name) { e = BARS[name] = objs[i]; break; } }
  if (!e) return;
  var p = place(e.r[1]); e.w = w;
  if (!p[1]) e.o.setboxattr("presentation_rect", [e.r[0], e.r[1] - p[0], w, e.r[3]]);
}
function layout() {
  if (!objs) collect();
  var bottom = 0;
  for (var i = 0; i < objs.length; i++) {
    var e = objs[i], y = e.r[1], p = place(y), shift = p[0], hide = p[1];
    e.o.setboxattr("hidden", hide);
    // Native UI controls in a standalone can remain visible with Hide on Lock alone.
    // Keep the initial object list cached so a later Show restores presentation membership.
    e.o.setboxattr("presentation", hide ? 0 : 1);
    e.o.setboxattr("presentation_rect", [e.r[0], y - shift, e.w != null ? e.w : e.r[2], e.r[3]]);
    if (!hide) bottom = Math.max(bottom, y - shift + e.r[3]);
  }
  var w = this.patcher.wind;
  if (w) {   // fit the screen: never wider or taller than it, so the whole window (and its scroll bars) can be reached
    var MAXW = 1420, MAXH = 1060;   // Bryan's screen: 1728 x 1117
    w.size = [MAXW, Math.min(MAXH, bottom + PAD)];
    if (!placed) { w.location = [6, 44]; placed = 1; }   // top left, just under the menu bar, the first time
  }
}
function set(name, v) { var s = S[name]; if (!s) return; s.open = v ? 1 : 0; layout(); outlet(0, name, s.open); }
function toggle(name) { var s = S[name]; if (s) set(name, !s.open); }
function show(name) { set(name, 1); } function hide(name) { set(name, 0); }
