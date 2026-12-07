# Moiré 1.6.1 — Max source quick start

Moiré is an eight-voice sample rhythm instrument for live dub. Each voice combines its own rhythm, sample, filter, level and effect sends. **This is a Max 9 source release; no standalone update is included.** The [earlier 1.6.0 app](https://github.com/modelcollapse/moire/releases/tag/v1.6.0) remains separate.

## Open and play

1. Extract **Moire-Source.zip** and open **Moire Source/Moire.maxpat** in Max 9. Keep the complete extracted folder, including scripts, voice patches and media.
2. Choose a **Kit**. The included library has 79 kits; choosing one loads the eight voices' samples and saved settings.
3. Set **BPM**, then click **Play**. The button reads **Playing** while the clock runs; click it again to stop.
4. Adjust the voice levels, filters, Echo and Spring sends. Hover over a control for its description. Use each section's **Show / Hide** control to make room.

Source data lives beside the patch: **moire.kits.json**, **moire.patterns.json**, **moire.patterns.recovery.json**, **moire.map.json** and **recordings/**. The older standalone app uses its independent **~/Documents/Moire Data** folder. Included-library sample paths are portable.

## Shape a voice

- **Rhythm:** A–H use different cycle/division methods. E and F also have editable step grids. Click their outlined steps to enable or disable them; Shift-click a step to set the loop end.
- **Chance:** 0–1 probability per eligible hit. For example, 0.7 accepts about 70% of hits. Coincident lanes within one voice receive one chance decision.
- **Sample Start / Length / Fwd/Rev:** choose the region and playback direction. Length is a fraction of the full sample, clamped at the file end. Start at 1 leaves no remaining sample. Pitch changes playback speed and duration.
- **Echo ↗ / Spring ↗:** hold a button to throw the voice fully into that effect. Release returns to its send knob while the effect tail continues.
- **Lock:** protects a voice's samples, controls, rhythms and mutes from both dice. Manual edits, kits, patterns and LFOs still affect it.
- **Dice:** the small die chooses a sound for that voice's role. The global die changes the broader sound and rhythm setup; locked voices stay protected.
- **Mute / Solo:** the dedicated buttons below each voice's level control affect the whole voice, leaving its rhythm and fader unchanged. Several solos can play together. Mute wins over Solo; switching off the last solo restores the other voices according to their mute settings. Existing shared Echo/Spring tails can continue. Kits save these switches; patterns leave them in place.
- **Clear:** beside the sample choice, empties only that voice's sample slot. Its rhythm, levels, effects and Mute/Solo stay as set, and the original file remains on disk. Click **choose…** or drop a sample to fill the slot again. Store/save a kit or store a pattern after clearing to retain the empty slot in that saved state; the previous sample is not revived by that recall.

**Swing** in the Steps header runs from 50 to 75: 50 is straight, about 66 gives triplet swing. **Reset (bars)** can periodically realign rhythms; **Free** lets their cycles continue.

## Use the Spatial mixer

1. Show **Spatial** below the mixer. Its eight dots are the existing voices A–H, with the same Pan and Level controls as their channel strips.
2. Click an **A–H tab** to select a voice, especially when dots overlap. The selected dot is filled black; the Pan and Level readouts identify its current settings. Clicking a dot selects it without changing the sound.
3. Drag left/right to pan from **−1 (left)** through **0 (center)** to **+1 (right)**. Drag up/down to set Level from **−70 to +6 dB**. The vertical scale is dB, rather than distance from a listener.
4. Move a channel's Pan knob or Level fader to see its dot follow. Kit/pattern recalls and active LFOs also appear in the field. Hiding Spatial stops its display polling; sound and LFOs continue.

The tabs and dots show **MUTE**, **SOLO**, or **QUIET** when another voice's solo excludes a voice. Selecting a quiet voice still lets you edit its Pan/Level without changing its mute or solo state.

Spatial shares the native controls and adds no separate saved mixer state. **Kits** store Pan and Level through **Store**, then **Save**. **Patterns** retain their existing contract: Pan is recalled, while Level stays where it is. Stereo/Mono behavior, effect sends, voice stems and output routing still follow the existing mixer.

If an LFO targets the selected Pan or Level, the field shows **LFO ACTIVE**. Dragging adjusts the base only for the axis you move; LFO targets, switches, phase, rate and depth stay intact. A horizontal drag does not change a Level LFO's base, and a vertical drag does not change a Pan LFO's base. The live dot may keep moving as modulation continues.

Level modulation retains its established **−40 to +6 dB** swing range. You can set a quieter manual base down to −70 dB; that base returns when the matching LFO is switched off. The captured LFO bases exist in memory during the session, rather than in a new saved automation layer. Saving a kit while modulation runs keeps the existing live-control saving behavior. For a stable manual mix, switch the affected LFOs off before storing and saving the kit; kits also save those LFO switch settings.

## Use the whole-mix FX pad

Show **FX** directly beneath Spatial. Its single point controls **Echo Return** horizontally and **Spring Return** vertically. Each axis runs from **0%** to **100%** (native 0–1). Both returns start at **100%**, preserving the original effect levels; reducing a return lowers that shared effect without changing any voice's send knob.

Click inside the field, then drag left/right or up/down relative to that click. Clicking alone does not jump the amounts. The **Echo Return** and **Spring Return** dials above the pad control the same values, and the pad follows native dials and LFO movement. **LFO ACTIVE** means modulation is still running: dragging edits only the moved axis's base and keeps its assignment active.

Kits save both return amounts. Pattern recall leaves them unchanged. Older kits load with both returns at 100% and all dedicated Mute/Solo switches off. Each return affects the whole mix and its recorded effect stem; the per-voice Echo/Spring sends and momentary throws retain their own roles.

## Store patterns and build a chain

1. Show **Patterns**. Shift-click a numbered square to store the current pattern; click a stored square to recall it. Stored slots are black; the current slot has a red frame.
2. A pattern includes samples, explicitly empty sample slots, sound controls, rhythm, E/F steps, Chance and sample trim/direction. Levels, Mute/Solo, FX return amounts, tempo, voice locks and momentary throws stay outside pattern recall.
3. Enter a **Chain** such as `1 1 4 2`, press Return, choose **Bars** per entry, then turn **Chain** on. It starts on the next bar, repeats, retains repeated entries and skips empty slots.
4. Pattern stores and chain edits save automatically. Chain starts off when the instrument opens.

For a quick check, enter `1 2`, press Return, set Bars to **1**, turn Chain on and press Play. Both slots must already be stored. The red pattern frame moves once per bar and loops. Stop pauses its position; turn Chain off and on to restart from the first entry.

### Clear a saved pattern and undo it

Click a pattern square or choose its number with **Slot**. The **Clear Pattern** button names that selected slot and is inactive for an empty slot. Clearing removes the saved pattern, while the current sound and rhythm continue. Chain playback skips the empty slot on a later normal boundary. Automatic chain changes leave your Clear target alone.

**Undo Clear** names the slot it will restore. It restores the saved data without recalling it; click the square to hear it. Up to 16 cleared patterns can be recovered, including after reopening. Storing new work into a cleared slot removes its stale undo entries to protect the new save. The individual voices’ **Clear** buttons continue to clear samples only.

Pattern saves are verified after writing. If the main pattern file becomes unreadable, the previous verified collection can be recovered from `moire.patterns.recovery.json`; a valid main file takes priority. Include that file with your data backups. A save error is shown in the pattern status instead of reporting success.

Use **Store** in the Kit controls to add a kit and **Save** to write the kit collection. Kits and patterns are separate collections.

## Add modulation or MIDI control

Show **LFOs** to reach eight independent LFOs. Choose an available Target, Shape, tempo-related Rate and Depth, then switch the source on. Switching it off restores the target's base setting.

Open **⚙ SETTINGS +** at the bottom of the instrument. Settings starts closed and contains all MIDI controls: **Input**, the activity light, **Buttons** mode, **Map**, target selection, mapping status, **Clear** and **Clear all**. Choose your controller under **Input**. For an added mapping, turn **Map** on, select a target and move the controller. Mapping a Voice A control assigns B–H to the next seven CCs. **Clear** removes one added mapping; **Clear all** removes the added set. Close Settings to make room while playing.

The BitStream **Buttons** mode selects whole-voice Mute, Echo throws, Spring throws or Lock. **Mute** toggles the dedicated voice mute without changing its rhythm lanes. Use the on-screen **Solo** buttons for soloing. The built-in controller's transport, encoder, joystick, footswitch and real momentary release behavior still need verification on the connected unit. See `docs/BITSTREAM.md` for the complete CC table.

## Record and keep your work

Click **Rec**, then choose **Mix** or **Mix + stems**. Click **Rec** again to finish. Stems include eight post-fader stereo voices plus Echo and Spring returns, started together with the mix. In this source release, WAV files are written to **recordings/** beside the patch. The older standalone uses **~/Documents/Moire Data/recordings**.

Watch the voice meters and the main **Output** meters for level. The continuously changing Peak L/R number readouts have been removed from the playing surface.

Back up the source working folder, its JSON/recovery files, recordings and externally selected samples. Back up the standalone data folder separately if you use the older app. Keep external samples at their referenced locations.

## Editable Max source

Extract the whole source ZIP and open **Moire.maxpat** in Max 9, keeping its scripts, eight voice patches and sample library together. Source mode saves beside the patch, independently of the standalone's Moire Data folder.

The maintained builder is **tools/build_moire.py**. Make structural changes there and rebuild; edits saved directly into the generated Max patch are overwritten by a rebuild. Build and test instructions are in `docs/BUILD.md` and `tests/README.md`.

## Verification

The [corrected 1.6.1 Max source](verification/native-source-patterns-1.6.1.json) passed **115 native checks**, including numeric audio from all eight voices and source-document reopen/persistence. A separate **5-check native UTF-8 reader probe** and [5/5 native mouse-path checks](verification/native-mouse-patterns-1.6.1.json) passed. The [earlier standalone candidate](verification/native-patterns-1.6.1.json) crashed during restart/persistence testing and is not included as an app update. Human listening and physical BitStream verification remain unclaimed.
