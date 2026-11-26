# SPOS TEMPO dial clamp A/B dig (MOP-296 / mop122 ABI)

Europe/London · 26 November 2026. Tracker **MOP-296**. Host
DESKTOP-JH92J0W. After [mop295](usb-reverse-tempo-open-mop295-2026-11-26.md)
TEMPO isolation **Open** (dial-max **38**; dest **39** in row,
unreachable). Keep tip24 → tip twin `cdfb0c2755afedfd…`. dens **parked**.
Reverse still **Open** — deferred (optional secondary; TEMPO dig did not
free reverse re-arm). Latch stands. **No Accept. No Proven invent. No
upstream.**

## Verdict

| Gate | Result |
| --- | --- |
| Keep tip24 → twin | OK (`eb667962…` → `cdfb0c2755afedfd…`) |
| Stage A clamp explain | **PASS** — mop295-shaped set (Play Modes + LFO peers + Tempo; **no PROB**) |
| Stage B dial reach | **PASS** — drop Play Modes, add Trig Prob → dial-max **39** / PMTR=TEMPO |
| Isolation TEMPO (B, dial 39) | **PASS** — SPOS highUnique **1** / shownUnique **1**; bpmUnique **21** |
| Isolation TSPD (B) | **PASS** — SPOS highUnique **1**; scaleUnique **7** |
| Dial-clamp dig overall | **PASS** (ABI explain + reach) |
| Peer ratchet / reverse Proven | **No** — reverse still Open; do **not** invent overall Proven |
| dens Proven / Accept | **No** (parked) / **none** |
| Leave | Undo `[]`; twin on RAM → **ASK JON PC** |

## Numbers (honest)

| Stage | uniqueContrib | countWord | dialMax | dest 39 | PMTR TEMPO | note |
| --- | ---: | ---: | ---: | --- | ---: | --- |
| **A** (Play Modes + RST…TSTR + Tempo; no PROB) | **9** | **39** (`0x27`) | **38** | present (`flags=1`) | **38** (clamp) | destIndexes **31…39** (gap at **30**) |
| **B** (Trig Prob + RST…TSTR + SPOS + Tempo; no Play Modes) | **10** | **40** (`0x28`) | **39** | present | **39** | destIndexes **30…39** |

### Isolation (stage B only — dial reached 39)

| Peek | highUnique | shownUnique | bpmUnique / scaleUnique | Verdict |
| --- | ---: | ---: | --- | --- |
| TEMPO | 1 | 1 | bpm **21** | **PASS** (SPOS stable; BPM moved) |
| TSPD | 1 | — | scale **7** | **PASS** (SPOS stable; scale moved) |

## Why dial stopped at 38 (mop122 ABI)

Base publishes SETUP count as **30 + N unique contributed indexes**. The
dial is contiguous `0 .. count−1`, not “skip to catalog index.”

- mop295 / stage **A** loaded Tempo (index **39**) but **omitted PROB
  (30)** under the tip dual that keeps **Play Modes** — unique **9** →
  count **39** → dial-max **38**. Dest **39** sits in the LFO row and
  still cannot be selected.
- Stage **B** fills index **30** with **Trig Prob** (and drops Play
  Modes) → unique **10** → count **40** → dial-max **39** → TEMPO
  reachable. Matches mop205 Tempo coexist shape.

### Play Modes + Trig Prob conflict

Staging **Play Modes + Trig Prob** together on this twin **refuses
verify (refusal 3)** — TRACK key site conflict (documented since
mop167 dual path: tip dual omits trig-prob). So the tip
SPOS+Play Modes dual **cannot** fill index 30 with Trig Prob; TEMPO
stays dial-unreachable on that dual until another non-conflicting
index-30 filler lands, or Play Modes is dropped for TEMPO dial work.

## Honesty

- Dial-clamp dig **PASS** ≠ peer ratchet Proven. Reverse remains **Open**
  (mop295); dens **parked** (mop294 loud-proof FAIL).
- Isolation PASS on stage B (no Play Modes) — do **not** invent dual
  Play Modes+TEMPO dial-39 PASS.
- Stock PLAYHEAD / `0x800065b5` ignored as PASS metric.
- No Accept / lifecycle / upstream first-release.

## Artifacts

- Private: `Projects/modwerk-builds/mop296-tempo-dial-clamp/publish/`
- Store media: project store `media/mop296-tempo-dial-clamp/`
- Protocol / prior: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md),
  [`usb-reverse-tempo-open-mop295-2026-11-26.md`](usb-reverse-tempo-open-mop295-2026-11-26.md),
  mop122 [`dial-max-diagnosis`](../../../drafts/swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md)
