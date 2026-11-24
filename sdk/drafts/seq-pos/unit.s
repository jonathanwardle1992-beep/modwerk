| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| SEQ POS -- production LFO PMTR destination SPOS (index 37).
|
| Leaves the MOP-16 USB evidence stub (temporary index 31). Uses the
| measured pad_to=8 lea+cmpi rejoin at 0x4000d04a (4-byte lea-only to
| 0x4000d046 reboots this unit). USB runtime.json contributes sp_lfo_pmtr to ot_lfo_pmtr_dest.
| Count / formatter / SETUP beq / dest lea are base-owned after
| #21/#23/#25 — do not poke them. Base mw_lfo_pmtr_dest resolves
| contributed words.
|
| Full address-mode / panel draft remains in unit.full.s until those
| sites get stock_guard wiring. Assembled -mcpu=54455 (ColdFire).

        .text
        .global sp_dest_audio_init
        .global sp_pos_w, sp_dest_sink, sp_lfo_pmtr

        .equ    VOICE_BASE,  0x80000110
        .equ    SPOS_PMTR,   37

sp_dest_audio_init:
        lea     sp_pos_w,%a0
        moveq   #7,%d0
1:      clr.w   (%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        clr.w   sp_dest_sink
        rts

| Dest lea 0x4000d042 is base-owned (mw_lfo_pmtr_dest); not a package site.
| (MOP-61 dropped sp_dest_audio.)


        .data
        .align 2
sp_lbl_spos:
        .asciz  "SPOS"
        .align 2
| struct modwerk_lfo_pmtr_dest { uint16 index, flags; char *label; uint16 *words; }
sp_lfo_pmtr:
        .word   SPOS_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   sp_lbl_spos
        .long   sp_pos_w
        .long   0                       | after_store NULL: SPOS needs audio_step remap (unit.full.s), not a live field write

        .bss
        .align 2
sp_pos_w:
        .space  16
sp_dest_sink:
        .space  2
