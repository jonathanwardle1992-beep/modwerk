| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRACK LEN -- production LFO PMTR destination (index 35).
|
| Leaves the MOP-16 USB evidence stub (temporary index 31). Uses the
| measured pad_to=8 lea+cmpi rejoin at 0x4000d04a (4-byte lea-only to
| 0x4000d046 reboots this unit). USB runtime.json contributes tl_lfo_pmtr
| to ot_lfo_pmtr_dest (TLEN 35). Count / formatter / beq are base-owned.
|
| Full draft remains in unit.full.s until store/panel sites are guarded.
| Assembled -mcpu=54455 (ColdFire).

        .text
        .global tl_dest_audio, tl_dest_audio_init
        .global tl_dest_audio_w, tl_dest_audio_sink, tl_lfo_pmtr

        .equ    VOICE_BASE,  0x80000110
        .equ    OWN_PMTR,    35
        .equ    DEST_BACK,   0x4000d04a

tl_dest_audio_init:
        lea     tl_dest_audio_w,%a0
        moveq   #7,%d0
1:      clr.w   (%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        clr.w   tl_dest_audio_sink
        rts

| ---- LFO dest @ 0x4000d042 (lea + cmpi.w #0x7f00,d0; pad_to=8) --------
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
tl_dest_audio:
        cmpi.l  #OWN_PMTR,%d4
        beq.s   .own_lea
        cmpi.l  #29,%d4
        bls.s   .stock_lea
        | 30..34 reserved siblings when this module alone grows the count
        cmpi.l  #OWN_PMTR,%d4
        bhs.s   .stock_lea
        lea     tl_dest_audio_sink,%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.own_lea:
        move.l  %d0,-(%sp)
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     tl_dest_audio_w,%a1
        lea     (%a1,%d0.l*2),%a1
        move.l  (%sp)+,%d0
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l

        .data
        .align 2
tl_lbl_tlen:
        .asciz  "TLEN"
        .align 2
| struct modwerk_lfo_pmtr_dest { uint16 index, flags; char *label; uint16 *words; }
tl_lfo_pmtr:
        .word   OWN_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   tl_lbl_tlen
        .long   tl_dest_audio_w

        .bss
        .align 2
tl_dest_audio_w:
        .space  16
tl_dest_audio_sink:
        .space  2
