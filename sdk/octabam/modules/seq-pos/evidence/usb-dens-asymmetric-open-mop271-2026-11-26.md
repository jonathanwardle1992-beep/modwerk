# SPOS dens asymmetric silent-end USB — Open → latch-only (MOP-271)

Host: DESKTOP-JH92J0W · Europe/London · 26 November 2026  
Tracker: **MOP-271**. Keep-safe Undo dens with mop270 TRIG1-only silent-end
fixture after TEMPO/SPOS `device:price` (cpuPrice 0).  
**No Accept. No lifecycle. No dens PASS invent.**

## Verdict

| Gate | Result |
| --- | --- |
| tip twin | **`cdfb0c2755afedfd…`** RAM (Undo-only; tipMatchedPackage) |
| tip UI wire `0x4009b2b0` | **Loaded** — `4ef940ac791e` (jmp) |
| mop267/268 seq-pos package | **`091d58558a…`**; Play Modes dual |
| Fixture | FUNC+PLAY clear; **TRIG1 only**; steps 2–16 empty |
| Empty-end preflight | **ok** — densS0=0 densS15=0; peaks ~noise; nearSilent |
| STOPPED `sp_ui_shown[0]` stick | **PASS** — mode **0** then **15** (share 1) |
| dens A/B/C (PLAY) | **Null** — densA=densB=densC=**0** (densNull) |
| densB ≥ 3× densA | **false** |
| densB ≥ 3× densC | true (both 0; densOk still **false**) |
| Latch-only ratchet fallback | **Stamped** |
| Peer LFO ratchet tip dig | **Unblocked** via latch-only (not dens Proven) |
| Accept / catalog invent | **none** |
| Leave | Undo **`[]`**; **ASK JON power-cycle** |

**Honest class: Open → dens cannot isolate.** Verified empty ends under
mop270 asymmetric fixture; onset dens still null (A≈B≈C=0). Remapper
remains Proven on UI latch (`sp_ui_shown` / toast) + audio arm/words.
Peer LFO ratchet/reverse/stage tip dig gates on **latch/toast + peer LFO
plan**, not dens A/B. Stock PLAYHEAD / `0x800065b5` still marches by
design — not a PASS metric. dens playhead motion is **not** Proven.

## What ran

1. After tip24 Keep + TEMPO/SPOS Undo-only `device:price --write`
   (cpuPrice **0**), bridge restart on `47811`.
2. Twin already `cdfb0c27…` on RAM; dens via `Bench('47811')` (no serve).
3. Asymmetric fixture: clear pattern → TRIG1 only; empty-end preflight;
   STOPPED stick toast 0/127 + `sp_ui_shown`; PLAY dens A/B/C.
4. Fixture stamped latch-only fallback; Undo → `[]`. ASK JON PC.

## Exact peeks (STOPPED stick)

| State | highT1 | en | len | expectedStep | `sp_ui_shown[0]` mode | share | unique |
| --- | --- | --- | --- | --- | --- | --- | --- |
| B dest 0 | **0** | 1 | 16 | **0** | **0** | 1 | 1 |
| C dest 127 | **127** | 1 | 16 | **15** | **15** | 1 | 1 |

## Empty-end preflight

| Field | Value |
| --- | --- |
| densS0 / densS15 | **0** / **0** |
| peakS0 / peakS15 | ~3.6e-7 / ~3.6e-7 |
| nearSilent / densMuchLess | true / true |
| Fixture ok | **true** |

## Density (PLAY)

| Pair | densA | densB | densRatio | denser |
| --- | --- | --- | --- | --- |
| B vs A | 0 | 0 | null | false |
| C vs A | 0 | 0 | null | false |
| C vs B | 0 | 0 | null | false |

playheadUnique A/B/C = 12 (stock PLAYHEAD still marches — not a dens
metric). PLAY after stick may grow `sp_len` (mop268 trap); stick gate used
STOPPED samples only.

## Latch-only stamp (verbatim)

> Audible onset dens cannot prove the remapper for peer LFO ratchet.
> Remapper remains Proven on UI latch (`sp_ui_shown` / toast) + audio
> arm/words path. Peer LFO ratchet/reverse/stage gates on latch/toast +
> peer LFO plan, not dens A/B.

## Package / twin

| Field | Value |
| --- | --- |
| Twin | `cdfb0c2755afedfd…` |
| `seq-pos` sha | `091d58558a…` |
| `sp_ui_shown` | `0x40d28804` via `wordsPtr-0x28` |
| Undo leave | **`[]`** (twin base still on RAM) |

## Artifacts

Private: `Projects/modwerk-builds/mop271-spos-dens-fixture-usb/publish/`  
Store media: project `media/mop271-spos-dens-fixture-usb/`  
Store status: project `internal/mop271-spos-dens-usb-result.md`

## Leave / next

- dens USB complete for mop270 recipe — **Open** (null), latch-only
  stamped; dens may reopen only with a new separable audible fixture.
- Honesty tip [mop281](dens-refixture-tip-mop281-2026-11-26.md): this
  session’s empty-end “ok” was **false** (densS0=0; total silence class
  B). Latch-only **stands**; dens still **not** Proven — do **not**
  invent dens PASS.
- Peer TEMPO/TSPD → SPOS ratchet tip dig **landed** under latch-only →
  [`peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md`](peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md)
  (do **not** claim dens Proven or ratchet Proven).
- **ASK JON power-cycle.** No Accept. No catalog invent.

## Cross links

- Fixture tip: [`dens-ab-fixture-tip-mop270-2026-11-26.md`](dens-ab-fixture-tip-mop270-2026-11-26.md)
- Peer gates: [`peer-lfo-ratchet-tip-gates-mop275-2026-11-26.md`](peer-lfo-ratchet-tip-gates-mop275-2026-11-26.md)
- Prior dens Open: [`usb-dens-ab-reopen-open-mop269-2026-11-26.md`](usb-dens-ab-reopen-open-mop269-2026-11-26.md)
- Latch PASS: [`usb-ui-shown-peeks-pass-mop268-2026-11-26.md`](usb-ui-shown-peeks-pass-mop268-2026-11-26.md)
