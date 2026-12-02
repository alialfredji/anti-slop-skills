# Test plan

Goal: try each skill once on real work, keep what helps.

Pick one small real repo (a Timmis or agency-site branch is fine). Use a fresh branch.

## 1. Install (5 min)

```bash
git clone https://github.com/alialfredji/anti-slop-skills.git
cd anti-slop-skills && ./install.sh
```

Restart Claude Code. Type `/` and check the skills show up.

Optional: `./scripts/check-upstream.sh` to confirm nothing changed upstream since 2 Dec.

## 2. Try them (about 1-2 hours)

- [ ] **grill-me**: `/grill-me` on a small feature idea. Did the questions catch something I hadn't decided?
- [ ] **grill-with-docs**: `/grill-with-docs` in the test repo on a real change. Did it write a useful `GLOSSARY.md`? Any ADR, and was it worth it?
- [ ] **show-me**: after the agent explains something, `/show-me`. Easier to read than the prose?
- [ ] **principle-prove-it-works**: ask the agent to apply it before saying done. Did the final message include real proof?
- [ ] **install-anti-slop**: in a TypeScript repo. Say yes or no to the Cloudflare config it suggests. Run lint. How many hits, and are they real?
- [ ] **create-verification-skill**: tell it to write to `.claude/skills/`. Did it launch and drive the app, and save proof?
- [ ] **visual-pr**: `/visual-pr` on the test branch. Would a reviewer get it in 30 seconds?
- [ ] **formal (optional)**: `/create-formal-verification-skill` only if the repo has a race or state machine worth it. Needs Java or Lean.

## 3. Decide

For each: keep, change, or drop. Write one line on why.
Keepers go into the default setup (and maybe the ai-native-sdlc kit).
