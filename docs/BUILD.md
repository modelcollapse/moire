# Building the Max source

**1.6.1 is a Max 9 source release; no standalone app update is included.** The installed 1.6.0 app remains unchanged. The [earlier app release](https://github.com/modelcollapse/moire/releases/tag/v1.6.0) is separate from this source ZIP.

The maintained structural source is **tools/build_moire.py**. Regenerate the patch and run its source checks:

```sh
python3 tools/build_moire.py
node tests/patterns.test.cjs
node tests/performance.test.cjs
node tests/layout.test.cjs
node --test tests/spatial.test.cjs
node tests/lfo-spatial.test.cjs
node --test tests/fxpad.test.cjs
node tests/mixer.test.cjs
node --test tests/clearing.test.cjs
python3 tests/check_build.py
```

Open **Moire.maxpat** from the complete source folder in Max 9. The published ZIP wraps that folder as **Moire Source/**. Keep its scripts, eight voice patches and media together. Source-mode data and recordings are saved beside the patch, independently of the older app's **~/Documents/Moire Data** folder.

## 1.6.1 verification

The [corrected Max source report](../verification/native-source-patterns-1.6.1.json) records **115 passing native checks**: 75 controls/audio checks and 40 source-document reopen/persistence checks. Coverage includes eight stereo voice stems, three FX gain cases, Clear/Undo, recovery, failed writes, legacy data, Unicode roundtrips and kit exclusions. A separate **5-check native probe** passed with the exact production UTF-8 reader. [Native mouse-path checks](../verification/native-mouse-patterns-1.6.1.json) separately passed **5/5**. Source-document reopening is distinct from a standalone process restart. Speaker DACs were removed; human-listening and physical-controller checks are not claimed.

The [historical standalone-candidate report](../verification/native-patterns-1.6.1.json) records 75 passing phase 1 checks and a phase 2 crash during restart/persistence verification. The corrected reader is covered by the source and native reader checks above. The earlier crash record remains separate; no corrected standalone app is tested or accepted for this release.

## Maintainer reference: standalone builds

The existing procedure below is retained for maintenance. It is **outside the 1.6.1 release**: no 1.6.1 app ZIP is supplied or published, and this update does not replace the installed 1.6.0 app. A successful build or ZIP signature check alone does not establish native restart/persistence acceptance.

### Standalone build procedure

The editable source stays next to `Moire.maxpat`. Rebuild the patch first:

```sh
python3 tools/build_moire.py
node --test tests/spatial.test.cjs
node --test tests/fxpad.test.cjs
node tests/lfo-spatial.test.cjs
node tests/mixer.test.cjs
node --test tests/clearing.test.cjs
python3 tests/check_build.py
python3 tools/build_standalone.py stage
```

Open the reported `build/standalone/Compile Moire.maxpat` in Max 9. The compiler opens its own staged copy, expands every folding section before Max snapshots the patch, compiles a native collective, closes that copy and itself, and writes `compile-results.json`. A successful report contains `"ok": true`.

Package the compiled collective into a new app (choose a destination that does not already exist):

```sh
python3 tools/build_standalone.py package --destination '/absolute/output/Moire.app' --zip
```

Packaging verifies that the native collective retains every presentation object and its position; stock Max size normalization is recorded, and explicit control sizes are checked. It then reuses the installed FX Patcher app's compatible Max 9 runtime, retains its frameworks and the required UI, JavaScript, audio and MIDI support, includes the newly compiled Moiré collective, and signs the separate app with a local ad hoc signature. It never changes FX Patcher. `--template` selects a different compatible Max 9 standalone runtime. The optional `--zip` writes a portable zip from the signed temporary app before File Provider can add Finder metadata. If the destination is synced by iCloud, Finder metadata can cause strict signature verification to report detritus on the unpacked output. The zip retains the verified original bundle; extract it into a local Applications folder for distribution. This local build is not notarized for public distribution.

The app includes every kit sample and support script. Its small native launcher seeds **~/Documents/Moire Data** before starting the Max runtime. Kits, patterns, MIDI mappings and recordings are read or written there. Existing files are preserved when the app is reopened or upgraded; missing bundled sample files are added. Samples inside the included library are stored as `media/samples/...` so the app can move without breaking them. Files selected from elsewhere retain their existing paths.

For 1.6.0, include `moire.spatial.js`, `moire.spatial.control.js`, `moire.fxpad.js`, `moire.fxpad.control.js` and `moire.mixer.js` beside the other support scripts. Spatial bridges the existing A–H Pan/Level controls and reads the new dedicated Mute/Solo flags. FX bridges the native `Echo_Return`/`Spring_Return` controls to smoothed whole-mix return gains before the shared output and effect stems. Their 0–1 defaults are 1, preserving the original effect amount. Each pad bridge's first outlet returns actual native values to its view; its second delivers explicit changed-axis base edits to the LFO engine. Folding a pad pauses its readback task. UI interaction adapts the author's Performance 8 and Field Kit implementations.

Native Mute/Solo and FX return controls use the existing kit store. Kit recall batches neutral defaults with recalled values so older kits do not inherit a previous solo or reduced return. Patterns leave these mix controls unchanged. Clear uses the shared sample path, stops the selected sample's playback and records an explicit empty slot without resetting its voice controls or removing a source file. Preserve the guarded sample-load/completion path when changing this code.

Source mode continues to use files beside the patch. The shared `moire.paths.js` selects the proper location. `pattrstorage` reads the explicit external kit path through `moire.kits.js`, so Save writes to the data folder rather than a collective.

After building, check app boot, kit loading and audio with Max closed (or verify the standalone's own PID), along with pattern and mapping persistence. For 1.6.0, verify both pads and native readback, axis-specific LFO edits, Mute priority/combined solos/last-solo release, effect-return gains and tails, mix/stem recording, and all eight Clear/load/save/recall routes. Check closed-on-start Spatial/FX/Settings folds, all MIDI configuration controls inside Settings, and retained Output meters. Measure native sample-buffer frames after Clear/replacement before claiming memory release. Captured LFO bases remain runtime state; the existing live-control save behavior and Level modulation range are unchanged.

The complete 1.6.0 native report records 652 passing checks on the exact released source, with 80 Pan/Level and 32 Mute/Solo audio cases. The compiled collective matches 23 required scripts, all eight voice patches and 670 presentation objects. Original native screenshots and their hashes are recorded separately. These source-graph tests do not substitute for a standalone-process or physical-controller test. Close the standalone test instance and every build window you opened. Physical BitStream controls still require checking on the connected unit.

Reference: [Cycling ’74 standalone documentation](https://docs.cycling74.com/userguide/standalones_and_collectives/) and [Max JavaScript environment API](https://docs.cycling74.com/apiref/js/max/).
