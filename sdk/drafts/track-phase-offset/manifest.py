"""TRACK PHASE OFFSET -- per-track sequencer phase as LFO PMTR destination PHAS.

Adds a bipolar phase offset per audio track (−64..+63 from a centred
default). The live value is the LFO destination word for PMTR = PHAS
(index 36), so any audio-track LFO can modulate when the track's trigs
fire relative to the master, using stock DEP, WAVE, MULT, TRIG, p-locks
and scenes. Draft family map: PROB 30, RST 31, SLIC 32, SWING 33, TSPD 34, TLEN 35, PHAS 36, SPOS 37.

Panel edit: hold FUNC + TRACK n and turn encoder A. Default 64 (0 offset)
so installing the module changes nothing until PHAS is moved or an LFO
targets it.

Apply path (provisional): after stock schedules the per-track fire time
at 0x80001904[t], add the signed offset in sub-step ticks. Exact displace
and tick scale are confirmed with fill_guards.py / hardware.

Stock sites (OS 1.40C; see INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea (LFO.md §5)
  0x400d38a8  audio LFO page PMTR value count (stock 30; alone poke → ≥37)
  fire-time / step-handler path near 0x4009d1e8 (playmodes)
  PMTR label / formatter path for index 36 (measured with fill_guards.py)
  FUNC+TRACK+A key path (measured with fill_guards.py)

Detours and pokes stay empty until fill_guards.py has been run against a
local original 1.40C extraction: Modwerk refuses stock spans that are not
SHA-256 guarded, and this cloud checkout has no OS file. The linked unit
is complete and position-independent.

Conflicts with trig-prob (and other PMTR extenders) on the audio LFO
destination lea and the PMTR count poke; a base-owned PMTR-extend event
would let siblings subscribe. Not listed in sdk/catalog.json until native
packages and evidence exist.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="track-phase-offset",
    key="PHASE OFF",
    kind=Kind.CF_PATCH,
    doc="Per-track sequencer phase offset (−64..+63) as LFO PMTR destination PHAS.",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Source draft: unit assembled in review only; stock_guard spans, "
               "ot_emu and hardware not run. Run sdk/drafts/track-phase-offset/fill_guards.py "
               "against local 1.40C before a native build.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),
    pokes=(),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
