| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| SEQ RESET -- per-track sequencer playhead reset as LFO PMTR destination RST.
|
| Live state in DRAM (.bss):
|   sr_rst_w[8]   halfwords LFO writes (knob in bits 8-15, stock LFO store form)
|   sr_prev[8]    previous high bytes for rising-edge detect
|
| Rising edge of the high byte across THRESH (64) clears that track's stock
| step-in-pattern counter at 0x800064d0[t] (audio). Installing alone does
| nothing until an LFO targets PMTR=RST or FUNC+TRACK+YES fires a one-shot.
|
| Symbols the manifest detours (fill_guards.py stock SHA-256s):
|   sr_dest_audio  PMTR==31 -> a1 = &sr_rst_w[track]; PMTR==30 -> sink
|   sr_lfo_store   after LFO store: rising-edge -> sr_reset_track
|   sr_oneshot     FUNC+TRACK+YES clears the track step and toasts
|   sr_lfo_pmtr    USB contribute record for base table ot_lfo_pmtr_dest
|
| USB runtime.json contributes sr_lfo_pmtr. Count / formatter / SETUP beq are
| Count / formatter / SETUP beq / dest lea are base-owned after
| #21/#23/#25 — do not poke them. Base mw_lfo_pmtr_dest resolves
| contributed words.
| base-owned after #21/#23 — do not poke them from this package.
|
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w.

        .text
        .global sr_on_store, sr_lfo_store, sr_oneshot, sr_init
        .global sr_reset_track, sr_check_edge
        .global sr_rst_w, sr_prev, sr_sink, sr_lfo_pmtr

        .equ    VOICE_BASE,  0x80000110
        .equ    STEP_BASE,   0x800064d0
        .equ    SUB_BASE,    0x800064f0
        .equ    PROB_PMTR,   30
        .equ    RST_PMTR,    31
        .equ    THRESH,      64
        .equ    NOTIFY,      0x4005a2b8
        .equ    STORE_BACK,  0x4000d080

| ---- defaults ----------------------------------------------------------
sr_init:
        lea     sr_rst_w,%a0
        lea     sr_prev,%a1
        moveq   #7,%d0
1:      clr.w   (%a0)+
        clr.b   (%a1)+
        subq.l  #1,%d0
        bpl.s   1b
        rts

| ---- d0=track: clear step + sub-step (audio) ---------------------------
sr_reset_track:
        andi.l  #7,%d0
        lea     STEP_BASE,%a0
        clr.b   (%a0,%d0.l)
        lea     SUB_BASE,%a0
        clr.b   (%a0,%d0.l)
        rts

| ---- d0=track: rising edge on sr_rst_w high byte? Z clear = fired -----
sr_check_edge:
        lea     -16(%sp),%sp
        movem.l %d1-%d2/%a0-%a1,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d2
        lea     sr_rst_w,%a0
        move.w  (%a0,%d0.l*2),%d1
        lsr.l   #8,%d1
        andi.l  #0x7f,%d1
        lea     sr_prev,%a1
        move.b  (%a1,%d2.l),%d0
        andi.l  #0xff,%d0
        move.b  %d1,(%a1,%d2.l)
        cmpi.l  #THRESH,%d0
        bhs.s   .noedge
        cmpi.l  #THRESH,%d1
        blo.s   .noedge
        move.l  %d2,%d0
        bsr.w   sr_reset_track
        moveq   #1,%d0
        movem.l (%sp),%d1-%d2/%a0-%a1
        lea     16(%sp),%sp
        rts
.noedge:
        moveq   #0,%d0
        movem.l (%sp),%d1-%d2/%a0-%a1
        lea     16(%sp),%sp
        rts

| Dest lea 0x4000d042 is base-owned (mw_lfo_pmtr_dest); not a package site.
| (MOP-61 dropped sr_dest_audio.)


| ---- contribute after_store (C ABI: word pointer on stack; rts)
| Base already wrote *word. Rising edge on high byte -> clear step.
| Do not claim 0x4000d07a (MOP-72); fire/oneshot path stays separate.
sr_on_store:
        lea     -16(%sp),%sp
        movem.l %d0-%d1/%a0-%a1,(%sp)
        move.l  20(%sp),%a1             | word (4 frame + 16 saved)
        lea     sr_rst_w,%a0
        cmpa.l  %a0,%a1
        blo.s   .sr_done
        lea     16(%a0),%a0
        cmpa.l  %a0,%a1
        bhs.s   .sr_done
        lea     sr_rst_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        asr.l   #1,%d0
        andi.l  #7,%d0
        bsr.w   sr_check_edge
.sr_done:
        movem.l (%sp),%d0-%d1/%a0-%a1
        lea     16(%sp),%sp
        rts

| ---- legacy site-shaped helper (unused; store site is base-owned)
sr_lfo_store:
        move.w  %d0,(%a1)
        move.l  %a1,-(%sp)
        bsr.w   sr_on_store
        addq.l  #4,%sp
        jmp     (STORE_BACK).l

| ---- FUNC+TRACK+YES one-shot (callable; key path still unwired) --------
sr_oneshot:
        lea     -12(%sp),%sp
        movem.l %d1-%d2/%a0,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d2
        bsr.w   sr_reset_track
        lea     sr_prev,%a0
        moveq   #127,%d1
        move.b  %d1,(%a0,%d2.l)
        lea     sr_toast,%a0
        move.b  #'T',(%a0)+
        move.l  %d2,%d1
        addi.l  #'1',%d1
        move.b  %d1,(%a0)+
        move.b  #' ',(%a0)+
        move.b  #'R',(%a0)+
        move.b  #'S',(%a0)+
        move.b  #'T',(%a0)+
        clr.b   (%a0)
        pea     40
        pea     sr_toast
        jsr     (NOTIFY).l
        addq.l  #8,%sp
        movem.l (%sp),%d1-%d2/%a0
        lea     12(%sp),%sp
        rts

        .data
        .align 2
sr_lbl_rst:
        .asciz  "RST"
        .align 2
| struct modwerk_lfo_pmtr_dest { index, flags, label, words, after_store }
sr_lfo_pmtr:
        .word   RST_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   sr_lbl_rst
        .long   sr_rst_w
        .long   sr_on_store

        .bss
        .align 2
sr_rst_w:
        .space  16
sr_prev:
        .space  8
sr_sink:
        .space  2
sr_toast:
        .space  16
