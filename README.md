# Personal AI skills

Versioned skills for Claude Code and Codex. Each folder under a client's `skills/` directory is ready to install.

## Ship Simple

Use [Claude Code](claude/skills/ship-simple/SKILL.md) with `/ship-simple` or [Codex](codex/skills/ship-simple/SKILL.md) with `$ship-simple`, followed by the change you want to ship. Both require explicit invocation.

Ship Simple works in a regular T3 Code chat with GitHub PR tools and access to the Astra 6.3 Extra High reviewer. It opens a draft PR, requests independent review, follows CI and merges when the checks and repository rules allow. Ask it to stop at the PR if you want to merge manually. It does not deploy.

### Install

From the repository root, run either or both commands on a fresh installation. If you already have a folder or symlink named `ship-simple`, back it up before replacing it.

```sh
mkdir -p ~/.claude/skills && ln -s "$PWD/claude/skills/ship-simple" ~/.claude/skills/
mkdir -p ~/.codex/skills && ln -s "$PWD/codex/skills/ship-simple" ~/.codex/skills/
```

The links follow updates to this checkout.

### Update Ship Simple

Edit the [Codex source](codex/skills/ship-simple/SKILL.md), then run `make claude` and commit both versions together. The Makefile adds Claude's manual invocation setting. Codex stores its equivalent in [openai.yaml](codex/skills/ship-simple/agents/openai.yaml).
