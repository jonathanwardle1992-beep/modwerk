"""SWING LFO -- per-track swing amount as LFO PMTR destination SWING.

Exposes each audio track's swing amount (TRACK TRIG EDIT → SWING, internal
0..30, UI 50..80) as LFO SETUP PMTR = SWING (index 33). Stock LFOs can then
modulate track swing with DEP, WAVE, MULT, TRIG, p-locks and scenes. The
live destination word is a DRAM halfword; after an LFO store the module
publishes the high byte (clamped 0..30) into the pattern track-record
swing byte Euclid and the stock sequencer already read.

Panel edit stays stock: TRACK TRIG EDIT → SWING (and SWING ALL). When no
LFO has written SWING for a track, the shadow halfword re-syncs from that
byte so the base follows the menu.

Stock sites (OS 1.40C; see INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea (LFO.md §5)
  halfword store after that lea (fill: sw_after_store)
  0x400d38a8  audio LFO page PMTR value count (30) → poke ≥ 34 for index 33
  PMTR label / formatter path for index 33 (fill)
  optional: post-LFO frame site 0x4000d562 (Euclid) — prefer store hook

Detours and pokes stay empty until fill_guards.py has been run against a
local original 1.40C extraction: Modwerk refuses stock spans that are not
SHA-256 guarded, and this cloud checkout has no OS file. The linked unit
is complete and position-independent.

PMTR index assignment (draft siblings; do not collide):
  30 = PROB (trig-prob), 31 = RST (seq-reset), 32 = SLIC (slice-num),
  33 = SWING (this module). Next free ≥ 34. Count poke still overlaps
  until a base-owned LFO-destination table owns growth.
Not listed in sdk/catalog.json until native packages and evidence exist.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="swing-lfo",
    key="SWING LFO",
    kind=Kind.CF_PATCH,
    doc="Per-track swing amount as LFO PMTR destination SWING.",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Source draft: unit assembled in review only; stock_guard spans, "
               "ot_emu and hardware not run. Run modules/swing-lfo/fill_guards.py "
               "against local 1.40C before a native build.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),
    pokes=(),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
