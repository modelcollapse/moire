// Read trim and pitch at each accepted hit, before dispatching one poly~ voice.
// Existing notes latch their own rate/duration; moving controls affects the next hit.
autowatch = 1; inlets = 1; outlets = 1;
var SAMPLES = null, PENDING = null, QUEUED = {}, LOAD_WAIT = 1500;
try { SAMPLES = new Global('moire_samples'); PENDING = new Global('moire_sample_pending'); } catch (e) {}
function val(name, fallback) {
  var o = this.patcher.getnamed(name); if (!o) return fallback;
  var x = o.getvalueof(); x = x instanceof Array ? x[0] : x;
  return typeof x == 'number' && isFinite(x) ? x : fallback;
}
function parameters(v) {
  return { start: Math.max(0, Math.min(1, val(v + '_SampleStart', 0))),
    length: Math.max(0.02, Math.min(1, val(v + '_SampleLength', 1))),
    reverse: val(v + '_Reverse', 0) > 0,
    rate: Math.pow(2, Math.max(-12, Math.min(12, val(v + '_Pitch', 0))) / 12) };
}
function state(v) {
  return { path: SAMPLES ? SAMPLES[v] : undefined, pending: PENDING ? PENDING[v] === 1 : false,
    epoch: PENDING ? Number(PENDING[v + '_epoch']) || 0 : 0 };
}
function cancel(v) { var q = QUEUED[v]; if (q) { q.task.cancel(); delete QUEUED[v]; } }
function queue(v, s) {
  var q = QUEUED[v];
  if (q && q.epoch === s.epoch) return; // one original boundary hit, not a burst after loading
  cancel(v);
  q = { epoch: s.epoch, parameters: parameters(v), deadline: Date.now() + LOAD_WAIT };
  q.task = new Task(function () { retry(v, q.epoch); }, this);
  QUEUED[v] = q;
  q.task.schedule(5);
}
function retry(v, epoch) {
  var q = QUEUED[v], s = state(v);
  if (!q || q.epoch !== epoch) return;
  if (s.epoch !== epoch || !s.path || Date.now() >= q.deadline) { cancel(v); return; }
  if (s.pending) { q.task.schedule(5); return; }
  var p = q.parameters;
  cancel(v);
  dispatch(v, p);
}
function hit(v) {
  if (!/^[A-H]$/.test(v)) return;
  var s = state(v);
  if (s.path === null) { cancel(v); return; }
  if (s.pending) { if (s.path) queue(v, s); else cancel(v); return; }
  // A normal hit arriving immediately after load does not cancel its earlier
  // eligible boundary hit. The queued hit retains its own original parameters.
  var q = QUEUED[v];
  if (q) retry(v, q.epoch);
  dispatch(v, parameters(v));
}
function dispatch(v, p) {
  var b, L = 0, frames = 0;
  try { b = new Buffer('sample' + v); L = b.length(); frames = b.framecount(); } catch (e) { return; }
  if (!(L > 0) || !(frames > 0)) return;
  var frame = L / frames;
  var start = p.start * L;
  var end = Math.min(L, start + p.length * L);
  var span = end - start; if (span < frame) return;
  messnamed('vpos_' + v, p.reverse ? end - frame : start);
  messnamed('vrate_' + v, p.reverse ? -p.rate : p.rate);
  messnamed('vtime_' + v, span / p.rate);
  outlet(0, v); messnamed('played_' + v, 'bang');
}
function notifydeleted() { for (var v in QUEUED) cancel(v); }
parameters.local = state.local = cancel.local = queue.local = retry.local = dispatch.local = 1;
