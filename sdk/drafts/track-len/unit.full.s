| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRACK LEN -- per-track (or pattern) length as LFO PMTR destination TLEN.
|
| Live state in DRAM (.bss):
|   tl_len_w[8]   halfwords LFO writes (knob in bits 8-15, stock LFO store form)
|   tl_en[8]      apply enable (0 = leave stock length alone)
|   tl_saved[8]   length captured when enable first arms (for FUNC+TRACK+NO)
|
| High byte 0..127 maps to length 1..64: len = 1 + (value >> 1).
| When enabled, after an LFO store into tl_len_w[] (or a panel edit), the
| length is written into the playing pattern: PER TRACK uses track+0x50;
| NORMAL scale mode writes the shared pattern length at +0x8e53.
|
| PMTR index 35 = TLEN. Draft family map: 30 PROB, 31 RST, 32 SLIC,
| 33 SWING, 34 TSPD, then TLEN at >=35 (this module uses 35). Documents
| the shared base-table need for multi-module PMTR growth and
| destination-lea multiplexing.
|
| Archive symbols (linked unit.s is lea-free contribute + after_store):
|   tl_dest_audio  PMTR==35 -> a1 = &tl_len_w[track]; else stock lea
|   tl_lfo_store   legacy site-shaped helper (unused; do not Detour 0x4000d07a)
|   tl_level       FUNC+TRACK+LEVEL edits length / enables / toasts
|   tl_off         FUNC+TRACK+NO restores saved length and disables
|
| Linked publish path: contribute after_store → tl_on_store (MOP-72).
| Site plan: INVESTIGATION.md. Addresses from octabam LFO.md and
| playmodes/adapter.c (OS 1.40C).

| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w,
| no addi.b, no immediate-to-indexed memory, no >±32K An displacement.
| Archive only — linked production unit is unit.s (lea-free contribute).

        .text
        .global tl_dest_audio, tl_lfo_store, tl_level, tl_off, tl_init
        .global tl_apply, tl_map_len, tl_pattern, tl_arm, tl_read_len
        .global tl_write_len, tl_len_w, tl_en, tl_saved

        .equ    VOICE_BASE,     0x80000110
        .equ    SEQ_BANK,       0x800065bd
        .equ    SEQ_PATTERN,    0x800065be
        .equ    BANK_BLOB,      0x400e21e0
        .equ    BANK_STRIDE,    0x9b340
        .equ    PATTERN_STRIDE, 0x8ed8
        .equ    AUDIO_TRACK,    0x91a
        .equ    TRK_LENGTH,     0x50
        .equ    PAT_LENGTH,     0x8e53
        .equ    PAT_SCALE_MODE, 0x8e55
        .equ    TLEN_PMTR,      35
        .equ    MAX_LEN,        64
        .equ    NOTIFY,         0x4005a2b8

| ---- defaults: disabled, words cleared, saved 16 -----------------------
tl_init:
        lea     tl_en,%a0
        lea     tl_len_w,%a1
        lea     tl_saved,%a2
        moveq   #7,%d0
1:      clr.b   (%a0)+
        clr.w   (%a1)+
        move.b  #16,(%a2)+
        subq.l  #1,%d0
        bpl.s   1b
        rts

| ---- d0=value 0..127 -> d0=length 1..64 --------------------------------
tl_map_len:
        andi.l  #0x7f,%d0
        lsr.l   #1,%d0
        addq.l  #1,%d0
        cmpi.l  #MAX_LEN,%d0
        bls.s   1f
        moveq   #MAX_LEN,%d0
1:      rts

| ---- a0 = playing pattern ----------------------------------------------
tl_pattern:
        lea     -12(%sp),%sp
        movem.l %d0-%d2,(%sp)
        moveq   #0,%d1
        move.b  (SEQ_BANK).l,%d1
        move.l  #BANK_STRIDE,%d2
        mulu.l  %d2,%d1
        moveq   #0,%d2
        move.b  (SEQ_PATTERN).l,%d2
        move.l  #PATTERN_STRIDE,%d0
        mulu.l  %d0,%d2
        add.l   %d2,%d1
        move.l  #BANK_BLOB,%d0
        add.l   %d1,%d0
        move.l  %d0,%a0
        movem.l (%sp),%d0-%d2
        lea     12(%sp),%sp
        rts

| ---- d0=track -> d0=current stock length byte (1..64, default 16) ------
tl_read_len:
        lea     -8(%sp),%sp
        movem.l %d1/%a0,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d1
        bsr.w   tl_pattern
        lea     (%a0),%a1
        move.l  #PAT_SCALE_MODE,%d0
        adda.l  %d0,%a1
        tst.b   (%a1)
        beq.s   .pat
        move.l  #AUDIO_TRACK,%d0
        mulu.l  %d0,%d1
        adda.l  %d1,%a0
        moveq   #0,%d0
        move.b  TRK_LENGTH(%a0),%d0
        bra.s   .clamp
.pat:   moveq   #0,%d0
        lea     (%a0),%a1
        move.l  #PAT_LENGTH,%d1
        adda.l  %d1,%a1
        move.b  (%a1),%d0
.clamp: tst.l   %d0
        bne.s   1f
        moveq   #16,%d0
1:      cmpi.l  #MAX_LEN,%d0
        bls.s   2f
        moveq   #MAX_LEN,%d0
2:
        movem.l (%sp),%d1/%a0
        lea     8(%sp),%sp
        rts

| ---- d0=track, d1=length 1..64: write into playing pattern -------------
tl_write_len:
        lea     -16(%sp),%sp
        movem.l %d0-%d2/%a0,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d2                 | track
        move.l  %d1,%d0                 | length
        bne.s   1f
        moveq   #16,%d0
1:      cmpi.l  #MAX_LEN,%d0
        bls.s   2f
        moveq   #16,%d0
2:      move.l  %d0,%d1                 | clamped length
        bsr.w   tl_pattern              | a0 = pattern (d2 still track)
        lea     (%a0),%a1
        move.l  #PAT_SCALE_MODE,%d0
        adda.l  %d0,%a1
        tst.b   (%a1)
        beq.s   .wnorm
        move.l  %d2,%d0
        move.l  #AUDIO_TRACK,%d2
        mulu.l  %d2,%d0
        adda.l  %d0,%a0
        move.b  %d1,TRK_LENGTH(%a0)
        bra.s   .wdone
.wnorm:
        lea     (%a0),%a1
        move.l  #PAT_LENGTH,%d0
        adda.l  %d0,%a1
        move.b  %d1,(%a1)
.wdone:
        movem.l (%sp),%d0-%d2/%a0
        lea     16(%sp),%sp
        rts

| ---- d0=track: arm enable; capture saved + seed live word once ---------
tl_arm:
        lea     -12(%sp),%sp
        movem.l %d1-%d2/%a0,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d2                 | track
        lea     tl_en,%a0
        tst.b   (%a0,%d2.l)
        bne.s   .already
        moveq   #1,%d1
        move.b  %d1,(%a0,%d2.l)
        move.l  %d2,%d0
        bsr.w   tl_read_len             | d0 = current length
        lea     tl_saved,%a0
        move.b  %d0,(%a0,%d2.l)
        move.l  %d0,%d1
        subq.l  #1,%d1
        lsl.l   #1,%d1                  | value ≈ (len-1)*2
        cmpi.l  #127,%d1
        bls.s   1f
        moveq   #127,%d1
1:      lsl.l   #8,%d1
        lea     tl_len_w,%a0
        move.w  %d1,(%a0,%d2.l*2)
.already:
        movem.l (%sp),%d1-%d2/%a0
        lea     12(%sp),%sp
        rts

| ---- d0=track: if enabled, map live word and write length --------------
tl_apply:
        lea     -12(%sp),%sp
        movem.l %d1-%d2/%a0,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d2                 | track
        lea     tl_en,%a0
        tst.b   (%a0,%d2.l)
        beq.s   .skip
        lea     tl_len_w,%a0
        move.w  (%a0,%d2.l*2),%d1
        lsr.l   #8,%d1
        move.l  %d1,%d0
        bsr.w   tl_map_len
        move.l  %d0,%d1                 | length
        move.l  %d2,%d0                 | track
        bsr.w   tl_write_len
.skip:
        movem.l (%sp),%d1-%d2/%a0
        lea     12(%sp),%sp
        rts

| ---- LFO dest lea replacement (audio engine) ---------------------------
| Stock at 0x4000d042: lea (0,a0,d4.l*2),a1 then cmpi.w #0x7f00,d0 at
| 0x4000d046. A 4-byte lea-only detour that rejoins at 0x4000d046 reboots
| MKII (MOP-16); use pad_to=8 and rejoin at 0x4000d04a (trig-prob pattern).
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
        .equ    DEST_BACK,      0x4000d04a
tl_dest_audio:
        cmpi.l  #TLEN_PMTR,%d4
        bne.s   .stock_lea
        move.l  %d0,-(%sp)
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        bsr.w   tl_arm
        lea     tl_len_w,%a1
        lea     (%a1,%d0.l*2),%a1
        move.l  (%sp)+,%d0
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l

| ---- after LFO store (provisional: displace movew at 0x4000d07a) -------
| Stock writes the modulated halfword to a1@. When a1 points into
| tl_len_w[], apply the mapped length for that track.
| Exact displace length / rejoin from fill_guards.py.
tl_lfo_store:
        move.w  %d0,(%a1)
        lea     -12(%sp),%sp
        movem.l %d0-%d1/%a0,(%sp)
        lea     tl_len_w,%a0
        cmpa.l  %a0,%a1
        blo.s   .done
        lea     16(%a0),%a0
        cmpa.l  %a0,%a1
        bhs.s   .done
        lea     tl_len_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        asr.l   #1,%d0                  | track index
        bsr.w   tl_apply
.done:
        movem.l (%sp),%d0-%d1/%a0
        lea     12(%sp),%sp
        jmp     (0x4000d07c).l          | provisional; confirm with OS

| ---- FUNC+TRACK+LEVEL: set TLEN and enable -----------------------------
| d0 = track 0..7, d1 = signed encoder delta.
tl_level:
        lea     -20(%sp),%sp
        movem.l %d2-%d4/%a0-%a1,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d4
        bsr.w   tl_arm
        lea     tl_len_w,%a1
        move.w  (%a1,%d0.l*2),%d2
        lsr.l   #8,%d2
        andi.l  #0x7f,%d2
        add.l   %d1,%d2
        bpl.s   1f
        moveq   #0,%d2
1:      cmpi.l  #127,%d2
        bls.s   2f
        moveq   #127,%d2
2:      move.l  %d2,%d3
        lsl.l   #8,%d3
        move.w  %d3,(%a1,%d0.l*2)
        move.l  %d4,%d0
        bsr.w   tl_apply
        | toast length steps
        move.l  %d2,%d0
        bsr.w   tl_map_len
        move.l  %d0,%d3                 | length 1..64 for display
        lea     tl_toast,%a0
        move.b  #'T',(%a0)+
        move.b  %d4,%d1
        addi.l  #'1',%d1
        move.b  %d1,(%a0)+
        move.b  #' ',(%a0)+
        move.b  #'T',(%a0)+
        move.b  #'L',(%a0)+
        move.b  #'E',(%a0)+
        move.b  #'N',(%a0)+
        move.b  #' ',(%a0)+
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
        clr.b   (%a0)
        pea     40
        pea     tl_toast
        jsr     (NOTIFY).l
        addq.l  #8,%sp
        movem.l (%sp),%d2-%d4/%a0-%a1
        lea     20(%sp),%sp
        rts

| ---- FUNC+TRACK+NO: restore saved length and disable -------------------
| d0 = track 0..7
tl_off:
        lea     -12(%sp),%sp
        movem.l %d1-%d2/%a0,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d2
        lea     tl_en,%a0
        tst.b   (%a0,%d2.l)
        beq.s   .toast
        clr.b   (%a0,%d2.l)
        lea     tl_saved,%a0
        moveq   #0,%d1
        move.b  (%a0,%d2.l),%d1
        move.l  %d2,%d0
        bsr.w   tl_write_len
.toast: lea     tl_toast,%a0
        move.b  #'T',(%a0)+
        move.b  %d2,%d1
        addi.l  #'1',%d1
        move.b  %d1,(%a0)+
        move.b  #' ',(%a0)+
        move.b  #'T',(%a0)+
        move.b  #'L',(%a0)+
        move.b  #'E',(%a0)+
        move.b  #'N',(%a0)+
        move.b  #' ',(%a0)+
        move.b  #'O',(%a0)+
        move.b  #'F',(%a0)+
        move.b  #'F',(%a0)+
        clr.b   (%a0)
        pea     40
        pea     tl_toast
        jsr     (NOTIFY).l
        addq.l  #8,%sp
        movem.l (%sp),%d1-%d2/%a0
        lea     12(%sp),%sp
        rts

        .bss
        .align 2
tl_len_w:
        .space  16
tl_en:
        .space  8
tl_saved:
        .space  8
        .align 2
tl_toast:
        .space  16
