// Moiré E / F fill: "Every N" turns on every Nth step from the Start step, like the other voices' numbers.
// 0 = hands off: the steps stay as you clicked them. After a fill you can still click single steps on or off.
// In: every E|F n | start E|F n.  Sets the hidden step toggles E01..E32 / F01..F32 (they tell the step view).
autowatch = 1; inlets = 1; outlets = 0;
var S = { E: { every: 0, start: 1 }, F: { every: 0, start: 1 } };
function two(n) { return (n < 10 ? "0" : "") + n; }
function fill(v) {
  var s = S[v]; if (!s || s.every < 1) return;
  for (var k = 1; k <= 32; k++) {
    var on = (k >= s.start && (k - s.start) % s.every == 0) ? 1 : 0;
    var o = this.patcher.getnamed(v + two(k)); if (o && Number(o.getvalueof()) != on) o.message("int", on);
  }
}
function every(v, n) { if (!S[v]) return; S[v].every = Math.max(0, Math.round(n)); fill(v); }
function start(v, n) { if (!S[v]) return; S[v].start = Math.max(1, Math.min(32, Math.round(n))); fill(v); }
