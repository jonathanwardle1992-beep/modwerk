"""TRIG PROB -- per-track trig probability as LFO PMTR destination PROB.

Adds a 0..127 (shown as 0..100%) probability per audio track. Trigs that
would otherwise fire are kept or dropped by a roll against that value.
The live value is the LFO destination word for PMTR = PROB (index 30), so
any audio-track LFO can modulate the percentile with stock DEP, WAVE,
MULT, TRIG, p-locks and scenes.

Panel edit: hold FUNC + TRACK n and turn LEVEL (callable; key path not
wired yet). Default 127 (100%) so installing the module changes nothing
until PROB is lowered or an LFO targets it.

Stock sites (OS 1.40C; fill_guards.py + INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea+cmpi -> tp_dest_audio
  0x40006844  new-trig voice starter -> tp_trig (mute-modes mt_trig)
  0x4003bf64  audio LFO PMTR formatter -> tp_format (PROB label)
  0x400d38a8  audio LFO page PMTR value count 30 -> 31
  0x4003923c  LFO page-2 encoder: NOP the beq that skips PMTR (d4==0)
             past the descriptor-count clamp WAVE already uses
             (stock `beq.s` 6734 -> nop 4e71). Without this, SETUP
             sticks at index 29 and wraps to 0 even when count is 31.

Conflicts with mute-modes while both claim the new-trig starter; a
base-owned trig-gate event would let both subscribe. Not listed in
sdk/catalog.json until packages and evidence exist.
"""

import os

from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module, Poke
from remix.stock_guard import stock_guard

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")
H = bytes.fromhex

MODULE = Module(
    name="trig-prob",
    key="TRIG PROB",
    kind=Kind.CF_PATCH,
    doc="Per-track trig probability (0-100%) as LFO PMTR destination PROB.",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Guards filled from local 1.40C. USB Undo on twin a7227df2… (23 Nov 2026): "
               "beq-nop @0x4003923c + count 31 → SETUP PMTR selects index 30, LCD shows PROB "
               "(package f1463b5d…). Audible PROB and Keep not tested. Conflicts: mute-modes, synth.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(
        Detour(
            0x4000D042,
            stock_guard(0x4000D042, 8, "412d91594354e553d2a90677a72a0131603f8dade41cf1ad6c1b73269838c75e"),
            "unit",
            "tp_dest_audio",
            "audio LFO destination lea: PMTR 30 -> tp_prob_w[track]",
            pad_to=8,
        ),
        Detour(
            0x40006844,
            stock_guard(0x40006844, 6, "27f17790db914b0847a6bd64cfef8523d1910193c6c550577e389ea506a68b94"),
            "unit",
            "tp_trig",
            "new-trig voice starter: probability roll (mute-modes mt_trig class)",
        ),
        Detour(
            0x4003BF64,
            stock_guard(0x4003BF64, 8, "88c3015bea265af524001c19cb4e3b9743131f26f46f5d0e58dfb2f8622283c1"),
            "unit",
            "tp_format",
            "audio LFO PMTR formatter: value 30 prints PROB",
            pad_to=8,
        ),
    ),
    pokes=(
        Poke(
            0x400D38A8,
            stock_guard(0x400D38A8, 4, "560231689713a5933b6c8ac3e6b2f243730e49e1c6b0c610c41e8e8dad26044c"),
            H("0000001f"),
            "audio LFO page PMTR count 30 -> 31 (+ PROB)",
        ),
        # LFO page-2 encoder at 0x40038e04: after picking audio/MIDI P,
        # `tst.l d4; beq.s` at 0x4003923c skips the descriptor-count
        # clamp when encoder A is PMTR (d4==0). WAVE (d4==1) keeps the
        # clamp and respects a count poke; PMTR does not. NOP the beq
        # so PMTR uses count[6]-1 as max (MOP-34).
        Poke(
            0x4003923C,
            stock_guard(0x4003923C, 2, "c874bc29e99f2e67290d6cdb1caa2a67a4d8ec079434fef4eaa0715e902f4ac1"),
            H("4e71"),
            "LFO SETUP PMTR encoder: nop beq that skipped descriptor-count clamp",
        ),
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
