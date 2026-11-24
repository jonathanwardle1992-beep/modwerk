"""SWING LFO -- per-track swing amount as LFO PMTR destination SWING.

Exposes each audio track's swing amount (TRACK TRIG EDIT → SWING, internal
0..30, UI 50..80) as LFO SETUP PMTR = SWING (index 33). Stock LFOs can then
modulate track swing with DEP, WAVE, MULT, TRIG, p-locks and scenes.

USB (MOP-48 / MOP-61): runtime.json contributes sw_lfo_pmtr to ot_lfo_pmtr_dest
(order 40). Alone-sink count/formatter/beq/lea are base-owned after #21/#23/#25.

Base owns 0x4000d042 (mw_lfo_pmtr_dest) and 0x4000d07a (mw_lfo_pmtr_store).
MOP-71: after_store → sw_on_store publishes tr+0x52; do not claim the store.

Panel edit stays stock: TRACK TRIG EDIT → SWING. Not listed in
sdk/catalog.json until audible swing evidence exists.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="swing-lfo",
    key="SWING LFO",
    kind=Kind.CF_PATCH,
    doc="Per-track swing amount as LFO PMTR destination SWING (index 33).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Guards filled from local 1.40C. MOP-67: tip-matched lea-free .mwrm Undo alone→PMTR 30 "
               "(planned 33) on twin b20f20f1… after #38/#39; LCD glyph not clear SWING. "
               "MOP-61 lea-free contribute; MOP-48 ot_lfo_pmtr_dest. MOP-71 after_store "
               "sw_on_store → tr+0x52 (base owns store). Audible swing / Keep / catalog open. "
               "No force-list.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),

    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
