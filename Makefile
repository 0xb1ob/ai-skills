.PHONY: claude
claude:
	mkdir -p claude/skills/ship-simple
	sed '/^name: ship-simple$$/a\
	disable-model-invocation: true' codex/skills/ship-simple/SKILL.md > claude/skills/ship-simple/SKILL.md
