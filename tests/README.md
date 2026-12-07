# Checks

Run from the Moire project folder after rebuilding with `python3 tools/build_moire.py`:

```sh
node tests/patterns.test.cjs
node tests/performance.test.cjs
node tests/layout.test.cjs
python3 tests/check_build.py
```

The Node checks run the Max JavaScript in a small mocked Max environment. They cover chain ordering and duration across resets, pattern persistence, sample reuse, momentary UI/MIDI holds, button modes, all voice locks, per-hit sample trim latching, and folded-section visibility/restoration without coordinate drift. They do not execute Max or process audio.

The Python check inspects the generated patch and eight voice patches for valid wires and scripting names, chance routing, hold/release wiring, pattern settings, stereo player connections, envelope completion, and clock scheduling order. It also checks swing timing limits.

Native Max recordings verify actual sample playback, envelope timing, pitch, and reverse behavior. Controller transport, encoder, joystick, and footswitch still require the connected BitStream hardware.

The graph check also verifies that Chain, MIDI Map and all eight LFO on/off switches send native toggle values from outlet 0 to their production handlers. It rejects each of the ten old hover-outlet routes independently.
