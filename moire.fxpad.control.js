// Fixed global FX return adapter. No opening/default writes and no new DSP.
// In: point <echo 0..1> <spring 0..1> [editEcho=1] [editSpring=1]
//     visible <0/1> | bang (read-only immediate refresh).
// Outlet 0 -> view: source echo spring | modulation echoMask springMask | unavailable.
// Outlet 1 -> LFO: manualbase Echo_Return/Spring_Return value (edited axes only).
autowatch = 1; inlets = 1; outlets = 2;
var ORDER = [], lastSource = null, lastModulation = null, unavailableSent = false;
function range(name) { ORDER.push(name); }
include('moire.lfo.targets.js');
var polling = new Task(poll, this); polling.interval = 50;
function clamp(v) { return Math.max(0, Math.min(1, v)); }
function find(name) {
  var p = this.patcher, visited = [];
  for (var i = 0; p && i < 16; i++) {
    if (visited.indexOf(p) >= 0) break; visited.push(p);
    try { var o = p.getnamed(name); if (o) return o; } catch (e) {}
    try { p = p.parentpatcher; } catch (e2) { p = null; }
  }
  return null;
}
function value(o) {
  if (!o) return null;
  try {
    var v = o.getvalueof(); if (Array.isArray(v)) v = v[0];
    if (v === null || v === '' || typeof v === 'undefined') return null;
    v = Number(v); return isFinite(v) ? v : null;
  } catch (e) { return null; }
}
function readSource() {
  var x = value(find('Echo_Return')), y = value(find('Spring_Return'));
  if (x === null || y === null) {
    lastSource = null;
    if (!unavailableSent) { outlet(0, 'unavailable'); unavailableSent = true; }
    return;
  }
  unavailableSent = false;
  if (!lastSource || lastSource[0] !== x || lastSource[1] !== y) {
    lastSource = [x, y]; outlet(0, 'source', x, y);
  }
}
function poll() {
  var masks = [0, 0];
  for (var i = 0; i < 8; i++) {
    if (!(value(find('lfo_on' + (i + 1))) > 0)) continue;
    var target = value(find('lfo_target' + (i + 1)));
    if (target === null || target !== Math.floor(target) || target <= 0) continue;
    var name = ORDER[target - 1];
    if (name === 'Echo_Return') masks[0] |= 1 << i;
    else if (name === 'Spring_Return') masks[1] |= 1 << i;
  }
  if (!lastModulation || lastModulation[0] !== masks[0] || lastModulation[1] !== masks[1]) {
    lastModulation = masks; outlet(0, 'modulation', masks[0], masks[1]);
  }
  readSource();
}
function point(x, y, editEcho, editSpring) {
  if (typeof x !== 'number' || typeof y !== 'number' || !isFinite(x) || !isFinite(y)) return;
  var a = find('Echo_Return'), b = find('Spring_Return');
  if (!a || !b || value(a) === null || value(b) === null) { readSource(); return; }
  x = clamp(x); y = clamp(y);
  if (editEcho !== 0) { outlet(1, 'manualbase', 'Echo_Return', x); a.message('float', x); }
  if (editSpring !== 0) { outlet(1, 'manualbase', 'Spring_Return', y); b.message('float', y); }
  lastSource = null; readSource();
}
function bang() { lastSource = null; lastModulation = null; unavailableSent = false; poll(); }
function visible(v) { polling.cancel(); if (v) { bang(); polling.repeat(); } }
function loadbang() { bang(); } // The folding section explicitly starts/stops polling.
function notifydeleted() { polling.cancel(); }
range.local = clamp.local = find.local = value.local = readSource.local = poll.local = 1;
