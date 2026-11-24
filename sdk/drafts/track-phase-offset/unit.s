| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRACK PHASE OFFSET — production LFO dest for PMTR PHAS (index 36).
| USB runtime.json contributes po_lfo_pmtr to ot_lfo_pmtr_dest. Count /
| formatter / beq / dest lea are base-owned after #21/#23/#25.
|
| MOP-73: Detour po_fire at 0x400a2e12 (lea+store of 0x80001904[t] on the
| audio tick after the step handler) biases the scheduled fire time by
| (high byte of poff_w[t]) - 64. after_store stays NULL: live effect is
| the fire-time site, not a field publish.
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w.

        .text
        .global po_dest_audio_init, po_fire, po_signed
        .global poff_w, po_dest_audio_sink, po_lfo_pmtr

        .equ    PHAS_PMTR,   36
        .equ    FIRE_TIME,   0x80001904

po_dest_audio_init:
        lea     poff_w,%a0
        moveq   #7,%d0
1:      move.w  #0x4000,(%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        rts

| ---- d0=track -> d0 = signed offset -64..+63 --------------------------
po_signed:
        andi.l  #7,%d0
        lea     poff_w,%a0
        move.w  (%a0,%d0.l*2),%d0
        lsr.l   #8,%d0
        andi.l  #0x7f,%d0
        subi.l  #64,%d0
        rts

| ---- fire-time bias after stock schedules 0x80001904[t] ---------------
| Detour 0x400a2e12 pad_to=10: lea FIRE_TIME + move.l d0,(a0,a1.l*4).
| a1 is the track index on the audio tick. Rejoin 0x400a2e1c.
po_fire:
        lea     FIRE_TIME,%a0
        move.l  %d0,%a0@(0,%a1:l:4)
        move.l  %a1,%d1
        cmpi.l  #7,%d1
        bhi.s   .po_back
        lea     -12(%sp),%sp
        movem.l %d0-%d1/%a0,(%sp)       | 0:d0 4:d1(track) 8:a0
        move.l  %d1,%d0
        bsr.w   po_signed
        lea     FIRE_TIME,%a0
        move.l  4(%sp),%d1
        add.l   %d0,%a0@(0,%d1:l:4)
        movem.l (%sp),%d0-%d1/%a0
        lea     12(%sp),%sp
.po_back:
        jmp     (0x400a2e1c).l

        .data
        .align 2
po_lbl_phas:
        .asciz  "PHAS"
        .align 2
po_lfo_pmtr:
        .word   PHAS_PMTR
        .word   1
        .long   po_lbl_phas
        .long   poff_w
        .long   0                       | after_store NULL: fire-time Detour owns live bias

        .bss
        .align 2
poff_w:
        .space  16
po_dest_audio_sink:
        .space  2
