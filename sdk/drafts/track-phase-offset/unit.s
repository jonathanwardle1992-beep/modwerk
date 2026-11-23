| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRACK PHASE OFFSET — production LFO dest for PMTR PHAS (index 36).
| ColdFire-safe lea+cmpi pad_to=8 (rejoin 0x4000d04a). Alone: sink 30..35
| so PMTR list growth to 37 does not point past stock destinations.
| Full fire/panel draft retained as unit.full.s (not linked yet).
| Assembled -mcpu=54455 (ColdFire).

        .text
        .global po_dest_audio, po_dest_audio_init
        .global poff_w, po_dest_audio_sink

        .equ    VOICE_BASE,  0x80000110
        .equ    PHAS_PMTR,   36
        .equ    EXT_FIRST,   30
        .equ    DEST_BACK,   0x4000d04a

po_dest_audio_init:
        lea     poff_w,%a0
        moveq   #7,%d0
1:      move.w  #0x4000,(%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        rts

| ---- LFO dest lea replacement (audio engine) --------------------------
| Stock at 0x4000d042: lea (0,a0,d4.l*2),a1 ; cmpi.w #0x7f00,d0
| Detour pad_to=8 rejoins at 0x4000d04a. d4 = PMTR, a5 = voice.
po_dest_audio:
        cmpi.l  #PHAS_PMTR,%d4
        beq.s   .own_lea
        cmpi.l  #EXT_FIRST,%d4
        blo.s   .stock_lea
        cmpi.l  #PHAS_PMTR,%d4
        bhs.s   .stock_lea
        lea     po_dest_audio_sink,%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.own_lea:
        move.l  %d0,-(%sp)
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     poff_w,%a1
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
poff_w:
        .space  16
po_dest_audio_sink:
        .space  2
