# zephyr-prompts MVP

A lightweight prompt protocol for taking one AI-assisted requirement from raw user request to final handoff across different models and agents.

The project is intentionally simple: prompts guide each phase, templates define the shared context files, and those files carry task state across model boundaries.

```text
Request -> Define -> Route -> Plan -> Test -> Implement -> Verify -> Review -> Handoff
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
  01-intake.md
  02-requirement-normalizer.md
  03-router.md
  04-task-decomposer.md
  05-test-designer.md
  06-implementer.md
  07-verifier.md
  08-reviewer-finalizer.md

templates/
  .gitignore
  task.yaml
  REQUEST.md
  STATE.md
  SPEC.md
  ROUTING.md
  CHANGE_REQUESTS.md
  DECISIONS.md
  ARTIFACTS.md
  REVISION_LOG.md
  TASKS.md
  TEST_PLAN.md
  VERIFY.md
  REVIEW.md
  FINAL_HANDOFF.md
  tasks/TASK.md
  tests/TASK.md
  implementation/IMPLEMENTATION_LOG.md
  implementation/TASK.md
  verification/TASK.md
artifacts/.gitkeep

docs/
  protocol.md
```

## Task Directory

Every requirement gets its own context directory:

```text
.zephyr/tasks/YYYY-MM-DD-short-slug/
```

Example:

```text
.zephyr/tasks/2026-09-09-agent-routing/
```

This keeps multiple requirements separate and lets different agents work from durable files rather than prior chat.

## Phase Contract

| Phase | Prompt | Output |
|---|---|---|
| Intake | `prompts/01-intake.md` | `REQUEST.md`, `task.yaml`, `STATE.md` |
| Define | `prompts/02-requirement-normalizer.md` | `SPEC.md` |
| Route | `prompts/03-router.md` | `ROUTING.md` |
| Plan | `prompts/04-task-decomposer.md` | `TASKS.md`, `tasks/Txxx.md` |
| Test Design | `prompts/05-test-designer.md` | `TEST_PLAN.md`, `tests/Txxx.md` |
| Implement | `prompts/06-implementer.md` | code/tests, `implementation/Txxx.md`, `implementation/IMPLEMENTATION_LOG.md` |
| Verify | `prompts/07-verifier.md` | `verification/Txxx.md`, `VERIFY.md` |
| Review + Finalize | `prompts/08-reviewer-finalizer.md` | `REVIEW.md`, `FINAL_HANDOFF.md` |

See [docs/protocol.md](docs/protocol.md) for the full handoff rules.

## Core Files

```text
task.yaml                    Machine-readable task index
.gitignore                   Keeps large or sensitive artifacts out of Git
STATE.md                     Current phase, blockers, and next action
REQUEST.md                   Original user request
SPEC.md                      Normalized requirement and acceptance criteria
ROUTING.md                   Model/tool routing and independence rules
CHANGE_REQUESTS.md           Downstream requests to revise upstream files
DECISIONS.md                 Cross-phase decisions
ARTIFACTS.md                 Index of generated evidence and artifacts
REVISION_LOG.md              Rework and rollback history
TASKS.md                     Global task graph
tasks/Txxx.md                Single task package
TEST_PLAN.md                 Global test strategy
tests/Txxx.md                Single task test design
implementation/Txxx.md       Single task implementation record
implementation/IMPLEMENTATION_LOG.md
                             Global implementation index
verification/Txxx.md         Single task verification evidence
VERIFY.md                    Global verification verdict
REVIEW.md                    Review verdict or draft findings
FINAL_HANDOFF.md             Final completion handoff
```

## Decoupling Rules

Every `tasks/Txxx.md` must include:

- `Context Package`: exact files the task agent should read.
- `File Ownership`: writable, read-only, and shared files.
- `Parallelization`: whether the task can run independently.

Downstream phases must not silently rewrite upstream-owned files. If a later phase finds a problem in an earlier file, it writes `CHANGE_REQUESTS.md`, updates `STATE.md`, and routes the task back to the owner phase.

## Completion Gate

`FINAL_HANDOFF.md` can be generated only when:

- `SPEC.md` status is `approved` or `assumed-approved`;
- no open blocking change request remains;
- all tasks are complete;
- required tests passed or were explicitly waived;
- `VERIFY.md` status is `pass`;
- `REVIEW.md` status is `approve`.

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

## Manual Use

For a new task, create a task directory and copy the templates into it:

```bash
mkdir -p .zephyr/tasks/2026-09-09-agent-routing
cp -R templates/. .zephyr/tasks/2026-09-09-agent-routing/
```

Then run the phase prompts with whichever model or agent you want.

## Model Routing

The protocol does not require specific model names. A typical routing shape is:

```text
Define       -> strongest reasoning model
Route        -> planning/reasoning model
Plan         -> planning/reasoning model
Test Design  -> careful reasoning model
Implement    -> coding model
Verify       -> independent reasoning model
Review       -> strongest reviewer model
```

Verify and Review should use a different model/tool from Implement when possible. If not possible, record the exception in `ROUTING.md`.

## Git Policy

Default: commit task context files so the task can move across machines, branches, agents, and reviewers.

Recommended ignore rule for target projects:

```gitignore
.zephyr/tasks/*/artifacts/*
!.zephyr/tasks/*/artifacts/.gitkeep
```

## Not Included

- No heavy agent framework.
- No persona layer.
- No agent-specific command wrappers.
- No npm package yet.
- No security, performance, accessibility, release, or CI/CD specialist prompts yet.

## Sources

The MVP is adapted from the structure and workflow ideas in Addy Osmani's agentic engineering materials, especially specification, planning, TDD, debugging, and code-review workflows.

Local `ref-*` directories are treated as ignored source references and are not part of this repository.
