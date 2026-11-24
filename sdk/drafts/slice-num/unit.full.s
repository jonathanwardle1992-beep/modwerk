| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| SLICE NUM -- stock SRC SETUP SLIC as LFO PMTR destination SLIC.
|
| Live state in DRAM (.bss):
|   sn_slic_w[8]  halfwords LFO writes (slice index in bits 8-15)
|   sn_dirty[8]   non-zero after an LFO store to that track's SLIC word
|
| Symbols the manifest detours (once fill_guards.py has stock SHA-256s):
|   sn_dest_audio  PMTR==32 -> a1 = &sn_slic_w[track]; else stock lea
|   sn_after_store after the LFO dest store: if a1 in sn_slic_w[], publish
|   sn_publish     shadow high-byte (clamped 0..63) -> live SLIC byte
|   sn_sync        live SLIC byte -> shadow (when not dirty)
|
| Live SLIC lives in the SRC SETUP knob block (poly8):
|   0x80000830 + 72*track + 1   (LOOP SLIC LEN RATE TSTR TSNS)
|
| PMTR index 32 is the coordinator lock for SLIC (30 PROB .. 38 TSTR).
| A base-owned LFO-destination table should own contiguous growth; until
| then this module alone pokes the audio PMTR count 30 -> 33 and sinks
| indices 30-31 so those holes do not index off a stock record.
|
| Site plan: INVESTIGATION.md. Addresses from octabam LFO notes and poly8
| SRC SETUP layout (OS 1.40C).

| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w,
| no addi.b, no immediate-to-indexed memory, no >±32K An displacement.
| Archive only — linked production unit is unit.s (lea-free contribute).

        .text
        .global sn_dest_audio, sn_after_store, sn_publish, sn_sync, sn_init
        .global sn_slic_w, sn_dirty

        .equ    VOICE_BASE,     0x80000110
        .equ    SLIC_PMTR,      32
        .equ    SLIC_LIVE,      0x80000830
        .equ    SLIC_STRIDE,    72
        .equ    SLIC_OFF,       1
        .equ    SLIC_MAX,       63

| ---- defaults: sync shadows from live SRC SETUP SLIC -------------------
sn_init:
        lea     -16(%sp),%sp
        movem.l %d0-%d1/%a0-%a1,(%sp)
        moveq   #7,%d0
1:      bsr.w   sn_sync_one
        subq.l  #1,%d0
        bpl.s   1b
        movem.l (%sp),%d0-%d1/%a0-%a1
        lea     16(%sp),%sp
        rts

| ---- d0=track: copy live SLIC into sn_slic_w and clear dirty -----------
sn_sync_one:
        lea     -16(%sp),%sp
        movem.l %d1-%d2/%a0-%a1,(%sp)
        andi.l  #7,%d0
        bsr.w   sn_live_ptr           | a0 = &SLIC byte
        move.b  (%a0),%d1
        andi.l  #0xff,%d1
        cmpi.l  #SLIC_MAX,%d1
        bls.s   1f
        moveq   #SLIC_MAX,%d1
1:      lea     sn_slic_w,%a1
        move.l  %d1,%d2
        lsl.l   #8,%d2
        move.w  %d2,(%a1,%d0.l*2)
        lea     sn_dirty,%a1
        clr.b   (%a1,%d0.l)
        movem.l (%sp),%d1-%d2/%a0-%a1
        lea     16(%sp),%sp
        rts

| ---- public: sync every non-dirty track --------------------------------
sn_sync:
        lea     -8(%sp),%sp
        movem.l %d0/%a0,(%sp)
        moveq   #7,%d0
1:      lea     sn_dirty,%a0
        tst.b   (%a0,%d0.l)
        bne.s   2f
        bsr.w   sn_sync_one
2:
        subq.l  #1,%d0
        bpl.s   1b
        movem.l (%sp),%d0/%a0
        lea     8(%sp),%sp
        rts

| ---- d0=track -> a0 = &live SLIC byte (preserves d0) -------------------
sn_live_ptr:
        lea     -8(%sp),%sp
        movem.l %d0-%d1,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d1
        move.l  #SLIC_STRIDE,%d0
        mulu.l  %d0,%d1
        add.l   #SLIC_LIVE+SLIC_OFF,%d1
        move.l  %d1,%a0
        movem.l (%sp),%d0-%d1
        lea     8(%sp),%sp
        rts

| ---- publish dirty shadows into live SLIC bytes ------------------------
sn_publish:
        lea     -20(%sp),%sp
        movem.l %d0-%d2/%a0-%a1,(%sp)
        moveq   #7,%d0
1:      lea     sn_dirty,%a1
        tst.b   (%a1,%d0.l)
        beq.s   2f
        lea     sn_slic_w,%a1
        move.w  (%a1,%d0.l*2),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        cmpi.l  #SLIC_MAX,%d1
        bls.s   3f
        moveq   #SLIC_MAX,%d1
3:      bsr.w   sn_live_ptr
        move.b  %d1,(%a0)
2:
        subq.l  #1,%d0
        bpl.s   1b
        movem.l (%sp),%d0-%d2/%a0-%a1
        lea     20(%sp),%sp
        rts

| ---- LFO dest lea replacement (audio engine) ---------------------------
| Stock at 0x4000d042: lea (0,a0,d4.l*2),a1 then continues at 0x4000d046.
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
sn_dest_audio:
        cmpi.l  #SLIC_PMTR,%d4
        bne.s   .stock_lea
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     sn_dirty,%a1
        move.l  %d1,-(%sp)
        moveq   #1,%d1
        move.b  %d1,(%a1,%d0.l)
        move.l  (%sp)+,%d1
        lea     sn_slic_w,%a1
        lea     (%a1,%d0.l*2),%a1
        jmp     (0x4000d046).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        jmp     (0x4000d046).l

| ---- after LFO destination store ---------------------------------------
| Wired to the halfword store that follows the lea (fill_guards.py measures
| the exact site). If a1 falls inside sn_slic_w[], mark dirty and publish
| that track's live SLIC immediately so playback follows without waiting
| for a later frame hook.
|
| Provisional until fill_guards wires the store displace/rejoin.
sn_after_store:
        lea     -12(%sp),%sp
        movem.l %d0-%d1/%a0,(%sp)
        lea     sn_slic_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        bmi.s   .notours
        cmpi.l  #16,%d0
        bhs.s   .notours
        lsr.l   #1,%d0                  | track index
        andi.l  #7,%d0
        lea     sn_dirty,%a0
        moveq   #1,%d1
        move.b  %d1,(%a0,%d0.l)
        lea     sn_slic_w,%a0
        move.w  (%a0,%d0.l*2),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        cmpi.l  #SLIC_MAX,%d1
        bls.s   1f
        moveq   #SLIC_MAX,%d1
1:      bsr.w   sn_live_ptr
        move.b  %d1,(%a0)
.notours:
        movem.l (%sp),%d0-%d1/%a0
        lea     12(%sp),%sp
        rts

        .bss
        .align 2
sn_slic_w:
        .space  16
sn_dirty:
        .space  8
