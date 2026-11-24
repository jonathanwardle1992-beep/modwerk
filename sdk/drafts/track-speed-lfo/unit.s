| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRACK SPEED LFO -- per-track scale (speed) as LFO PMTR destination TSPD.
|
| Live state in DRAM (.bss):
|   ts_spd_w[8]   halfwords LFO writes (knob in bits 8-15, 0..127)
|   ts_dirty[8]   non-zero after an LFO store to that track's TSPD word
|   ts_sink       halfword sink for reserved indices 30..33 when alone
|
| Detours (OS 1.40C; pad_to=8 dest matches Trig Prob / Seq Reset):
|   ts_on_store    contribute after_store: map/publish into tr+0x51
|                  (base mw_lfo_pmtr_store calls this; do not claim 0x4000d07a)
|   ts_lfo_store   legacy site-shaped helper (move.w + jmp STORE_BACK); unused
|   ts_lfo_pmtr    USB contribute record for base table ot_lfo_pmtr_dest
|
| USB runtime.json contributes ts_lfo_pmtr. Count / formatter / SETUP beq /
| dest lea / dest store are base-owned after #21/#23/#25/#43 — do not poke
| them. Base mw_lfo_pmtr_dest resolves contributed words; optional
| after_store publishes into the live track scale byte (MOP-71).
|
| Coordinated map: 30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD.
|
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w,
| no immediate-to-indexed memory (move.b #imm,(%a0,%d0.l) → moveq + move.b Dn).
| Do not rejoin at 0x4000d046 (4-byte lea-only) — reboots; use DEST_BACK.

        .text
        .global ts_on_store, ts_lfo_store, ts_init
        .global ts_publish, ts_sync, ts_spd_w, ts_dirty, ts_sink, ts_lfo_pmtr

        .equ    VOICE_BASE,     0x80000110
        .equ    TSPD_PMTR,      34
        .equ    EXT_FIRST,      30
        .equ    BANK_BLOB,      0x400e21e0
        .equ    BANK_STRIDE,    635712
        .equ    PATTERN_STRIDE, 36568
        .equ    TRACK_STRIDE,   2330
        .equ    SEQ_BANK,       0x800065bd
        .equ    SEQ_PATTERN,    0x800065be
        .equ    TRACK_SCALE,    0x51
        .equ    SCALE_MAX,      6
        .equ    STORE_BACK,     0x4000d080

| ---- defaults: sync shadows from the live pattern ----------------------
ts_init:
        lea     -16(%sp),%sp
        movem.l %d0-%d1/%a0-%a1,(%sp)
        clr.w   ts_sink
        moveq   #7,%d0
1:      bsr.w   ts_sync_one
        subq.l  #1,%d0
        bpl.s   1b
        movem.l (%sp),%d0-%d1/%a0-%a1
        lea     16(%sp),%sp
        rts

| ---- d0=track: copy track scale byte into ts_spd_w and clear dirty -----
ts_sync_one:
        lea     -16(%sp),%sp
        movem.l %d1-%d2/%a0-%a1,(%sp)
        andi.l  #7,%d0
        bsr.w   ts_track_ptr
        move.b  TRACK_SCALE(%a0),%d1
        andi.l  #0xff,%d1
        cmpi.l  #SCALE_MAX,%d1
        bls.s   1f
        moveq   #2,%d1
1:      mulu.w  #127,%d1
        divu.w  #6,%d1
        andi.l  #0xffff,%d1
        lea     ts_spd_w,%a1
        move.l  %d1,%d2
        lsl.l   #8,%d2
        move.w  %d2,(%a1,%d0.l*2)
        lea     ts_dirty,%a1
        clr.b   (%a1,%d0.l)
        movem.l (%sp),%d1-%d2/%a0-%a1
        lea     16(%sp),%sp
        rts

| ---- sync every non-dirty track ----------------------------------------
ts_sync:
        lea     -8(%sp),%sp
        movem.l %d0/%a0,(%sp)
        moveq   #7,%d0
1:      lea     ts_dirty,%a0
        tst.b   (%a0,%d0.l)
        bne.s   2f
        bsr.w   ts_sync_one
2:      subq.l  #1,%d0
        bpl.s   1b
        movem.l (%sp),%d0/%a0
        lea     8(%sp),%sp
        rts

| ---- d0=track -> a0 = &pattern_track_record ----------------------------
ts_track_ptr:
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
        move.l  #TRACK_STRIDE,%d2
        mulu.l  %d2,%d1
        add.l   %d1,%a0
        movem.l (%sp),%d1-%d2
        lea     8(%sp),%sp
        rts

| ---- d1 = high byte 0..127 -> d1 = scale index 0..6 --------------------
ts_map_scale:
        mulu.w  #7,%d1
        lsr.l   #7,%d1
        cmpi.l  #SCALE_MAX,%d1
        bls.s   1f
        moveq   #SCALE_MAX,%d1
1:      rts

| ---- publish dirty shadows into track scale bytes ----------------------
ts_publish:
        lea     -16(%sp),%sp
        movem.l %d0-%d2/%a0-%a1,(%sp)
        moveq   #7,%d0
1:      lea     ts_dirty,%a1
        tst.b   (%a1,%d0.l)
        beq.s   2f
        lea     ts_spd_w,%a1
        move.w  (%a1,%d0.l*2),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        bsr.w   ts_map_scale
        bsr.w   ts_track_ptr
        move.b  %d1,TRACK_SCALE(%a0)
2:      subq.l  #1,%d0
        bpl.s   1b
        movem.l (%sp),%d0-%d2/%a0-%a1
        lea     16(%sp),%sp
        rts

| Dest lea 0x4000d042 / store 0x4000d07a are base-owned; not package sites.
| (MOP-61 dropped ts_dest_audio; MOP-71 publishes via contribute after_store.)

| ---- contribute after_store (C ABI: word pointer on stack; rts)
| Base already wrote *word. Map high byte onto scale 0..6 and publish.
ts_on_store:
        lea     -16(%sp),%sp
        movem.l %d0-%d1/%a0-%a1,(%sp)
        move.l  20(%sp),%a0             | word (4 frame + 16 saved)
        lea     ts_spd_w,%a1
        cmpa.l  %a1,%a0
        blo.s   .ts_done
        lea     16(%a1),%a1
        cmpa.l  %a1,%a0
        bhs.s   .ts_done
        lea     ts_spd_w,%a1
        move.l  %a0,%d0
        sub.l   %a1,%d0
        asr.l   #1,%d0
        andi.l  #7,%d0
        lea     ts_dirty,%a1
        moveq   #1,%d1
        move.b  %d1,(%a1,%d0.l)
        move.w  (%a0),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        bsr.w   ts_map_scale
        bsr.w   ts_track_ptr
        move.b  %d1,TRACK_SCALE(%a0)
.ts_done:
        movem.l (%sp),%d0-%d1/%a0-%a1
        lea     16(%sp),%sp
        rts

| ---- legacy site-shaped helper (unused; store site is base-owned)
ts_lfo_store:
        move.w  %d0,(%a1)
        move.l  %a1,-(%sp)
        bsr.w   ts_on_store
        addq.l  #4,%sp
        jmp     (STORE_BACK).l

        .data
        .align 2
ts_lbl_tspd:
        .asciz  "TSPD"
        .align 2
| struct modwerk_lfo_pmtr_dest { index, flags, label, words, after_store }
ts_lfo_pmtr:
        .word   TSPD_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   ts_lbl_tspd
        .long   ts_spd_w
        .long   ts_on_store

        .bss
        .align 2
ts_spd_w:
        .space  16
ts_dirty:
        .space  8
        .align 2
ts_sink:
        .space  2
