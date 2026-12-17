# Staying up to date

These are copies, so they can fall behind the originals. Check with:

```bash
./scripts/check-upstream.sh
```

It compares the commit each skill was copied from (in [CREDITS.md](../CREDITS.md)) with the latest commit upstream, and prints a compare link when there are changes.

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

## Read next

- Dex's talk: https://www.youtube.com/watch?v=-NFMsM2y0Vk
- show-me launch post: https://humanlayer.com/blog/show-me-skill
- Matt on grill-me: https://www.aihero.dev/skills-grill-me
- anti-slop repo: https://github.com/dmmulroy/anti-slop
- pstack (Lauren Tan): https://github.com/cursor/plugins/tree/main/pstack
- Anti-Slop Manifesto: https://www.slopmanifesto.com/
