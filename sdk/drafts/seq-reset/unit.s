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
| Symbols the manifest detours (once fill_guards.py has stock SHA-256s):
|   sr_dest_audio  PMTR==31 -> a1 = &sr_rst_w[track]; PMTR==30 -> sink
|   sr_lfo_store   after LFO store: rising-edge -> sr_reset_track
|   sr_oneshot     FUNC+TRACK+YES clears the track step and toasts
|
| PMTR allocation (sibling drafts): 30=PROB (trig-prob), 31=RST (this),
| 32+=Swing and later. Alone, count poke is 30->32; index 30 sinks so a
| missing PROB sibling cannot index past the stock voice record.
|
| Site plan: INVESTIGATION.md. Addresses from octabam LFO.md and
| playmodes/INVESTIGATION.md (OS 1.40C).

        .text
        .global sr_dest_audio, sr_lfo_store, sr_oneshot, sr_init
        .global sr_reset_track, sr_check_edge
        .global sr_rst_w, sr_prev, sr_sink

        .equ    VOICE_BASE,  0x80000110
        .equ    STEP_BASE,   0x800064d0
        .equ    SUB_BASE,    0x800064f0
        .equ    PROB_PMTR,   30
        .equ    RST_PMTR,    31
        .equ    THRESH,      64
        .equ    NOTIFY,      0x4005a2b8

| ---- defaults ----------------------------------------------------------
sr_init:
        lea     sr_rst_w,%a0
        lea     sr_prev,%a1
        moveq   #7,%d0
1:      clr.w   (%a0)+
        clr.b   (%a1)+
        dbra    %d0,1b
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
        movem.l %d1-%d2/%a0-%a1,-(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d2
        lea     sr_rst_w,%a0
        move.w  (%a0,%d0.l*2),%d1
        lsr.w   #8,%d1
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
        movem.l (%sp)+,%d1-%d2/%a0-%a1
        rts
.noedge:
        moveq   #0,%d0
        movem.l (%sp)+,%d1-%d2/%a0-%a1
        rts

| ---- LFO dest lea replacement (audio engine) ---------------------------
| Stock at 0x4000d042: lea (0,a0,d4.l*2),a1 then continues at 0x4000d046.
| d4 = PMTR, a5 = voice record, a0 = page-record base for d<12.
sr_dest_audio:
        cmpi.l  #RST_PMTR,%d4
        beq.s   .rst_lea
        cmpi.l  #PROB_PMTR,%d4
        bne.s   .stock_lea
        lea     sr_sink,%a1             | reserved for sibling PROB
        jmp     (0x4000d046).l
.rst_lea:
        move.l  %a5,%d0
        subi.l  #VOICE_BASE,%d0
        asr.l   #6,%d0
        andi.l  #7,%d0
        lea     sr_rst_w,%a1
        lea     (%a1,%d0.l*2),%a1
        jmp     (0x4000d046).l
.stock_lea:
        lea     (0,%a0,%d4.l*2),%a1
        jmp     (0x4000d046).l

| ---- after LFO store (provisional: displace movew at 0x4000d07a) -------
| Stock writes the modulated halfword to a1@. When a1 points into
| sr_rst_w[], run the rising-edge check for that track.
| Exact displace length / rejoin from fill_guards.py.
sr_lfo_store:
        move.w  %d0,(%a1)
        movem.l %d0-%d1/%a0,-(%sp)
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
.done:  movem.l (%sp)+,%d0-%d1/%a0
        jmp     (0x4000d07c).l          | provisional; confirm with OS

| ---- FUNC+TRACK+YES one-shot -------------------------------------------
| d0 = track 0..7
sr_oneshot:
        movem.l %d1-%d2/%a0,-(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d2
        bsr.w   sr_reset_track
        | force prev high so a simultaneous LFO mid-edge does not double
        lea     sr_prev,%a0
        move.b  #127,(%a0,%d2.l)
        lea     sr_toast,%a0
        move.b  #'T',(%a0)+
        move.b  %d2,%d1
        addi.b  #'1',%d1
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
        movem.l (%sp)+,%d1-%d2/%a0
        rts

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
