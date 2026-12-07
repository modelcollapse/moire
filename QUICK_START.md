# Moiré 1.5.1 — Quick start

Moiré is an eight-voice sample rhythm instrument for live dub. Each voice combines its own rhythm, sample, filter, level and effect sends. The macOS app runs without Max; the editable source opens in Max 9.

## Open and play

1. Extract the complete macOS app ZIP and open **Moire.app**. Keep the editable source folder separately if you want to build or change the instrument.
2. Choose a **Kit**. The included library has 79 kits; choosing one loads the eight voices' samples and saved settings.
3. Set **BPM**, then click **Play**. The button reads **Playing** while the clock runs; click it again to stop.
4. Adjust the voice levels, filters, Echo and Spring sends. Hover over a control for its description. Use each section's **Show / Hide** control to make room.

The app stores its editable data in **~/Documents/Moire Data**. On opening, it adds missing bundled files and preserves existing kits, patterns and MIDI mappings. Samples from the included library use portable paths.

## Shape a voice

- **Rhythm:** A–H use different cycle/division methods. E and F also have editable step grids. Click their outlined steps to enable or disable them; Shift-click a step to set the loop end.
- **Chance:** 0–1 probability per eligible hit. For example, 0.7 accepts about 70% of hits. Coincident lanes within one voice receive one chance decision.
- **Sample Start / Length / Fwd/Rev:** choose the region and playback direction. Length is a fraction of the full sample, clamped at the file end. Start at 1 leaves no remaining sample. Pitch changes playback speed and duration.
- **Echo ↗ / Spring ↗:** hold a button to throw the voice fully into that effect. Release returns to its send knob while the effect tail continues.
- **Lock:** protects a voice's samples, controls, rhythms and mutes from both dice. Manual edits, kits, patterns and LFOs still affect it.
- **Dice:** the small die chooses a sound for that voice's role. The global die changes the broader sound and rhythm setup; locked voices stay protected.

**Swing** in the Steps header runs from 50 to 75: 50 is straight, about 66 gives triplet swing. **Reset (bars)** can periodically realign rhythms; **Free** lets their cycles continue.

## Store patterns and build a chain

1. Show **Patterns**. Shift-click a numbered square to store the current pattern; click a stored square to recall it. Stored slots are black; the current slot has a red frame.
2. A pattern includes samples, sound controls, rhythm, E/F steps, Chance and sample trim/direction. Levels, tempo, voice locks and momentary throws stay outside pattern recall.
3. Enter a **Chain** such as `1 1 4 2`, press Return, choose **Bars** per entry, then turn **Chain** on. It starts on the next bar, repeats, retains repeated entries and skips empty slots.
4. Pattern stores and chain edits save automatically. Chain starts off when the instrument opens.

For a quick check, enter `1 2`, press Return, set Bars to **1**, turn Chain on and press Play. Both slots must already be stored. The red pattern frame moves once per bar and loops. Stop pauses its position; turn Chain off and on to restart from the first entry.

Use **Store** in the Kit controls to add a kit and **Save** to write the kit collection. Kits and patterns are separate collections.

## Add modulation or MIDI control

Show **LFOs** to reach eight independent LFOs. Choose an available Target, Shape, tempo-related Rate and Depth, then switch the source on. Switching it off restores the target's base setting.

Choose your controller under MIDI **Input**. For an added mapping, show the MIDI mapping panel, turn **Map** on, select a target and move the controller. Mapping a Voice A control assigns B–H to the next seven CCs. **Clear** removes one added mapping; **Clear all** removes the added set.

The BitStream **Buttons** mode selects Mute, Echo throws, Spring throws or Lock. Its transport, encoder, joystick, footswitch and real momentary release behavior still need verification on the connected unit. See `docs/BITSTREAM.md` for the complete CC table.

## Record and keep your work

Click **Rec**, then choose **Mix** or **Mix + stems**. Click **Rec** again to finish. Stems include eight post-fader stereo voices plus Echo and Spring returns, started together with the mix. WAV files are written under **~/Documents/Moire Data/recordings**.

Keep a backup of **Moire Data** to preserve kits, patterns, mappings and recordings. Keep externally selected sample files at their referenced locations; bundled-library paths move with the data folder.

## Editable Max source

Extract the whole source ZIP and open **Moire.maxpat** in Max 9, keeping its scripts, eight voice patches and sample library together. Source mode saves beside the patch, independently of the standalone's Moire Data folder.

The maintained builder is **tools/build_moire.py**. Make structural changes there and rebuild; edits saved directly into the generated Max patch are overwritten by a rebuild. Build and test instructions are in `docs/BUILD.md` and `tests/README.md`.

The standalone is locally ad hoc signed and is not notarized. Software and native audio checks cover the documented scope; physical BitStream verification remains pending.
