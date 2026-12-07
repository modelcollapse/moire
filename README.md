# Moiré 1.6.1 — Max source

Eight-voice sample rhythm instrument for live dub, built in Max 9.

[**1.6.1 Max source**](https://github.com/modelcollapse/moire/releases/tag/v1.6.1) · [Earlier 1.6.0 app](https://github.com/modelcollapse/moire/releases/tag/v1.6.0) · [Quick start](QUICK_START.md) · [Live controls](docs/PERFORMANCE.md) · [BitStream mapping](docs/BITSTREAM.md) · [Changes](CHANGELOG.md)

**1.6.1 is a Max 9 source release; no standalone app update is included.** The installed 1.6.0 app remains unchanged.

Version 1.6.1 adds explicit Clear Pattern and Undo Clear controls. The Spatial mixer, whole-mix XY FX return pad, dedicated Mute/Solo and sample clearing remain available on every voice. MIDI configuration lives in a closed Settings drawer at the bottom, and the Output meters replace the rapidly changing Peak L/R numbers.

## Play

Extract **Moire-Source.zip** and open **Moire Source/Moire.maxpat** in Max 9. Keep the patch, scripts, eight voice patches and media together. Choose a **Kit**, set **BPM**, then press **Play**. Work the voice levels, filters and effect sends; hover over controls for descriptions.

The instrument includes **79 kits**, eight LFOs, voice locks, Chance, sample Start/Length and Fwd/Rev, momentary Echo ↗ / Spring ↗ throws, pattern storage and repeating pattern chains. Each voice has **Mute** and **Solo** buttons, plus **Clear** beside its sample choice. Swing is in the Steps header. Folding sections keeps the playing surface compact.

This source release saves kits, patterns, MIDI mappings and recordings **beside the patch**. Back up that working folder, including the pattern recovery file, before replacing a copy. The older standalone app uses its separate **~/Documents/Moire Data** folder. Included-library references are portable; keep externally selected samples at their referenced locations.

## Clear a saved pattern

Click a pattern square, or use **Slot**, to select the saved slot you want to edit. **Clear Pattern 7**, for example, removes only saved slot 7. The current sound and rhythm keep playing; the chain skips that empty slot at its next normal boundary. The button always names its target. Automatic chain playback does not move your editing selection.

**Undo Clear 7** restores that saved slot without loading it into the current sound. Click its square to recall it. The last 16 clears remain available after reopening. If you store new work into a cleared slot, its older undo entries are discarded so Undo cannot overwrite the new pattern. **Shift-click** still stores the current pattern. The per-track **Clear** buttons affect samples separately.

Pattern writes are checked after saving. A verified recovery file retains the preceding saved collection; it is used only when the main pattern file is unreadable or invalid. A valid main file always takes precedence. Keep the recovery file with your other private data when making backups.

## Spatial, FX and Settings

Show **Spatial** below the mixer. Drag an A–H dot left/right for **Pan** (−1 to +1), or up/down for **Level** (−70 to +6 dB). The A–H tabs select voices whose dots overlap. Clicking selects without moving a voice; selected Pan and dB readouts show its current values. Mixer faders, knobs, kit/pattern recalls and LFO movement are reflected in the field too. **MUTE**, **SOLO** and **QUIET** labels explain voice audibility, including silence caused by another soloed voice. Closing the section pauses its display polling.

Spatial edits the existing controls, so kits retain Pan and Level through the existing Store/Save flow. Patterns continue to recall Pan while leaving Level outside pattern recall. There is no separate spatial preset collection or save format.

Show **FX** beneath Spatial for the whole-mix pad: **X = Echo Return**, **Y = Spring Return**, each 0–100% (native 0–1). Both start at **100%**, preserving the existing wet sound. These are return levels for the shared effects; the eight voices' send knobs keep their settings. The native Echo Return and Spring Return dials sit above the pad. Click, then drag without a jump; opening or clicking alone changes no amount. Both return levels save in kits, while pattern recall leaves them in place.

Use each voice's **Mute** and **Solo** buttons independently of its level or rhythm. Multiple solos play together; Mute takes priority, including on a soloed voice. Releasing the last solo restores the remaining voices according to their mute settings. Shared Echo/Spring tails can continue. Kits save both switches; patterns leave them alone. Older kits start with Mute/Solo off and both FX returns at 100%.

**Clear** beside a voice's sample choice empties only that sample slot, retaining its rhythm, sound settings and Mute/Solo. The original audio file stays on disk. Store/save the kit or store a pattern to remember an empty slot; new saves preserve explicit emptiness rather than bringing back the previous sample.

LFO assignments remain active when you drag either pad. Only axes you move update the matching LFO bases; a horizontal drag leaves the other axis's LFO alone. The pads show the resulting live values. LFO Level modulation keeps its existing −40 to +6 dB range, even though manual Level edits reach −70 dB; switching the LFO off restores the edited base, including a quieter value. Bases remain runtime state: saving during modulation uses the existing live-control saving behavior. See the [quick start](QUICK_START.md#use-the-spatial-mixer) before storing a stable manual mix.

Open **⚙ SETTINGS +** at the bottom for MIDI Input, Buttons mode, Map, target selection, Clear/Clear all, mapping status and the MIDI activity light. All MIDI controls remain available inside this fold.

Spatial and FX reuse interaction and drawing logic from the author's Performance 8 and Field Kit Max projects, adapted to Moiré's monochrome layout and native controls.

## Interface

Version **1.6.1** in Max 9, with playback stopped. [Original capture manifest](docs/screenshots/manifest-1.6.1.json).

![Selected pattern with Clear target](docs/screenshots/07-pattern-clear-undo.jpg)

![Undo restores the cleared saved slot](docs/screenshots/08-undo-selected-pattern.jpg)

Native Max 9 screenshots of **1.6.0**, captured with playback stopped. The [capture manifest](docs/screenshots/manifest-1.6.0.json) records the exact source and original JPEG hashes. Spatial positions and Mute/Solo states are temporary demonstrations; the instrument opens with empty sample slots until a kit is chosen.

![Per-track Mute, Solo and Clear](docs/screenshots/04-mute-solo-clear.jpg)

![Eight-voice Spatial field and whole-mix Echo/Spring FX pad](docs/screenshots/05-spatial-and-fx.jpg)

![Expandable bottom Settings with all MIDI configuration](docs/screenshots/06-settings.jpg)

Earlier 1.5.0 captures remain in the [historical manifest](docs/screenshots/manifest.json).

## Source and verification

The historical 1.5.1 [native switch and chain report](verification/native-switches-1.5.1.json) records **25 passing full-instrument checks**: all ten switch routes, eight LFO target movements/restores, and a looping chain with 16 production clock ticks between entries. A separate native mouse probe reproduced the old hover-outlet failure. Those historical checks ran with speaker outputs removed.

Run the new control and sample-state checks from the source folder:

```sh
node tests/patterns.test.cjs
node --test tests/spatial.test.cjs
node --test tests/fxpad.test.cjs
node tests/lfo-spatial.test.cjs
node tests/mixer.test.cjs
node --test tests/clearing.test.cjs
```

These mocked checks do not execute Max or process audio. The [complete 1.6.0 native report](verification/native-spatial-settings-1.6.0.json) records **652 passing checks**, including passive startup, the complete 79-kit menu, all folds, 80 mono/stereo Pan/Level audio cases, 32 Mute/Solo audio cases, shared FX return gains/tails, all eight sample-buffer clears, replacement races and empty-slot persistence. Speaker outputs were removed; audio was measured numerically from the production stems. [Native mouse observations](verification/native-mouse-1.6.0.json) separately cover the actual pad drags, Mute/Solo and Settings interactions. These are not human listening or physical-controller tests.

The [corrected 1.6.1 Max source report](verification/native-source-patterns-1.6.1.json) records **115 passing native checks** across controls/audio and source-document reopen/persistence. It covers all eight stereo voice stems, three FX gain cases, Clear/Undo, recovery and failed-write guards, Unicode data and kit-recall exclusions. A separate **5-check native UTF-8 reader probe** passed. These checks use native callbacks and numeric audio with speaker DACs removed. Separate [native mouse-path checks](verification/native-mouse-patterns-1.6.1.json) passed **5/5**, verifying Clear and Undo through the actual interface. Human listening and physical MIDI are not claimed.

The [historical standalone-candidate report](verification/native-patterns-1.6.1.json) records a 75-check first-phase pass followed by a crash during restart/persistence verification. That earlier candidate is not released as an app.

The maintained builder is **tools/build_moire.py**; rebuild with `python3 tools/build_moire.py`. Make structural edits in the builder. Saving edits directly into the generated Max patch does not update the builder. See [source builds and maintainer reference](docs/BUILD.md), [checks](tests/README.md) and [origin](ORIGIN.md).

The documented checks cover JavaScript logic, generated graph contracts and recorded native sample playback. Physical BitStream transport, encoder, joystick, footswitch and actual momentary release behavior remain pending a connected-controller test. Signing notes for the earlier 1.6.0 app remain in its release documentation.
