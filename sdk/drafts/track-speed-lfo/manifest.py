"""TRACK SPEED LFO — per-track scale as LFO PMTR destination TSPD (index 34).

Production ColdFire unit (pad_to=8 dest). USB (MOP-48): runtime.json
contributes ts_lfo_pmtr to ot_lfo_pmtr_dest (order 50). Alone-sink count
poke and formatter detour are gone — the base owns count/formatter/beq
after #21/#23.

Kept in the package:

  0x4000d042  audio LFO destination lea+cmpi (pad_to=8) → ts_dest_audio
  0x4000d07a  audio LFO store → ts_lfo_store (symbol ready; wire after guard)

Coordinated map: 30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD. Not listed
in sdk/catalog.json (no force-list).
"""

import os

from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module
from remix.stock_guard import stock_guard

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
    proof_note="Production TSPD=34 unit with pad_to=8 dest. MOP-48: USB contributes "
               "ot_lfo_pmtr_dest (TSPD 34); count/formatter alone-sink dropped. Guards from "
               "local 1.40C. Prior MOP-16 USB Undo was an index-31 stub (unit.stub.s). "
               "ts_lfo_store deferred pending store-site stock_guard. Audible TSPD=34 / "
               "Keep / catalog not done. No force-list.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(
        Detour(
            0x4000D042,
            stock_guard(0x4000D042, 8, "412d91594354e553d2a90677a72a0131603f8dade41cf1ad6c1b73269838c75e"),
            "unit",
            "ts_dest_audio",
            "audio LFO destination lea+cmpi (pad_to=8); PMTR 34 -> ts_spd_w[track]; 30..33 sunk",
            pad_to=8,
        ),
        # ts_lfo_store at 0x4000d07a deferred until stock_guard for the 6-byte
        # store span is pasted from fill_guards.py (Seq Reset pattern).
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
