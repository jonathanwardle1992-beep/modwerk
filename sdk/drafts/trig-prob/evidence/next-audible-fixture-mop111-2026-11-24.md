# Next audible fixture plan — PROB Keep-safe Undo (MOP-111, tip-only)

Host tip after #73 / MOP-100 and #82 / MOP-107. **Docs only** — no twin
boot, no Accept, no lifecycle, no `sdk/catalog.json` force-list. Do **not**
invent a WAV / USB peak or fire-gate delta here. Cite mop98 stick-abort
honesty ([usb-audible-mop98](usb-audible-mop98-2026-11-24.md)); do **not**
re-run that twin slot. Do **not** rewrite MOP-91 / MOP-97 recipes — this
note **consolidates** them into one executable fixture (MOP-143 strengthens
abort honesty on the MOP-134 trial sheet).

## Why this note

MOP-74/75/78/80/87 proved FLEX `tp_drops` 00%/100% under Undo; MOP-87
preflight passed (+14239→0) then WAV peaks stayed identical on
FLEX/`RECORDING1` (non-recorder assign did not stick). MOP-85 STATIC toast
without drops; MOP-88 closed that as **T1 never entered `tp_trig`**.
Catalog gates MOP-81 / MOP-86 / MOP-90 stay closed: **toast + drops are not
an audible claim**.

MOP-100 places **PROB as lever #9** (last) in the ordered Keep-safe Undo
audible queue, linking:

- [MOP-97 / #69 histogram](tp-trig-histogram-plan-mop97-2026-11-24.md)
- [MOP-91 / #67 stuck-sample](protocol-mop91-stuck-sample-2026-11-24.md)
  → [mop98 / #92 stick abort](usb-audible-mop98-2026-11-24.md) (STATIC stuck
  `key gabout`; FLEX select reset to `RECORDING1` — drop/WAV skipped)
- Drop-preflight (MOP-86 gate / MOP-87 FLEX proof)

This note is the concrete first-audible protocol for that lever — one
ordered Keep-safe path that runs histogram → stuck SRC → drop-preflight →
WAV — ready for a later USB worker when Keep restores.

## Ordered queue context

Shared queue (do not reorder this tip):
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).

Catalog ceilings (still closed):

- [`catalog-gate-mop81-2026-11-24.md`](catalog-gate-mop81-2026-11-24.md)
- [`catalog-gate-mop86-2026-11-24.md`](catalog-gate-mop86-2026-11-24.md)
- [`catalog-gate-mop90-2026-11-24.md`](catalog-gate-mop90-2026-11-24.md)

Lineage (link only — already on main; do not re-author):

- Stuck-sample: [`protocol-mop91-stuck-sample-2026-11-24.md`](protocol-mop91-stuck-sample-2026-11-24.md) (#67)
- Histogram: [`tp-trig-histogram-plan-mop97-2026-11-24.md`](tp-trig-histogram-plan-mop97-2026-11-24.md) (#69)
- STATIC site-miss: [`static-drop-mop88-2026-11-24.md`](static-drop-mop88-2026-11-24.md)
- FLEX drop proof (not audible): [`usb-audible-mop87-2026-11-24.md`](usb-audible-mop87-2026-11-24.md)

Peer tip style (TSTR lever #5):
[`time-stretch` MOP-107 fixture](../../time-stretch/evidence/next-audible-fixture-mop107-2026-11-24.md).

## Keep-safe Undo envelope (every PROB audible session)

Run **one** lever per twin session. Prefer TRIG PROB alone (or a tip-matched
MWMS that still leaves PROB as the only exercised destination). Alone dest
**30** matches alone dial-max **30** (peers 32–38 still need coexist —
[MOP-122](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md)).
Executable after-SPOS sheet:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-9-undo-trial-prob-after-spos-tip-mop-134`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-9-undo-trial-prob-after-spos-tip-mop-134).

1. **Confirm Keep before twin:** Identify base is Keep (not a twin digest),
   inventory **24**, Screen Off + Mute Modes present, nothing missing.
   Prefer Keep base starting `eb667962` when that tip24 set is current.
2. RAM `--dev` Undo twin of the tip-matched private `trig-prob` package
   (histogram-capable rebuild if peeks need `tp_hits_t` — see MOP-97) only.
3. **Never** Accept / lifecycle / `device lifecycle` on the twin
   (accidental Accept wiped Keep — MOP-67, MOP-74).
4. Complete peeks + captures (below), then Undo → inventory `[]`.
5. **ASK JON power-cycle** before the next twin **or** before judging Keep
   soft — restore tip24 Screen Off / Mute Modes first.

**Twin trap (MOP-76):** a RAM twin without Screen Off makes `UP+NO` look
soft until Keep returns. Soft chord on twin is expected residue, not a
Keep / Mute Modes clash. See
[`docs/OCTATRACK_HARDWARE_TRAPS.md`](../../../../docs/OCTATRACK_HARDWARE_TRAPS.md).

**mop98 abort honesty (MOP-143):** [#92](https://github.com/jonathanwardle1992-beep/modwerk/pull/92)
already ran Keep-safe Undo — STATIC assign stuck `key gabout`, then FLEX
machine select reset SRC to `RECORDING1` → stick abort (no drop-preflight,
no WAV). Cite that result; do **not** re-boot the mop98 twin. Next PROB USB
assigns **while already on FLEX** and aborts honestly if SRC still shows
`RECORDING1`. Stick abort → Undo → ASK JON PC.

## Preflight peeks (must pass before any energy claim)

On tip-matched private package, RAM `--dev` Undo twin (never lifecycle).
Counters / histogram / stuck SRC prove site traffic and fixture honesty —
**not** audible proof.

| Check | Site / counter | Pass rule |
| --- | --- | --- |
| Keep preflight | Identify + inventory | Keep base; **24**; Screen Off + Mute Modes; nothing missing |
| Contribute index | SETUP PMTR | Hits **30** (`PROB` glyph); alone dial-max 30 is OK ([MOP-134 trial](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-9-undo-trial-prob-after-spos-tip-mop-134)) |
| Trig detour | `0x40006844` | jmp → `tp_trig` (Mute Modes conflict cleared for trial as usual) |
| Toast / words | TRACK→FUNC→LEVEL | `T1 PROB 00%` → words T1 `0000`; `100%` → `7f00` |
| Aggregate counters | `wordsPtr+16/+20/+24` | FLEX-class: 00% `Δdrops ≫ 0` (target >100) + `Δhits > 0`; 100% `Δdrops === 0` (MOP-86/87) |
| Histogram (MOP-97) | `wordsPtr+28` → `tp_hits_t[8]` | STATIC @00%: `Δtp_hits_t[0] ≈ 0`; FLEX @00%: `Δtp_hits_t[0] ≈ Δtp_drops` (other tracks @100%) |
| Stuck sample (MOP-91 / mop98) | SRC still after YES | FLEX name **must not** be `RECORDING1`; assign while already on FLEX (STATIC→FLEX resets — mop98); stick fail → abort drop/WAV |
| Playback params | SRC SETUP | RTRG/RTIM floor, LOOP OFF, short LEN, sparse trigs (MOP-81/91) |
| Screen Off | warn Jon | twin without Screen Off softs UP+NO until Keep returns (MOP-76) |

If **any** preflight fails, stop — do not compare WAVs or claim fire-gate
energy. Histogram-only windows may still run on FLEX/`RECORDING1` for
counter diagnosis (MOP-97 §7); **WAV requires** stuck non-`RECORDING1` +
FLEX histogram pass + drop-preflight.

Optional dbg (twin-diagnostic only): leave other tracks at 100% (`7f00`) so
aggregate drops are attributable to T1 when T1 is on the site.

## Candidate fixture (when twin is allowed)

Prefer a **trig-gated one-shot** where PROB 00% vs 100% is heard as missing
vs present hits — not continuous FLEX/`RECORDING1` sustain (mop75–87 class)
and not a STATIC toast-only arm (mop85/88).

Ordered executable steps (consolidates #67 / #69 / drop-preflight):

1. Keep-safe inventory check; tip-matched `trig-prob` package only (or MWMS
   that still leaves PROB as the exercised lever). Clear Mute Modes on
   `0x40006844` temporarily if needed; restore after Undo.
2. **Histogram window A (STATIC @00%)** — optional counter diagnosis: SRC
   STATIC on T1; PROB 00%; PLAY matched length; peek `tp_hits_t` +
   aggregate. Expect T1≈0 (MOP-88/97). Do **not** WAV here.
3. **Histogram window B (FLEX @00%)** — SRC FLEX on T1; PROB 00%; same
   length. Expect `Δtp_hits_t[0] ≈ Δtp_drops`. Prefer starting the stuck
   assign now so the same machine carries into WAV.
4. **Stuck-sample gate** — already on **FLEX**, browser YES a short
   **non-`RECORDING1`** one-shot; re-open SRC still — name must stick. Do
   **not** assign under STATIC then switch to FLEX (mop98 reset). If still
   `RECORDING1`, **stick abort**: record stills; skip drop-preflight + WAV.
5. **Drop-preflight on the stuck fixture** — 00% vs 100% on the same
   assign: `Δdrops` separates as in the preflight table. Abort WAV if not.
6. **WAV A/B** — only after steps 3–5 pass. Capture under matched PLAY
   length / LEVEL / tempo / track speed:
   - USB MAIN (and T1 channels if available)
   - Still frames: toast 00%/100%, SRC name, LOOP/RTRG/RTIM, words hex
7. Record peak / onset tables honestly for:
   - **A** PROB 00% (toast `T1 PROB 00%`, words `0000`)
   - **B** PROB 100% (toast `T1 PROB 100%`, words `7f00`)
8. A null or near-null audible delta is a **valid** result — write it; do
   not invent movement. Toast / drops / histogram already proven do **not**
   substitute.
9. Undo → `[]`. Leave unit for Keep restore (power-cycle if twin softed
   Screen Off).

### WAV compare plan (honest)

| Pair | Intent | Claim rule |
| --- | --- | --- |
| A vs B (same stuck sample, matched length) | Hear / measure hit presence when PROB moves 00%↔100% | Only after histogram + stuck SRC + drop-preflight pass |
| Module twin vs stock (no trig-prob) | Same pattern; confirm module path, not panel alone | Separate Undo sessions; never Accept |
| Peak-only MAIN | Useful sanity, **not** enough alone | Fire-gate energy must be stated honestly; null peaks OK |

Do **not** relabel aggregate `tp_drops`, STATIC toast, FLEX/`RECORDING1`
identical peaks (mop75–87), or SWING/PHAS/SPOS peeks as audible PROB
energy.

## What does **not** count

- Toast / words alone (already MOP-59+).
- Aggregate or FLEX `tp_drops` alone (already MOP-74/87 — not audible).
- Histogram peeks alone (MOP-97 recipe — counter diagnosis).
- Stuck SRC still alone without drop-preflight + WAV.
- Another FLEX/`RECORDING1` peak pass without stuck assign (MOP-90/91).
- Emulator-only fire-gate audio.
- Catalog pin / elemod / Accept / lifecycle.
- Forcing `sdk/catalog.json` (MOP-81/86/90 still closed).
- Re-running the mop98 twin slot, or rewriting other audible-prep sibling
  tips, in this pass (cite mop98 abort; leave siblings alone).

## Cross links

- Queue: MOP-100 audible USB queue (PROB lever #9)
- Catalog ceilings: `catalog-gate-mop81-…` / `mop86-…` / `mop90-…`
- Histogram recipe: `tp-trig-histogram-plan-mop97-2026-11-24.md` (#69)
- Stuck-sample protocol: `protocol-mop91-stuck-sample-2026-11-24.md` (#67)
- Stick-abort honesty: `usb-audible-mop98-2026-11-24.md` (#92)
- STATIC diagnosis: `static-drop-mop88-2026-11-24.md`
- FLEX drop (not audible): `usb-audible-mop87-2026-11-24.md`
- Soft UP+NO: MOP-76 / `docs/OCTATRACK_HARDWARE_TRAPS.md`
- Peer fixture style: `time-stretch` MOP-107 next-audible plan
- Executable trial: hub MOP-134 (**MOP-143** strengthen)
- Out of scope this tip: re-running mop98 twin; sibling draft tips
