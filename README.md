# Moiré 1.5.1

Eight-voice sample rhythm instrument for live dub, built in Max 9.

[**Download the macOS app and complete Max source**](https://github.com/modelcollapse/moire/releases/tag/v1.5.1) · [Quick start](QUICK_START.md) · [Live controls](docs/PERFORMANCE.md) · [BitStream mapping](docs/BITSTREAM.md) · [Changes](CHANGELOG.md)

Version 1.5.1 fixes the Chain, MIDI Map and eight LFO on/off buttons. Their displayed state now drives the instrument; moving the pointer away no longer changes their internal state.

## Play

Extract the app ZIP and open **Moire.app** to run without Max. Choose a **Kit**, set **BPM**, then press **Play**. Work the eight voice levels, filters and effect sends; hover over controls for descriptions. The complete source ZIP opens through **Moire.maxpat** in Max 9. Keep the source folder and companion files together.

The instrument includes **79 kits**, eight LFOs, voice locks, Chance, sample Start/Length and Fwd/Rev, momentary Echo ↗ / Spring ↗ throws, pattern storage and repeating pattern chains. Swing is in the Steps header. Folding sections keeps the playing surface compact.

The app saves kits, patterns, MIDI mappings and recordings in **~/Documents/Moire Data**. Existing files are preserved on reopening; missing bundled files are added. Source mode saves beside the patch. Back up the data you use before replacing a working copy. Included-library references are portable; keep externally selected samples at their referenced locations.

## Interface

Original native Max 9 screenshots of Moiré 1.5.0 captured December 7, 2026, with playback stopped. Version 1.5.1 retains these controls and their layout. These are source-mode demonstration states; the [capture manifest](docs/screenshots/manifest.json) records the original version and hashes.

![Mixer, voice controls and patterns](docs/screenshots/01-mixer-and-patterns.jpg)

![Eight LFOs and rhythm steps](docs/screenshots/02-lfos-and-steps.jpg)

![MIDI mapping and rhythm steps](docs/screenshots/03-midi-and-steps.jpg)

## Source and verification

The 1.5.1 [native switch and chain report](verification/native-switches-1.5.1.json) records **25 passing full-instrument checks**: all ten switch routes, eight LFO target movements/restores, and a looping chain with 16 production clock ticks between entries. A separate native mouse probe reproduced the old hover-outlet failure. These checks ran with speaker outputs removed; they do not claim a fresh audio or listening pass.

The maintained builder is **tools/build_moire.py**; rebuild with `python3 tools/build_moire.py`. Make structural edits in the builder. Saving edits directly into the generated Max patch does not update the builder. See [standalone builds](docs/BUILD.md), [checks](tests/README.md) and [origin](ORIGIN.md).

The documented checks cover JavaScript logic, generated graph contracts and recorded native sample playback. Physical BitStream transport, encoder, joystick, footswitch and actual momentary release behavior remain pending a connected-controller test. The macOS app is locally ad hoc signed and is not notarized.
