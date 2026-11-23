"""TRACK SPEED LFO — per-track scale as LFO PMTR destination TSPD (index 34).

Production ColdFire unit (pad_to=8 dest). USB (MOP-48 / MOP-61): runtime.json
contributes ts_lfo_pmtr to ot_lfo_pmtr_dest (order 50). Alone-sink count
poke and formatter detour are gone — the base owns count/formatter/beq
after #21/#23.

Base owns 0x4000d042 (mw_lfo_pmtr_dest) and resolves contributed words.
Deferred store/fire symbols stay in unit.s until guarded; not wired.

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
    proof_note="Production TSPD=34 unit with pad_to=8 dest. MOP-61: lea-free contribute. MOP-48: USB contributes "
               "ot_lfo_pmtr_dest (TSPD 34); count/formatter alone-sink dropped. Guards from "
               "local 1.40C. Prior MOP-16 USB Undo was an index-31 stub (unit.stub.s). "
               "ts_lfo_store deferred pending store-site stock_guard. Audible TSPD=34 / "
               "Keep / catalog not done. No force-list.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),

    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
