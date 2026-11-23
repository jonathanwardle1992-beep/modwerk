"""SEQ RESET -- per-track sequencer playhead reset as LFO PMTR destination RST.

Adds an LFO SETUP PMTR destination, RST (index 31). When an audio-track
LFO writes that destination, a rising edge of the high byte across 64
clears that track's stock step-in-pattern counter (0x800064d0[t]) and its
sub-step divider, so the playhead restarts from the beginning of the
pattern on the next tick. Stock tempo, track speed, swing and length stay
in charge; this module never keeps its own clock.

Panel: hold FUNC + TRACK n and press YES for a one-shot reset (toast
`Tn RST`). Key path still unwired. Installing the module alone changes
nothing until PMTR is set to RST or the one-shot is used.

Sibling PMTR allocation: 30=PROB (trig-prob), 31=RST (this), 32+=Swing
and later. Alone, count poke is 30->32 with index 30 sunk. A base-owned
LFO-destination table remains the shared fix for the lea/count clash.

Stock sites (OS 1.40C; fill_guards.py + INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea+cmpi (pad_to=8) -> sr_dest_audio
  0x4000d07a  audio LFO destination store -> sr_lfo_store
  0x400d38a8  audio LFO page PMTR value count (30 -> 32)

Conflicts with synth / FM Synth while that module's pad overlaps the
destination lea. Not listed in sdk/catalog.json until packages and
evidence exist.
"""

import os

from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module, Poke
from remix.stock_guard import stock_guard

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")
H = bytes.fromhex

MODULE = Module(
    name="seq-reset",
    key="SEQ RESET",
    kind=Kind.CF_PATCH,
    doc="Per-track sequencer playhead reset as LFO PMTR destination RST.",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Guards filled from local 1.40C. Early private package 25d68eb5… "
               "(4-byte lea rejoin at 0x4000d046) must not be retried — MOP-16 "
               "observed unit reboot. Dest now pad_to=8 → 0x4000d04a like Trig Prob; "
               "rebuild + USB re-trial required. Audible RST / Keep not tested.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(
        Detour(
            0x4000D042,
            stock_guard(0x4000D042, 8, "412d91594354e553d2a90677a72a0131603f8dade41cf1ad6c1b73269838c75e"),
            "unit",
            "sr_dest_audio",
            "audio LFO destination lea+cmpi: PMTR 31 -> sr_rst_w[track]; 30 -> sink",
            pad_to=8,
        ),
        # sr_lfo_store at 0x4000d07a deferred: 6-byte span includes the following
        # stock insn; wire after confirming rejoin so the engine stack stays intact.
    ),
    pokes=(
        Poke(
            0x400D38A8,
            stock_guard(0x400D38A8, 4, "560231689713a5933b6c8ac3e6b2f243730e49e1c6b0c610c41e8e8dad26044c"),
            H("00000020"),
            "audio LFO page PMTR count 30 -> 32 (+ RST at 31; 30 sunk)",
        ),
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
