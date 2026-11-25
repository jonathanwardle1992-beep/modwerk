| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| SEQ POS -- sequencer position as LFO PMTR destination SPOS.
|
| Live state in DRAM (.bss):
|   sp_pos_w[8]  halfwords LFO writes (knob in bits 8-15, stock LFO store form)
|   sp_en[8]     address-mode enable (0 = follow stock playhead)
|   sp_len[8]    last known pattern length per track (1..64; default 16)
|
| Archive reference for the old lea-dest path. Tip production unit.s
| (MOP-195) owns sp_level / sp_off toast builders and USB module_key /
| module_enc hooks; keep this file for the historical sp_dest_audio lea
| shape only:
|   sp_dest_audio  PMTR==37 -> a1 = &sp_pos_w[track]; 30..36 sink; else stock
|   sp_audio_step  tick audio pass: when enabled, replace raw step with
|                  addressed step from SPOS scaled across sp_len[track]
|   sp_level       FUNC+TRACK+LEVEL edits sp_pos_w / enables address mode
|   sp_off         FUNC+TRACK+NO clears enable (follow stock again)
|
| Dest rejoin is 0x4000d04a (pad_to=8). Site plan: INVESTIGATION.md.

| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w,
| no addi.b, no immediate-to-indexed memory, no >±32K An displacement.
| Archive only — linked production unit is unit.s (lea-free contribute).

        .text
        .global sp_dest_audio, sp_audio_step, sp_level, sp_off, sp_init, sp_map
        .global sp_pos_w, sp_en, sp_len, sp_dest_sink

        .equ    VOICE_BASE,  0x80000110
        .equ    PLAYHEAD,    0x800064d0
        .equ    SPOS_PMTR,   37
        .equ    DEST_BACK,   0x4000d04a
        .equ    NOTIFY,      0x4005a2b8
        .equ    MAX_LEN,     64

| ---- defaults: follow stock, mid-position word, length 16 --------------
sp_init:
        lea     sp_en,%a0
        lea     sp_pos_w,%a1
        lea     sp_len,%a2
        moveq   #7,%d0
1:      clr.b   (%a0)+
        move.w  #0x0000,(%a1)+
        move.b  #16,(%a2)+
        subq.l  #1,%d0
        bpl.s   1b
        rts

| ---- d0=track, d1=raw step -> d0 = step to play ------------------------
| When address mode is off, returns raw. When on, maps SPOS high byte
| across sp_len[track]: step = (value * len) >> 7, clamped to len-1.
sp_map:
        lea     -16(%sp),%sp
        movem.l %d1-%d3/%a0,(%sp)
        move.l  %d1,%d3                 | keep raw
        andi.l  #7,%d0
        lea     sp_en,%a0
        tst.b   (%a0,%d0.l)
        beq.s   .follow
        lea     sp_len,%a0
        move.b  (%a0,%d0.l),%d2
        andi.l  #0xff,%d2
        beq.s   .follow
        cmpi.l  #MAX_LEN,%d2
        bls.s   1f
        moveq   #MAX_LEN,%d2
1:      | learn length from the stock playhead when it is larger
        lea     PLAYHEAD,%a0
        move.b  (%a0,%d0.l),%d1
        andi.l  #0xff,%d1
        addq.l  #1,%d1
        cmp.l   %d2,%d1
        bls.s   2f
        cmpi.l  #MAX_LEN,%d1
        bhi.s   2f
        move.l  %d1,%d2
        lea     sp_len,%a0
        move.b  %d2,(%a0,%d0.l)
2:      lea     sp_pos_w,%a0
        move.w  (%a0,%d0.l*2),%d1
        lsr.l   #8,%d1
        andi.l  #0x7f,%d1
        mulu.w  %d2,%d1                 | value * len
        lsr.l   #7,%d1                  | / 128
        cmp.l   %d2,%d1
        blo.s   3f
        move.l  %d2,%d1
        subq.l  #1,%d1
3:      move.l  %d1,%d0
        movem.l (%sp),%d1-%d3/%a0
        lea     16(%sp),%sp
        rts
.follow:
        move.l  %d3,%d0
        movem.l (%sp),%d1-%d3/%a0
        lea     16(%sp),%sp
        rts

| ---- LFO dest @ 0x4000d042 (lea + cmpi.w #0x7f00,d0; pad_to=8) --------
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
sp_dest_audio:
        cmpi.l  #SPOS_PMTR,%d4
        beq.s   .own_lea
        cmpi.l  #29,%d4
        bls.s   .stock_lea
        cmpi.l  #SPOS_PMTR,%d4
        bhs.s   .stock_lea
        lea     sp_dest_sink,%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.own_lea:
        move.l  %d0,-(%sp)
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     sp_pos_w,%a1
        lea     (%a1,%d0.l*2),%a1
        | Addressing an LFO at SPOS also arms address mode for that track.
        lea     sp_en,%a0
        move.l  %d1,-(%sp)
        moveq   #1,%d1
        move.b  %d1,(%a0,%d0.l)
        move.l  (%sp)+,%d1
        move.l  (%sp)+,%d0
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l

| ---- tick audio pass: remap the step argument --------------------------
| Wired like playmodes pm_audio_step at 0x400a2d6a.
| Displaced: lea 0x800064d0,%a0 (6). Track in d5. Rejoin at 0x400a2d74.
sp_audio_step:
        lea     PLAYHEAD,%a0
        mvz.b   %a0@(0,%d5:l),%d0
        move.l  %d0,%d1                 | raw for sp_map
        move.l  %d5,%d0
        bsr.w   sp_map                  | d0 := step to play
        jmp     (0x400a2d74).l          | movel %d0,%sp@- (provisional)

| ---- FUNC+TRACK+LEVEL: set SPOS and enable -----------------------------
| d0 = track 0..7, d1 = signed encoder delta.
sp_level:
        lea     -20(%sp),%sp
        movem.l %d2-%d4/%a0-%a1,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d4
        lea     sp_en,%a0
        moveq   #1,%d3
        move.b  %d3,(%a0,%d0.l)
        lea     sp_pos_w,%a1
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
        lea     sp_toast,%a0
        move.b  #'T',(%a0)+
        move.b  %d4,%d1
        addi.l  #'1',%d1
        move.b  %d1,(%a0)+
        move.b  #' ',(%a0)+
        move.b  #'S',(%a0)+
        move.b  #'P',(%a0)+
        move.b  #'O',(%a0)+
        move.b  #'S',(%a0)+
        move.b  #' ',(%a0)+
        | print 0..127 as up to three digits
        move.l  %d2,%d3
        cmpi.l  #100,%d3
        blo.s   .tens
        move.b  #'1',(%a0)+
        subi.l  #100,%d3
.tens:  moveq   #0,%d2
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
        pea     sp_toast
        jsr     (NOTIFY).l
        addq.l  #8,%sp
        movem.l (%sp),%d2-%d4/%a0-%a1
        lea     20(%sp),%sp
        rts

| ---- FUNC+TRACK+NO: disable address mode -------------------------------
| d0 = track 0..7
sp_off:
        lea     -8(%sp),%sp
        movem.l %d1/%a0,(%sp)
        andi.l  #7,%d0
        lea     sp_en,%a0
        clr.b   (%a0,%d0.l)
        lea     sp_toast,%a0
        move.b  #'T',(%a0)+
        move.b  %d0,%d1
        addi.l  #'1',%d1
        move.b  %d1,(%a0)+
        move.b  #' ',(%a0)+
        move.b  #'S',(%a0)+
        move.b  #'P',(%a0)+
        move.b  #'O',(%a0)+
        move.b  #'S',(%a0)+
        move.b  #' ',(%a0)+
        move.b  #'O',(%a0)+
        move.b  #'F',(%a0)+
        move.b  #'F',(%a0)+
        clr.b   (%a0)
        pea     40
        pea     sp_toast
        jsr     (NOTIFY).l
        addq.l  #8,%sp
        movem.l (%sp),%d1/%a0
        lea     8(%sp),%sp
        rts

        .bss
        .align 2
sp_pos_w:
        .space  16
sp_dest_sink:
        .space  2
sp_en:
        .space  8
sp_len:
        .space  8
        .align 2
sp_toast:
        .space  16
