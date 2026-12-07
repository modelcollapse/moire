// Bridges Spatial to the instrument's existing named Pan/Level controls.
// Outlet 0 -> moire.spatial.js: source / unavailable / modulation / audibility (readback only).
// Outlet 1 -> moire.lfo.js: manualbase <name> <native value>, only for an explicit
// changed drag axis. The LFO hook updates its base without disabling/retargeting it.
// In: point <0..7> <pan> <dB> [editPan=1] [editLevel=1] | bang | visible <0/1>.
// Native float messages retain all existing audio, kit, FX and recording routes.
autowatch = 1; inlets = 1; outlets = 2;
var ORDER = [], lastSource = [], lastModulation = [], lastAudibility = [], unavailableSent = [];
function range(name) { ORDER.push(name); }
include('moire.lfo.targets.js');
var polling = new Task(poll, this); polling.interval = 50;
function validIndex(i) { return typeof i === 'number' && isFinite(i) && i >= 0 && i < 8 && i === Math.floor(i); }
function clamp(v, lo, hi) { return Math.max(lo, Math.min(hi, v)); }
function find(name) {
  var p = this.patcher, visited = [], i;
  for (i = 0; p && i < 16; i++) {
    if (visited.indexOf(p) >= 0) break; visited.push(p);
    try { var o = p.getnamed(name); if (o) return o; } catch (e) {}
    try { p = p.parentpatcher; } catch (e2) { p = null; }
  }
  return null;
}
function value(o) {
  if (!o) return null;
  try { var v = o.getvalueof(); if (Array.isArray(v)) v = v[0];
    if (v === null || v === '' || typeof v === 'undefined') return null;
    v = Number(v); return isFinite(v) ? v : null;
  } catch (e) { return null; }
}
function modulationMasks() {
  var masks = {}, i, on, target, name;
  for (i = 0; i < 8; i++) {
    on = value(find('lfo_on' + (i + 1))); if (!(on > 0)) continue;
    target = value(find('lfo_target' + (i + 1)));
    if (target === null || target !== Math.floor(target) || target <= 0) continue;
    name = ORDER[target - 1]; if (name) masks[name] = (masks[name] || 0) | (1 << i);
  }
  return masks;
}
function readVoice(i) {
  var v = 'ABCDEFGH'[i], pan = value(find(v + '_Pan')), level = value(find(v + '_Level'));
  if (pan === null || level === null) {
    lastSource[i] = null;
    if (!unavailableSent[i]) { outlet(0, 'unavailable', i); unavailableSent[i] = true; }
    return;
  }
  unavailableSent[i] = false;
  var old = lastSource[i];
  if (!old || old[0] !== pan || old[1] !== level) { lastSource[i] = [pan, level]; outlet(0, 'source', i, pan, level); }
}
function poll() {
  var masks = modulationMasks(), mutes = [], solos = [], anySolo = false;
  for (var k = 0; k < 8; k++) {
    mutes[k] = value(find('ABCDEFGH'[k] + '_AudioMute')) > 0 ? 1 : 0;
    solos[k] = value(find('ABCDEFGH'[k] + '_Solo')) > 0 ? 1 : 0;
    if (solos[k]) anySolo = true;
  }
  for (var i = 0; i < 8; i++) {
    var quiet = anySolo && !solos[i] ? 1 : 0, aud = lastAudibility[i];
    if (!aud || aud[0] !== mutes[i] || aud[1] !== solos[i] || aud[2] !== quiet) {
      lastAudibility[i] = [mutes[i], solos[i], quiet]; outlet(0, 'audibility', i, mutes[i], solos[i], quiet);
    }
    readVoice(i);
    var v = 'ABCDEFGH'[i], pan = masks[v + '_Pan'] || 0, level = masks[v + '_Level'] || 0, old = lastModulation[i];
    if (!old || old[0] !== pan || old[1] !== level) {
      lastModulation[i] = [pan, level]; outlet(0, 'modulation', i, pan, level);
    }
  }
}
function point(i, pan, level, editPan, editLevel) {
  if (!validIndex(i) || typeof pan !== 'number' || typeof level !== 'number' || !isFinite(pan) || !isFinite(level)) return;
  var v = 'ABCDEFGH'[i], p = find(v + '_Pan'), l = find(v + '_Level');
  if (!p || !l || value(p) === null || value(l) === null) { readVoice(i); return; }
  pan = clamp(pan, -1, 1); level = clamp(level, -70, 6);
  if (editPan !== 0) { outlet(1, 'manualbase', v + '_Pan', pan); p.message('float', pan); }
  if (editLevel !== 0) { outlet(1, 'manualbase', v + '_Level', level); l.message('float', level); }
  // Read the native controls after writing; do not invent another saved value.
  lastSource[i] = null; readVoice(i);
}
function select() {} // View navigation never changes a sound.
function bang() { lastSource = []; lastModulation = []; lastAudibility = []; unavailableSent = []; poll(); }
function active(v) { polling.cancel(); if (v) { bang(); polling.repeat(); } }
function visible(v) { active(v); }
function loadbang() { active(1); }
function notifydeleted() { polling.cancel(); }
range.local = validIndex.local = clamp.local = find.local = value.local = 1;
modulationMasks.local = readVoice.local = poll.local = 1;
