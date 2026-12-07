# Building the macOS app

The editable source stays next to `Moire.maxpat`. Rebuild the patch first:

```sh
python3 tools/build_moire.py
python3 tools/build_standalone.py stage
```

Open the reported `build/standalone/Compile Moire.maxpat` in Max 9. The compiler opens its own staged copy, expands every folding section before Max snapshots the patch, compiles a native collective, closes that copy and itself, and writes `compile-results.json`. A successful report contains `"ok": true`.

Package the compiled collective into a new app (choose a destination that does not already exist):

```sh
python3 tools/build_standalone.py package --destination '/absolute/output/Moire.app' --zip
```

Packaging verifies that the native collective retains every presentation object and its position; stock Max size normalization is recorded, and explicit control sizes are checked. It then reuses the installed FX Patcher app's compatible Max 9 runtime, retains its frameworks and the required UI, JavaScript, audio and MIDI support, includes the newly compiled Moiré collective, and signs the separate app with a local ad hoc signature. It never changes FX Patcher. `--template` selects a different compatible Max 9 standalone runtime. The optional `--zip` writes a portable zip from the signed temporary app before File Provider can add Finder metadata. If the destination is synced by iCloud, Finder metadata can cause strict signature verification to report detritus on the unpacked output. The zip retains the verified original bundle; extract it into a local Applications folder for distribution. This local build is not notarized for public distribution.

The app includes every kit sample and support script. Its small native launcher seeds **~/Documents/Moire Data** before starting the Max runtime. Kits, patterns, MIDI mappings and recordings are read or written there. Existing files are preserved when the app is reopened or upgraded; missing bundled sample files are added. Samples inside the included library are stored as `media/samples/...` so the app can move without breaking them. Files selected from elsewhere retain their existing paths.

Source mode continues to use files beside the patch. The shared `moire.paths.js` selects the proper location. `pattrstorage` reads the explicit external kit path through `moire.kits.js`, so Save writes to the data folder rather than a collective.

After building, check app boot, kit loading and audio with Max closed (or verify the standalone's own PID), along with pattern and mapping persistence. Close the standalone test instance and every build window you opened. Physical BitStream controls still require checking on the connected unit.

Reference: [Cycling ’74 standalone documentation](https://docs.cycling74.com/userguide/standalones_and_collectives/) and [Max JavaScript environment API](https://docs.cycling74.com/apiref/js/max/).
