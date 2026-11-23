| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| SEQ POS -- production LFO PMTR destination SPOS (index 37).
|
| Leaves the MOP-16 USB evidence stub (temporary index 31). Uses the
| measured pad_to=8 lea+cmpi rejoin at 0x4000d04a (4-byte lea-only to
| 0x4000d046 reboots this unit). Alone: count poke 30 -> 38; indices
| 30..36 sink so stock does not index off a page/voice record.
|
| Full address-mode / panel draft remains in unit.full.s until those
| sites get stock_guard wiring. Assembled -mcpu=54455 (ColdFire).

        .text
        .global sp_dest_audio, sp_dest_audio_init
        .global sp_pos_w, sp_dest_sink

        .equ    VOICE_BASE,  0x80000110
        .equ    SPOS_PMTR,   37
        .equ    DEST_BACK,   0x4000d04a

sp_dest_audio_init:
        lea     sp_pos_w,%a0
        moveq   #7,%d0
1:      clr.w   (%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        clr.w   sp_dest_sink
        rts

| ---- LFO dest @ 0x4000d042 (lea + cmpi.w #0x7f00,d0; pad_to=8) --------
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
sp_dest_audio:
        cmpi.l  #SPOS_PMTR,%d4
        beq.s   .own_lea
        cmpi.l  #29,%d4
        bls.s   .stock_lea
        | 30..36 reserved siblings when this module alone grows the count
        cmpi.l  #SPOS_PMTR,%d4
        bhs.s   .stock_lea
        lea     sp_dest_sink,%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.own_lea:
        move.l  %d0,-(%sp)
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     sp_pos_w,%a1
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
sp_pos_w:
        .space  16
sp_dest_sink:
        .space  2
