"""TRACK PHASE OFFSET — per-track phase as LFO PMTR PHAS (index 36).

Production dest: lea+cmpi pad_to=8 at 0x4000d042 (rejoin 0x4000d04a).
USB (MOP-48 / MOP-61): runtime.json contributes po_lfo_pmtr to ot_lfo_pmtr_dest
(order 70). Alone-sink count/formatter/beq/lea are base-owned after #21/#23/#25. Full fire/panel unit is unit.full.s (not linked).
Drafts only — not in sdk/catalog.json.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="track-phase-offset",
    key="PHASE OFF",
    kind=Kind.CF_PATCH,
    doc="Per-track sequencer phase offset (−64..+63) as LFO PMTR destination PHAS (index 36).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Production PHAS=36 wired (pad_to=8). MOP-61: lea-free contribute. MOP-48: USB contributes "
               "ot_lfo_pmtr_dest (PHAS 36); count alone-sink dropped. Guards from local 1.40C. "
               "MOP-16 USB Undo was pad_to=8 load stub at index 31/count 32 — not re-run for 36. "
               "Fire/panel still in unit.full.s. Not catalog-listed.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),

    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
