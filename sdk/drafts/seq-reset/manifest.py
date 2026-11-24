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

USB (MOP-48 / MOP-61): runtime.json contributes sr_lfo_pmtr to ot_lfo_pmtr_dest
(order 20). Alone-sink count/formatter/beq/lea are base-owned after #21/#23/#25;
packages that still poke them verify-reject (MOP-37 / MOP-43 twins).

Base owns 0x4000d042 (mw_lfo_pmtr_dest) and 0x4000d07a (mw_lfo_pmtr_store).
MOP-72: after_store → sr_on_store; do not claim the store. Legacy
sr_lfo_store / panel helpers remain in unit.s unused. Key path still open.

Not listed in sdk/catalog.json until packages and evidence exist.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="seq-reset",
    key="SEQ RESET",
    kind=Kind.CF_PATCH,
    doc="Per-track sequencer playhead reset as LFO PMTR destination RST.",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Guards filled from local 1.40C. Dest pad_to=8 → 0x4000d04a "
               "(Trig Prob pattern). MOP-61: lea-free contribute (base owns dest lea after #25). MOP-48: USB contributes ot_lfo_pmtr_dest (RST 31); "
               "count alone-sink dropped. Prior private package 0667c69f… USB Undo OK on "
               "base 6d23e888… (23 Nov 2026). Retired 25d68eb5… reboots — do not "
               "retry. MOP-72 after_store sr_on_store (no private 0x4000d07a detour); "
               "audible RST / Keep / catalog not done.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),

    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
