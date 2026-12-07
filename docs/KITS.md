# Kit kick corrections

RX-15 voice E uses its native **RX15 BASS D1.wav**. The earlier sample matcher
missed its `BASS D1` / `BASS D2` names and selected the ride cymbal.

The RX-11 library has no kick. Its voice E uses RX-15's second bass drum,
copied into the RX-11 folder as **RX11 Kick (RX-15 fallback).wav**. This is a
borrowed Yamaha kick, rather than an RX-11 recording.

`tools/make_kits.py` recognizes the missing bass drum naming convention and
keeps these choices when building either kit. Its `repair-kicks` argument
repairs only the two old factory ride assignments, preserving every other
kit field and any user replacement. Set `MOIRE_SAMPLE_LIBRARY` if the source
library lives somewhere other than the sibling Manual Library folder.

Both kick files are included with Moiré; playing the repaired kits does not
need access to the original library.
