# SPOS Keep-safe USB resume order after tip-only window (MOP-287)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-287**.
After tip digs [mop283](dens-loud-proof-tip-mop283-2026-11-26.md)–[mop286](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
and hub [mop284](publishability-gates-hub-mop284-2026-11-26.md): honest
**resume order** for the next Keep-safe Undo session when the unit is
free again. Catalog already **PINNED**. **No USB this tip. No tip24 poll.
No Accept. No dens / ratchet Proven invent.**

## Verdict

| Question | Answer |
| --- | --- |
| What lands? | USB **resume order** tip for dens vs peer ratchet protocols |
| Prefer first Undo? | **Peer ratchet (mop286)** under latch-only — dens not required |
| dens Undo (mop285)? | **Optional second** — only after loud-proof peak can clear |
| Jon gates? | PC if twin on RAM; sample/mixer if dens loud-proof fails |
| dens / ratchet Proven / Accept | **No** / **no** / **none** |

## Why order matters

mop282 left dens Open (hard-gate FAIL). mop283–285 hardened dens fixture
+ protocol, but dens still needs a loud Flex body that mop282 could not
prove tip-side. Peer ratchet under **latch-only** (mop271/278/286) does
**not** wait on dens Proven and can advance publishability peeks without
inventing dens PASS.

Running dens first risks another class B stop + ASK JON sample before any
ratchet USB evidence. Prefer latch-only ratchet peeks first.

## Resume order (when unit free)

| Order | Session | Protocol | Stop / ASK JON |
| --- | --- | --- | --- |
| 0 | Power | tip24 Keep; if twin still on RAM → **ASK JON PC** first | PC |
| 1 | Keep-safe Undo | **Peer ratchet** — [mop286](peer-ratchet-undo-protocol-mop286-2026-11-26.md) (stage / ratchet / reverse / TEMPO·TSPD isolation) | Undo `[]`; ASK JON PC |
| 2 | Optional Keep-safe Undo | **Dens loud-proof** — [mop285](dens-loud-proof-protocol-mop285-2026-11-26.md) | Loud-proof fail → **ASK JON** sample/mixer; else Undo `[]`; ASK JON PC |
| — | Never | Accept / lifecycle / dens Proven invent / tip24 poll during tip-only | — |

### Same-session note

Do **not** fold dens invent into ratchet peeks. Separate Undo sessions
preferred (fresh twin after PC between 1 and 2 if Jon allows).

## Honesty

- Latch-only publish path **stands** (mop284).
- dens playhead **not** Proven until mop285 dens gates pass on USB.
- Peer ratchet **not** Proven until mop286 peeks PASS on USB.
- LED/PLAYHEAD firmware gap **stands**.
- Jump-colour still **Unproven/waived**.

## What this tip does **not** claim

- That USB already ran.
- dens or ratchet Proven.
- Authorization to Accept.
- That dens must run before ratchet (opposite: prefer ratchet first).

## Cross links

- Dens protocol: [`dens-loud-proof-protocol-mop285-2026-11-26.md`](dens-loud-proof-protocol-mop285-2026-11-26.md)
- Ratchet protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Hub: [`publishability-gates-hub-mop284-2026-11-26.md`](publishability-gates-hub-mop284-2026-11-26.md)
- mop282 dens Open: [`usb-dens-audible-body-open-mop282-2026-11-26.md`](usb-dens-audible-body-open-mop282-2026-11-26.md)
- Docs hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-usb-resume-order-tip-mop-287)
