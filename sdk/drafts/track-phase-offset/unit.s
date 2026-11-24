| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRACK PHASE OFFSET — production LFO dest for PMTR PHAS (index 36).
| ColdFire-safe lea+cmpi pad_to=8 (rejoin 0x4000d04a). USB runtime.json
| contributes po_lfo_pmtr to ot_lfo_pmtr_dest. Count / formatter / beq are
| base-owned after #21/#23. Full fire/panel draft in unit.full.s.
| Assembled -mcpu=54455 (ColdFire).

        .text
        .global po_dest_audio_init
        .global poff_w, po_dest_audio_sink, po_lfo_pmtr

        .equ    VOICE_BASE,  0x80000110
        .equ    PHAS_PMTR,   36
        .equ    EXT_FIRST,   30

po_dest_audio_init:
        lea     poff_w,%a0
        moveq   #7,%d0
1:      move.w  #0x4000,(%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        rts

| Dest lea 0x4000d042 is base-owned (mw_lfo_pmtr_dest); not a package site.
| (MOP-61 dropped po_dest_audio.)


        .data
        .align 2
po_lbl_phas:
        .asciz  "PHAS"
        .align 2
| struct modwerk_lfo_pmtr_dest { uint16 index, flags; char *label; uint16 *words; }
po_lfo_pmtr:
        .word   PHAS_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   po_lbl_phas
        .long   poff_w
        .long   0                       | after_store NULL: PHAS needs fire-time bias (unit.full.s), not a live field write

        .bss
        .align 2
poff_w:
        .space  16
po_dest_audio_sink:
        .space  2
