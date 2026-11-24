| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TIME STRETCH -- stock SRC SETUP TSTR as LFO PMTR destination TSTR.
|
| Live state in DRAM (.bss):
|   xs_tstr_w[8]  halfwords LFO writes (TSTR amount in bits 8-15)
|   xs_dirty[8]   non-zero after an LFO store to that track's TSTR word
|   xs_sink       halfword sink for reserved indices 30..37 when this
|                 module alone grows the PMTR count past stock
|
| Symbols the manifest detours (once fill_guards.py has stock SHA-256s):
|   xs_dest_audio  PMTR==38 -> a1 = &xs_tstr_w[track];
|                  30..37 -> xs_sink; else stock lea
|   xs_after_store after the LFO dest store: if a1 in xs_tstr_w[], publish
|   xs_publish     shadow high-byte -> TSTR mode 0..3 -> live TSTR byte
|   xs_sync        live TSTR byte -> shadow (when not dirty)
|
| Live TSTR lives in the SRC SETUP knob block (poly8 / slice-num):
|   0x80000830 + 72*track + 4   (LOOP SLIC LEN RATE TSTR TSNS)
| Stock modes: 0 OFF, 1 AUTO, 2 NORM, 3 BEAT. Repitch's RPCH=4 is not
| selected by the LFO map in v0.1 (clamp 0..3).
|
| Coordinated PMTR map (coordinator lock):
|   30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD, 35 TLEN, 36 PHAS,
|   37 SPOS, 38 TSTR (this). Growing the count and multiplexing the lea
|   need a base-owned PMTR table before several extension modules ship
|   together.
|
| Site plan: INVESTIGATION.md. Addresses from octabam LFO notes and poly8
| SRC SETUP layout (OS 1.40C).

| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w,
| no addi.b, no immediate-to-indexed memory, no >±32K An displacement.
| Archive only — linked production unit is unit.s (lea-free contribute).

        .text
        .global xs_dest_audio, xs_after_store, xs_publish, xs_sync, xs_init
        .global xs_tstr_w, xs_dirty, xs_sink

        .equ    VOICE_BASE,     0x80000110
        .equ    TSTR_PMTR,      38
        .equ    EXT_FIRST,      30
        .equ    TSTR_LIVE,      0x80000830
        .equ    TSTR_STRIDE,    72
        .equ    TSTR_OFF,       4
        .equ    TSTR_MAX,       3

| ---- defaults: sync shadows from live SRC SETUP TSTR -------------------
xs_init:
        lea     -16(%sp),%sp
        movem.l %d0-%d1/%a0-%a1,(%sp)
        clr.w   xs_sink
        moveq   #7,%d0
1:      bsr.w   xs_sync_one
        subq.l  #1,%d0
        bpl.s   1b
        movem.l (%sp),%d0-%d1/%a0-%a1
        lea     16(%sp),%sp
        rts

| ---- d0=track: copy live TSTR into xs_tstr_w and clear dirty -----------
| High byte = (mode * 127) / 3 so the four stock modes span 0..127.
xs_sync_one:
        lea     -16(%sp),%sp
        movem.l %d1-%d2/%a0-%a1,(%sp)
        andi.l  #7,%d0
        bsr.w   xs_live_ptr
        move.b  (%a0),%d1
        andi.l  #0xff,%d1
        cmpi.l  #TSTR_MAX,%d1
        bls.s   1f
        moveq   #0,%d1                  | unknown / RPCH -> treat as OFF for shadow
1:      mulu.w  #127,%d1
        divu.w  #3,%d1
        andi.l  #0xffff,%d1
        lea     xs_tstr_w,%a1
        move.l  %d1,%d2
        lsl.l   #8,%d2
        move.w  %d2,(%a1,%d0.l*2)
        lea     xs_dirty,%a1
        clr.b   (%a1,%d0.l)
        movem.l (%sp),%d1-%d2/%a0-%a1
        lea     16(%sp),%sp
        rts

| ---- public: sync every non-dirty track --------------------------------
xs_sync:
        lea     -8(%sp),%sp
        movem.l %d0/%a0,(%sp)
        moveq   #7,%d0
1:      lea     xs_dirty,%a0
        tst.b   (%a0,%d0.l)
        bne.s   2f
        bsr.w   xs_sync_one
2:
        subq.l  #1,%d0
        bpl.s   1b
        movem.l (%sp),%d0/%a0
        lea     8(%sp),%sp
        rts

| ---- d0=track -> a0 = &live TSTR byte (preserves d0) -------------------
xs_live_ptr:
        lea     -8(%sp),%sp
        movem.l %d0-%d1,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d1
        move.l  #TSTR_STRIDE,%d0
        mulu.l  %d0,%d1
        add.l   #TSTR_LIVE+TSTR_OFF,%d1
        move.l  %d1,%a0
        movem.l (%sp),%d0-%d1
        lea     8(%sp),%sp
        rts

| ---- d1 = high byte 0..127 -> d1 = TSTR mode 0..3 ----------------------
xs_map_mode:
        mulu.w  #4,%d1
        lsr.l   #7,%d1
        cmpi.l  #TSTR_MAX,%d1
        bls.s   1f
        moveq   #TSTR_MAX,%d1
1:      rts

| ---- publish dirty shadows into live TSTR bytes ------------------------
xs_publish:
        lea     -20(%sp),%sp
        movem.l %d0-%d2/%a0-%a1,(%sp)
        moveq   #7,%d0
1:      lea     xs_dirty,%a1
        tst.b   (%a1,%d0.l)
        beq.s   2f
        lea     xs_tstr_w,%a1
        move.w  (%a1,%d0.l*2),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        bsr.w   xs_map_mode
        bsr.w   xs_live_ptr
        move.b  %d1,(%a0)
2:
        subq.l  #1,%d0
        bpl.s   1b
        movem.l (%sp),%d0-%d2/%a0-%a1
        lea     20(%sp),%sp
        rts

| ---- LFO dest lea replacement (audio engine) ---------------------------
| Stock at 0x4000d042: lea (0,a0,d4.l*2),a1 then cmpi.w #0x7f00,d0 at
| 0x4000d046. A 4-byte lea-only detour that rejoins at 0x4000d046 reboots
| MKII (MOP-16); use pad_to=8 and rejoin at 0x4000d04a (trig-prob pattern).
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
        .equ    DEST_BACK,      0x4000d04a
xs_dest_audio:
        cmpi.l  #TSTR_PMTR,%d4
        beq.s   .ours
        cmpi.l  #EXT_FIRST,%d4
        blo.s   .stock_lea
        | 30..37 reserved (PROB..SPOS). Alone we grow count to 39;
        | sink those dials so stock does not index off a record.
        lea     xs_sink,%a1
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
        lea     xs_dirty,%a1
        move.l  %d1,-(%sp)
        moveq   #1,%d1
        move.b  %d1,(%a1,%d0.l)
        move.l  (%sp)+,%d1
        lea     xs_tstr_w,%a1
        lea     (%a1,%d0.l*2),%a1
        move.l  (%sp)+,%d0
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l

| ---- after LFO destination store ---------------------------------------
| Wired to the halfword store that follows the lea (fill_guards.py measures
| the exact site). If a1 falls inside xs_tstr_w[], mark dirty and publish
| that track's live TSTR immediately.
|
| Provisional until fill_guards wires the store displace/rejoin.
xs_after_store:
        lea     -12(%sp),%sp
        movem.l %d0-%d1/%a0,(%sp)
        lea     xs_tstr_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        bmi.s   .notours
        cmpi.l  #16,%d0
        bhs.s   .notours
        lsr.l   #1,%d0
        andi.l  #7,%d0
        lea     xs_dirty,%a0
        moveq   #1,%d1
        move.b  %d1,(%a0,%d0.l)
        lea     xs_tstr_w,%a0
        move.w  (%a0,%d0.l*2),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        bsr.w   xs_map_mode
        bsr.w   xs_live_ptr
        move.b  %d1,(%a0)
.notours:
        movem.l (%sp),%d0-%d1/%a0
        lea     12(%sp),%sp
        rts

        .bss
        .align 2
xs_tstr_w:
        .space  16
xs_dirty:
        .space  8
        .align 2
xs_sink:
        .space  2
