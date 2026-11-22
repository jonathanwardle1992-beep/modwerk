| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| SWING LFO -- per-track swing amount as LFO PMTR destination SWING.
|
| Live state in DRAM (.bss):
|   sw_swing_w[8]  halfwords LFO writes (amount in bits 8-15, 0..30)
|   sw_dirty[8]    non-zero after an LFO store to that track's SWING word
|
| Symbols the manifest detours (once fill_guards.py has stock SHA-256s):
|   sw_dest_audio  PMTR==30 -> a1 = &sw_swing_w[track]; else stock lea
|   sw_after_store after the LFO dest store: if a1 in sw_swing_w[], publish
|   sw_publish     shadow high-byte (clamped 0..30) -> track swing byte
|   sw_sync        track swing byte -> shadow (when not dirty)
|
| Track swing lives in the pattern track record (Euclid / EXTERNAL.md):
|   pattern = 0x400e21e0 + bank*635712 + pattern*36568
|   tr = pattern + track*2330; swing amount byte at tr+0x52 (0..30; UI 50..80)
|
| Site plan: INVESTIGATION.md. Addresses from octabam LFO notes and Euclid
| sequencer-record layout (OS 1.40C).

        .text
        .global sw_dest_audio, sw_after_store, sw_publish, sw_sync, sw_init
        .global sw_swing_w, sw_dirty

        .equ    VOICE_BASE,     0x80000110
        .equ    SWING_PMTR,     33
        .equ    BANK_BLOB,      0x400e21e0
        .equ    BANK_STRIDE,    635712
        .equ    PATTERN_STRIDE, 36568
        .equ    TRACK_STRIDE,   2330
        .equ    SEQ_BANK,       0x800065bd
        .equ    SEQ_PATTERN,    0x800065be
        .equ    TRACK_SWING,    0x52

| ---- defaults: sync shadows from the live pattern ----------------------
sw_init:
        movem.l %d0-%d1/%a0-%a1,-(%sp)
        moveq   #7,%d0
1:      bsr.w   sw_sync_one
        dbra    %d0,1b
        movem.l (%sp)+,%d0-%d1/%a0-%a1
        rts

| ---- d0=track: copy track swing byte into sw_swing_w and clear dirty ---
sw_sync_one:
        movem.l %d1-%d2/%a0-%a1,-(%sp)
        andi.l  #7,%d0
        bsr.w   sw_track_ptr          | a0 = track record
        move.b  TRACK_SWING(%a0),%d1
        andi.l  #0x1f,%d1             | 0..30 used; mask stray bits
        cmpi.l  #30,%d1
        bls.s   1f
        moveq   #30,%d1
1:      lea     sw_swing_w,%a1
        move.l  %d1,%d2
        lsl.l   #8,%d2
        move.w  %d2,(%a1,%d0.l*2)
        lea     sw_dirty,%a1
        clr.b   (%a1,%d0.l)
        movem.l (%sp)+,%d1-%d2/%a0-%a1
        rts

| ---- public: sync every non-dirty track --------------------------------
sw_sync:
        movem.l %d0/%a0,-(%sp)
        moveq   #7,%d0
1:      lea     sw_dirty,%a0
        tst.b   (%a0,%d0.l)
        bne.s   2f
        bsr.w   sw_sync_one
2:      dbra    %d0,1b
        movem.l (%sp)+,%d0/%a0
        rts

| ---- d0=track -> a0 = &pattern_track_record ----------------------------
sw_track_ptr:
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

| ---- publish dirty shadows into track swing bytes ----------------------
sw_publish:
        movem.l %d0-%d2/%a0-%a1,-(%sp)
        moveq   #7,%d0
1:      lea     sw_dirty,%a1
        tst.b   (%a1,%d0.l)
        beq.s   2f
        lea     sw_swing_w,%a1
        move.w  (%a1,%d0.l*2),%d1
        lsr.w   #8,%d1
        andi.l  #0xff,%d1
        cmpi.l  #30,%d1
        bls.s   3f
        moveq   #30,%d1
3:      bsr.w   sw_track_ptr
        move.b  %d1,TRACK_SWING(%a0)
2:      dbra    %d0,1b
        movem.l (%sp)+,%d0-%d2/%a0-%a1
        rts

| ---- LFO dest lea replacement (audio engine) ---------------------------
| Stock at 0x4000d042: lea (0,a0,d4.l*2),a1 then continues at 0x4000d046.
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
sw_dest_audio:
        cmpi.l  #SWING_PMTR,%d4
        bne.s   .stock_lea
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     sw_swing_w,%a1
        lea     (%a1,%d0.l*2),%a1
        | Mark dirty without touching a0 (stock may still need it).
        lea     sw_dirty,%a1
        move.b  #1,(%a1,%d0.l)
        lea     sw_swing_w,%a1
        lea     (%a1,%d0.l*2),%a1
        jmp     (0x4000d046).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        jmp     (0x4000d046).l

| ---- after LFO destination store ---------------------------------------
| Wired to the halfword store that follows the lea (fill_guards.py measures
| the exact site). a1 still points at the destination word. If it falls
| inside sw_swing_w[], mark dirty and publish that track immediately so
| timing follows without needing Euclid's post-LFO frame site.
|
| Provisional: assumes the displaced stock instruction is
|   move.w <src>,(a1)  (or equivalent) already executed by a jmp-detour
|   replay, OR this routine performs the store from d0.
| Until fill_guards wires it, this is a callable used from tests.
sw_after_store:
        movem.l %d0-%d1/%a0,-(%sp)
        lea     sw_swing_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        bmi.s   .notours
        cmpi.l  #16,%d0
        bhs.s   .notours
        lsr.l   #1,%d0                  | track index
        andi.l  #7,%d0
        lea     sw_dirty,%a0
        move.b  #1,(%a0,%d0.l)
        | publish this track only
        lea     sw_swing_w,%a0
        move.w  (%a0,%d0.l*2),%d1
        lsr.w   #8,%d1
        andi.l  #0xff,%d1
        cmpi.l  #30,%d1
        bls.s   1f
        moveq   #30,%d1
1:      bsr.w   sw_track_ptr
        move.b  %d1,TRACK_SWING(%a0)
.notours:
        movem.l (%sp)+,%d0-%d1/%a0
        rts

        .bss
        .align 2
sw_swing_w:
        .space  16
sw_dirty:
        .space  8
