"""TIME STRETCH -- production LFO PMTR destination (index 38).

Production PMTR index restored after the MOP-16 USB evidence stub.
Destination detour uses pad_to=8 lea+cmpi rejoining at 0x4000d04a.

USB (MOP-48): runtime.json contributes xs_lfo_pmtr to ot_lfo_pmtr_dest
(order 90). Alone-sink count poke is gone — the base owns count/formatter/
beq after #21/#23.

Full draft remains in unit.full.s until store/panel sites are guarded.
Parked under sdk/drafts/; not catalog-listed (no force-list).
"""

import os

from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module
from remix.stock_guard import stock_guard

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="time-stretch",
    key="TIME STRETCH",
    kind=Kind.CF_PATCH,
    doc="TIME STRETCH as LFO PMTR destination TSTR (index 38, pad_to=8 dest stub).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note=(
        "Guards filled from local 1.40C. MOP-48: USB contributes ot_lfo_pmtr_dest "
        "(TSTR 38); count alone-sink dropped. Production index 38 private package "
        "Undo OK on --dev twin a7227df2… (MOP-16/18/22). Package e8d00ee0479fd276… "
        "(282 B). Audible destination / Keep untested. Not catalog-listed."
    ),
    linked=(Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),),
    detours=(
        Detour(
            0x4000D042,
            stock_guard(0x4000D042, 8, "412d91594354e553d2a90677a72a0131603f8dade41cf1ad6c1b73269838c75e"),
            "unit",
            "xs_dest_audio",
            "audio LFO destination lea+cmpi (pad_to=8); PMTR 38 -> linked halfwords; 30..37 sunk",
            pad_to=8,
        ),
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
