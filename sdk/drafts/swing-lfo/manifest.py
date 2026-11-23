"""SWING LFO -- per-track swing amount as LFO PMTR destination SWING.

Exposes each audio track's swing amount (TRACK TRIG EDIT → SWING, internal
0..30, UI 50..80) as LFO SETUP PMTR = SWING (index 33). Stock LFOs can then
modulate track swing with DEP, WAVE, MULT, TRIG, p-locks and scenes.

Live destination words are DRAM halfwords; after an LFO store the unit can
publish the high byte (clamped 0..30) into the pattern track-record swing
byte Euclid and the stock sequencer already read. The store-site detour at
0x4000d07a stays unwired until its span/rejoin is confirmed on hardware
(same deferral as seq-reset); sw_after_store is present in the unit.

Panel edit stays stock: TRACK TRIG EDIT → SWING (and SWING ALL). When no
LFO has written SWING for a track, the shadow re-syncs from that byte.

Stock sites (OS 1.40C; see INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea+cmpi (pad_to=8) → sw_dest_audio
  0x4000d07a  audio LFO destination store → sw_after_store (deferred)
  0x400d38a8  audio LFO page PMTR value count 30 → poke ≥ 34 for index 33

PMTR index assignment (draft siblings; do not collide):
  30 = PROB (trig-prob), 31 = RST (seq-reset), 32 = SLIC (slice-num),
  33 = SWING (this module). Next free ≥ 34. Alone, unowned 30..32 are
  sunk. Count poke still overlaps until a base-owned LFO-destination
  table owns growth.

Not listed in sdk/catalog.json until packages and production-index
hardware evidence exist. No force-list.
"""

import os

from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module, Poke
from remix.stock_guard import stock_guard

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")
H = bytes.fromhex

MODULE = Module(
    name="swing-lfo",
    key="SWING LFO",
    kind=Kind.CF_PATCH,
    doc="Per-track swing amount as LFO PMTR destination SWING (index 33).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Guards filled from local 1.40C. USB RAM trial+Undo (22 Nov 2026) "
               "was on a temporary pad_to=8 stub (count 32 / index 31); production "
               "SWING=33 + count ≥34 not re-trialed. Store hook deferred. Audible "
               "swing / Keep not observed. No force-list.",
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
    pokes=(
        Poke(
            0x400D38A8,
            stock_guard(0x400D38A8, 4, "560231689713a5933b6c8ac3e6b2f243730e49e1c6b0c610c41e8e8dad26044c"),
            H("00000022"),
            "audio LFO page PMTR count 30 -> 34 (+ SWING at 33; 30..32 sunk alone)",
        ),
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
