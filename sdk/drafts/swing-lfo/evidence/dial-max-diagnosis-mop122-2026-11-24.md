# Dial-max 30 vs dest 33 — why alone after_store OK but SWING unreachable (MOP-122)

Tip-docs only. **No twin / USB / Accept / lifecycle / catalog force-list.**
Diagnoses the MOP-121 honest peek miss
([`usb-audible-mop121-2026-11-24.md`](usb-audible-mop121-2026-11-24.md))
against the base `ot_lfo_pmtr_dest` ABI. USB confirmation already on main via
[#94](https://github.com/jonathanwardle1992-beep/modwerk/pull/94)
([`usb-dial-mop122-2026-11-24.md`](usb-dial-mop122-2026-11-24.md)): alone
dial-max **30** idle; coexist dial-max **38**, PMTR **33** + peeks move.
This note is the ABI/UI why — not a second probe.

## Verdict (one line)

Alone `swing-lfo` wires contribute `after_store` correctly, but the base
publishes SETUP count as **30 + N unique contributed indexes**, so one
module only extends the dial to **30** while SWING stays registered at
**33** — resolve never selects it.

## MOP-121 facts (point at evidence; do not re-run)

| Fact | Value |
| --- | --- |
| Package | alone private `8b0a0b1f…` / **704 B** |
| Twin | RAM `--dev` mop71 `5dc7059c…` |
| Keep before | `eb667962` tip24 + Screen Off + Mute Modes |
| `after_store` | non-NULL `0x40d230ba` (record wired) |
| Store site | base `4ef940ac7d4e` (`mw_lfo_pmtr_store`) |
| SETUP PMTR → 33 | **Failed** — dial max **30** |
| `sw_swing_w` / `tr+0x52` | **not** moved |
| Audible | **not** claimable |
| Accept / catalog | **none** |

Full trial: [`usb-audible-mop121-2026-11-24.md`](usb-audible-mop121-2026-11-24.md).
Project store: `internal/mop121-swing-undo-trial.md`.

## 1. ABI / UI table (`ot_lfo_pmtr_dest`)

Base owns count poke `0x400d38a8`, formatter jmp `0x4003bf64`, encoder beq
nop `0x4003923c`, dest lea `0x4000d042`, dest store `0x4000d07a` →
`mw_lfo_pmtr_store`. Documented contract
([`modwerk_events.h`](../../../../sdk/machines/octatrack/include/modwerk_events.h)
/ [`EVENTS.md`](../../../../sdk/machines/octatrack/EVENTS.md)):

> Published SETUP count is **30 + number of unique contributed indexes**
> (clamped to room).

| Inventory | Unique indexes | Published count | Dialable PMTR | Includes 33? |
| --- | ---: | ---: | --- | --- |
| Stock alone | 0 | 30 (`0x1e`) | 0..29 | No |
| Alone `swing-lfo` (index **33**) | 1 | 31 (`0x1f`) | 0..**30** | **No** |
| Nine-draft MWMS (30–38) | 9 | 39 (`0x27`) | 0..38 | **Yes** |

The dial is a contiguous index range `0 .. count-1`, not “skip to the
planned catalog index.” Extending by one peer only adds slot **30**.

## 2. LFO dest registration vs dial byte

`swing-lfo` contributes `struct modwerk_lfo_pmtr_dest` with **index = 33**
(`SWING` / `SWIN`). `mw_lfo_pmtr_resolve(pmtr, track)` matches that index
exactly.

| Mode | Dial lands | Record index | Resolve |
| --- | ---: | ---: | --- |
| Alone (MOP-67 / MOP-121) | **30** | **33** | **miss** — no words, no `after_store` call |
| Coexist MWMS (MOP-68 / MOP-71) | **33** | **33** | **hit** — words + `sw_on_store` |

MOP-69 already named this alone mismatch; MOP-121 re-confirmed it on the
first MOP-100 audible attempt. PROB alone works because its planned index
**is** 30 (dial max matches record).

## 3. Package inventory (why `after_store` still looks OK)

MOP-121’s non-NULL `after_store` proves the **contribute record** is present
in the twin inventory (ABI 2 hook → `sw_on_store`, 704 B package intact).
It does **not** prove the audio path called that hook under PLAY.

Chain when dial ≠ record:

1. SETUP clamps PMTR to dial-max **30**.
2. Engine resolve looks up index **30** → no contributor.
3. No write into `sw_swing_w[]` → `after_store` never runs → `tr+0x52` idle.

So alone package inventory / store ownership can be green while SWING
peeks fail. That is expected, not a broken `after_store` wire.

## 4. Next Keep-safe probe (audible WAV; USB already confirmed dial)

[#94](https://github.com/jonathanwardle1992-beep/modwerk/pull/94) /
[`usb-dial-mop122-2026-11-24.md`](usb-dial-mop122-2026-11-24.md) already
proved coexist dial-max **38** / PMTR **33** with moving peeks. Do **not**
re-run another alone dial-max pass.

1. Prefer tip-matched **coexist MWMS** for the next audible WAV session
   (mop103 / mop120 peeks already pass under coexist).
2. Alternate: alone rebuild that grows published count past 30 **and**
   still resolves planned index 33 (today’s lea-free contribute count
   formula does not; do not force-list a fake alone sink without owner
   review).
3. WAV only after peeks pass. A null audible delta is valid.
4. Undo → `[]`. **Never** Accept / lifecycle. Catalog stays **SHUT**
   (MOP-84 / MOP-113). ASK JON power-cycle after twin (MOP-76).

Executable sheet:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#first-lever-undo-trial-swing-after-keep-mop-120`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#first-lever-undo-trial-swing-after-keep-mop-120).

## What this tip does **not** do

- No USB twin, Accept, lifecycle, or `sdk/catalog.json` force-list.
- No audible energy claim; no rewrite of MOP-121 WAV as proof.
- No private count/formatter poke revival; base table stays owner.
- No race with the local Keep / USB worker.

## Cross links

- MOP-122 USB confirm: [`usb-dial-mop122-2026-11-24.md`](usb-dial-mop122-2026-11-24.md) (#94)
- MOP-121 trial: [`usb-audible-mop121-2026-11-24.md`](usb-audible-mop121-2026-11-24.md)
- MOP-71 coexist publish: [`usb-publish-mop71-2026-11-24.md`](usb-publish-mop71-2026-11-24.md)
- MOP-67 alone dial 30: [`usb-undo-mop67-2026-11-23.md`](usb-undo-mop67-2026-11-23.md)
- MOP-69 resolve miss: [`usb-behavioural-mop69-2026-11-24.md`](usb-behavioural-mop69-2026-11-24.md)
- Fixture warn: [`next-audible-fixture-mop103-2026-11-24.md`](next-audible-fixture-mop103-2026-11-24.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md)
- Traps: [`docs/OCTATRACK_HARDWARE_TRAPS.md`](../../../../docs/OCTATRACK_HARDWARE_TRAPS.md) (alone dial-max 30)
