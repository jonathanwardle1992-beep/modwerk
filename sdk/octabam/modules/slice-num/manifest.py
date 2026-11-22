"""SLICE NUM -- stock SRC SETUP SLIC as LFO PMTR destination SLIC.

Exposes each audio track's live slice index (SRC SETUP → SLIC) as LFO SETUP
PMTR = SLIC at index 32. Stock LFOs can then address which slice plays with
DEP, WAVE, MULT, TRIG, p-locks and scenes. The live destination word is a
DRAM halfword; after an LFO store the module publishes the high byte
(clamped 0..63, provisional) into the live SRC SETUP SLIC byte at
0x80000830 + 72*track + 1 that playback already reads.

Panel edit stays stock: SRC SETUP → SLIC. When no LFO has written SLIC for
a track, the shadow halfword re-syncs from that byte so the base follows
the menu.

PMTR index 32 is intentional coordination: Trig Prob, Seq Reset, Seq Pos
and Swing LFO drafts all claimed index 30; Track Phase Offset reserved 31.
A shared base-owned LFO-destination table should own contiguous list growth
and labels. Until then this module alone would poke the audio PMTR count
from 30 to 33 (indices 30–31 reserved / unlabeled until siblings or the
base table land). Do not force-list in sdk/catalog.json.

Stock sites (OS 1.40C; see INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea (LFO.md §5)
  halfword store after that lea (fill: sn_after_store)
  0x400d38a8  audio LFO page PMTR value count (30 → 33)
  PMTR label / formatter path for index 32 (fill)

Detours and pokes stay empty until fill_guards.py has been run against a
local original 1.40C extraction: Modwerk refuses stock spans that are not
SHA-256 guarded, and this cloud checkout has no OS file. The linked unit
is complete and position-independent.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="slice-num",
    key="SLICE NUM",
    kind=Kind.CF_PATCH,
    doc="Stock SRC SETUP SLIC as LFO PMTR destination SLIC (index 32).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Source draft: unit assembled in review only; stock_guard spans, "
               "ot_emu and hardware not run. Run modules/slice-num/fill_guards.py "
               "against local 1.40C before a native build.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),
    pokes=(),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
