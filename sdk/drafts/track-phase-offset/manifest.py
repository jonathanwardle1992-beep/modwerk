"""TRACK PHASE OFFSET — per-track phase as LFO PMTR PHAS (index 36).

Production dest: lea+cmpi pad_to=8 at 0x4000d042 (rejoin 0x4000d04a),
PMTR count poke → 37. Alone sinks indices 30..35. Full fire/panel unit
is unit.full.s (not linked). Drafts only — not in sdk/catalog.json.
"""

import os

from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module, Poke
from remix.stock_guard import stock_guard

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")
H = bytes.fromhex

MODULE = Module(
    name="track-phase-offset",
    key="PHASE OFF",
    kind=Kind.CF_PATCH,
    doc="Per-track sequencer phase offset (−64..+63) as LFO PMTR destination PHAS (index 36).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Production PHAS=36 + count 37 wired (pad_to=8). Guards from local 1.40C. "
               "MOP-16 USB Undo was pad_to=8 load stub at index 31/count 32 — not re-run for 36. "
               "Fire/panel still in unit.full.s. Not catalog-listed.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(
        Detour(
            0x4000D042,
            stock_guard(0x4000D042, 8, "412d91594354e553d2a90677a72a0131603f8dade41cf1ad6c1b73269838c75e"),
            "unit",
            "po_dest_audio",
            "audio LFO destination lea+cmpi (pad_to=8); PMTR 36 -> poff_w[track]; 30..35 sunk",
            pad_to=8,
        ),
    ),
    pokes=(
        Poke(
            0x400D38A8,
            stock_guard(0x400D38A8, 4, "560231689713a5933b6c8ac3e6b2f243730e49e1c6b0c610c41e8e8dad26044c"),
            H("00000025"),
            "audio LFO page PMTR count poke 30 -> 37 (PHAS at 36)",
        ),
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
