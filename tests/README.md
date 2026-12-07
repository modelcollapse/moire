# Checks

Run from the Moire project folder after rebuilding with `python3 tools/build_moire.py`:

```sh
node tests/patterns.test.cjs
node tests/performance.test.cjs
node tests/layout.test.cjs
node --test tests/spatial.test.cjs
node --test tests/fxpad.test.cjs
node tests/lfo-spatial.test.cjs
node tests/mixer.test.cjs
node --test tests/clearing.test.cjs
python3 tests/check_build.py
```

The Node checks run the Max JavaScript in a small mocked Max environment. They cover chain ordering and duration across resets, pattern persistence, sample reuse, momentary UI/MIDI holds, button modes, all voice locks, per-hit sample trim latching, and folded-section visibility/restoration without coordinate drift. They do not execute Max or process audio.

The Spatial checks cover eight A–H sources, overlap selection, full native Pan/Level endpoints, no writes on open/click/readback, relative dragging, 20 ms throttling and final release flush. They also cover missing controls, ancestor-patcher lookup, actual-value readback, LFO target display, polling pause/resume and task cleanup. Mute/Solo/Quiet labels are derived from native flags without changing any audio state. Axis flags come from gesture deltas, so a horizontal drag cannot capture a moving Level LFO into its base, or vice versa.

The FX pad checks cover fixed whole-mix Echo/Spring return axes, neutral current-value readback, no default/click writes, relative dragging, range clamps, throttle/release behavior, visibility polling and cleanup. They verify that only explicitly moved axes write native controls or request an LFO-base update.

The LFO-Spatial check exercises the production `manualbase` hook for Pan/Level and global Echo/Spring returns: matching active assignments retain their switches, targets and timing; only their edited bases change. Quiet native Level values below the existing LFO modulation range restore exactly on switch-off. This hook does not introduce persistent base storage, change the existing −40 to +6 dB Level modulation range, or alter unrelated/inactive LFO targets.

The mixer checks cover all eight dedicated Mute/Solo controls, combined solos, Mute priority, last-solo release, native readback and cleanup, kit batching and neutral defaults for older kits. The performance checks also cover Buttons mode whole-voice Mute without editing rhythm lanes.

The clearing checks cover native sample-clear commands and fade ordering in mocks, blocking hits while a sample is pending/empty, load/Clear race cancellation, stale completion/metadata callbacks, missing files and cleanup. Pattern checks cover explicit empty sample persistence and legacy sample-data behavior. These mocks do not prove native buffer frame counts, RAM reclamation or audible clearing behavior.

The Python check inspects the generated patch and eight voice patches for valid wires and scripting names, chance routing, hold/release wiring, pattern settings, stereo player connections, envelope completion, and clock scheduling order. It also checks swing timing limits, the complete bottom Settings fold, pad/native-control/LFO wiring and visibility routing, audio-mute and return-gain paths, Clear routing, and the absence of visible Peak L/R number readouts.

Historical native Max recordings verify sample playback, envelope timing, pitch and reverse within their recorded scope. The complete `verification/native-spatial-settings-1.6.0.json` records 652 passing checks on the released source, including passive startup before control writes, 80 Pan/Level and 32 Mute/Solo numeric audio cases, both pads/readback, all folds, shared returns/tails, eight native buffer clears, voice release, replacement races and saved empty slots. Speaker DACs were removed. Controller transport, encoder, joystick and footswitch still require the connected BitStream hardware.

The graph check also verifies that Chain, MIDI Map and all eight LFO on/off switches send native toggle values from outlet 0 to their production handlers. It rejects each of the ten old hover-outlet routes independently.
