| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRACK PHASE OFFSET -- per-track sequencer phase offset as LFO PMTR PHAS.
|
| Live state in DRAM (.bss):
|   poff_w[8]  halfwords LFO writes (knob in bits 8-15, stock LFO store form)
|   po_base[8] panel bases 0..127 (default 64 = centre = 0 offset)
|
| Signed offset = (high byte of poff_w[t]) - 64, range -64..+63.
| Units are provisional sub-step ticks (playmodes INVESTIGATION scale table);
| final musical scale is confirmed with fill_guards / hardware.
|
| Symbols the manifest detours (once fill_guards.py has stock SHA-256s):
|   po_dest_audio  PMTR==36 -> a1 = &poff_w[track]; else stock lea
|   po_fire        after stock schedules a fire time, add the signed offset
|   po_level       FUNC+TRACK+A edits po_base / poff_w and toasts
|
| Site plan: INVESTIGATION.md. Addresses from octabam LFO.md and
| playmodes/INVESTIGATION.md (OS 1.40C). Conflicts with trig-prob on the
| audio LFO destination lea and PMTR count poke until a base-owned
| PMTR-extend event exists.

| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w,
| no addi.b, no immediate-to-indexed memory, no >±32K An displacement.
| Archive only — linked production unit is unit.s (lea-free contribute).

        .text
        .global po_dest_audio, po_fire, po_level, po_init, po_signed
        .global poff_w, po_base

        .equ    VOICE_BASE,  0x80000110
        .equ    PHAS_PMTR,   36
        .equ    NOTIFY,      0x4005a2b8
        .equ    FIRE_TIME,   0x80001904

| ---- defaults: centre = 0 offset --------------------------------------
po_init:
        lea     po_base,%a0
        lea     poff_w,%a1
        moveq   #7,%d0
1:      move.b  #64,(%a0)+
        move.w  #0x4000,(%a1)+
        subq.l  #1,%d0
        bpl.s   1b
        rts

| ---- d0=track -> d0 = signed offset -64..+63 --------------------------
po_signed:
        andi.l  #7,%d0
        lea     poff_w,%a0
        move.w  (%a0,%d0.l*2),%d0
        lsr.l   #8,%d0
        andi.l  #0x7f,%d0
        subi.l  #64,%d0
        rts

| ---- LFO dest lea replacement (audio engine) --------------------------
| Stock at 0x4000d042: lea + cmpi.w #0x7f00,d0. Hardware needs pad_to=8
| rejoin at 0x4000d04a (see linked unit.s). This full draft still uses the
| 4-byte sketch; do not USB-load it as-is.
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
po_dest_audio:
        cmpi.l  #PHAS_PMTR,%d4
        bne.s   .stock_lea
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     poff_w,%a1
        lea     (%a1,%d0.l*2),%a1
        cmpi.w  #0x7f00,%d0
        jmp     (0x4000d04a).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        cmpi.w  #0x7f00,%d0
        jmp     (0x4000d04a).l

| ---- fire-time bias ---------------------------------------------------
| Wired after stock writes 0x80001904[t] (playmodes step handler path).
| d0 = track 0..7 on entry (confirm with fill_guards). Adds signed offset
| ticks to the scheduled fire time long. Provisional rejoin filled later.
po_fire:
        lea     -12(%sp),%sp
        movem.l %d0-%d1/%a0,(%sp)
        move.l  %d0,%d1
        andi.l  #7,%d1
        move.l  %d1,%d0
        bsr.w   po_signed
        lea     FIRE_TIME,%a0
        add.l   %d0,(%a0,%d1.l*4)
        movem.l (%sp),%d0-%d1/%a0
        lea     12(%sp),%sp
        jmp     (0x4009d1ee).l          | provisional; confirm displace length

| ---- FUNC+TRACK+A -----------------------------------------------------
| d0 = track 0..7, d1 = signed encoder delta.
po_level:
        lea     -20(%sp),%sp
        movem.l %d2-%d4/%a0-%a1,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d4
        lea     po_base,%a0
        move.b  (%a0,%d0.l),%d2
        andi.l  #0xff,%d2
        add.l   %d1,%d2
        bpl.s   1f
        moveq   #0,%d2
1:      cmpi.l  #127,%d2
        bls.s   2f
        moveq   #127,%d2
2:      move.b  %d2,(%a0,%d0.l)
        lea     poff_w,%a1
        move.l  %d2,%d3
        lsl.l   #8,%d3
        move.w  %d3,(%a1,%d0.l*2)
        | signed display = value - 64
        move.l  %d2,%d3
        subi.l  #64,%d3
        lea     po_toast,%a0
        move.b  #'T',(%a0)+
        move.b  %d4,%d1
        addi.l  #'1',%d1
        move.b  %d1,(%a0)+
        move.b  #' ',(%a0)+
        move.b  #'P',(%a0)+
        move.b  #'H',(%a0)+
        move.b  #'A',(%a0)+
        move.b  #'S',(%a0)+
        move.b  #' ',(%a0)+
        tst.l   %d3
        bpl.s   .pos
        move.b  #'-',(%a0)+
        neg.l   %d3
        bra.s   .digits
.pos:   move.b  #'+',(%a0)+
.digits:
        cmpi.l  #10,%d3
        bhs.s   .tens
        move.b  #'0',(%a0)+
        move.b  %d3,%d1
        addi.l  #'0',%d1
        move.b  %d1,(%a0)+
        bra.s   .done
.tens:  move.l  %d3,%d2
        divu.w  #10,%d2
        move.w  %d2,%d1
        addi.l  #'0',%d1
        move.b  %d1,(%a0)+
        clr.w   %d2
        swap    %d2
        move.w  %d2,%d1
        addi.l  #'0',%d1
        move.b  %d1,(%a0)+
.done:  clr.b   (%a0)
        pea     40
        pea     po_toast
        jsr     (NOTIFY).l
        addq.l  #8,%sp
        movem.l (%sp),%d2-%d4/%a0-%a1
        lea     20(%sp),%sp
        rts

        .bss
        .align 2
poff_w:
        .space  16
po_base:
        .space  8
        .align 2
po_toast:
        .space  16
