# Changelog

## 1.6.1 — 2026-12-07
- Max 9 source release only; no standalone app update. The installed 1.6.0 app remains unchanged.
- Added Slot selection, Clear Pattern and Undo Clear beneath the pattern squares, with explicit target labels and disabled empty-slot actions.
- Manual pattern selection stays separate from automatic chain recall, so chain playback cannot move the Clear target. Clearing and undoing edit saved slots without changing the live sound or rhythm.
- Added persistent history for the last 16 cleared slots. Storing new work into a cleared slot invalidates its stale undo entries.
- Added read-back verification of pattern writes and a recovery file containing the preceding verified collection, with visible failure/recovery status and valid-primary precedence.
- Corrected native UTF-8 pattern file reads; Unicode paths, nested metadata and float precision are covered across Clear/Undo/reload.

- Decode pattern files from UTF-8 bytes so chunk boundaries cannot split native strings; preserve Unicode paths, metadata and numeric values through Clear/Undo.

### 1.6.1 verification

The [corrected Max source](verification/native-source-patterns-1.6.1.json) passed **115 native checks**, a separate **5-check native UTF-8 reader probe**, and [5/5 actual mouse-path checks](verification/native-mouse-patterns-1.6.1.json). Human listening and physical MIDI are not claimed. The [standalone-candidate report](verification/native-patterns-1.6.1.json) retains its partial results and failed restart scope; no 1.6.1 app ZIP is included.

## 1.6.0 — 2026-12-07
- Added a folding Spatial field for all eight A–H voices, adapting the author's Performance 8 and Field Kit interaction logic to Moiré's monochrome design. Dots edit existing Pan (−1 to +1) and Level (−70 to +6 dB), with A–H tabs for overlapping dots and selected numeric readouts.
- Added two-way readback from the native controls, including mixer edits, recalls and LFO movement. Opening, selecting or showing the field writes no sound settings; hidden fields stop their readback polling.
- Added a whole-mix XY FX field beneath Spatial, reusing Field Kit's pad interaction and crosshair drawing. X controls Echo Return and Y controls Spring Return, with native dials above the pad. Both range from 0–100% and default to 100%, preserving existing effect levels; per-voice sends remain independent. Kits save the return amounts; patterns leave them unchanged.
- Added dedicated audio Mute and Solo for all eight voices. Solos combine and Mute takes priority without changing faders or rhythm lanes. Shared effect tails continue. Kits save both switches; pattern recall leaves them in place. Older kits use neutral Mute/Solo-off and return-at-100% defaults.
- Added Clear beside every sample choice. Clearing retains the voice's parameters, rhythm and Mute/Solo and never deletes the original file. Explicit empty slots persist in new kit/pattern saves; queued sample loads and metadata callbacks cannot restore a superseded sample.
- Explicit Spatial/FX gestures update matching active LFO bases only on axes actually moved. LFO assignments and timing remain active. The established Level modulation range stays −40 to +6 dB, and captured bases remain runtime state under the existing saving behavior.
- BitStream Buttons mode Mute now toggles the dedicated whole-voice audio mute, preserving rhythm lane switches. Solo is available on screen.
- Moved all MIDI configuration into a bottom Settings fold, closed on startup. Input, Buttons mode, Map, target selection, Clear/Clear all, mapping status and the activity light remain available there.
- Removed the rapidly updating Peak L/R numbers from presentation while retaining voice and main Output meters.
- Deferred native startup initialization until patch loading finishes, restoring all factory defaults and the complete kit menu reliably. Rhythm progress widths stay within their columns after a division shrinks.
- Added control, LFO, mixer, sample-clearing and startup regressions; the complete released source passed 652 native checks, with numeric audio and original screenshots recorded separately.

## 1.5.1 — 2026-12-07
- Fixed the Chain, MIDI Map and all eight LFO on/off buttons to send their toggle state instead of mouse-hover state. Their internal enable state now follows the displayed switch even after the pointer leaves.
- Added graph regressions for all ten controls, including their connections to the production scripts. The existing pattern, timing and audio engines remain unchanged.

## 1.5.0 — 2026-12-07
- Separate momentary echo and spring throws on every voice. BitStream Buttons mode selects Mute, Echo throws, Spring throws or Lock; encoder+button retains filter type. Releases preserve send knobs and effect tails.
- Voice locks protect all voice settings, samples and mutes from both dice, including A's legacy mute names.
- Chance per voice, one decision per eligible hit, with accepted-hit indication.
- Pattern chains with repeated slots, empty-slot skipping, next-bar start and selectable bars per entry. Timing survives shorter automatic rhythm resets.
- Sample Start, Length and Fwd/Rev per voice. Per-hit parameters are latched, reverse starts inside the valid region, and short fades finish at its boundary. Separate parameter names preserve legacy rhythm Start/Length.
- Folded panels are removed from presentation, preventing LFO controls from overlapping Steps in the standalone.
- Global 50–75 swing. Stop/reset clear pending ticks; low-priority ordering ensures chained patterns update before rhythm dispatch under Overdrive.
- RX-15 gets its native BASS D1 kick; RX-11 borrows RX-15's second kick, explicitly labeled as a fallback.
- Portable standalone packaging and data paths. Source saves beside the patch; app data lives in ~/Documents/Moire Data. Existing user files are preserved by the launcher.
- Logic and native audio verification documented in docs/PERFORMANCE.md. Physical BitStream testing remains pending.

## 1.4.0 — 2026-12-07
- 79 kits: 46 more vintage machines copied into media/samples (Rhythm-Ace to RX-15).
- Small die on every voice: a new sound for that voice only, same role, from any kit.
- Patterns now store and recall each voice's sample along with its rhythm and dials.
- BPM can't go below 20 (or above 300).
- Earlier since 1.3.0: Offset for B, G, H; Every and Start for E/F; G runs on its own clock; global Reset (dials included); step view shows what's ahead with one red line; window fits the screen.

## 1.3.0 · 2026-12-06 · stems, dice, eight LFOs, mixer fold
- Rec asks Mix or Mix + stems (a row in the Patterns header). Stems: one stereo WAV per voice after its fader, plus echo and spring returns, all started together, named "Moire <date time> <part>.wav" (moire.rec.js). BitStream Rec = the Rec button.
- Dice (top right): every voice gets a sound from any kit in its own role, new tempo 70–130, new settings, a few lanes muted.
- Eight LFOs, tighter rows. Can also move filter type, mono/stereo, every mute, echo time and other LFOs' speed and depth. The LFO engine reads its switches back from the panel on open, so what you see is what runs.
- Mute buttons got their own names (they clashed with the rhythm numbers on B–H).
- Mixer folds like the other sections; bars follow folded sections (moire.layout.js "bar"); a line between every section; Hide buttons line up.

## 1.2.0 · 2026-12-06 · patterns, pitch, BitStream, kits
- Patterns: a folding row of numbered squares under the transport (as many as fit the width). Click = play, shift-click = store the rhythm (every voice's numbers and the E / F steps), saved at once to moire.patterns.json. Black = stored, red frame = playing. Kept apart from kits (moire.patterns.js, no second pattrstorage).
- Pitch: a sixth dial per voice, -12 to +12 semitones. Pan and Pitch now sit as a third row under Echo / Spring. Voices play through groove~ so the rate can change.
- BitStream: this unit sends every control 8 higher than the manual (faders 48–55, knobs 16–47, crossfader 56, buttons 66–73). All built-in controls shifted to match (BANK=8 in the build).
- MIDI map: fixed mappings not being saved; map one Voice A control and B–H follow on the next 7 CCs; learn in either order; mapped faders use the slider's full range.
- 13 more kits (33 in all): CR-78, TR-606, TR-707, DMX, LM-1, Drumulator, KPR-77, RZ-1, MPC-60, Drumtraks, Mini Pops, TR-626, DDM-110 (tools/make_kits.py).
- No light frame around the pattern row or the step view.

## 1.1.0 · 2026-12-06 · MIDI
- MIDI section above LFOs. Input menu lists MIDI inputs; the choice goes to every ctlin and is remembered in moire.map.json.
- Map mode (fold open): turn Map on, pick a control, move a knob, fader or button: it's mapped (one control per target). Clear / Clear all. Saved in moire.map.json. Targets: every voice's Filter, Res, Echo, Spring, Pan, Level, rhythm numbers, Tempo, LFO depths. The built-in BitStream map stays underneath.

## 1.0.0 · 2026-12-06
- LFOs now move rhythm numbers too (the script reads the control's value again if it wasn't ready when switched on). Ranges live in moire.lfo.targets.js. Each LFO shows a live bar.
- LFO swing slides inward at the ends of a control's range, so the knob always moves the full depth.
- BitStream: Back / Forward = previous / next kit, joystick X / Y = LFO 1 / 2 depth, footswitch = everyone back to step 1. Full map in docs/BITSTREAM.md and on hover over the light next to Steps.
- Folding Steps now shrinks the window.

## 0.14.0 · 2026-12-06 · LFOs
- Four LFOs above the step view (moire.lfo.js). Each: On, Target (any of 8 voices' Filter, Res, Echo, Spring, Pan, Level, and every rhythm number), Shape (Sine, Tri, Saw, Square, Random, Drift), Rate locked to tempo (8 bars to 1/16), Depth. The LFO swings around where the control was when switched on, and puts it back when switched off. Settings are kept in kits.
- LFOs and Steps both fold: bold section name with a Show/Hide button (moire.layout.js); everything below slides up and the window follows. LFOs start folded.
- Rhythm numbers have clean scripting names (A_Cycle1, D_Every2 …).
- Pending (in the script, applied at next rebuild): step-section background trimmed so folding Steps also shrinks the window.

## 0.13.1 · 2026-12-06
- Six more kits (20 in all): DM5, DR-202, MC-09, MC-303 Jungle, SR-16 Perc, Matrix Tones (Oberheim Matrix 1000 one-shots across all eight voices: a melodic kit).

## 0.13.0 · 2026-12-06 · levels
- Found why voices hit the red: the 2020 patch sent a bare "1" to each poly~, which goes to all 32 voices at once, so every hit played 32 copies (+30 dB). Each hit is now "note 1" (one free voice), and each voice marks itself busy while it plays (moire.voiceA–H.maxpat are now built from legacy/sample_vce*.maxpat). Measured: sample player -0.2 dB, after the -12 dB fader -14.6 dB.
- One hit per step: when two lanes of a voice land on the same step, only one copy plays.
- Voices start at -12 dB. Stereo widening is level-matched to Mono.
- Kit menu: pattrstorage's own recall/read reports no longer print errors.

## 0.12.0 · 2026-12-06
- Six more kits (14 in all): RY-30, R-5, Virus TI, Nord Modular, DR-660, Sound Master.
- Wide meters: each voice shows two 20 px post-fader meters (left/right) and a level slider (A_Level…H_Level, -70 to +6 dB, BitStream sliders drive it). The live.gain~ still does the gain, hidden.

## 0.11.0 · 2026-12-06 · kits
- Eight kits in moire.kits.json: 808 Dub, 808 Deep, 909, Linn, LinnDrum, SP-1200, Polyvox, Micro Perc (samples copied into media/samples/<kit>/).
- Kit menu in the header shows the loaded kit by name (moire.kits.js reads slot names from pattrstorage). Store adds the current state as "My kit N"; Save writes moire.kits.json.
- Moiré opens empty: no kit loads at start.

## 0.10.0 · 2026-12-06
- Reset (bars) on the Steps bar: Free (default) runs forever; 4 / 8 / 16 bars brings every voice back to step 1 together (the main count and the hidden counters go to 0, E and F to step 1). Kept in presets.

## 0.9.1 · 2026-12-06
- Step end for E and F in the step view: a black bar after the last step, "end N" beside it when shorter than 32, steps past the end hidden. Shift-click a step to make it the last step; the Grid number in the voice column follows, and typing a Grid number moves the bar.

## 0.9.0 · 2026-12-06
- New step view (moire.grid.js, a jsui) replaces the E/F toggle rows and their separate light rows. Eight rows, one per voice, 32 steps: a black square for every step a voice played in the last 32, a red frame on the current step, grey dots for silent steps.
- E and F rows follow their own step counters; their programmed steps show as outlined squares and are clicked on or off right in the view (the 2020 toggles still do the work, hidden).

## 0.8.0 · 2026-12-06
- Moire.maxpat now sits at the top of the Moire folder, with its parts beside it: moire.voiceA–H.maxpat, moire.name.js, moire.stamp.js, moire.kits.json (was legacy/brain.json). The old build in legacy/ moved to _to_delete/.
- The fader is now the last thing in each voice: sample → width → filter → pan → fader. The fader's meter shows pan, and Echo/Spring sends are post-fader.

## 0.7.0 · 2026-12-06
- Mono / Stereo button per voice (kept in presets, default Stereo). Mono = one point placed with Pan. Stereo = a stereo file's own width, or a mono file widened: an 11 ms copy added left and subtracted right, so it stays centred and folds back to mono cleanly.
- Layout: fader 112 tall, knob rows tighter; LP/BP/HP and Mono/Stereo share a row, Pan sits under them.

## 0.6.1 · 2026-12-06
- Kits carry a pan spread: A hat right, B rim left, C conga slightly left, G clap slightly right, H far left; kick, snare and chords centre.
- Kit recall runs again after the 400 ms defaults so the kit's knob settings win.
- Channel check no longer depends on buffer~'s done-bang: moire.name.js checks 150 ms and 800 ms after each load and posts mono/stereo to the Max Console.

## 0.6.0 · 2026-12-06 · kits
- No samples are built into the patch any more. Kits live in brain.json slots and kit 1 loads when Moiré opens.
- Kits (files copied into media/samples/<kit>/, list in media/samples/kits.json):
  1 808 Dub · 2 Linn · 3 SP-1200. Voices: A hat, B rim, C conga/tom, D chords or vibe, E kick, F snare, G clap/open hat, H cowbell/tamb/cabasa.
- Mono files play on both sides (moire.name.js reads the channel count when the buffer finishes loading and a selector~ feeds the left channel to the right).
- Header label Presets → Kits. The 2020 presets are kept as legacy/brain 2020.json.

## 0.5.1 · 2026-12-06
- Presets: stored slots are black, empty slots grey, the slot last recalled is red (preset attributes stored1 / active1).
- BitStream: hold the encoder switch (CC 57) and press button N to step voice N's filter type (LP → BP → HP). Without the switch, buttons still mute.

## 0.5.0 · 2026-12-06 · dub
- Stereo: voices B–H were playing only the left channel of each sample (2020 wiring sent channel 1 to both sides). Both channels now reach the fader.
- Samples load the moment the patch opens instead of after the 400 ms settle.
- Knobs per voice, BitStream rows 1–4: Filter (cutoff), Res, Echo send, Spring send. Pan is a small on-screen knob.
- Filter type button per voice: LP / BP / HP, kept in presets.
- Spring reverb: dispersive allpass drip into a short comb tank, band-limited like a real tank.
- Echo time on the Steps bar: 1/8, 1/8. (dotted), 1/4, kept in presets.
- Every button has a 1 px black outline so it reads as a control when off.

## 0.4.1 · 2026-12-06
- Meters in colour: green, yellow, orange, red (level still reads by length).
- Knobs sit 2 × 2 under each fader with their names underneath; the device is taller.
- Step grid spans the full width.
- Cycle bars fixed: a black fill now grows across an outlined track as each rhythm moves through its cycle (the old slider drew solid black and never showed movement).

## 0.4.0 · 2026-12-06
- Each voice has four knobs beside its level fader, in BitStream order: Every, Pan, Filter, Echo. Knob rows 1–4 on the BitStream drive them; sliders are level.
- Filter is one DJ knob: left low-pass, right high-pass, centre open. Echo is a shared dotted-eighth ping-pong delay that follows the tempo.
- Sample name is a button: click to choose a file, or drop one on it. Long names are shortened.
- Voice H now sounds (its poly~ was never wired to its fader in 2020).
- Accessibility: no grey lighter than 0.55 on any mark (3.4:1), muted text 0.4 (5.7:1). Removed the pale dB readout under the faders.
- Less text: no subtitle, column headers, footer or Highest readout. Hover any control for its explanation.

## 0.0 legacy (6 Dec 2026)
- Copied from bryans sampler/Engine_1 (Nov 2020).
- Samples load at open; master bus with limi~ added.

## 0.1.0 (6 Dec 2026)
- Front panel in presentation mode, built by tools/build_moire.py.
- Samples in all eight voices; drag an audio file onto a voice name to replace it.
- Voice H wired (every 7); every lane starts at a working value; E and F grids start with a pattern.
- Hit light per voice, Count readout, output meters after the limiter.
- Playheads under the E and F step grids.

## 0.2.0 (6 Dec 2026)
- Redesigned to the house style: 8 px grid, 22 px controls, labels above controls, three type sizes (20 / 12 / 10), default Max colours with shaded panels for grouping.
- Rhythm lanes are now buttons: filled with the name when on, "× name" when muted.
- A cycle bar under every rhythm lane shows where it is in its cycle.
- Step grid: numbered columns, rows named, and the 2020 per-step lights shown as the playhead (round 16 px, never stretched).
- Previous build script kept as tools/build_moire_0.1.0.py.
