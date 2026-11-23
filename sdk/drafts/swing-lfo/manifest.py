"""SWING LFO -- per-track swing amount as LFO PMTR destination SWING.

Exposes each audio track's swing amount (TRACK TRIG EDIT → SWING, internal
0..30, UI 50..80) as LFO SETUP PMTR = SWING (index 33). Stock LFOs can then
modulate track swing with DEP, WAVE, MULT, TRIG, p-locks and scenes.

USB (MOP-48): runtime.json contributes sw_lfo_pmtr to ot_lfo_pmtr_dest
(order 40). Alone-sink count poke is gone — the base owns count/formatter/
beq after #21/#23.

Kept in the package:

  0x4000d042  audio LFO engine destination lea+cmpi (pad_to=8) → sw_dest_audio
  0x4000d07a  audio LFO destination store → sw_after_store (deferred)

Panel edit stays stock: TRACK TRIG EDIT → SWING. Not listed in
sdk/catalog.json until packages and production-index evidence exist.
"""

import os

from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module
from remix.stock_guard import stock_guard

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
    proof_note="Guards filled from local 1.40C. MOP-48: USB contributes ot_lfo_pmtr_dest "
               "(SWING 33); count alone-sink dropped. Prior USB RAM trial+Undo (22 Nov 2026) "
               "was on a temporary pad_to=8 stub (count 32 / index 31). Store hook deferred. "
               "Audible swing / Keep not observed. No force-list.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(
        Detour(
            0x4000D042,
            stock_guard(0x4000D042, 8, "412d91594354e553d2a90677a72a0131603f8dade41cf1ad6c1b73269838c75e"),
            "unit",
            "sw_dest_audio",
            "audio LFO destination lea+cmpi (pad_to=8); PMTR 33 -> sw_swing_w[track]; 30..32 sunk",
            pad_to=8,
        ),
        # sw_after_store at 0x4000d07a deferred: confirm 6-byte span / rejoin
        # 0x4000d080 on hardware before wiring (same caution as seq-reset).
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
