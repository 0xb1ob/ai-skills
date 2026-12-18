# Personal AI skills

Versioned skills for Claude Code and Codex. Each folder under a client's `skills/` directory is ready to install.

## Ship Simple

Ship Simple works in a regular T3 Code chat with GitHub PR tools and access to the Astra 6.3 Extra High reviewer. It opens a draft PR, requests independent review, follows CI and merges when the checks and repository rules allow. Ask it to stop at the PR if you want to merge manually. It does not deploy.

### Install from GitHub

Choose one method per client to avoid duplicate skills. Both versions require explicit invocation. Start a new session after installation.

#### Claude Code CLI

```sh
claude plugin marketplace add 0xb1ob/ai-skills
claude plugin install ai-skills@0xb1ob-skills
```

Alternatively, inside Claude Code run `/plugin install ai-skills --marketplace 0xb1ob/ai-skills`. Invoke the plugin skill with `/ai-skills:ship-simple` followed by your request. See [Claude Code marketplaces](https://code.claude.com/docs/en/plugins/create-marketplace).

#### Codex CLI

```sh
codex plugin marketplace add 0xb1ob/ai-skills
codex plugin add ai-skills@0xb1ob-skills
```

To install only Ship Simple, use the [built-in skill installer](https://developers.openai.com/codex/skills/) instead. Enter this in Codex chat:

```text
$skill-installer install https://github.com/0xb1ob/ai-skills/tree/main/codex/skills/ship-simple
```

Invoke `$ship-simple` followed by your request. See [Codex plugin packaging](https://developers.openai.com/plugins/build/plugins).

### Optional local development links

The standalone Claude skill uses `/ship-simple`.

From the repository root, run either or both commands on a fresh installation. If you already have a folder or symlink named `ship-simple`, back it up before replacing it.

```sh
mkdir -p ~/.claude/skills && ln -s "$PWD/claude/skills/ship-simple" ~/.claude/skills/
mkdir -p ~/.codex/skills && ln -s "$PWD/codex/skills/ship-simple" ~/.codex/skills/
```

The links follow updates to this checkout.

### Update Ship Simple

Edit the [Codex source](codex/skills/ship-simple/SKILL.md), then run `make claude` and commit both versions together. The Makefile adds Claude's manual invocation setting. Codex stores its equivalent in [openai.yaml](codex/skills/ship-simple/agents/openai.yaml).

For a plugin update, bump the version in both [Claude](claude/.claude-plugin/plugin.json) and [Codex](codex/.codex-plugin/plugin.json) manifests.
