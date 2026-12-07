# Live controls — 1.6.0

- **Echo ↗ / Spring ↗:** hold either button on a voice to send it fully into that effect. Release restores its send knob; the effect tail continues. Mouse and MIDI holds combine. Stop, Reset, changing button mode or changing MIDI input releases all throws.
- **Mute / Solo:** dedicated whole-voice switches below each level control. Mute takes priority; multiple solos combine. Switching off the last solo recomputes audibility from the mute switches. These controls leave rhythms and fader levels unchanged; shared FX tails can continue. Kits save both states, patterns leave them alone, and older kits default both off.
- **Clear:** beside each sample choice, empties only that voice's sample slot without deleting its original file or resetting rhythm, sound controls or Mute/Solo. New kit/pattern saves retain explicit emptiness. Load another sample using the same choice/drop control.
- **Spatial:** A–H dots reflect native Pan/Level, with tabs for overlap selection, live readouts and Mute/Solo/Quiet status. Click to select, then drag relatively. Manual and recalled controls are reflected in the same field.
- **FX:** beneath Spatial, the whole-mix XY pad controls Echo Return on X and Spring Return on Y. The native dials above it control the same 0–1 values. Both default to 100%, preserving the original wet sound. Per-voice sends remain independent; kits save return amounts and patterns leave them in place.
- **Lock:** protects the voice's sample, sound controls, rhythms and mute switches from both dice. Manual edits, kit selection, pattern recalls and LFOs still work. Tempo remains global.
- **Chance:** 0–1 probability per eligible hit (0.7 means 70%). A rejected hit creates no sound. Coincident lanes in the same voice get one chance decision. The hit lights/history show accepted hits.
- **Sample Start / Length:** Start chooses a position in the file. Length selects a fraction of the full file starting there, clamped at the file end. At Start 1 there is no remaining sound. Fwd/Rev plays that same region forward or backward. Pitch changes speed and duration. Settings are captured on each hit; active notes retain their rate and fade at the selected boundary.
- **Chain:** enter numbers such as `1 1 4 2`, press Return, select Bars per entry, then turn Chain on. It begins on the next bar, loops, preserves repeated entries, and skips empty slots. Entry length counts elapsed steps even when Reset (bars) wraps the rhythm clock. Chain text and Bars save with the patterns; Chain starts off on opening.
- **Patterns:** click to recall; Shift-click to store. New patterns include samples and explicit empty slots, sound dials, chance, trim, reverse, rhythm and E/F steps. Voice locks, levels, Mute/Solo, global FX returns, tempo and transient throws stay outside pattern recall. Existing patterns retain their original values. E/F loop phase is preserved when recalling.
- **Swing:** 50 is straight, about 66 is triplet swing, 75 is the maximum. It delays alternate sixteenths on the shared clock without changing the two-step duration. Stop and rhythm reset clear pending swing ticks.

The sample controls have distinct internal names (`A_SampleStart`, `A_SampleLength`, etc.) so the existing E/F rhythm Start and C rhythm Length keep their meanings. Kit saves retain the new sound controls; old kits continue to load.

Both pads preserve active LFO assignments. Only a moved axis rebases its matching active LFOs; readback and simple clicks never change settings. The live point may continue moving. Captured bases remain runtime state under the existing live-control saving behavior. Level modulation keeps its −40 to +6 dB range, while manual Spatial Level reaches −70 dB and restores that quieter base on LFO-off.

All MIDI configuration is in the bottom **⚙ SETTINGS +** drawer. Buttons mode Mute now toggles the dedicated whole-voice audio mute, preserving rhythm lanes. Solo is available on screen; built-in hardware Solo is not claimed.

## Verification

Logic checks cover pads and axis intent, LFO bases, all eight dedicated Mute/Solo states, legacy kit defaults, sample clearing/races, explicit empty-slot persistence, locks and dice, throw holds/releases, chains and trim bounds. Historical native recordings verified forward/reverse cuts (~250 ms), octave playback (~125 ms), end-of-file reverse and silence at 0% chance within their recorded scope.

The [complete 1.6.0 native report](../verification/native-spatial-settings-1.6.0.json) records 652 passing checks: passive startup, 79 kit names, folding, 80 mono/stereo Pan/Level audio cases, 32 Mute/Solo cases, shared FX returns/tails, eight sample-buffer clears, replacement races and empty-slot persistence. DACs were removed; production stem audio was measured numerically. No human listening or physical MIDI claim. The standalone ZIP passed extraction, CRC and strict signature checks; the app uses a local ad hoc signature and is not notarized.

Physical BitStream transport, encoder switch, joystick and footswitch need a test on the connected controller. Software tests do not establish the unit's actual release messages or wiring.
