| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRIG PROB -- per-track trig probability exposed as LFO PMTR destination PROB.
|
| Live state in DRAM (.data so defaults load; not .bss zeros):
|   tp_prob_w[8]  halfwords LFO writes (knob in bits 8-15, stock LFO store form)
|   tp_hits       tp_trig entries (MOP-74 traffic probe; wordsPtr+16)
|   tp_keeps      rolls that continued stock (wordsPtr+20)
|   tp_drops      rolls that suppressed (wordsPtr+24)
|   tp_base[8]    panel bases 0..127 (default 127 = always fire)
|   tp_rng        xorshift32 for the fire roll
|   tp_held_track TRACK key held as track+1 (0 = none); playmodes pattern
|
| Detour symbols (OS 1.40C, mute-modes / playmodes / output-matrix patterns):
|   tp_trig        new-trig starter: drop the voice when the roll fails
|   tp_track_key   TRACK press/release -> tp_held_track (playmodes site)
|   tp_level_enc   plain LEVEL: FUNC + held TRACK -> tp_level (else stock)
|   tp_lfo_pmtr    USB contribute record for base table ot_lfo_pmtr_dest
|   tp_level       FUNC+TRACK+LEVEL edit (base + live word + toast)
|
| USB runtime.json contributes tp_lfo_pmtr. Count / formatter / SETUP beq /
| dest lea are base-owned after #21/#23/#25 — do not poke them from this
| package. Base mw_lfo_pmtr_dest resolves contributed tp_prob_w words.
|
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w.

        .text
        .global tp_trig, tp_level, tp_level_enc, tp_track_key, tp_init, tp_roll
        .global tp_prob_w, tp_hits, tp_keeps, tp_drops, tp_base, tp_lfo_pmtr, tp_held_track

        .equ    VOICE_BASE,  0x80000110
        .equ    PROB_PMTR,   30
        .equ    NOTIFY,      0x4005a2b8
        .equ    TRIG_BACK,   0x4000684a
        .equ    TRACK_BACK,  0x40040256
        .equ    LEVEL_BACK,  0x4004eb2c
        .equ    FUNC_HELD,   0x46c7dd26
        .equ    LEV_ACC,     0x46c7d2bc
        .equ    LEV_PUSH,    0x46c7debe
        .equ    DIAL_STEP,   256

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
        clr.l   tp_held_track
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

| ---- new-trig gate @ 0x40006844 (mute-modes mt_trig class) -------------
| Track is d1. Displaced: movew sr,d2; movew #0x2700,sr.
| Dest lea 0x4000d042 is base-owned (mw_lfo_pmtr_dest); not a package site.
| MOP-74: bump tp_hits / tp_keeps / tp_drops so USB can prove traffic without
| relying on the mute-modes voice +0x90 counter (frozen on this card project).
tp_trig:
        move.l  %d3,-(%sp)
        addq.l  #1,tp_hits
        move.l  %d1,%d0
        bsr.w   tp_roll
        bne.s   .suppress
        addq.l  #1,tp_keeps
        move.l  (%sp)+,%d3
        move.w  %sr,%d2
        move.w  #0x2700,%sr
        jmp     (TRIG_BACK).l
.suppress:
        addq.l  #1,tp_drops
        move.l  (%sp)+,%d3
        move.l  (%sp)+,%d2
        movea.l (%sp)+,%a2
        rts

| ---- TRACK key @ 0x40040250 (playmodes pm_track_key; pad 6) ------------
| handler(code, event): event 1 = press, 0 = release. Held as track+1.
| Displaced: move.l %d2,-(%sp); move.l 8(%sp),%d1. Conflicts with playmodes.
tp_track_key:
        move.l  4(%sp),%d1
        subi.l  #0x0f,%d1               | code 0x10..0x17 -> 1..8
        beq.s   .trk_stock
        moveq   #8,%d0
        cmp.l   %d0,%d1
        bhi.s   .trk_stock
        move.l  8(%sp),%d0
        cmpi.l  #1,%d0
        bne.s   .trk_other
        move.l  %d1,tp_held_track
        bra.s   .trk_stock
.trk_other:
        tst.l   %d0
        bne.s   .trk_stock
        cmp.l   tp_held_track,%d1
        bne.s   .trk_stock
        clr.l   tp_held_track
.trk_stock:
        move.l  %d2,-(%sp)              | displaced
        move.l  8(%sp),%d1              | displaced
        jmp     (TRACK_BACK).l

| ---- plain LEVEL @ 0x4004eb24 (pad_to=8; same prologue as CUE+LEVEL) ---
| Stock: lea -16(sp),sp; movem.l d2-d5,(sp). Rejoin 0x4004eb2c.
| DESKTOP fill: bytes 4feffff048d7003c; guard length 8.
| When FUNC held and a TRACK key is held, step PROB and consume the turn
| (do not also move stock track LEVEL). Else continue stock LEVEL.
tp_level_enc:
        lea     -16(%sp),%sp
        movem.l %d2-%d5,(%sp)
        tst.l   FUNC_HELD
        beq.s   .lev_stock
        move.l  tp_held_track,%d2
        beq.s   .lev_stock
        subq.l  #1,%d2                  | track 0..7
        move.l  24(%sp),%d0             | encoder detents (cue_level / LEVEL ABI)
        tst.l   LEV_PUSH                | pushed: ×7, as 0x4003240c
        beq.s   1f
        move.l  %d0,%d1
        lsl.l   #3,%d1
        sub.l   %d0,%d1
        move.l  %d1,%d0
1:      move.l  #DIAL_STEP,%d1
        muls.l  %d1,%d0                 | plain LEVEL: 256 per detent
        lea     LEV_ACC,%a0
        add.l   (%a0),%d0
        move.l  %d0,%d3
        move.l  #DIAL_STEP,%d1
        divs.l  %d1,%d0                 | whole steps toward zero -> d0
        move.l  %d0,%d5                 | keep signed step count
        muls.l  %d1,%d0
        sub.l   %d0,%d3
        move.l  %d3,(%a0)               | remainder, same sign as stock
        tst.l   %d5
        beq.s   .lev_done               | no step yet
        move.l  %d2,%d0                 | track
        move.l  %d5,%d1                 | delta
        bsr.w   tp_level
.lev_done:
        movem.l (%sp),%d2-%d5
        lea     16(%sp),%sp
        rts
.lev_stock:
        jmp     (LEVEL_BACK).l

| ---- FUNC+TRACK+LEVEL edit (d0=track 0..7, d1=signed delta) ------------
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
| MOP-74 traffic probe (immediately after words so USB peeks wordsPtr+16..)
tp_hits:
        .long   0
tp_keeps:
        .long   0
tp_drops:
        .long   0
tp_base:
        .byte   127, 127, 127, 127, 127, 127, 127, 127
        .align 2
tp_rng:
        .long   0x00c0ffee
tp_held_track:
        .long   0
tp_lbl_prob:
        .asciz  "PROB"
        .align 2
| struct modwerk_lfo_pmtr_dest { uint16 index, flags; char *label; uint16 *words; void *after_store }
tp_lfo_pmtr:
        .word   PROB_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   tp_lbl_prob
        .long   tp_prob_w
        .long   0                       | after_store NULL: fire gate owns live use (traffic counters prove or block)
tp_toast:
        .space  16
