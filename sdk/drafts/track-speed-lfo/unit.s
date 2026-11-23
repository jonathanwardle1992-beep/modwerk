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
|   ts_dest_audio  PMTR==34 -> a1 = &ts_spd_w[track]; 30..33 -> ts_sink
|   ts_lfo_store   after LFO store: publish mapped scale into tr+0x51
|                  (symbol present; manifest wires once stock_guard filled)
|   ts_format      PMTR formatter: value 34 prints TSPD
|
| Coordinated map: 30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD.
| Alone, count poke 30->35; sink 30..33. Base-owned PMTR table still needed
| before several extension modules share the lea/count sites.
|
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w.
| Do not rejoin at 0x4000d046 (4-byte lea-only) — reboots; use DEST_BACK.

        .text
        .global ts_dest_audio, ts_lfo_store, ts_format, ts_init
        .global ts_publish, ts_sync, ts_spd_w, ts_dirty, ts_sink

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
        .equ    DEST_BACK,      0x4000d04a
        .equ    STORE_BACK,     0x4000d080
        .equ    FMT_BACK,       0x4003bf6c
        .equ    SPRINTF,        0x40013a08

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

| ---- LFO dest @ 0x4000d042 (lea + cmpi.w #0x7f00,d0; pad_to=8) --------
ts_dest_audio:
        cmpi.l  #TSPD_PMTR,%d4
        beq.s   .ours
        cmpi.l  #EXT_FIRST,%d4
        blo.s   .stock_lea
        lea     ts_sink,%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.ours:
        move.l  %d0,-(%sp)
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     ts_dirty,%a1
        move.b  #1,(%a1,%d0.l)
        lea     ts_spd_w,%a1
        lea     (%a1,%d0.l*2),%a1
        move.l  (%sp)+,%d0
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l

| ---- after LFO store @ 0x4000d07a (displace move.w d0,(a1) + next) -----
| Stock rejoin STORE_BACK. Confirm 6-byte span stock_guard before wiring.
ts_lfo_store:
        move.w  %d0,(%a1)
        lea     -12(%sp),%sp
        movem.l %d0-%d1/%a0,(%sp)
        lea     ts_spd_w,%a0
        cmpa.l  %a0,%a1
        blo.s   .done
        lea     16(%a0),%a0
        cmpa.l  %a0,%a1
        bhs.s   .done
        lea     ts_spd_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        asr.l   #1,%d0
        andi.l  #7,%d0
        lea     ts_dirty,%a0
        move.b  #1,(%a0,%d0.l)
        lea     ts_spd_w,%a0
        move.w  (%a0,%d0.l*2),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        bsr.w   ts_map_scale
        bsr.w   ts_track_ptr
        move.b  %d1,TRACK_SCALE(%a0)
.done:  movem.l (%sp),%d0-%d1/%a0
        lea     12(%sp),%sp
        jmp     (STORE_BACK).l

| ---- PMTR formatter @ 0x4003bf64 (pad_to=8) ----------------------------
ts_format:
        move.l  8(%sp),%d0
        cmpi.l  #TSPD_PMTR,%d0
        bne.s   .stock_fmt
        pea     ts_lbl_tspd
        move.l  8(%sp),-(%sp)
        jsr     (SPRINTF).l
        addq.l  #8,%sp
        rts
.stock_fmt:
        lea     -20(%sp),%sp
        movem.l %d2-%d3/%a2-%a4,(%sp)
        jmp     (FMT_BACK).l

        .data
        .align 2
ts_lbl_tspd:
        .asciz  "TSPD"
        .align 2

        .bss
        .align 2
ts_spd_w:
        .space  16
ts_dirty:
        .space  8
        .align 2
ts_sink:
        .space  2
