# SPOS dens audible-body asymmetric USB Open (MOP-282)

Keep-safe Undo USB after [mop281](dens-refixture-tip-mop281-2026-11-26.md)
audible-body fixture tip. Europe/London · 26 November 2026. Tracker
**MOP-282**. Twin `cdfb0c2755afedfd…` (mop267+ latch). **No Accept. No
dens Proven invent. No upstream first-release.**

## Verdict

| Question | Answer |
| --- | --- |
| USB dens | **Done** — Open (fixture) |
| densA / densB / densC | **null / null / null** (dens skipped — audible-body hard gate failed) |
| Audible-body preflight (OFF + remapped S0) | **FAIL** — densS0=0; peakS0 ≈ noise (~6e-7–8e-7) |
| Empty-end preflight | **Rejected** as mop271 **class B false empty-end** (densS0 not audible) |
| STOPPED `sp_ui_shown` stick 0 then 15 | **PASS** (optional confirm) |
| dens Proven | **No** |
| Latch-only (mop271) | **Stands** |
| Accept / catalog invent | **none** |
| Leave | Undo `[]`; **ASK JON power-cycle** |
| Twin | `cdfb0c2755afedfd…` still on RAM at leave |

## dens numbers (honest)

| Leg | Value | Note |
| --- | --- | --- |
| densA | **null** | dens A/B/C not run |
| densB | **null** | hard-gate stopped before dens |
| densC | **null** | not invent 0/0/0 dens-null after verified empty |

Contrast mop271: that session reported dens **0/0/0** after a **false**
empty-end (densS0=0 accepted as ok). mop282 hard-gate forbids that class.

## Session

1. tip24 Keep `eb6679620d0c9ed7…` inv 25 confirmed.
2. RAM-boot tip twin `cdfb0c27…`; stage tip dual (Play Modes + Seq Pos
   sha `091d58558a…` / 1312 B).
3. mop281 fixture: STATIC oneshot (`key gabout`) + FUNC+PLAY clear +
   TRIG1-only; empty steps 2–16; pin `sp_len=16` on STOPPED toast.
4. STOPPED `sp_ui_shown` stick **0 then 15 PASS** (len=16).
5. Audible-body hard gate under address OFF and remapped S0: **fail**
   (all judged buses near noise). Empty-end **rejected** (false
   empty-end forbidden). dens A/B/C **skipped**.
6. Follow-up live TRIG1 / FLEX+AMP probes on same twin: USB capture
   still ~noise on MAIN/T1/HOT (allMax ~6e-5); frames still advancing
   (`frames` ~1.16e6). Fixture/body/capture class — **not** dens PASS
   invent and **not** remapper miss (latch PASS same session).
7. Undo inventory `[]`. Twin left on RAM. **ASK JON PC.**

## Gates

| Gate | Result |
| --- | --- |
| tip wire JMP / tip package | true / matched |
| inventory dual mid-trial | true |
| stick bind / len=16 / step 0 then 15 | true |
| `sp_ui_shown` stick | **PASS** |
| audibleBodyPreflight | **false** |
| emptyEndPreflight | **false** (falseEmptyEnd) |
| densOk | false (skipped) |
| densProven | **false** |

## Honesty

- dens playhead **not** Proven — do **not** invent dens PASS.
- mop271 latch-only stamp **stands**.
- Open (fixture) means re-engineer audible TRIG1 body / capture path;
  dens reopen not owed until densS0/peakS0 clear the hard gate.
- Stock PLAYHEAD / `0x800065b5` still march by design — not a dens metric.
- Next tip: [mop283](dens-loud-proof-tip-mop283-2026-11-26.md)
  loud-proof → sparsify (mop269-class Flex peak gate before clear).

## Artifacts

- Private: `Projects/modwerk-builds/mop282-spos-audible-dens-usb/`
- Store media: `media/mop282-spos-audible-dens-usb/` (`summary.json`,
  `dens-log.json`, WAVs, PNGs, `99-leave.json`, probes)
