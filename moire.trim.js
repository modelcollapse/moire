// Read trim and pitch at each accepted hit, before dispatching one poly~ voice.
// Existing notes latch their own rate/duration; moving controls affects the next hit.
autowatch = 1; inlets = 1; outlets = 1;
function val(name, fallback) {
  var o = this.patcher.getnamed(name); if (!o) return fallback;
  var x = o.getvalueof(); x = x instanceof Array ? x[0] : x;
  return typeof x == 'number' && isFinite(x) ? x : fallback;
}
function hit(v) {
  if (!/^[A-H]$/.test(v)) return;
  var b, L = 0, frames = 0;
  try { b = new Buffer('sample' + v); L = b.length(); frames = b.framecount(); } catch (e) { return; }
  if (!(L > 0) || !(frames > 0)) return;
  var frame = L / frames;
  var start = Math.max(0, Math.min(1, val(v + '_SampleStart', 0))) * L;
  var end = Math.min(L, start + Math.max(0.02, Math.min(1, val(v + '_SampleLength', 1))) * L);
  var span = end - start; if (span < frame) return;
  var reverse = val(v + '_Reverse', 0) > 0;
  var rate = Math.pow(2, Math.max(-12, Math.min(12, val(v + '_Pitch', 0))) / 12);
  messnamed('vpos_' + v, reverse ? end - frame : start);
  messnamed('vrate_' + v, reverse ? -rate : rate);
  messnamed('vtime_' + v, span / rate);
  outlet(0, v); messnamed('played_' + v, 'bang');
}
