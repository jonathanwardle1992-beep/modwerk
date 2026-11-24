| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TIME STRETCH -- production LFO PMTR destination (index 38).
|
| Leaves the MOP-16 USB evidence stub (temporary index 31). Uses the
| measured pad_to=8 lea+cmpi rejoin at 0x4000d04a (4-byte lea-only to
| 0x4000d046 reboots this unit). USB runtime.json contributes xs_lfo_pmtr to ot_lfo_pmtr_dest.
| Count / formatter / SETUP beq / dest lea are base-owned after
| #21/#23/#25 — do not poke them. Base mw_lfo_pmtr_dest resolves
| contributed words.
|
| Full draft remains in unit.full.s until store/panel sites are guarded.
| Assembled -mcpu=54455 (ColdFire).

        .text
        .global xs_dest_audio_init
        .global xs_dest_audio_w, xs_dest_audio_sink, xs_lfo_pmtr

        .equ    VOICE_BASE,  0x80000110
        .equ    OWN_PMTR,    38

xs_dest_audio_init:
        lea     xs_dest_audio_w,%a0
        moveq   #7,%d0
1:      clr.w   (%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        clr.w   xs_dest_audio_sink
        rts

| Dest lea 0x4000d042 is base-owned (mw_lfo_pmtr_dest); not a package site.
| (MOP-61 dropped xs_dest_audio.)


        .data
        .align 2
xs_lbl_tstr:
        .asciz  "TSTR"
        .align 2
| struct modwerk_lfo_pmtr_dest { uint16 index, flags; char *label; uint16 *words; }
xs_lfo_pmtr:
        .word   OWN_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   xs_lbl_tstr
        .long   xs_dest_audio_w
        .long   0                       | after_store (full publish in unit.full.s)

        .bss
        .align 2
xs_dest_audio_w:
        .space  16
xs_dest_audio_sink:
        .space  2
