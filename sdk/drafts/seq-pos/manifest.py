"""SEQ POS -- sequencer position as LFO PMTR destination SPOS (index 37).

Production PMTR index restored after the MOP-16 USB evidence stub (which
used a temporary index 31). Destination detour uses the measured
pad_to=8 lea+cmpi pattern rejoining at 0x4000d04a.

USB (MOP-48 / MOP-61): runtime.json contributes sp_lfo_pmtr to ot_lfo_pmtr_dest
(order 80). Alone-sink count/formatter/beq/lea are base-owned after #21/#23/#25.

Kept in the package: dest lea 0x4000d042. Address-mode step remap and
FUNC+TRACK panel paths stay in unit.full.s until guarded. Parked under
sdk/drafts/; not catalog-listed (no force-list).
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="seq-pos",
    key="SEQ POS",
    kind=Kind.CF_PATCH,
    doc="Sequencer position as LFO PMTR destination SPOS (index 37, pad_to=8).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note=(
        "Guards filled from local 1.40C. MOP-61: lea-free contribute (base owns dest lea after #25). MOP-48: USB contributes ot_lfo_pmtr_dest "
        "(SPOS 37); count alone-sink dropped. Prior private USB RAM trial+Undo on "
        "base 6d23e888… (22 Nov 2026) used a temporary index-31 pad_to=8 stub. "
        "Audible address-mode / Keep untested. Not catalog-listed."
    ),
    linked=(Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),),
    detours=(),

    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
