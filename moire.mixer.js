// Whole-track audibility, independent of rhythm lanes, faders and note lifetimes.
// Native A_AudioMute/A_Solo ... H are the only saved state. Mute wins; Solo is
// additive. Releasing the last Solo recomputes from the unchanged mute controls.
// In: changed | begin | defaults | end. Kit defaults + recall are one batch.
autowatch = 1; inlets = 1; outlets = 0;
var VOICES = 'ABCDEFGH', batching = 0, last = {};
function control(name) { try { return this.patcher.getnamed(name); } catch (e) { return null; } }
function flag(name) {
  var o = control(name); if (!o) return 0;
  var v = o.getvalueof(); if (v instanceof Array) v = v[0];
  return Number(v) > 0 ? 1 : 0;
}
function changed() {
  if (batching) return;
  var mute = [], solo = [], count = 0, i;
  for (i = 0; i < 8; i++) {
    mute[i] = flag(VOICES[i] + '_AudioMute'); solo[i] = flag(VOICES[i] + '_Solo'); count += solo[i];
  }
  for (i = 0; i < 8; i++) {
    var audible = !mute[i] && (!count || solo[i]) ? 1 : 0;
    if (last[VOICES[i]] !== audible) { last[VOICES[i]] = audible; messnamed('audibility_' + VOICES[i], audible); }
  }
}
function begin() { batching++; }
function end() { if (batching) batching--; if (!batching) changed(); }
function defaults() {
  begin();
  try {
    for (var i = 0; i < 8; i++) for (var j = 0; j < 2; j++) {
      var o = control(VOICES[i] + (j ? '_Solo' : '_AudioMute')); if (o) o.message('int', 0);
    }
  } finally { end(); }
}
var sync = new Task(changed, this); sync.interval = 100;
function loadbang() { changed(); sync.repeat(); }
function notifydeleted() { sync.cancel(); }
control.local = flag.local = 1;
