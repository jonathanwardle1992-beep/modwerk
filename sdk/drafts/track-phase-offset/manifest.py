"""TRACK PHASE OFFSET — per-track phase as LFO PMTR PHAS (index 36).

USB (MOP-48 / MOP-61): runtime.json contributes po_lfo_pmtr to ot_lfo_pmtr_dest
(order 70). Alone-sink count/formatter/beq/lea are base-owned after #21/#23/#25.

MOP-73: Detour po_fire at 0x400a2e12 (pad_to=10: lea 0x80001904 + store)
biases scheduled fire time by signed (high−64).
MOP-74: after_store → po_on_store broadcasts the written halfword across all
eight poff_w tracks; probe fields isolate bias magnitude under PLAY.
Drafts only — not in sdk/catalog.json.
"""

import os

from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module
from remix.stock_guard import stock_guard

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="track-phase-offset",
    key="PHASE OFF",
    kind=Kind.CF_PATCH,
    doc="Per-track sequencer phase offset (−64..+63) as LFO PMTR PHAS; fire-time bias.",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note=(
        "Production PHAS=36. MOP-73: Detour 0x400a2e12 pad_to=10 → po_fire "
        "(lea+store of 0x80001904[t] on the audio tick). MOP-74: after_store "
        "po_on_store broadcasts words; bias probes isolate magnitude. "
        "MOP-61 lea-free contribute. Audible bias energy open. Not catalog-listed."
    ),
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(
        Detour(
            0x400A2E12,
            stock_guard(0x400A2E12, 10, "8ff79505ee3df84e834b202d4df19a642db9558d2d1ee84710a70d05e05032e1"),
            "unit",
            "po_fire",
            "audio tick fire-time store lea+move → signed PHAS bias (pad_to=10)",
            pad_to=10,
        ),
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
