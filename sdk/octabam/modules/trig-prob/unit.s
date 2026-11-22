| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRIG PROB -- per-track trig probability exposed as LFO PMTR destination PROB.
|
| Live state in DRAM (.bss):
|   tp_prob_w[8]  halfwords LFO writes (knob in bits 8-15, stock LFO store form)
|   tp_base[8]    panel bases 0..127 (default 127 = always fire)
|   tp_rng        xorshift32 for the fire roll
|
| Symbols the manifest detours (once fill_guards.py has stock SHA-256s):
|   tp_dest_audio  PMTR==30 -> a1 = &tp_prob_w[track]; else stock lea
|   tp_trig        new-trig starter: drop the voice when the roll fails
|   tp_level       FUNC+TRACK+LEVEL edits tp_base / tp_prob_w and toasts
|
| Site plan: INVESTIGATION.md. Addresses from octabam LFO.md and
| playmodes/INVESTIGATION.md (OS 1.40C).

        .text
        .global tp_dest_audio, tp_trig, tp_level, tp_init, tp_roll
        .global tp_prob_w, tp_base

        .equ    VOICE_BASE,  0x80000110
        .equ    PROB_PMTR,   30
        .equ    NOTIFY,      0x4005a2b8

| ---- defaults ----------------------------------------------------------
tp_init:
        lea     tp_base,%a0
        lea     tp_prob_w,%a1
        moveq   #7,%d0
1:      move.b  #127,(%a0)+
        move.w  #0x7f00,(%a1)+
        dbra    %d0,1b
        move.l  #0x00c0ffee,tp_rng
        rts

| ---- d0=track -> Z set KEEP, Z clear DROP ------------------------------
tp_roll:
        movem.l %d1-%d2/%a0,-(%sp)
        andi.l  #7,%d0
        lea     tp_prob_w,%a0
        move.w  (%a0,%d0.l*2),%d1
        lsr.w   #8,%d1
        andi.l  #0x7f,%d1
        cmpi.l  #127,%d1
        beq.s   .keep
        tst.l   %d1
        beq.s   .drop
        move.l  tp_rng,%d2
        move.l  %d2,%d0
        lsl.l   #13,%d0
        eor.l   %d0,%d2
        move.l  %d2,%d0
        lsr.l   #17,%d0
        eor.l   %d0,%d2
        move.l  %d2,%d0
        lsl.l   #5,%d0
        eor.l   %d0,%d2
        move.l  %d2,tp_rng
        andi.l  #0x7f,%d2
        cmp.l   %d1,%d2
        bhs.s   .drop
.keep:  moveq   #0,%d0
        movem.l (%sp)+,%d1-%d2/%a0
        rts
.drop:  moveq   #1,%d0
        movem.l (%sp)+,%d1-%d2/%a0
        rts

| ---- LFO dest lea replacement (audio engine) ---------------------------
| Stock at 0x4000d042: lea (0,a0,d4.l*2),a1 then continues at 0x4000d046.
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
tp_dest_audio:
        cmpi.l  #PROB_PMTR,%d4
        bne.s   .stock_lea
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     tp_prob_w,%a1
        lea     (%a1,%d0.l*2),%a1
        jmp     (0x4000d046).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        jmp     (0x4000d046).l

| ---- new-trig gate -----------------------------------------------------
| Wired to the voice-starter site (class of mute-modes mt_trig @ 0x40006844).
| d2 = track on that path. Exact displace/rejoin from fill_guards.py.
| Until wired, this is a callable that only rolls; the detour wrapper that
| replays stock bytes is filled when the span is measured.
tp_trig:
        move.l  %d2,%d0
        bsr.w   tp_roll
        bne.s   .suppress
        jmp     (0x4000684a).l          | provisional rejoin; confirm with OS
.suppress:
        rts

| ---- FUNC+TRACK+LEVEL --------------------------------------------------
| d0 = track 0..7, d1 = signed encoder delta.
tp_level:
        movem.l %d2-%d4/%a0-%a1,-(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d4                 | keep track for toast
        lea     tp_base,%a0
        move.b  (%a0,%d0.l),%d2
        andi.l  #0xff,%d2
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
        | percent ≈ round(value * 100 / 127); 127 → 100
        move.l  %d2,%d3
        mulu.w  #100,%d3
        addi.l  #63,%d3
        divu.w  #127,%d3
        andi.l  #0xffff,%d3
        lea     tp_toast,%a0
        move.b  #'T',(%a0)+
        move.b  %d4,%d1
        addi.b  #'1',%d1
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
        divu.w  #10,%d2                 | rem:quot
        move.w  %d2,%d1
        addi.b  #'0',%d1
        move.b  %d1,(%a0)+
        clr.w   %d2
        swap    %d2
        move.w  %d2,%d1
        addi.b  #'0',%d1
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
        movem.l (%sp)+,%d2-%d4/%a0-%a1
        rts

        .bss
        .align 2
tp_prob_w:
        .space  16
tp_base:
        .space  8
        .align 2
tp_rng:
        .space  4
tp_toast:
        .space  16
