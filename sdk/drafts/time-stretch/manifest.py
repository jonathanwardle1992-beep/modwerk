"""TIME STRETCH -- production LFO PMTR destination (index 38).

Production PMTR index restored after the MOP-16 USB evidence stub.
Destination detour uses pad_to=8 lea+cmpi rejoining at 0x4000d04a.

USB (MOP-48 / MOP-61): runtime.json contributes xs_lfo_pmtr to ot_lfo_pmtr_dest
(order 90). Alone-sink count/formatter/beq/lea are base-owned after #21/#23/#25.

MOP-72: after_store → xs_on_store publishes live TSTR mode; do not
private-detour 0x4000d07a. Archive unit.full.s keeps panel/lea helpers;
linked unit.s is lea-free contribute. Parked under sdk/drafts/; not
catalog-listed (no force-list).
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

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
        "Guards filled from local 1.40C. MOP-61: lea-free contribute (base owns dest lea after #25). MOP-48: USB contributes ot_lfo_pmtr_dest "
        "(TSTR 38); count alone-sink dropped. Production index 38 private package "
        "Undo OK on --dev twin a7227df2… (MOP-16/18/22). Package e8d00ee0479fd276… "
        "(282 B). MOP-72 after_store xs_on_store (no private 0x4000d07a detour); "
        "audible TSTR / Keep / catalog not done."
    ),
    linked=(Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),),
    detours=(),

    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
