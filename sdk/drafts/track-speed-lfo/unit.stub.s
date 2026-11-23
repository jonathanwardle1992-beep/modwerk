| SPDX-License-Identifier: MIT
| USB load evidence unit (MOP-16) — lea+cmpi pad_to=8 (trig-prob pattern).
| Evidence: count 32 / index 31; index 30 sunk. Production unit is unit.s (TSPD=34).
| Assembled -mcpu=54455 (ColdFire).

        .text
        .global ts_dest_audio, ts_dest_audio_init
        .global ts_dest_audio_w, ts_dest_audio_sink

        .equ    VOICE_BASE,  0x80000110
        .equ    OWN_PMTR,    31
        .equ    PROB_PMTR,   30
        .equ    DEST_BACK,   0x4000d04a

ts_dest_audio_init:
        lea     ts_dest_audio_w,%a0
        moveq   #7,%d0
1:      clr.w   (%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        rts

ts_dest_audio:
        cmpi.l  #OWN_PMTR,%d4
        beq.s   .own_lea
        cmpi.l  #PROB_PMTR,%d4
        bne.s   .stock_lea
        lea     ts_dest_audio_sink,%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.own_lea:
        move.l  %d0,-(%sp)
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     ts_dest_audio_w,%a1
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
ts_dest_audio_w:
        .space  16
ts_dest_audio_sink:
        .space  2
