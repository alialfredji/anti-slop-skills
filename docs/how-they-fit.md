# How the skills fit together

## Why this exists

Dex Horthy's talk [12 Rules for a Software Factory That Doesn't Ship Slop](https://www.youtube.com/watch?v=-NFMsM2y0Vk) argues that agent-built software still needs good engineering: plan first, see the design, lint, let agents test, keep humans reviewing. The skills in this repo are the most popular open-source versions of those ideas, collected in one place so I can try them together.

## The flow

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

## Words used

- **Skill**: a folder with a `SKILL.md` file. The agent reads it and follows the steps. You start most of these by typing `/skill-name`.
- **Lint rule**: an automatic check that flags bad code patterns before review.
- **Formal verification**: checking every possible case in a defined scope instead of just the tests someone wrote.
- **ADR** (architecture decision record): a short file explaining one hard-to-reverse decision and why it was made.

## Repo layout

```text
anti-slop-skills/
├── README.md        # start here
├── docs/            # longer guides
├── TESTING.md       # step-by-step trial plan
├── CREDITS.md       # authors, source repos, commits, licenses
├── install.sh       # copies skills into Claude Code
├── licenses/        # full license text per author
├── scripts/
│   └── check-upstream.sh   # are the copies behind the originals?
└── skills/          # 14 skills, one folder each (SKILL.md + LICENSE)
```
