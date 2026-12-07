# Live controls — 1.5.1

- **Echo ↗ / Spring ↗:** hold either button on a voice to send it fully into that effect. Release restores its send knob; the effect tail continues. Mouse and MIDI holds combine. Stop, Reset, changing button mode or changing MIDI input releases all throws.
- **Lock:** protects the voice's sample, sound controls, rhythms and mute switches from both dice. Manual edits, kit selection, pattern recalls and LFOs still work. Tempo remains global.
- **Chance:** 0–1 probability per eligible hit (0.7 means 70%). A rejected hit creates no sound. Coincident lanes in the same voice get one chance decision. The hit lights/history show accepted hits.
- **Sample Start / Length:** Start chooses a position in the file. Length selects a fraction of the full file starting there, clamped at the file end. At Start 1 there is no remaining sound. Fwd/Rev plays that same region forward or backward. Pitch changes speed and duration. Settings are captured on each hit; active notes retain their rate and fade at the selected boundary.
- **Chain:** enter numbers such as `1 1 4 2`, press Return, select Bars per entry, then turn Chain on. It begins on the next bar, loops, preserves repeated entries, and skips empty slots. Entry length counts elapsed steps even when Reset (bars) wraps the rhythm clock. Chain text and Bars save with the patterns; Chain starts off on opening.
- **Patterns:** click to recall; Shift-click to store. New patterns include samples, sound dials, chance, trim, reverse, rhythm and E/F steps. Voice locks, levels, tempo and transient throws stay outside pattern recall. Existing patterns retain their original values. E/F loop phase is preserved when recalling.
- **Swing:** 50 is straight, about 66 is triplet swing, 75 is the maximum. It delays alternate sixteenths on the shared clock without changing the two-step duration. Stop and rhythm reset clear pending swing ticks.

The sample controls have distinct internal names (`A_SampleStart`, `A_SampleLength`, etc.) so the existing E/F rhythm Start and C rhythm Length keep their meanings. Kit saves retain the new sound controls; old kits continue to load.

## Verification

Logic checks cover all eight locks and both dice, mouse/MIDI throw holds and releases, chain order and duration, persistence and trim bounds. Native Max recordings verified forward/reverse cuts (~250 ms), octave playback (~125 ms), end-of-file reverse and silence at 0% chance. The app is locally signed for this Mac; it is not notarized for public distribution.

Physical BitStream transport, encoder switch, joystick and footswitch need a test on the connected controller. Software tests do not establish the unit's actual release messages or wiring.
