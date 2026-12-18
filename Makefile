.PHONY: claude
claude:
	mkdir -p claude/skills/ship-simple claude/skills/diff-review
	cp codex/skills/diff-review/SKILL.md claude/skills/diff-review/SKILL.md
	sed '/^name: ship-simple$$/a\
	disable-model-invocation: true' codex/skills/ship-simple/SKILL.md > claude/skills/ship-simple/SKILL.md
