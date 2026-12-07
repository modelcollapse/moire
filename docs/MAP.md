# Moiré: map of the 2020 engine

How `origin/Engine_1.maxpat` (November 2020) works, before anything changes.

## The clock
`gBPM` (a number box) feeds `expr 60000/$1` and `/ 4`, which gives the length of a 16th note in milliseconds, into a `metro`. The metro drives a `counter`, which goes out to the whole patch as `send mCount`. Every voice reads that one count, so everything stays in step, however differently each voice divides it.

## The voices
There are eight voices, A to H. Each one is the same chain: `receive A` → `poly~ sample_vceA 32` (up to 32 overlapping hits) → `live.gain~` → its own output. Inside each `sample_vceX.maxpat`, a hit plays `play~ sampleX 2` from the matching `buffer~ sampleX 2`. The buffers were never given files, which is why the 2020 patch opened silent.

## How each voice decides when to play
This is where the moiré comes from. Almost every voice uses a different method:

| Voice | Method | What it does |
|---|---|---|
| A | three lanes: `% 5`, `% 13`, `% 34` | Fires whenever any of three cycles comes round. The divisors are the `m1`, `m2`, `m3` boxes (5, 4, 9 and so on in the presets). It's a polyrhythm in one voice. |
| B | `% 3` | Fires every third count. |
| C | its own `counter` into `%` with a variable divisor (2) | Two lanes, with the divisor set live. |
| D | `%` 38, then `% 4` | Count within a 38-step phrase, then every 4th step inside it. The phrase resets every 38. |
| E | `counter 1 32` → `sel 1 … 32` → 32 buttons and gates | A 32-step on/off grid, like a classic step sequencer. |
| F | the same 32-step grid as E | A second grid. |
| G | `% 13` (branching from B's lane) | Fires every 13th count, against B's 3. |
| H | no lane found | Has a voice and buffer but nothing triggers it. Probably unfinished. |

`t1` to `t4` are toggles that open and close lanes (the `gate` objects), so you could mute rhythms live.

## Presets
`pattrstorage brain` with `autopattr` saves `gBPM`, `m1`–`m3`, `t1`–`t4` and the eight gains to `brain.json`. Two slots were saved: slot 1 at 111 BPM (m 9 / 7 / 4), slot 2 at 92 BPM (m 4 / 11 / 6). Samples were not saved, so presets brought back the rhythm but not the sound.

## What to keep
- One master count that everything divides: the core idea.
- Modulo lanes (count % n == 0) as the basic rhythm unit, with live divisors.
- Several lanes feeding one voice (voice A).
- Phrase reset (voice D) and the 32-step grids (E and F) as two more lane types.
- Lane mutes (`t1`–`t4`).

## What to change
- The `metro` clock drifts when Max is busy. Use a `transport`-locked metro.
- Every lane is hand-wired; voice E's grid alone is 32 buttons, 32 triggers and 32 gates. Make one lane part (`moire.lane`) and reuse it.
- Generic send names (`A`, `mCount`) can clash with other open patches. Prefix them: `moire.A`, `moire.count`.
- Samples aren't saved. Make sample slots that remember their file.
- Each voice had its own output. Now there's one master bus with a limiter (done in legacy).
