# Install options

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
