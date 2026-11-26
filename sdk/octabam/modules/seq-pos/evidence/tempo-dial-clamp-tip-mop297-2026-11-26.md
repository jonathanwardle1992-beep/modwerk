# SPOS TEMPO dial clamp + reverse remapper tip dig (MOP-297)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-297**.
Consumes USB [#263](https://github.com/jonathanwardle1992-beep/modwerk/pull/263)
/ [mop296](usb-tempo-dial-clamp-pass-mop296-2026-11-26.md) dial-clamp A/B
and [mop295](usb-reverse-tempo-open-mop295-2026-11-26.md) reverse **Open**.
Prefer SPOS/TEMPO. **No USB this tip. No Accept. No Proven invent. No
upstream.**

## Verdict

| Question | Answer |
| --- | --- |
| Why dial-max **38** with dest **39** present? | mop122 ABI: count = **30 + N**; dial = `0 .. count−1` contiguous — not “skip to catalog index” |
| mop295 Play Modes dual (no PROB) | unique **9** → count **39** → dial-max **38** → TEMPO unreachable |
| mop296 stage B (+PROB; no Play Modes) | unique **10** → count **40** → dial-max **39** → TEMPO reached; isolation **PASS** |
| Play Modes + Trig Prob | verify **refusal 3** — tip dual cannot fill index **30** |
| Reverse remapper tip | **Clean** — `sp_map` is monotonic high→step; no invert branch; reverse remains **Open** (LFO drive / fixture) |
| Ratchet / reverse / dens Proven | **No** — dial-clamp PASS ≠ overall Proven |
| Accept / USB this tip | **none** / **none** |

## 1. Dial clamp tip (align mop296 / #263)

Base contract (`ot_lfo_pmtr_dest` / [MOP-122](../../../drafts/swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md)):

> Published SETUP count is **30 + number of unique contributed indexes**.

| Set | Unique indexes | count | dial-max | TEMPO (39) |
| --- | ---: | ---: | ---: | --- |
| A — Play Modes dual + RST…TSTR + Tempo; **no PROB** | **9** (31…39; gap at 30) | **39** | **38** | present, **unreachable** |
| B — Trig Prob + RST…TSTR + SPOS + Tempo; **no Play Modes** | **10** (30…39) | **40** | **39** | **reached** |

Honesty carried from USB mop296:

- Stage A explains mop295’s dial-max **38** with dest **39** in the LFO
  row — not a Tempo contribute miss.
- Stage B reaches TEMPO and passes TEMPO/TSPD isolation (SPOS stable;
  bpmUnique **21**; scaleUnique **7**).
- Do **not** invent Play Modes+TEMPO dial-39 PASS — tip dual that keeps
  Play Modes **cannot** also load Trig Prob (refusal **3**, TRACK key;
  mop167 / mop296).
- Dial-clamp dig **PASS** ≠ peer ratchet Proven. dens **parked**.

## 2. Reverse remapper tip (clean)

Linked `sp_map` (`unit.s`): when `sp_en[t]`, take SPOS high byte
`0..127`, scale by `sp_len`, clamp to `len−1`. Mapping is **strictly
monotonic ascending** (0 → step 0, 127 → step len−1 under len 16). There
is **no** invert / reverse / direction bit in the remapper.

So reverse walk must come from the LFO driving `sp_pos_w` high **down**
over time (falling WAVE / negative DEP — mop286 protocol D). mop295 USB
saw words/shown move under reverse-aimed drive (highUnique **35**) but
meanEarly→meanLate stayed **forwardish** — still **Open**, not a missing
`sp_map` invert.

| Claim | Tip status |
| --- | --- |
| Remapper owns reverse direction | **No** — LFO owns the high-byte trajectory |
| Remapper bug explaining forwardish reverse | **Not indicated** — map is forward-only by design |
| Reverse Proven | **No** — leave Open; do not invent |

## What this tip does **not** claim

- USB re-run or new dial/reverse peeks.
- Reverse / ratchet / dens Proven.
- That Play Modes dual can dial TEMPO without filling index 30.
- Accept / catalog / upstream merge.

## Cross links

- USB dial clamp: [`usb-tempo-dial-clamp-pass-mop296-2026-11-26.md`](usb-tempo-dial-clamp-pass-mop296-2026-11-26.md) / [#263](https://github.com/jonathanwardle1992-beep/modwerk/pull/263)
- USB reverse Open: [`usb-reverse-tempo-open-mop295-2026-11-26.md`](usb-reverse-tempo-open-mop295-2026-11-26.md)
- ABI: [`dial-max-diagnosis-mop122`](../../../drafts/swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md)
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Reverse path tip: [`reverse-invert-remapper-tip-mop299-2026-11-26.md`](reverse-invert-remapper-tip-mop299-2026-11-26.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-tempo-dial-clamp-reverse-tip-mop-297)
