"""TRACK SPEED LFO — per-track scale as LFO PMTR destination TSPD (index 34).

Production ColdFire unit (pad_to=8 dest). USB (MOP-48 / MOP-61): runtime.json
contributes ts_lfo_pmtr to ot_lfo_pmtr_dest (order 50). Alone-sink count
poke and formatter detour are gone — the base owns count/formatter/beq
after #21/#23.

Base owns 0x4000d042 (mw_lfo_pmtr_dest) and 0x4000d07a (mw_lfo_pmtr_store).
MOP-71: after_store → ts_on_store publishes tr+0x51; do not claim the store.

Coordinated map: 30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD. Not listed
in sdk/catalog.json (no force-list).
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="track-speed-lfo",
    key="TRACK SPEED",
    kind=Kind.CF_PATCH,
    doc="Per-track scale/speed as LFO PMTR destination TSPD (index 34).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Production TSPD=34 unit with pad_to=8 dest. MOP-67: tip-matched lea-free .mwrm Undo "
               "alone→PMTR 30 (planned 34) on twin b20f20f1… after #38/#39; LCD glyph not clear TSPD. "
               "MOP-61 lea-free; MOP-48 ot_lfo_pmtr_dest. Guards from local 1.40C. "
               "MOP-71 after_store ts_on_store → tr+0x51 (base owns store). Audible / Keep / "
               "catalog open. No force-list.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),

    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
