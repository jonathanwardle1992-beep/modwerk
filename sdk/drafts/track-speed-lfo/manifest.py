"""TRACK SPEED LFO -- per-track scale (speed) as LFO PMTR destination TSPD.

Exposes each audio track's scale/speed index (SCALE page: 2X .. 1/8X) as
LFO SETUP PMTR = TSPD (index 34). Stock LFOs can then modulate track speed
with DEP, WAVE, MULT, TRIG, p-locks and scenes. The live destination word
is a DRAM halfword; after an LFO store the module maps the high byte onto
scale indices 0..6 and publishes into the pattern track-record scale byte
Euclid and playmodes already read (tr+0x51).

Panel edit stays stock: the SCALE page (PER TRACK mode for per-track
effect). When no LFO has written TSPD for a track, the shadow halfword
re-syncs from that byte so the base follows the menu.

Coordinated PMTR extension map (draft):

  30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD (this module).

  Growing the count and sharing the destination lea must eventually be a
  base-owned PMTR extension table (owner-reviewed). Until then this draft
  alone would poke count 30 -> 35, redirect 34 to ts_spd_w, and sink
  indices 30..33 into ts_sink so dialing reserved holes is safe. Prefer
  the base table over stacking pokes when several extension modules ship.

Stock sites (OS 1.40C; see INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea (LFO.md §5)
  halfword store after that lea (fill: ts_after_store)
  0x400d38a8  audio LFO page PMTR value count (30)
  PMTR label / formatter path for index 34 (fill)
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
