# anti-slop-skills

A starter kit of agent skills that stop AI coding agents from shipping slop.

**Slop** = AI output you didn't check, that costs the reader more effort to understand than it cost to make.

These skills make the agent:
1. **agree on the plan with you first** (grill-me, grill-with-docs)
2. **explain with pictures, not walls of text** (show-me)
3. **follow lint rules that catch AI code habits** (anti-slop)
4. **prove its work on the real app** (pstack verification)
5. **hand you a PR you can review in a minute** (visual-pr)

It's a personal collection. Everything in `skills/` is copied unchanged from its original author (all MIT). Credits, source commits and licenses are in [CREDITS.md](CREDITS.md).

## Why this exists

Dex Horthy's talk [12 Rules for a Software Factory That Doesn't Ship Slop](https://www.youtube.com/watch?v=-NFMsM2y0Vk) argues that agent-built software still needs good engineering: plan first, see the design, lint, let agents test, keep humans reviewing. The skills in this repo are the most popular open-source versions of those ideas, collected in one place so I can try them together.

## Quick start

```bash
git clone https://github.com/alialfredji/anti-slop-skills.git
cd anti-slop-skills
./install.sh          # copies all skills to ~/.claude/skills
```

Restart Claude Code, type `/`, and try `/grill-me` on your next feature.

## Where to read

| If you want to... | Read |
|---|---|
| Know what each skill does | [The skills at a glance](#the-skills-at-a-glance) |
| See what the output looks like | [What each output looks like](#what-each-output-looks-like) |
| Understand how they work together | [How they fit together](#how-they-fit-together) |
| Install and try them | [TESTING.md](TESTING.md) |
| See the exact instructions an agent gets | `skills/<name>/SKILL.md` |
| Check where everything came from | [CREDITS.md](CREDITS.md) |
| Check if the skills are still current | [Staying up to date](#staying-up-to-date) |

## Repo layout

```text
anti-slop-skills/
├── README.md        # this guide
├── TESTING.md       # step-by-step trial plan
├── CREDITS.md       # authors, source repos, commits, licenses
├── install.sh       # copies skills into Claude Code
├── licenses/        # full license text per author
├── scripts/
│   └── check-upstream.sh   # are the copies behind the originals?
└── skills/          # 14 skills, one folder each (SKILL.md + LICENSE)
```

---

## The skills at a glance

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

Plain-word notes:
- **Skill**: a folder with a `SKILL.md` file. The agent reads it and follows the steps. You start most of these by typing `/skill-name`.
- **Lint rule**: an automatic check that flags bad code patterns before review.
- **Formal verification**: checking every possible case in a defined scope instead of just the tests someone wrote.
- **ADR** (architecture decision record): a short file explaining one hard-to-reverse decision and why it was made.

---

## How they fit together

```mermaid
flowchart LR
  A[Idea] --> B["/grill-me or /grill-with-docs<br/>agree on the plan"]
  B --> C["/show-me<br/>see the design"]
  C --> D[Agent builds<br/>in small green steps]
  D --> E["anti-slop lint<br/>blocks slop patterns"]
  E --> F["verify-&lt;app&gt;<br/>drive the real app, save proof"]
  F --> G["/visual-pr<br/>reviewable PR"]
  G --> H[Human review]
  H -.->|every few weeks| I["/maintain-verification-skill"]
```

This lines up with Dex Horthy's talk ([12 Rules for a Software Factory](https://www.youtube.com/watch?v=-NFMsM2y0Vk)):

| Talk idea | Skill that does it |
|---|---|
| Plan before you build | `grill-me`, `grill-with-docs` |
| Unify your forge: keep decisions next to the code | `grill-with-docs` (glossary + ADRs in the repo) |
| Align visually | `show-me`, `visual-pr` |
| Let agents test their work | `create-verification-skill`, `principle-prove-it-works` |
| Fight slop with lint rules | `install-anti-slop` |
| Back pressure: agents fix issues before a human looks | lint + verify skill together |
| Reviewing still matters | `visual-pr` makes review fast |

---

## What each output looks like

Examples marked *(illustrative)* are my own sketches of the shape. The others are taken from the skill files.

### grill-me

The agent asks every question it can ask right now, numbered, with its own recommended answer. You answer, it asks the next round. It looks up facts itself and only asks you for decisions.

```
❓ Q1 - Where does the data live?: Supabase table or local storage?
➡️ Supabase table, so it syncs across devices.

---

❓ Q2 - Who can see a shared item?: Only invited users, or anyone with the link?
➡️ Only invited users.
```

Done when every branch of the plan is settled. It does not start building until you confirm.

### grill-with-docs

Same rounds of questions, but it reads your code and writes files while you talk:

| What got settled | Where it goes |
|---|---|
| A term (the project's word for a thing) | `GLOSSARY.md`, the moment it's agreed |
| A decision that is hard to undo, surprising, and a real trade-off | `docs/adr/0001-....md` |
| Everything else | Only the chat. Ask for a spec before you clear it |

It also catches mismatches *(illustrative)*:
```
Your glossary says "booking" is a confirmed slot, but you just used it
for a pending request. Which one is it?
```

Most sessions write zero ADRs. That's by design.

### Which grilling skill to use

Matt's own guide:

| What you have | Use |
|---|---|
| Not in a repo, or not about code | `grill-me` |
| A repo and a change you can settle in one session | `grill-with-docs` |
| Something too big for one session | [wayfinder](https://www.aihero.dev/skills-wayfinder) (not copied here, see below) |

Tips from Matt: start in a fresh chat, keep plan mode off, and push back. If you just say "agreed" 40 times, you decided nothing.

### show-me

Picks the smallest picture that makes the point. Formats it uses:

Call tree:
```text
submitForm
  createSession
    persistPrompt
    launchAgent
  navigateToSession
```

Component tree with a change:
```diff
 <SessionPage>
   useSessionEvents()
   <SessionToolbar>
+    <RunSkillButton />
   <SessionTimeline>
+    <SkillResultCard />
```

File layout:
```text
src/
├── commands/       # parses user actions
├── sessions/       # owns session state
└── transport/      # sends API requests
```

Also: pseudocode, Mermaid sequence diagrams, and a single HTML page (diagram, infographic or short deck) for anything too dense, which it opens for you.

### visual-pr

Creates or updates the PR on the current branch. The body always has the same short shape:

```markdown
## Why the change
One sentence: the problem and what this makes possible.

## Special things to note
- 1-3 reviewer warnings, or "None."

## Change outline
(show-me style diffs: tables/endpoints, types, file tree,
 component tree, call tree; only the ones that changed)
```

Note: it saves the draft under `.humanlayer/tasks/...` and uses `gh pr edit`. Needs the `gh` CLI.

### install-anti-slop

Copies ~19 rules into `tools/oxlint/anti-slop/` in your repo, installs `oxlint`, and turns the rules on. Errors tell the agent how to fix the code. Real message from `no-chained-type-assertions`:

```
This assertion chain discards type evidence. Keep the original precise
type, or parse untrusted input at its boundary before narrowing it.
```

Heads-up: the skill itself says to prefer [cloudflare/oxlint-config](https://github.com/cloudflare/oxlint-config), which took over most of these rules and is maintained. It asks you before installing.

### create-verification-skill

Reads the repo (not you) to learn how to start, drive and observe the app. Then it writes a new skill and proves it runs once end to end. *(illustrative)*

```text
.cursor/skills/verify-myapp/
├── SKILL.md          # Launch, Doctor, Drive, Evidence, Cleanup, Helpers
└── features/
    ├── README.md     # index of user features
    ├── sign-in.md    # how to reach it, how to drive it, what proves it works
    └── checkout.md
```

Note: it writes to `.cursor/skills/`. For Claude Code, ask it to use `.claude/skills/` instead.

### maintain-verification-skill

Reads source per feature in parallel, then drives every feature live once. Ends with one of three outcomes:

- **clean**: all features covered, nothing to fix, no PR
- **changed**: one PR with proven fixes to the verify skill only
- **blocked**: says exactly what stopped it

It never edits product code. Real bugs are reported, not hidden.

### principle-prove-it-works

A rule, not a workflow. *(illustrative)* The "done" message changes from:

```
✅ Fixed the export bug. It compiles.
```
to:
```
Fixed. Proof: ran export on the sample file, opened out.csv,
row 12 now has the right date (was empty). Script: scripts/check-export.sh
```

### principle-sequence-verifiable-units

Another rule. Each step is: known-good state, one change, run the check, move on. In PRs: failing test first, then the fix.

### create-formal-verification-skill + statechart

Finds the place where a bug costs most and tests reach least (a race, a retry loop, a state machine). Picks a tool (TLA+ by default for ordering problems), shows the check failing on a deliberately broken version, then leaves a skill with one command to rerun it. `statechart` turns a failure into a short list of steps in plain words, and a pass into a state diagram. *(illustrative)*

```
Invariant broken: "an order is charged at most once"
1. checkout sends charge request
2. network times out, client retries
3. first request finishes, second request finishes
-> customer charged twice
```

Needs Java (for TLC) or Lean installed. This is the advanced one; try it last.

---

## Install

All at once into Claude Code (personal skills folder):

```bash
./install.sh            # copies to ~/.claude/skills
./install.sh --project  # copies to ./.claude/skills in the current repo
```

Or one at a time from the original sources:

```bash
npx skills add humanlayer/skills --skill show-me
npx skills add humanlayer/skills --skill visual-pr
npx skills add dmmulroy/anti-slop --skill install-anti-slop
npx skills@latest add mattpocock/skills --skill=grill-me --skill=grilling
npx skills@latest add mattpocock/skills --skill=grill-with-docs --skill=grilling --skill=domain-modeling
```

Install skills in their groups. `grill-me` and `grill-with-docs` are one-line wrappers; without `grilling` (and `domain-modeling` for grill-with-docs) they do nothing.

---

## Staying up to date

These are copies, so they can fall behind the originals. Check with:

```bash
./scripts/check-upstream.sh
```

It compares the commit each skill was copied from (in [CREDITS.md](CREDITS.md)) with the latest commit upstream, and prints a compare link when there are changes.

Last check: **2 Dec 2026, all 4 sources up to date.**

**Not copied, on purpose:**

| Skill | Why not | Get it from |
|---|---|---|
| `wayfinder` (Matt) | Needs Matt's `/setup-matt-pocock-skills` and an issue tracker setup; copying one piece would break it | `npx skills@latest add mattpocock/skills` (full set) |
| Rest of Matt's set (tdd, to-spec, code-review, ...) | Out of scope for this kit | https://github.com/mattpocock/skills |
| rpi, improve-claude-md and others (HumanLayer) | Not part of the talk's ideas | https://github.com/humanlayer/skills |
| Rest of pstack | Only the verification skills are here | https://github.com/cursor/plugins/tree/main/pstack |

If you'd rather always have the newest version and don't need one place to read, install straight from the originals with `npx skills add` instead of using this copy.

pstack originals: https://github.com/cursor/plugins/tree/main/pstack

---

## Read next

- Dex's talk: https://www.youtube.com/watch?v=-NFMsM2y0Vk
- show-me launch post: https://humanlayer.com/blog/show-me-skill
- Matt on grill-me: https://www.aihero.dev/skills-grill-me
- anti-slop repo: https://github.com/dmmulroy/anti-slop
- pstack (Lauren Tan): https://github.com/cursor/plugins/tree/main/pstack
- Anti-Slop Manifesto: https://www.slopmanifesto.com/
