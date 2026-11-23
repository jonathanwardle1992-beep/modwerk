"""SWING LFO -- per-track swing amount as LFO PMTR destination SWING.

Exposes each audio track's swing amount (TRACK TRIG EDIT → SWING, internal
0..30, UI 50..80) as LFO SETUP PMTR = SWING (index 33). Stock LFOs can then
modulate track swing with DEP, WAVE, MULT, TRIG, p-locks and scenes.

USB (MOP-48 / MOP-61): runtime.json contributes sw_lfo_pmtr to ot_lfo_pmtr_dest
(order 40). Alone-sink count/formatter/beq/lea are base-owned after #21/#23/#25.

Base owns 0x4000d042 (mw_lfo_pmtr_dest) and resolves contributed words.
Deferred store/fire symbols stay in unit.s until guarded; not wired.

Panel edit stays stock: TRACK TRIG EDIT → SWING. Not listed in
sdk/catalog.json until packages and production-index evidence exist.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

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
    proof_note="Guards filled from local 1.40C. MOP-61: lea-free contribute (base owns dest lea after #25). MOP-48: USB contributes ot_lfo_pmtr_dest "
               "(SWING 33); count alone-sink dropped. Prior USB RAM trial+Undo (22 Nov 2026) "
               "was on a temporary pad_to=8 stub (count 32 / index 31). Store hook deferred. "
               "Audible swing / Keep not observed. No force-list.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),

    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
