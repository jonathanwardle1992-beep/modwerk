# Upstream first-release blocked — `resources.cpuPrice` (MOP-273)

Europe/London · 26 November 2026. Tip-docs only. **No USB. No Accept invent.
No Proven invent. No forged `cpuPrice`.**

Mirror of the Micro Timing first-release pattern
([repeat98/modwerk#2193](https://github.com/repeat98/modwerk/pull/2193) /
MOP-246) was the intended next step after fork pin
[MOP-257](catalog-pin-mop257-2026-11-25.md). Same hard gate as Seq Pos
upstream (MOP-249 / MOP-274): **upstream tip refuses a new listed module
without `resources.cpuPrice` whose `tool` starts with
`npm run device:price`.**

## Fork vs upstream

| Gate | Fork (`jonathanwardle1992-beep/modwerk`) | Upstream (`repeat98/modwerk`) |
| --- | --- | --- |
| Catalog pin `tempo-lfo@0.1.0-experimental` | **PINNED** (MOP-257 / [#224](https://github.com/jonathanwardle1992-beep/modwerk/pull/224)) | **Not listed** |
| Module path | `sdk/octabam/modules/tempo-lfo/` | Needs `sdk/octatrack/modules/tempo-lfo/` (+ mirror) |
| Keep / reboot / measured / qual | **PASS** (mop253–257 cites) | Cite only — no re-run this tip |
| `resources.cpuPrice` (`npm run device:price`) | **Absent** | **Required** for post-2026-11-17 listings |
| `sdk/module-cpu-prices-pending.json` | Absent on fork tip | Exists; list only shrinks; cannot add Tempo |

## What is Proven (cite only — do not invent)

- Keep Accept + reboot: package `643b46c3…` / 724 B (mop253 / mop254)
- ot_emu measured **624** (= static) + cfmeter load 287.8/287.8 + stress REACHED (mop255)
- `tests.qualification` place + fork catalog pin (mop257)

## What must not be done

- Relabel mop255 cfmeter Δ ISR as `tool: "npm run device:price"` (dishonest; same refusal as mop249 for Seq Pos mop179)
- Grow upstream `module-cpu-prices-pending.json` for Tempo
- Open an upstream listing PR that fails `modules:check` or asks the owner to invent price
- USB Accept / `device_keep` / twin this tip (Jon may power off unit)

## Resume recipe (Undo-only when unit is free)

1. Branch from current `repeat98/modwerk` `main` (not fork `main`).
2. Port Tempo LFO to `sdk/octatrack/modules/tempo-lfo/`; ship USB `.mwrm` row (Keep twin `643b46c3…` title-variant honesty as MT #2193).
3. On a working device serve (see MOP-274 TCP tip):  
   `npm run device:price -- --write --base <id> --scene <text> tempo-lfo`  
   Undo-only trial + rollback — **no Accept**.
4. Write `resources.cpuPrice` + `evidence/cpu-price.json`; `modules:generate`; doctor; `modules:check -- --base upstream/main`.
5. Open owner first-release PR to `repeat98/modwerk` (mirror #2193 body). **Do not merge** — owner (Jannik) first-release.

## Cross links

- MT pattern: [repeat98/modwerk#2193](https://github.com/repeat98/modwerk/pull/2193)
- Fork pin: [catalog-pin-mop257-2026-11-25.md](catalog-pin-mop257-2026-11-25.md)
- Measured (not a price): [otemu-cycles-mop255-2026-11-25.md](otemu-cycles-mop255-2026-11-25.md)
- SPOS same gate: MOP-249 / MOP-274
