"""TIME STRETCH -- stock SRC SETUP TSTR as LFO PMTR destination TSTR.

Exposes the Flex/Static SRC SETUP timestretch mode (TSTR) as LFO PMTR
destination TSTR (index 38). Stock LFOs write a per-track shadow word;
after the store the high byte maps to mode 0..3 (OFF AUTO NORM BEAT) and
is published into the live SRC SETUP TSTR byte at
0x80000830 + 72·t + 4. Default: shadows sync from the project's existing
TSTR; installing alone changes nothing until an LFO targets TSTR.

Manual edit stays on the stock SRC SETUP → TSTR row (no new uiClaim).

PMTR index assignment (coordinator lock
internal/lfo-pmtr-index-allocation.md):

  stock destinations .......... 0..29
  PROB ........................ 30
  RST ......................... 31
  SLIC ........................ 32
  SWING ....................... 33
  TSPD ........................ 34
  TLEN ........................ 35
  PHAS ........................ 36
  SPOS ........................ 37
  Time Stretch (this) TSTR .... 38

Alone, this module pokes the audio PMTR count 30 → 39 so index 38 is
reachable, and sinks PMTR 30..37 into xs_sink so those holes do not index
off a stock record. Two or more custom PMTR destinations cannot each own
the count poke and the destination lea at 0x4000d042: a base-owned
PMTR-extension table is the required follow-up before catalogue
coexistence.

Stock sites (OS 1.40C; see INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea (LFO.md §5)
  LFO store after lea (provisional; confirm with fill_guards)
  0x400d38a8  audio LFO page PMTR value count (30 → 39)
  PMTR label / formatter path for index 38 (measured with fill_guards.py)

Detours and pokes stay empty until fill_guards.py has been run against a
local original 1.40C extraction. Not listed in sdk/catalog.json until
native packages and evidence exist.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="time-stretch",
    key="TIME STRETCH",
    kind=Kind.CF_PATCH,
    doc="SRC SETUP TSTR as LFO PMTR destination TSTR (index 38).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Source draft: unit assembled in review only; stock_guard spans, "
               "ot_emu and hardware not run. Run sdk/drafts/time-stretch/fill_guards.py "
               "against local 1.40C before a native build. Parked under sdk/drafts/ until "
               "publication evidence exists (unqualified folders must not live in "
               "sdk/octabam/modules/).",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),
    pokes=(),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
