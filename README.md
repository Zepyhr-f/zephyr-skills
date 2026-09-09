# zephyr-prompts MVP

A lightweight prompt protocol for multi-model software development.

The project is intentionally simple: prompts guide each phase, templates define the shared context files, and the files carry task state across different agents or models.

```text
Define -> Plan -> Test Design -> Implement -> Verify -> Review
```

## Why

Models will keep improving. The durable value here is not a thick instruction layer that teaches every model how to work. The durable value is a stable handoff contract:

- each phase has a focused prompt;
- each phase reads agreed context files;
- each phase writes its own output file;
- downstream agents can continue from files without relying on chat history;
- different models can be used for different stages of the same task.

## Repository Layout

```text
prompts/
  01-requirement-normalizer.md
  02-task-decomposer.md
  03-test-designer.md
  04-implementer.md
  05-verifier.md
  06-reviewer.md

templates/
  SPEC.md
  TASKS.md
  TEST_PLAN.md
  IMPLEMENTATION_LOG.md
  VERIFY.md
  REVIEW.md

docs/
  protocol.md
```

## Phase Contract

| Phase | Prompt | Output file |
|---|---|---|
| Define | `prompts/01-requirement-normalizer.md` | `SPEC.md` |
| Plan | `prompts/02-task-decomposer.md` | `TASKS.md` |
| Test Design | `prompts/03-test-designer.md` | `TEST_PLAN.md` |
| Implement | `prompts/04-implementer.md` | `IMPLEMENTATION_LOG.md` |
| Verify | `prompts/05-verifier.md` | `VERIFY.md` |
| Review | `prompts/06-reviewer.md` | `REVIEW.md` |

See [docs/protocol.md](docs/protocol.md) for the full handoff rules.

## Quick Install

Clone the repository:

```bash
git clone https://github.com/Zepyhr-f/zephyr-prompts.git
cd zephyr-prompts
```

Install globally:

```bash
./install.sh
```

This copies `prompts/`, `templates/`, and `docs/` to:

```text
~/.zephyr-prompts
```

Install into the current project:

```bash
./install.sh --project
```

This copies the protocol bundle to:

```text
./.zephyr-prompts
```

## How To Use

For a new task, copy the templates into the target repository root:

```bash
cp templates/*.md /path/to/project/
```

Then run the phases with whichever model or agent you want:

```text
1. Give prompts/01-requirement-normalizer.md to the define model.
   It writes SPEC.md.

2. Give prompts/02-task-decomposer.md to the planning model.
   It reads SPEC.md and writes TASKS.md.

3. Give prompts/03-test-designer.md to the test-design model.
   It reads SPEC.md and TASKS.md, then writes TEST_PLAN.md.

4. Give prompts/04-implementer.md to the coding model.
   It reads SPEC.md, TASKS.md, and TEST_PLAN.md, then updates code and IMPLEMENTATION_LOG.md.

5. Give prompts/05-verifier.md to an independent verification model.
   It reads the context files and writes VERIFY.md.

6. Give prompts/06-reviewer.md to the review model.
   It reads all context files plus the diff, then writes REVIEW.md.
```

## Model Routing

The protocol does not require specific model names. A typical routing shape is:

```text
Define       -> strongest reasoning model
Plan         -> planning/reasoning model
Test Design  -> careful reasoning model
Implement    -> coding model
Verify       -> independent reasoning model
Review       -> strongest reviewer model
```

The important part is that every model reads and writes the same files.

## Not Included

- No thick custom instruction packages.
- No persona layer.
- No agent-specific command wrappers.
- No npm package yet.
- No security, performance, accessibility, release, or CI/CD specialist prompts yet.

## Sources

The MVP is adapted from the structure and workflow ideas in Addy Osmani's agentic engineering materials, especially specification, planning, TDD, debugging, and code-review workflows.

Local `ref-*` directories are treated as ignored source references and are not part of this repository.
