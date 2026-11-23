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
| base-owned after #21/#23 — do not poke them from this package.
|
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w.

        .text
        .global sr_dest_audio, sr_lfo_store, sr_oneshot, sr_init
        .global sr_reset_track, sr_check_edge
        .global sr_rst_w, sr_prev, sr_sink, sr_lfo_pmtr

        .equ    VOICE_BASE,  0x80000110
        .equ    STEP_BASE,   0x800064d0
        .equ    SUB_BASE,    0x800064f0
        .equ    PROB_PMTR,   30
        .equ    RST_PMTR,    31
        .equ    THRESH,      64
        .equ    NOTIFY,      0x4005a2b8
        .equ    DEST_BACK,   0x4000d04a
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

| ---- LFO dest @ 0x4000d042 (lea + cmpi.w #0x7f00,d0; pad_to=8) --------
| Stock: lea (0,a0,d4.l*2),a1 ; cmpi.w #0x7f00,d0. Rejoin at 0x4000d04a.
| A 4-byte lea-only rejoin at 0x4000d046 reboots the unit (MOP-16); match
| Trig Prob's pad_to=8 and replay the displaced cmpi before jumping back.
sr_dest_audio:
        cmpi.l  #RST_PMTR,%d4
        beq.s   .rst_lea
        cmpi.l  #PROB_PMTR,%d4
        bne.s   .stock_lea
        lea     sr_sink,%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.rst_lea:
        move.l  %d0,-(%sp)
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     sr_rst_w,%a1
        lea     (%a1,%d0.l*2),%a1
        move.l  (%sp)+,%d0
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        cmpi.w  #0x7f00,%d0
        jmp     (DEST_BACK).l

| ---- after LFO store (displace 6 bytes at 0x4000d07a) ------------------
| Stock: move.w d0,(a1) + following 4 bytes. Rejoin at 0x4000d080.
sr_lfo_store:
        move.w  %d0,(%a1)
        lea     -12(%sp),%sp
        movem.l %d0-%d1/%a0,(%sp)
        lea     sr_rst_w,%a0
        cmpa.l  %a0,%a1
        blo.s   .done
        lea     16(%a0),%a0
        cmpa.l  %a0,%a1
        bhs.s   .done
        lea     sr_rst_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        asr.l   #1,%d0
        bsr.w   sr_check_edge
.done:  movem.l (%sp),%d0-%d1/%a0
        lea     12(%sp),%sp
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
| struct modwerk_lfo_pmtr_dest { uint16 index, flags; char *label; uint16 *words; }
sr_lfo_pmtr:
        .word   RST_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   sr_lbl_rst
        .long   sr_rst_w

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
