# Moiré on the BitStream 3X

MIDI channel 1. Bryan's current unit sends eight CC numbers above the manual's default group; built-in mappings use that observed bank. Columns 1–8 are voices A–H.

| BitStream | CC | Moiré |
|---|---|---|
| Sliders 1–8 | 48–55 | Voice level (-70 to +6 dB) |
| Knob row 1 | 16–23 | Filter cutoff |
| Knob row 2 | 24–31 | Filter resonance |
| Knob row 3 | 32–39 | Echo send |
| Knob row 4 | 40–47 | Spring send |
| Buttons 1–8 | 66–73 | Selected Buttons mode (below) |
| Encoder switch held + button 1–8 | 65 + 66–73 | Voice filter type LP → BP → HP |
| Play / Stop / Record | 9 / 11 / 8 | Start / stop / recording choice |
| Back / Forward | 10 / 12 | Previous / next kit |
| Joystick X / Y | 14 / 15 | LFO 1 / LFO 2 depth |
| Footswitch | 64 | All voices back to step 1 on the next step |
| Crossfader | 56 | Tempo 60–180 BPM |

Open **⚙ SETTINGS +** at the bottom to reach **Buttons**, which cycles through Mute, Echo throws, Spring throws and Lock. Mute now toggles the dedicated whole-voice audio Mute, preserving the voice's rhythm lane switches and level. Mute and Lock act once on a press. Throws stay active while the controller sends a held nonzero value and release on zero. The encoder switch retains filter selection. Releasing a throw still works if the encoder state changes while held. Changing modes releases active throws.

Choose **Bitstream 3X Port 1** under Input in Settings. The choice is remembered. In the same drawer, use Map to learn other controls: Map on, pick a control, then move it. Mapping a Voice A control assigns B–H on the next seven CCs. Clear removes the selected mapping; Clear all removes added mappings. The built-in mapping also remains active.

Use each voice's on-screen **Solo** button to solo it. Several solos combine and Mute takes priority. The built-in Buttons modes listed here do not assign a hardware Solo action. The shared FX Return dials/pad are separate from the hardware knob rows' per-voice Echo/Spring sends.

Transport, encoder, joystick, footswitch and actual momentary release values still require physical hardware verification. The MIDI light reports incoming traffic.
