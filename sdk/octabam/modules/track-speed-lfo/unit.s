| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRACK SPEED LFO -- per-track scale (speed) as LFO PMTR destination TSPD.
|
| Live state in DRAM (.bss):
|   ts_spd_w[8]   halfwords LFO writes (knob in bits 8-15, 0..127)
|   ts_dirty[8]   non-zero after an LFO store to that track's TSPD word
|   ts_sink       halfword sink for index 30 when this module alone grows
|                 the PMTR count past stock (safe dial-through hole)
|
| Symbols the manifest detours (once fill_guards.py has stock SHA-256s):
|   ts_dest_audio  PMTR==31 -> a1 = &ts_spd_w[track]; PMTR==30 -> ts_sink;
|                  else stock lea
|   ts_after_store after the LFO dest store: if a1 in ts_spd_w[], publish
|   ts_publish     shadow high-byte -> scale index 0..6 -> track scale byte
|   ts_sync        track scale byte -> shadow (when not dirty)
|
| Track scale lives in the pattern track record (Euclid / playmodes):
|   pattern = 0x400e21e0 + bank*635712 + pattern*36568
|   tr = pattern + track*2330; scale index byte at tr+0x51 (0..6:
|   2X, 3/2X, 1X, 3/4X, 1/2X, 1/4X, 1/8X). PER TRACK scale mode uses it;
|   NORMAL mode follows pattern scale at pattern+0x8e54 instead.
|
| PMTR index: 31 (TSPD). Sibling drafts (Trig Prob, Seq Reset, Seq Pos,
| Swing LFO) claimed index 30; this module deliberately avoids that slot.
| Growing the count and multiplexing the lea need a base-owned PMTR table
| before several extension modules can ship together — see INVESTIGATION.md.
|
| Site plan: INVESTIGATION.md. Addresses from octabam LFO notes, Euclid and
| playmodes (OS 1.40C).

        .text
        .global ts_dest_audio, ts_after_store, ts_publish, ts_sync, ts_init
        .global ts_spd_w, ts_dirty, ts_sink

        .equ    VOICE_BASE,     0x80000110
        .equ    TSPD_PMTR,      31
        .equ    HOLE_PMTR,      30
        .equ    BANK_BLOB,      0x400e21e0
        .equ    BANK_STRIDE,    635712
        .equ    PATTERN_STRIDE, 36568
        .equ    TRACK_STRIDE,   2330
        .equ    SEQ_BANK,       0x800065bd
        .equ    SEQ_PATTERN,    0x800065be
        .equ    TRACK_SCALE,    0x51
        .equ    SCALE_MAX,      6

| ---- defaults: sync shadows from the live pattern ----------------------
ts_init:
        movem.l %d0-%d1/%a0-%a1,-(%sp)
        clr.w   ts_sink
        moveq   #7,%d0
1:      bsr.w   ts_sync_one
        dbra    %d0,1b
        movem.l (%sp)+,%d0-%d1/%a0-%a1
        rts

| ---- d0=track: copy track scale byte into ts_spd_w and clear dirty -----
| High byte = (index * 127) / 6 so the seven stock speeds span 0..127.
ts_sync_one:
        movem.l %d1-%d2/%a0-%a1,-(%sp)
        andi.l  #7,%d0
        bsr.w   ts_track_ptr          | a0 = track record
        move.b  TRACK_SCALE(%a0),%d1
        andi.l  #0xff,%d1
        cmpi.l  #SCALE_MAX,%d1
        bls.s   1f
        moveq   #2,%d1                | stock default 1X if corrupt
1:      mulu.w  #127,%d1
        divu.w  #6,%d1
        andi.l  #0xffff,%d1
        lea     ts_spd_w,%a1
        move.l  %d1,%d2
        lsl.l   #8,%d2
        move.w  %d2,(%a1,%d0.l*2)
        lea     ts_dirty,%a1
        clr.b   (%a1,%d0.l)
        movem.l (%sp)+,%d1-%d2/%a0-%a1
        rts

| ---- public: sync every non-dirty track --------------------------------
ts_sync:
        movem.l %d0/%a0,-(%sp)
        moveq   #7,%d0
1:      lea     ts_dirty,%a0
        tst.b   (%a0,%d0.l)
        bne.s   2f
        bsr.w   ts_sync_one
2:      dbra    %d0,1b
        movem.l (%sp)+,%d0/%a0
        rts

| ---- d0=track -> a0 = &pattern_track_record ----------------------------
ts_track_ptr:
        movem.l %d1-%d2,-(%sp)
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
        movem.l (%sp)+,%d1-%d2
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
        movem.l %d0-%d2/%a0-%a1,-(%sp)
        moveq   #7,%d0
1:      lea     ts_dirty,%a1
        tst.b   (%a1,%d0.l)
        beq.s   2f
        lea     ts_spd_w,%a1
        move.w  (%a1,%d0.l*2),%d1
        lsr.w   #8,%d1
        andi.l  #0xff,%d1
        bsr.w   ts_map_scale
        bsr.w   ts_track_ptr
        move.b  %d1,TRACK_SCALE(%a0)
2:      dbra    %d0,1b
        movem.l (%sp)+,%d0-%d2/%a0-%a1
        rts

| ---- LFO dest lea replacement (audio engine) ---------------------------
| Stock at 0x4000d042: lea (0,a0,d4.l*2),a1 then continues at 0x4000d046.
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
ts_dest_audio:
        cmpi.l  #TSPD_PMTR,%d4
        beq.s   .ours
        cmpi.l  #HOLE_PMTR,%d4
        beq.s   .hole
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        jmp     (0x4000d046).l
.hole:
        | Index 30 is reserved for sibling drafts / a future base table.
        | While this module alone grows the count to 32, sink writes here.
        lea     ts_sink,%a1
        jmp     (0x4000d046).l
.ours:
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     ts_dirty,%a1
        move.b  #1,(%a1,%d0.l)
        lea     ts_spd_w,%a1
        lea     (%a1,%d0.l*2),%a1
        jmp     (0x4000d046).l

| ---- after LFO destination store ---------------------------------------
| Wired to the halfword store that follows the lea (fill_guards.py measures
| the exact site). Prefer this over Euclid's post-LFO frame at 0x4000d562.
ts_after_store:
        movem.l %d0-%d1/%a0,-(%sp)
        lea     ts_spd_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        bmi.s   .notours
        cmpi.l  #16,%d0
        bhs.s   .notours
        lsr.l   #1,%d0
        andi.l  #7,%d0
        lea     ts_dirty,%a0
        move.b  #1,(%a0,%d0.l)
        lea     ts_spd_w,%a0
        move.w  (%a0,%d0.l*2),%d1
        lsr.w   #8,%d1
        andi.l  #0xff,%d1
        bsr.w   ts_map_scale
        bsr.w   ts_track_ptr
        move.b  %d1,TRACK_SCALE(%a0)
.notours:
        movem.l (%sp)+,%d0-%d1/%a0
        rts

        .bss
        .align 2
ts_spd_w:
        .space  16
ts_dirty:
        .space  8
        .align 2
ts_sink:
        .space  2
