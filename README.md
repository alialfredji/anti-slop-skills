# anti-slop-skills

A starter kit of agent skills that stop AI coding agents from shipping slop.

**Slop** = AI output you didn't check, that costs the reader more effort to understand than it cost to make.

These skills make the agent:
1. **agree on the plan with you first** (grill-me, grill-with-docs)
2. **explain with pictures, not walls of text** (show-me)
3. **follow lint rules that catch AI code habits** (anti-slop)
4. **prove its work on the real app** (pstack verification)
5. **hand you a PR you can review in a minute** (visual-pr)

It's a personal collection, built around Dex Horthy's talk [12 Rules for a Software Factory That Doesn't Ship Slop](https://www.youtube.com/watch?v=-NFMsM2y0Vk).
Everything in `skills/` is copied unchanged from its original author (all MIT). Credits, source commits and licenses are in [CREDITS.md](CREDITS.md).

## Quick start

```bash
git clone https://github.com/alialfredji/anti-slop-skills.git
cd anti-slop-skills
./install.sh          # copies all skills to ~/.claude/skills
```

Restart Claude Code, type `/`, and try `/grill-me` on your next feature.
To install into one repo instead, run `/path/to/anti-slop-skills/install.sh --project` from that repo.
Existing skills with the same name are skipped, never overwritten.

## The skills

| Skill | From | What it does | Use it when |
|---|---|---|---|
| `grill-me` | Matt Pocock | The agent interviews you in rounds until the idea has no open questions. Writes no files | Any idea, code or not, no repo needed |
| `grill-with-docs` | Matt Pocock | Same interview inside a repo. Writes agreed terms to `GLOSSARY.md` and big decisions to `docs/adr/` | Planning a change in a repo, one session |
| `grilling` | Matt Pocock | The interview engine both grill skills call. You don't run it yourself | Installed as a dependency |
| `domain-modeling` | Matt Pocock | Challenges fuzzy words, writes the glossary and decision records. Called by `grill-with-docs` | Installed as a dependency; also works on its own |
| `show-me` | HumanLayer (Dex Horthy) | The agent explains with trees, diagrams, diffs and small HTML pages instead of paragraphs | Whenever an answer feels like a wall of text |
| `visual-pr` | HumanLayer | Writes the PR description as a short visual outline of the change | Opening a PR for agent-written code |
| `install-anti-slop` | Dillon Mulroy | Installs lint rules that block common AI code patterns in TypeScript | Once per TypeScript repo |
| `create-verification-skill` | Lauren Tan (pstack) | Writes a repo-specific skill that runs your real app and captures proof | Once per repo, so agents can test like a user |
| `maintain-verification-skill` | Lauren Tan | Checks that verify skill still matches the app and fixes drift | Every few weeks, or after big changes |
| `principle-prove-it-works` | Lauren Tan | Rule: check the real thing before saying "done" | Always on, as a habit |
| `principle-sequence-verifiable-units` | Lauren Tan | Rule: split work into small steps that each end green | Migrations, sweeps, stacked PRs |
| `create-formal-verification-skill` | Lauren Tan | Finds the riskiest logic and proves one property of it (TLA+ etc.) | Races, retries, state machines |
| `maintain-formal-verification-skill` | Lauren Tan | Brings that formal check back in line after code changes | After touching verified code |
| `statechart` | Lauren Tan | Runs a TLA+ or Lean check and draws the result as a diagram | Called by the formal skills |

## Docs

- [How the skills fit together](docs/how-they-fit.md): the flow from idea to PR, and how it maps to the talk.
- [What each output looks like](docs/outputs.md): examples per skill.
- [Install options](docs/install.md): install from the original sources, one at a time.
- [Staying up to date](docs/staying-up-to-date.md): check the copies against upstream, what was left out on purpose, further reading.
- [TESTING.md](TESTING.md): step-by-step trial plan.
- `skills/<name>/SKILL.md`: the exact instructions an agent gets.

## License

MIT. The skills in `skills/` are third-party work, each with its own LICENSE file. See [LICENSE](LICENSE) and [CREDITS.md](CREDITS.md).
