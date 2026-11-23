| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRIG PROB -- per-track trig probability exposed as LFO PMTR destination PROB.
|
| Live state in DRAM (.data so defaults load; not .bss zeros):
|   tp_prob_w[8]  halfwords LFO writes (knob in bits 8-15, stock LFO store form)
|   tp_base[8]    panel bases 0..127 (default 127 = always fire)
|   tp_rng        xorshift32 for the fire roll
|
| Detour symbols (OS 1.40C, fill_guards.py + mute-modes / slow-lfo patterns):
|   tp_dest_audio  PMTR==30 -> a1 = &tp_prob_w[track]; else stock lea+cmpi
|   tp_trig        new-trig starter: drop the voice when the roll fails
|   tp_format      PMTR formatter: value 30 prints PROB
|   tp_level       FUNC+TRACK+LEVEL (callable; key path not wired yet)
|
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w.

        .text
        .global tp_dest_audio, tp_trig, tp_format, tp_level, tp_init, tp_roll
        .global tp_prob_w, tp_base

        .equ    VOICE_BASE,  0x80000110
        .equ    PROB_PMTR,   30
        .equ    NOTIFY,      0x4005a2b8
        .equ    SPRINTF,     0x40013a08
        .equ    DEST_BACK,   0x4000d04a
        .equ    TRIG_BACK,   0x4000684a
        .equ    FMT_BACK,    0x4003bf6c

| ---- defaults ----------------------------------------------------------
tp_init:
        lea     tp_base,%a0
        lea     tp_prob_w,%a1
        moveq   #7,%d0
1:      move.b  #127,(%a0)+
        move.w  #0x7f00,(%a1)+
        subq.l  #1,%d0
        bpl.s   1b
        move.l  #0x00c0ffee,%d0
        move.l  %d0,tp_rng
        rts

| ---- d0=track -> Z set KEEP, Z clear DROP ------------------------------
tp_roll:
        lea     -12(%sp),%sp
        movem.l %d1-%d2/%a0,(%sp)
        andi.l  #7,%d0
        lea     tp_prob_w,%a0
        move.w  (%a0,%d0.l*2),%d1
        lsr.l   #8,%d1
        andi.l  #0x7f,%d1
        cmpi.l  #127,%d1
        beq.s   .keep
        tst.l   %d1
        beq.s   .drop
        move.l  tp_rng,%d2
        move.l  %d2,%d0                 | xorshift32; CF immediate shift is 1..8
        lsl.l   #8,%d0
        lsl.l   #5,%d0                  | << 13
        eor.l   %d0,%d2
        move.l  %d2,%d0
        lsr.l   #8,%d0
        lsr.l   #8,%d0
        lsr.l   #1,%d0                  | >> 17
        eor.l   %d0,%d2
        move.l  %d2,%d0
        lsl.l   #5,%d0
        eor.l   %d0,%d2
        move.l  %d2,tp_rng
        andi.l  #0x7f,%d2
        cmp.l   %d1,%d2
        bhs.s   .drop
.keep:  moveq   #0,%d0
        movem.l (%sp),%d1-%d2/%a0
        lea     12(%sp),%sp
        rts
.drop:  moveq   #1,%d0
        movem.l (%sp),%d1-%d2/%a0
        lea     12(%sp),%sp
        rts

| ---- LFO dest @ 0x4000d042 (lea + cmpi.w #0x7f00,d0; pad_to=8) --------
tp_dest_audio:
        cmpi.l  #PROB_PMTR,%d4
        bne.s   .stock_lea
        move.l  %d0,-(%sp)
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     tp_prob_w,%a1
        lea     (%a1,%d0.l*2),%a1
        move.l  (%sp)+,%d0
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l

| ---- new-trig gate @ 0x40006844 (mute-modes mt_trig class) -------------
| Track is d1. Displaced: movew sr,d2; movew #0x2700,sr.
tp_trig:
        move.l  %d3,-(%sp)
        move.l  %d1,%d0
        bsr.w   tp_roll
        bne.s   .suppress
        move.l  (%sp)+,%d3
        move.w  %sr,%d2
        move.w  #0x2700,%sr
        jmp     (TRIG_BACK).l
.suppress:
        move.l  (%sp)+,%d3
        move.l  (%sp)+,%d2
        movea.l (%sp)+,%a2
        rts

| ---- PMTR formatter @ 0x4003bf64 (pad_to=8) ----------------------------
| Stock A[6] is a page-classifier (MIDI flag, range split, jump table into
| SRC/AMP/FX/DEL name tables) — not a flat 30-pointer label array like WAVE.
| Growing labels therefore cannot be a TableGrow of one pointer table; the
| honest single-module stopgap is to intercept value 30 here. ABI matches
| repitch's tstr_fmt: fmt(buf, value) with buf already at 4(sp); replace
| value at 8(sp) with a literal label and jmp sprintf (0x40013a08).
| The previous pea+push form could leave sprintf's args wrong on this path.
tp_format:
        move.l  8(%sp),%d0
        cmpi.l  #PROB_PMTR,%d0
        bne.s   .stock_fmt
        lea     tp_lbl_prob,%a0
        move.l  %a0,8(%sp)
        jmp     (SPRINTF).l
.stock_fmt:
        lea     -20(%sp),%sp
        movem.l %d2-%d3/%a2-%a4,(%sp)
        jmp     (FMT_BACK).l

| ---- FUNC+TRACK+LEVEL (callable; key path still unwired) ---------------
tp_level:
        lea     -24(%sp),%sp
        movem.l %d2-%d4/%a0-%a1,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d4
        lea     tp_base,%a0
        mvz.b   (%a0,%d0.l),%d2
        add.l   %d1,%d2
        bpl.s   1f
        moveq   #0,%d2
1:      cmpi.l  #127,%d2
        bls.s   2f
        moveq   #127,%d2
2:      move.b  %d2,(%a0,%d0.l)
        lea     tp_prob_w,%a1
        move.l  %d2,%d3
        lsl.l   #8,%d3
        move.w  %d3,(%a1,%d0.l*2)
        move.l  %d2,%d3
        mulu.w  #100,%d3
        addi.l  #63,%d3
        divu.w  #127,%d3
        andi.l  #0xffff,%d3
        lea     tp_toast,%a0
        move.b  #'T',(%a0)+
        move.l  %d4,%d1
        addi.l  #'1',%d1
        move.b  %d1,(%a0)+
        move.b  #' ',(%a0)+
        move.b  #'P',(%a0)+
        move.b  #'R',(%a0)+
        move.b  #'O',(%a0)+
        move.b  #'B',(%a0)+
        move.b  #' ',(%a0)+
        cmpi.l  #100,%d3
        bhs.s   .p100
        moveq   #0,%d2
        move.w  %d3,%d2
        divu.w  #10,%d2
        move.w  %d2,%d1
        addi.l  #'0',%d1
        move.b  %d1,(%a0)+
        clr.w   %d2
        swap    %d2
        move.w  %d2,%d1
        addi.l  #'0',%d1
        move.b  %d1,(%a0)+
        bra.s   .pdone
.p100:  move.b  #'1',(%a0)+
        move.b  #'0',(%a0)+
        move.b  #'0',(%a0)+
.pdone: move.b  #'%',(%a0)+
        clr.b   (%a0)
        pea     40
        pea     tp_toast
        jsr     (NOTIFY).l
        addq.l  #8,%sp
        movem.l (%sp),%d2-%d4/%a0-%a1
        lea     24(%sp),%sp
        rts

        .data
        .align 2
tp_prob_w:
        .short  0x7f00, 0x7f00, 0x7f00, 0x7f00, 0x7f00, 0x7f00, 0x7f00, 0x7f00
tp_base:
        .byte   127, 127, 127, 127, 127, 127, 127, 127
        .align 2
tp_rng:
        .long   0x00c0ffee
tp_lbl_prob:
        .asciz  "PROB"
        .align 2
tp_toast:
        .space  16
