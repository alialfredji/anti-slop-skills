# What each output looks like

Examples marked *(illustrative)* are my own sketches of the shape. The others are taken from the skill files.

## grill-me

The agent asks every question it can ask right now, numbered, with its own recommended answer. You answer, it asks the next round. It looks up facts itself and only asks you for decisions.

```
❓ Q1 - Where does the data live?: Supabase table or local storage?
➡️ Supabase table, so it syncs across devices.

---

❓ Q2 - Who can see a shared item?: Only invited users, or anyone with the link?
➡️ Only invited users.
```

Done when every branch of the plan is settled. It does not start building until you confirm.

## grill-with-docs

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

## Which grilling skill to use

Matt's own guide:

| What you have | Use |
|---|---|
| Not in a repo, or not about code | `grill-me` |
| A repo and a change you can settle in one session | `grill-with-docs` |
| Something too big for one session | [wayfinder](https://www.aihero.dev/skills-wayfinder) (not copied here, see below) |

Tips from Matt: start in a fresh chat, keep plan mode off, and push back. If you just say "agreed" 40 times, you decided nothing.

## show-me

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

## visual-pr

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

## install-anti-slop

Copies ~19 rules into `tools/oxlint/anti-slop/` in your repo, installs `oxlint`, and turns the rules on. Errors tell the agent how to fix the code. Real message from `no-chained-type-assertions`:

```
This assertion chain discards type evidence. Keep the original precise
type, or parse untrusted input at its boundary before narrowing it.
```

Heads-up: the skill itself says to prefer [cloudflare/oxlint-config](https://github.com/cloudflare/oxlint-config), which took over most of these rules and is maintained. It asks you before installing.

## create-verification-skill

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

## maintain-verification-skill

Reads source per feature in parallel, then drives every feature live once. Ends with one of three outcomes:

- **clean**: all features covered, nothing to fix, no PR
- **changed**: one PR with proven fixes to the verify skill only
- **blocked**: says exactly what stopped it

It never edits product code. Real bugs are reported, not hidden.

## principle-prove-it-works

A rule, not a workflow. *(illustrative)* The "done" message changes from:

```
✅ Fixed the export bug. It compiles.
```
to:
```
Fixed. Proof: ran export on the sample file, opened out.csv,
row 12 now has the right date (was empty). Script: scripts/check-export.sh
```

## principle-sequence-verifiable-units

Another rule. Each step is: known-good state, one change, run the check, move on. In PRs: failing test first, then the fix.

## create-formal-verification-skill + statechart

Finds the place where a bug costs most and tests reach least (a race, a retry loop, a state machine). Picks a tool (TLA+ by default for ordering problems), shows the check failing on a deliberately broken version, then leaves a skill with one command to rerun it. `statechart` turns a failure into a short list of steps in plain words, and a pass into a state diagram. *(illustrative)*

```
Invariant broken: "an order is charged at most once"
1. checkout sends charge request
2. network times out, client retries
3. first request finishes, second request finishes
-> customer charged twice
```

Needs Java (for TLC) or Lean installed. This is the advanced one; try it last.
