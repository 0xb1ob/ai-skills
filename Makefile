.PHONY: claude
claude:
	mkdir -p claude/skills/ship-simple claude/skills/diff-review
	cp codex/skills/diff-review/SKILL.md claude/skills/diff-review/SKILL.md
	cp codex/skills/ship-simple/SKILL.md claude/skills/ship-simple/SKILL.md
