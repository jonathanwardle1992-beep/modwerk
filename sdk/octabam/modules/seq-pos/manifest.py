"""SEQ POS -- sequencer position as LFO PMTR destination SPOS.

Adds a per-audio-track sequencer position word that stock LFOs can write
through PMTR = SPOS (index 33). When address mode is on for a track, the
tick plays the step selected by that word (scaled across the track length)
instead of the stock playhead step. Default off: installing the module
alone leaves stock sequencing unchanged.

Panel: hold FUNC + TRACK n and turn LEVEL to set SPOS 0..127 and enable
address mode (toast Tn SPOS nn). Hold FUNC + TRACK n and press NO to
return that track to the stock playhead (toast Tn SPOS OFF).

Stock sites (OS 1.40C; see INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea (LFO.md §5)
  0x400a2d6a  tick audio step load (playmodes pm_audio_step class)
  0x400d38a8  audio LFO page PMTR value count (30; alone poke → 34)
  PMTR label / formatter path for index 33 (measured with fill_guards.py)
  FUNC+TRACK+LEVEL and FUNC+TRACK+NO key paths (measured with fill_guards.py)

Detours and pokes stay empty until fill_guards.py has been run against a
local original 1.40C extraction: Modwerk refuses stock spans that are not
SHA-256 guarded, and this cloud checkout has no OS file. The linked unit
is complete and position-independent.

Conflicts with playmodes (same audio step remap site). Trig Prob (separate
draft) claims PROB at 30 and FUNC+TRACK+LEVEL; this module uses SPOS at 33
and still shares FUNC+TRACK+LEVEL — flag that gesture conflict once both are
in-tree, or land a base-owned step-map / LFO-PMTR extension table.
Not listed in sdk/catalog.json until native packages and evidence exist.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="seq-pos",
    key="SEQ POS",
    kind=Kind.CF_PATCH,
    doc="Sequencer position as LFO PMTR destination SPOS (address mode).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Source draft: unit assembled in review only; stock_guard spans, "
               "ot_emu and hardware not run. Run modules/seq-pos/fill_guards.py "
               "against local 1.40C before a native build.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),
    pokes=(),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
