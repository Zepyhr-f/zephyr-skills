# zephyr-prompts MVP

A compact Skill pack for the AI-assisted development lifecycle:

```text
Define → Plan → Build/Test → Verify → Review
```

## Included Skills

- `requirement-normalizer` — turns ambiguous requests into approved, testable requirements.
- `task-decomposer` — converts requirements into ordered coding-agent task packages.
- `test-designer` — designs focused, traceable tests and test-first proof.
- `verification` — validates completion claims with fresh evidence.
- `code-reviewer` — reviews completed changes and returns prioritized findings and a verdict.

See [docs/skill-conventions.md](docs/skill-conventions.md) for the shared contract and phase boundaries.

## Quick Install

Clone this repository, then copy the Skill folders into the directory used by your agent host:

```bash
git clone https://github.com/Zepyhr-f/zephyr-prompts.git
cd zephyr-prompts
```

Install into every supported global host:

```bash
./install.sh
```

Install one host:

```bash
./install.sh codex
./install.sh claude
./install.sh antigravity
./install.sh deepcode
```

Install into the current project instead of global user folders:

```bash
./install.sh --project
./install.sh claude --project
```

### Codex / ChatGPT Desktop

For personal use across projects:

```bash
mkdir -p ~/.agents/skills
cp -R skills/* ~/.agents/skills/
```

For one repository only, copy the Skills into that repository:

```bash
mkdir -p .agents/skills
cp -R skills/* .agents/skills/
```

Codex and ChatGPT use progressive disclosure: the host first sees each Skill's `name` and `description`, then loads the full `SKILL.md` only when the request matches. You can also invoke a Skill explicitly by name, such as `$requirement-normalizer` in Codex.

### Claude Code

For personal use across projects:

```bash
mkdir -p ~/.claude/skills
cp -R skills/* ~/.claude/skills/
```

For one repository only:

```bash
mkdir -p .claude/skills
cp -R skills/* .claude/skills/
```

Claude Code can invoke these as slash commands, for example `/code-reviewer`, and can also select them automatically when the Skill description matches the task.

### Google Antigravity

For workspace-specific Skills:

```bash
mkdir -p .agents/skills
cp -R skills/* .agents/skills/
```

For global Skills across workspaces:

```bash
mkdir -p ~/.gemini/config/skills
cp -R skills/* ~/.gemini/config/skills/
```

Antigravity treats Agent Skills as an open-standard folder containing `SKILL.md`. After loading, Skills can be invoked from the command menu or selected automatically by description.

### DeepSeek / Deep Code

DeepSeek is usually the model provider; Skill loading depends on the agent host you run it through.

If you use DeepSeek through Claude Code, install the Skills in Claude Code's paths above. If you use DeepSeek through Codex-compatible tooling, use the Codex paths above.

For DeepSeek Deep Code:

```bash
mkdir -p ~/.agents/skills
cp -R skills/* ~/.agents/skills/
```

For one Deep Code project only:

```bash
mkdir -p .deepcode/skills
cp -R skills/* .deepcode/skills/
```

## Plugin Distribution

The `skills/` directory is the portable source of truth. To make this repository installable as a plugin, add a thin host-specific manifest around the same `skills/` directory instead of copying Skill content into multiple formats.

### ChatGPT / Codex Plugin

Add `.codex-plugin/plugin.json`:

```json
{
  "name": "zephyr-prompts",
  "version": "0.1.0",
  "description": "MVP software engineering workflow skills: define, plan, test, verify, and review.",
  "skills": "./skills/"
}
```

This packages the Skill set for ChatGPT and Codex plugin installation. Use this route when you want other users to install the whole bundle from a plugin source or marketplace.

### Antigravity Plugin

Add `plugin.json` at the repository root:

```json
{
  "$schema": "https://antigravity.google/schemas/v1/plugin.json",
  "name": "zephyr-prompts",
  "description": "MVP software engineering workflow skills."
}
```

Then install the local plugin:

```bash
agy plugin install /path/to/zephyr-prompts
```

### Claude Code Plugin / Marketplace

For direct use, `.claude/skills` is enough. For team distribution, package the same `skills/` directory in a Claude Code plugin or marketplace entry so users can install it instead of manually copying folders.

Keep Claude-specific extensions out of the shared `SKILL.md` files unless you intentionally want to drop compatibility with other Agent Skills hosts.

## Usage Flow

The intended MVP flow is:

```text
1. requirement-normalizer  -> normalize the request into approved requirements
2. task-decomposer         -> break approved requirements into coding-agent tasks
3. test-designer           -> design tests and test-first proof
4. host coding agent       -> implement incrementally
5. verification            -> verify completion with fresh evidence
6. code-reviewer           -> review correctness, quality, and test adequacy
```

Example prompt:

```text
Use requirement-normalizer to turn this feature idea into a clear implementation spec:
...
```

For agents that support explicit invocation, use the native syntax:

```text
$requirement-normalizer
/task-decomposer
@code-reviewer
```

The exact prefix depends on the host. The Skill names and folder structure stay the same.

## Deliberately Not Included

- A thick coding Skill. Antigravity, Claude Code, Codex, or another host agent performs implementation using the incremental rules in each task package.
- Personas and slash-command wrappers.
- Security, performance, accessibility, shipping, CI/CD, and other specialist workflows.
- Trigger and behavioral evals; these are the next quality phase after the MVP flow is exercised end to end.

## Sources

The MVP is adapted from the structure and workflow ideas in Addy Osmani's agentic engineering materials, especially its specification, planning, TDD, debugging, and code-review Skills.

Related public documentation:

- [OpenAI Build skills](https://learn.chatgpt.com/docs/build-skills)
- [OpenAI Package your plugin](https://developers.openai.com/plugins/build/plugins)
- [Claude Code Skills](https://code.claude.com/docs/en/skills)
- [Google Antigravity Skills](https://antigravity.google/docs/skills/)
- [Agent Skills open standard](https://agentskills.io/)

Local `ref-*` directories are treated as ignored source references and are not part of this repository.
