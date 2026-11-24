| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| SWING LFO -- per-track swing amount as LFO PMTR destination SWING (33).
|
| Live state in DRAM (.bss):
|   sw_swing_w[8]  halfwords LFO writes (amount in bits 8-15, 0..30)
|   sw_dirty[8]    non-zero after an LFO store to that track's SWING word
|   sw_sink        sink halfword for unowned PMTR 30..32 when alone
|
| Detour symbols (OS 1.40C; pad_to=8 dest proven on hardware):
|   sw_on_store    contribute after_store: publish high byte into tr+0x52
|                  (base mw_lfo_pmtr_store calls this; do not claim 0x4000d07a)
|   sw_after_store legacy site-shaped helper (move.w + jmp STORE_BACK); unused
|   sw_publish / sw_sync  pattern track byte tr+0x52 <-> shadow
|   sw_lfo_pmtr    USB contribute record for base table ot_lfo_pmtr_dest
|
| USB runtime.json contributes sw_lfo_pmtr. Count / formatter / SETUP beq /
| dest lea / dest store are base-owned after #21/#23/#25/#43 — do not poke
| them. Base mw_lfo_pmtr_dest resolves contributed words; optional
| after_store publishes into the live track swing byte (MOP-71).
|
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w,
| no immediate-to-indexed memory (move.b #imm,(%a0,%d0.l) → moveq + move.b Dn).
| Dest rejoin is 0x4000d04a (4-byte lea-only rejoin at 0x4000d046 reboots).

        .text
        .global sw_on_store, sw_after_store, sw_publish, sw_sync, sw_init
        .global sw_swing_w, sw_dirty, sw_sink, sw_lfo_pmtr

        .equ    VOICE_BASE,     0x80000110
        .equ    SWING_PMTR,     33
        .equ    PROB_PMTR,      30
        .equ    SLIC_PMTR,      32
        .equ    BANK_BLOB,      0x400e21e0
        .equ    BANK_STRIDE,    635712
        .equ    PATTERN_STRIDE, 36568
        .equ    TRACK_STRIDE,   2330
        .equ    SEQ_BANK,       0x800065bd
        .equ    SEQ_PATTERN,    0x800065be
        .equ    TRACK_SWING,    0x52
        .equ    STORE_BACK,     0x4000d080

| ---- defaults: clear dirty; sync shadows from the live pattern ---------
sw_init:
        lea     -16(%sp),%sp
        movem.l %d0-%d1/%a0-%a1,(%sp)
        lea     sw_dirty,%a0
        moveq   #7,%d0
1:      clr.b   (%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        moveq   #7,%d0
2:      bsr.w   sw_sync_one
        subq.l  #1,%d0
        bpl.s   2b
        movem.l (%sp),%d0-%d1/%a0-%a1
        lea     16(%sp),%sp
        rts

| ---- d0=track: copy track swing byte into sw_swing_w and clear dirty ---
sw_sync_one:
        lea     -16(%sp),%sp
        movem.l %d1-%d2/%a0-%a1,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d2
        bsr.w   sw_track_ptr
        move.b  TRACK_SWING(%a0),%d1
        andi.l  #0x1f,%d1
        cmpi.l  #30,%d1
        bls.s   1f
        moveq   #30,%d1
1:      lea     sw_swing_w,%a1
        move.l  %d1,%d0
        lsl.l   #8,%d0
        move.w  %d0,(%a1,%d2.l*2)
        lea     sw_dirty,%a1
        clr.b   (%a1,%d2.l)
        move.l  %d2,%d0
        movem.l (%sp),%d1-%d2/%a0-%a1
        lea     16(%sp),%sp
        rts

| ---- sync every non-dirty track ----------------------------------------
sw_sync:
        lea     -8(%sp),%sp
        movem.l %d0/%a0,(%sp)
        moveq   #7,%d0
1:      lea     sw_dirty,%a0
        tst.b   (%a0,%d0.l)
        bne.s   2f
        bsr.w   sw_sync_one
2:      subq.l  #1,%d0
        bpl.s   1b
        movem.l (%sp),%d0/%a0
        lea     8(%sp),%sp
        rts

| ---- d0=track -> a0 = &pattern_track_record ----------------------------
sw_track_ptr:
        lea     -8(%sp),%sp
        movem.l %d1-%d2,(%sp)
        moveq   #0,%d1
        move.b  SEQ_BANK,%d1
        move.l  #BANK_STRIDE,%d2
        mulu.l  %d2,%d1
        add.l   #BANK_BLOB,%d1
        move.l  %d1,%a0
        moveq   #0,%d1
        move.b  SEQ_PATTERN,%d1
        move.l  #PATTERN_STRIDE,%d2
        mulu.l  %d2,%d1
        add.l   %d1,%a0
        move.l  %d0,%d1
        andi.l  #7,%d1
        move.l  #TRACK_STRIDE,%d2
        mulu.l  %d2,%d1
        add.l   %d1,%a0
        movem.l (%sp),%d1-%d2
        lea     8(%sp),%sp
        rts

| ---- publish dirty shadows into track swing bytes ----------------------
sw_publish:
        lea     -20(%sp),%sp
        movem.l %d0-%d2/%a0-%a1,(%sp)
        moveq   #7,%d0
1:      lea     sw_dirty,%a1
        tst.b   (%a1,%d0.l)
        beq.s   2f
        lea     sw_swing_w,%a1
        move.w  (%a1,%d0.l*2),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        cmpi.l  #30,%d1
        bls.s   3f
        moveq   #30,%d1
3:      bsr.w   sw_track_ptr
        move.b  %d1,TRACK_SWING(%a0)
2:      subq.l  #1,%d0
        bpl.s   1b
        movem.l (%sp),%d0-%d2/%a0-%a1
        lea     20(%sp),%sp
        rts

| Dest lea 0x4000d042 / store 0x4000d07a are base-owned; not package sites.
| (MOP-61 dropped sw_dest_audio; MOP-71 publishes via contribute after_store.)

| ---- contribute after_store (C ABI: word pointer on stack; rts)
| Base already wrote *word. Publish high byte into that track's swing byte.
sw_on_store:
        lea     -16(%sp),%sp
        movem.l %d0-%d1/%a0-%a1,(%sp)
        move.l  20(%sp),%a1             | word (4 frame + 16 saved)
        lea     sw_swing_w,%a0
        cmpa.l  %a0,%a1
        blo.s   .sw_done
        lea     16(%a0),%a0
        cmpa.l  %a0,%a1
        bhs.s   .sw_done
        lea     sw_swing_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        asr.l   #1,%d0
        andi.l  #7,%d0
        lea     sw_dirty,%a0
        moveq   #1,%d1
        move.b  %d1,(%a0,%d0.l)
        move.w  (%a1),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        cmpi.l  #30,%d1
        bls.s   1f
        moveq   #30,%d1
1:      bsr.w   sw_track_ptr
        move.b  %d1,TRACK_SWING(%a0)
.sw_done:
        movem.l (%sp),%d0-%d1/%a0-%a1
        lea     16(%sp),%sp
        rts

| ---- legacy site-shaped helper (unused; store site is base-owned)
sw_after_store:
        move.w  %d0,(%a1)
        move.l  %a1,-(%sp)
        bsr.w   sw_on_store
        addq.l  #4,%sp
        jmp     (STORE_BACK).l

        .data
        .align 2
sw_lbl_swing:
        .asciz  "SWING"
        .align 2
| struct modwerk_lfo_pmtr_dest { index, flags, label, words, after_store }
sw_lfo_pmtr:
        .word   SWING_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   sw_lbl_swing
        .long   sw_swing_w
        .long   sw_on_store

        .bss
        .align 2
sw_swing_w:
        .space  16
sw_dirty:
        .space  8
sw_sink:
        .space  2
