# anti-slop-skills

One place for the agent skills I want to try for planning, explaining, reviewing and proving AI-written code.

Everything in `skills/` is copied as-is from the original authors (all MIT). Credits, source commits and licenses are in [CREDITS.md](CREDITS.md).

**Start here:** read the table, then follow [TESTING.md](TESTING.md) to install and try them.

---

## The skills at a glance

| Skill | From | What it does | Use it when |
|---|---|---|---|
| `grill-me` + `grilling` | Matt Pocock | The agent interviews you in rounds until the plan has no open questions | Before building anything that's not tiny |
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

---

## How they fit together

```mermaid
flowchart LR
  A[Idea] --> B["/grill-me<br/>agree on the plan"]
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
| Plan before you build | `grill-me` |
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
```

pstack originals: https://github.com/cursor/plugins/tree/main/pstack

---

## Read next

- Dex's talk: https://www.youtube.com/watch?v=-NFMsM2y0Vk
- show-me launch post: https://humanlayer.com/blog/show-me-skill
- Matt on grill-me: https://www.aihero.dev/skills-grill-me
- anti-slop repo: https://github.com/dmmulroy/anti-slop
- pstack (Lauren Tan): https://github.com/cursor/plugins/tree/main/pstack
- Anti-Slop Manifesto: https://www.slopmanifesto.com/
