# Credits

All skills here are copied unchanged from their original repos. Each skill folder has its author's LICENSE. Full license texts are also in `licenses/`.

| Skills | Author | Source | Commit copied | License |
|---|---|---|---|---|
| show-me, visual-pr | HumanLayer (Dex Horthy) | https://github.com/humanlayer/skills | 4d69d20f6e9b57b4fcf0d501ccfb1be961f0f329 | MIT |
| install-anti-slop | Dillon Mulroy | https://github.com/dmmulroy/anti-slop | 63dbb09f73438e550a6991dc6d778f979ffbf183 | MIT |
| grill-me, grilling, grill-with-docs, domain-modeling | Matt Pocock | https://github.com/mattpocock/skills | fe3b143d813e0d9f0b22531e4e4c5f239745d643 | MIT |
| principle-prove-it-works, principle-sequence-verifiable-units, create-verification-skill, maintain-verification-skill, create-formal-verification-skill, maintain-formal-verification-skill, statechart | Lauren Tan (poteto), pstack | https://github.com/cursor/plugins/tree/main/pstack | 398a4386fc824cb5e5aa538b156fccc93c73857a | MIT |

`install-anti-slop` also carries a vendored rule from eslint-stylistic with its own LICENSE and UPSTREAM.md inside `assets/anti-slop/vendor/`.

Copied on 2026-12-02 (grill-with-docs and domain-modeling added the same day, same commit). All four sources were at their latest commit when copied.

Source paths:
- `humanlayer/skills`: `plugins/<name>/skills/<name>/`
- `dmmulroy/anti-slop`: `skills/install-anti-slop/`
- `mattpocock/skills`: `skills/productivity/{grill-me,grilling}/`, `skills/engineering/{grill-with-docs,domain-modeling}/`
- `cursor/plugins`: `pstack/skills/<name>/`

To update: run `./scripts/check-upstream.sh`, re-copy the folders above, then update the commit column here and in the script.

The README, CREDITS, TESTING, install script and check script are mine.
