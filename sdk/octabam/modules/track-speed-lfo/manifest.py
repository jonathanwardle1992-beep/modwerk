"""TRACK SPEED LFO -- per-track scale (speed) as LFO PMTR destination TSPD.

Exposes each audio track's scale/speed index (SCALE page: 2X .. 1/8X) as
LFO SETUP PMTR = TSPD (index 31). Stock LFOs can then modulate track speed
with DEP, WAVE, MULT, TRIG, p-locks and scenes. The live destination word
is a DRAM halfword; after an LFO store the module maps the high byte onto
scale indices 0..6 and publishes into the pattern track-record scale byte
Euclid and playmodes already read (tr+0x51).

Panel edit stays stock: the SCALE page (PER TRACK mode for per-track
effect). When no LFO has written TSPD for a track, the shadow halfword
re-syncs from that byte so the base follows the menu.

PMTR index assignment (important):

  Stock audio PMTR destinations are 0..29 (count 30 at 0x400d38a8).
  Trig Prob (#3), Seq Reset (#4), Seq Pos (#5) and Swing LFO (#6) drafts
  all claimed extension index 30. This module claims index 31 (TSPD) so
  it does not collide with those labels.

  Growing the count and sharing the destination lea must eventually be a
  base-owned PMTR extension table (owner-reviewed). Until then this draft
  alone would poke count 30 -> 32, redirect 31 to ts_spd_w, and sink
  index 30 into ts_sink so dialing the hole is safe. Beside a module that
  already owns index 30 / count 31, the count poke becomes 31 -> 32 and
  the sink is unused — prefer the base table over stacking pokes.

Stock sites (OS 1.40C; see INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea (LFO.md §5)
  halfword store after that lea (fill: ts_after_store)
  0x400d38a8  audio LFO page PMTR value count (30)
  PMTR label / formatter path for index 31 (fill)
  optional: post-LFO frame site 0x4000d562 (Euclid) — prefer store hook

Detours and pokes stay empty until fill_guards.py has been run against a
local original 1.40C extraction: Modwerk refuses stock spans that are not
SHA-256 guarded, and this cloud checkout has no OS file. The linked unit
is complete and position-independent.

Not listed in sdk/catalog.json until native packages and evidence exist.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="track-speed-lfo",
    key="TRACK SPEED",
    kind=Kind.CF_PATCH,
    doc="Per-track scale (speed) as LFO PMTR destination TSPD.",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Source draft: unit assembled in review only; stock_guard spans, "
               "ot_emu and hardware not run. Run modules/track-speed-lfo/fill_guards.py "
               "against local 1.40C before a native build.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),
    pokes=(),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
