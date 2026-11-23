| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TIME STRETCH -- production LFO PMTR destination (index 38).
|
| Leaves the MOP-16 USB evidence stub (temporary index 31). Uses the
| measured pad_to=8 lea+cmpi rejoin at 0x4000d04a (4-byte lea-only to
| 0x4000d046 reboots this unit). Alone: count poke 30 -> 39; indices
| 30..37 sink so stock does not index off a page/voice record.
|
| Full draft remains in unit.full.s until store/panel sites are guarded.
| Assembled -mcpu=54455 (ColdFire).

        .text
        .global xs_dest_audio, xs_dest_audio_init
        .global xs_dest_audio_w, xs_dest_audio_sink

        .equ    VOICE_BASE,  0x80000110
        .equ    OWN_PMTR,    38
        .equ    DEST_BACK,   0x4000d04a

xs_dest_audio_init:
        lea     xs_dest_audio_w,%a0
        moveq   #7,%d0
1:      clr.w   (%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        clr.w   xs_dest_audio_sink
        rts

| ---- LFO dest @ 0x4000d042 (lea + cmpi.w #0x7f00,d0; pad_to=8) --------
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
xs_dest_audio:
        cmpi.l  #OWN_PMTR,%d4
        beq.s   .own_lea
        cmpi.l  #29,%d4
        bls.s   .stock_lea
        | 30..37 reserved siblings when this module alone grows the count
        cmpi.l  #OWN_PMTR,%d4
        bhs.s   .stock_lea
        lea     xs_dest_audio_sink,%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.own_lea:
        move.l  %d0,-(%sp)
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     xs_dest_audio_w,%a1
        lea     (%a1,%d0.l*2),%a1
        move.l  (%sp)+,%d0
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l

        .bss
        .align 2
xs_dest_audio_w:
        .space  16
xs_dest_audio_sink:
        .space  2
