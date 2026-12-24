# Personal AI skills

Versioned skills for Claude Code and Codex. Each folder under a client's `skills/` directory is ready to install.

## Ship Simple

Ship Simple works in a regular T3 Code chat with GitHub PR tools and access to the Astra 6.3 High reviewer. It opens a draft PR, requests independent review, follows CI and merges when the checks and repository rules allow. After an independent pass, it may skip re-review only for a tiny, clearly non-behavioral follow-up such as a typo fix, and records why. It runs at most five Astra reviews per PR, then asks whether to continue and for how many more if the change still hasn't passed, explaining how likely and how serious each open finding is. Ask it to stop at the PR if you want to merge manually. It does not deploy.

Its reviewer follows [Diff Review](codex/skills/diff-review/SKILL.md), a read-only rubric adapted from picp's diff reviewer. It returns `pass`, `revise` or `escalate` with findings ranked by severity and confidence. Diff Review ships in the same plugin and can also be invoked on its own: `/ai-skills:diff-review` in Claude Code (`/diff-review` when linked locally) or `$diff-review` in Codex, followed by a PR, a diff or nothing to review the current branch.

### Install from GitHub

Choose one method per client to avoid duplicate skills. Start a new session after installation.

#### Claude Code CLI

```sh
claude plugin marketplace add 0xb1ob/ai-skills
claude plugin install ai-skills@0xb1ob-skills
```

Alternatively, inside Claude Code run `/plugin install ai-skills --marketplace 0xb1ob/ai-skills`. Ask for Ship Simple by name in your request, or invoke `/ai-skills:ship-simple` followed by your request. See [Claude Code marketplaces](https://code.claude.com/docs/en/plugins/create-marketplace).

#### Codex CLI

```sh
codex plugin marketplace add 0xb1ob/ai-skills
codex plugin add ai-skills@0xb1ob-skills
```

To install only Ship Simple, use the [built-in skill installer](https://developers.openai.com/codex/skills/) instead. Enter this in Codex chat:

```text
$skill-installer install https://github.com/0xb1ob/ai-skills/tree/main/codex/skills/ship-simple
```

Ask for Ship Simple by name in your request, or invoke `$ship-simple` followed by your request. See [Codex plugin packaging](https://developers.openai.com/plugins/build/plugins).

### Optional local development links

The standalone Claude skill uses `/ship-simple`.

From the repository root, run either or both commands on a fresh installation. If you already have a folder or symlink named `ship-simple` or `diff-review`, back it up before replacing it.

```sh
mkdir -p ~/.claude/skills && ln -s "$PWD"/claude/skills/{ship-simple,diff-review} ~/.claude/skills/
mkdir -p ~/.codex/skills && ln -s "$PWD"/codex/skills/{ship-simple,diff-review} ~/.codex/skills/
```

The links follow updates to this checkout.

### Update Ship Simple

Edit the Codex sources of [Ship Simple](codex/skills/ship-simple/SKILL.md) or [Diff Review](codex/skills/diff-review/SKILL.md), then run `make claude` and commit both versions together. Codex stores its invocation policy in [openai.yaml](codex/skills/ship-simple/agents/openai.yaml).

For a plugin update, bump the version in both [Claude](claude/.claude-plugin/plugin.json) and [Codex](codex/.codex-plugin/plugin.json) manifests.
