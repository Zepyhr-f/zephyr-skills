# Zephyr Prompts Protocol

## Purpose

Zephyr Prompts is a lightweight prompt protocol for multi-model software development. It does not try to make every model follow a thick custom framework. It defines how phases hand context to one another through files.

The core idea is simple: chat is temporary, files are durable.

## Task Directory

Every user request gets one task directory:

```text
.zephyr/tasks/YYYY-MM-DD-short-slug/
```

Rules:

- Use the task creation date.
- Generate `short-slug` from the task topic.
- Use lowercase letters, numbers, and hyphens only.
- Keep the slug short, ideally 2 to 6 words.
- If the directory already exists, append `-2`, `-3`, and so on.

## Directory Layout

```text
.zephyr/tasks/YYYY-MM-DD-short-slug/
├── .gitignore
├── task.yaml
├── REQUEST.md
├── STATE.md
├── SPEC.md
├── ROUTING.md
├── CHANGE_REQUESTS.md
├── DECISIONS.md
├── ARTIFACTS.md
├── REVISION_LOG.md
├── TASKS.md
├── TEST_PLAN.md
├── VERIFY.md
├── REVIEW.md
├── FINAL_HANDOFF.md
├── tasks/
├── tests/
├── implementation/
├── verification/
└── artifacts/
```

## Durable Context Files

| File | Owner | Purpose |
|---|---|---|
| `.gitignore` | intake | Keeps large or sensitive artifacts out of Git |
| `task.yaml` | every phase | Machine-readable task index |
| `STATE.md` | every phase | Human/model-readable task dashboard |
| `REQUEST.md` | intake | Original user request and starting context |
| `SPEC.md` | define | Normalized requirements and acceptance criteria |
| `ROUTING.md` | routing | Model/tool choices and independence constraints |
| `CHANGE_REQUESTS.md` | every phase | Requests to revise upstream files |
| `DECISIONS.md` | every phase | Cross-phase decisions that affect later work |
| `ARTIFACTS.md` | every phase | Index for generated artifacts and evidence |
| `REVISION_LOG.md` | every phase | History of phase rollbacks and rework loops |
| `TASKS.md` | plan | Global task graph and coordination rules |
| `tasks/Txxx.md` | plan | Single independently executable task package |
| `TEST_PLAN.md` | test design | Global test strategy and coverage matrix |
| `tests/Txxx.md` | test design | Task-level test design |
| `implementation/IMPLEMENTATION_LOG.md` | implement | Global implementation status index |
| `implementation/Txxx.md` | implement | Task-level implementation record |
| `verification/Txxx.md` | verify | Task-level verification evidence |
| `VERIFY.md` | verify | Global verification verdict |
| `REVIEW.md` | review | Final review verdict, or draft findings |
| `FINAL_HANDOFF.md` | review | Final completion handoff |

## Phase Flow

```text
0. Intake
   User request -> REQUEST.md, task.yaml, STATE.md

1. Define
   REQUEST.md -> SPEC.md

2. Routing
   SPEC.md -> ROUTING.md

3. Plan
   SPEC.md + ROUTING.md -> TASKS.md + tasks/Txxx.md

4. Test Design
   SPEC.md + TASKS.md + tasks/Txxx.md -> TEST_PLAN.md + tests/Txxx.md

5. Implement
   tasks/Txxx.md + tests/Txxx.md -> code/tests + implementation/Txxx.md + implementation/IMPLEMENTATION_LOG.md

6. Task Verify
   implementation/Txxx.md + tests/Txxx.md -> verification/Txxx.md

7. Global Verify
   verification/Txxx.md -> VERIFY.md

8. Review
   context files + diff -> REVIEW.md

9. Final Handoff
   REVIEW.md approve -> FINAL_HANDOFF.md
```

## Shared State Rule

Every phase must:

1. Read `task.yaml` and `STATE.md`.
2. Read the input files required for the current phase.
3. Write the phase output file or files.
4. Update `STATE.md`.
5. Update `task.yaml.current_phase`, `task.yaml.status`, and `task.yaml.updated_at`.

If a phase is blocked, it still updates `STATE.md` and `task.yaml` with the blocker and next action.

## Specification Gate

`SPEC.md` has one of these statuses:

```text
draft
approved
assumed-approved
```

Planning can begin only when `SPEC.md` is `approved` or `assumed-approved`.

Use `assumed-approved` only when the user explicitly authorizes autonomous execution, such as "directly do it", "use your judgment", or "do not ask me". Record the reason in `SPEC.md`.

## Routing Rule

`ROUTING.md` is guidance by default, but individual phases may be marked as required.

Verify and Review should use a different model or tool from Implement when possible. If this is not possible, record the exception in `ROUTING.md`.

## Task Decoupling Rule

Every `tasks/Txxx.md` must include:

- `Context Package`: the exact files the task agent should read.
- `File Ownership`: writable, read-only, and shared files.
- `Parallelization`: whether the task can run in parallel, what blocks it, and what it blocks.

An implementation agent should be able to complete one task from:

```text
task.yaml
STATE.md
SPEC.md
TASKS.md
tasks/Txxx.md
tests/Txxx.md
```

without needing the original chat.

## File Ownership Rule

Task files classify file access as:

```text
Writable
Read-only
Shared
```

Shared files require an explicit ordering or coordination rule in `TASKS.md`. If an implementation agent must edit outside writable scope, it records a scope deviation in `implementation/Txxx.md` and raises a change request when task boundaries need revision.

## Upstream Change Rule

Downstream phases must not silently rewrite upstream-owned files.

If a downstream phase finds a problem in an upstream file:

1. Append a request to `CHANGE_REQUESTS.md`.
2. Update `STATE.md` to `needs-revision` or `blocked`.
3. Move `task.yaml.current_phase` back to the owner phase.
4. Let the owner phase or user resolve the change request.

Examples:

- Plan finds ambiguity in `SPEC.md`: raise a change request for Define.
- Implement finds invalid file ownership in `tasks/T001.md`: raise a change request for Plan.
- Verify finds missing required tests in `TEST_PLAN.md`: raise a change request for Test Design.

## Verification Rule

Verification has two layers:

- Task verification writes `verification/Txxx.md`.
- Global verification writes `VERIFY.md`.

`VERIFY.md` can be `pass` only when all required task verifications pass or are explicitly waived with evidence.

## Review Rule

`REVIEW.md` can exist early as `draft`, but it cannot approve before `VERIFY.md` is `pass`.

Reviewer findings are ordered by severity and cite exact files/lines when possible.

## Final Completion Gate

`FINAL_HANDOFF.md` can be generated only when all gates pass:

1. `SPEC.md` status is `approved` or `assumed-approved`.
2. No open blocking request remains in `CHANGE_REQUESTS.md`.
3. All tasks in `TASKS.md` are complete.
4. Required tests in `TEST_PLAN.md` passed or were explicitly waived.
5. `VERIFY.md` status is `pass`.
6. `REVIEW.md` status is `approve`.

Otherwise the task outcome is `incomplete`, `blocked`, or `request-changes`; do not claim the requirement is complete.

## Revision Rule

When a phase rolls back because of a change request or review finding:

1. Append an entry to `REVISION_LOG.md`.
2. Update `STATE.md`.
3. Update `task.yaml`.
4. Preserve old records. Do not overwrite history to make the process look cleaner.

## Artifact Rule

Non-code outputs such as screenshots, benchmark results, generated reports, API samples, and logs must be indexed in `ARTIFACTS.md`.

Small non-sensitive files may live in `artifacts/`. Large or sensitive artifacts should be referenced by URL or external storage path.

## Git Rule

By default, commit the task context files so that the work can move across machines, branches, agents, and reviewers.

Recommended ignore rule for target projects:

```gitignore
.zephyr/tasks/*/artifacts/*
!.zephyr/tasks/*/artifacts/.gitkeep
```

This keeps the artifact directory structure while avoiding accidental commits of large or sensitive files.
