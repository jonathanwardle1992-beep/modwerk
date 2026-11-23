| SPDX-License-Identifier: MIT
| USB load evidence unit — lea+cmpi pad_to=8 (trig-prob pattern).
| Evidence: count 32 / index 31; index 30 sunk. Full draft retained as unit.full.s.
| Assembled -mcpu=54455 (ColdFire).

        .text
        .global tl_dest_audio, tl_dest_audio_init
        .global tl_dest_audio_w, tl_dest_audio_sink

        .equ    VOICE_BASE,  0x80000110
        .equ    OWN_PMTR,    31
        .equ    PROB_PMTR,   30
        .equ    DEST_BACK,   0x4000d04a

tl_dest_audio_init:
        lea     tl_dest_audio_w,%a0
        moveq   #7,%d0
1:      clr.w   (%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        rts

tl_dest_audio:
        cmpi.l  #OWN_PMTR,%d4
        beq.s   .own_lea
        cmpi.l  #PROB_PMTR,%d4
        bne.s   .stock_lea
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

        .bss
        .align 2
tl_dest_audio_w:
        .space  16
tl_dest_audio_sink:
        .space  2
