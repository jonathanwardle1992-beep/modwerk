# Per-track `tp_trig` hit histogram — Undo probe plan (MOP-97, tip-only)

Host tip after #66 / MOP-94. **Docs only** — no twin boot, no Accept, no
lifecycle, no `sdk/catalog.json` force-list. Do **not** invent histogram
numbers or a WAV / USB peak delta here. This note is the executable recipe
for the next DESKTOP Undo twin so it does not re-derive MOP-88.

Later Keep-safe Undo protocol (consolidates this + stuck-sample + drop-preflight):
[`next-audible-fixture-mop111-2026-11-24.md`](next-audible-fixture-mop111-2026-11-24.md)
(MOP-111; queue lever #9 after MOP-100). Executable after-SPOS trial sheet:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md` MOP-134](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-9-undo-trial-prob-after-spos-tip-mop-134).
Leave mop98 twin alone.

## Why this probe

MOP-85 STATIC @00%: toast `T1 PROB 00%`, words T1=`0000`, aggregate
`deltaHits≈deltaKeeps`, **`deltaDrops=0`**.

MOP-88 tip diagnosis: that is **not** a `tp_roll` / toast bug. With live
prob `0`, any T1 entry at `tp_trig` (`0x40006844`) must take `.drop`.
Zero drops with T1=`0000` means **T1 never entered the site**; the hit
flood was non-T1 tracks still at `7f00`.

Aggregate `tp_hits` / `tp_keeps` / `tp_drops` cannot show which track
indexed the site. Need a **per-track hit histogram** from `%d1&7`.

FLEX contrast (MOP-74/75/78/80/87): same package family separates drops at
00% when T1 is FLEX/`RECORDING1` — T1 *does* enter `tp_trig` there.

## Package change (private tip-matched rebuild only)

Do **not** land this in catalog. Rebuild a private `.mwrm` on DESKTOP with
Elekloader + OS before the twin.

### State

Keep existing MOP-74 layout so prior peeks still work:

| Offset from `wordsPtr` | Symbol | Size |
| --- | --- | --- |
| +0 | `tp_prob_w[8]` | 8×`.short` |
| +16 | `tp_hits` | `.long` (aggregate) |
| +20 | `tp_keeps` | `.long` |
| +24 | `tp_drops` | `.long` |
| **+28** | **`tp_hits_t[8]`** | **8×`.long` (new)** |

Place `tp_hits_t` in `.data` immediately after `tp_drops`, before `tp_base`.
Export it beside the other globals. Zero it in `tp_init` (8 longs).

### `tp_trig` bump (before the roll)

At the top of `tp_trig`, after saving any scratch you need, **before**
`bsr.w tp_roll`:

1. Copy track: `move.l %d1,%d0` then `andi.l #7,%d0` (or use `%d1` masked).
2. `addq.l #1,tp_hits_t` indexed by that track (ColdFire: lea table +
   `addq.l #1,(%a0,%d0.l*4)` — avoid illegal immediate-to-indexed).
3. Keep the existing aggregate `addq.l #1,tp_hits` and the keep/drop bumps.

Do **not** change `tp_roll`, panel path, or sites. Do **not** claim
`0x4000d07a` / SPOS / peer store wires (siblings MOP-92 / MOP-96).

### USB peek

Mid-trial: read `wordsPtr+28` for 32 bytes → eight little-endian longs
`tp_hits_t[0..7]`. Also re-read +16/+20/+24 for aggregate deltas over the
same window. Record `wordsHex` (T1 must be `0000` for the 00% arm).

## Undo twin procedure (DESKTOP Keep-safe)

1. **Keep check** — tip inventory with Mute Modes + Screen Off; nothing
   missing. Warn Jon: twin without Screen Off softs UP+NO until Keep
   returns (MOP-76).
2. **Twin** — RAM `--dev` tip recipe (mop71 class). **No Accept.** No
   lifecycle.
3. **Install** — Undo-trial the histogram private package only (clear Mute
   Modes conflict on `0x40006844` the usual temporary way if needed;
   restore after).
4. **Confirm detour** — jmp at `0x40006844` → `tp_trig`.
5. **Arm T1 PROB 00%** — TRACK→FUNC→LEVEL; toast `T1 PROB 00%`; peek
   words T1=`0000`. Leave other tracks at 100% (`7f00`) so aggregate drops
   are attributable to T1 when T1 is on the site.
6. **STATIC histogram window** — SRC STATIC on T1 (mop85-class fixture OK
   for this counter-only pass). PLAY ~same length as prior takes (~3–8 s).
   Peek before/after → `Δtp_hits_t[0..7]`, `Δhits` / `Δkeeps` / `Δdrops`.
7. **FLEX histogram window** — same package, SRC FLEX on T1 (prefer a
   **short non-`RECORDING1`** assign if it sticks; if assign fails, still
   run histogram on FLEX/`RECORDING1` — counters do not need the audible
   fixture). PROB still 00%. Same PLAY length. Peek deltas again.
8. **Optional audible** — **only after** FLEX histogram shows
   `Δtp_hits_t[0] ≈ Δtp_drops` (and MOP-86 drop-preflight still separates).
   Prefer non-`RECORDING1` for WAV; follow MOP-91 stuck-sample protocol
   (`protocol-mop91-stuck-sample-2026-11-24.md`) for the SRC still check.
   Abort WAV if histogram or preflight fails. Null peak delta is a valid
   result — write it.
9. **Leave** — Undo → inventory `[]`. Leave unit for Keep restore /
   power-cycle if Screen Off softed. **No catalog pin.**

## Pass / fail expectations

| Fixture @ T1 PROB 00% | Expect |
| --- | --- |
| STATIC | `Δtp_hits_t[0] ≈ 0`; aggregate `Δhits` still large; `Δdrops ≈ 0` (MOP-85/88 class) |
| FLEX | `Δtp_hits_t[0] ≈ Δtp_drops` (other tracks @100%); aggregate hits large |

If STATIC shows `Δtp_hits_t[0] > 0` and still `Δdrops ≈ 0` with T1=`0000`,
re-check the bump (track index / roll order) — that would contradict MOP-88
math. If FLEX shows `Δtp_hits_t[0] ≈ 0` while aggregate drops rise, the
drops are non-T1 — re-check words / arm.

## What does **not** count

- Aggregate counters alone (already MOP-74+).
- Toast / words alone as T1 site proof (MOP-88).
- Emulator-only histogram.
- Catalog pin / elemod / Accept / lifecycle.
- Another FLEX/`RECORDING1` WAV without histogram + drop-preflight.
- Editing SPOS or peer `after_store` / store-wire scan (MOP-92 / MOP-96).

## Cross links

- Diagnosis: `static-drop-mop88-2026-11-24.md` (#63)
- STATIC miss: `usb-audible-mop85-2026-11-24.md`
- FLEX drop-preflight: `usb-audible-mop87-2026-11-24.md` + `catalog-gate-mop86-2026-11-24.md`
- Stuck non-`RECORDING1` audible protocol: `protocol-mop91-stuck-sample-2026-11-24.md`
- Catalog ceiling: `catalog-gate-mop90-2026-11-24.md`
- Soft UP+NO: MOP-76 / `docs/OCTATRACK_HARDWARE_TRAPS.md`
- Store: Project `internal/mop97-tp-trig-histogram-plan.md`
- Out of scope: SPOS (MOP-92); peer store-wire scan (MOP-96)
