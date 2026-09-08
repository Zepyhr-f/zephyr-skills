---
name: task-decomposer
description: Use when approved requirements or a specification must be converted into ordered, independently verifiable implementation tasks for a coding agent.
---

# Task Decomposer

## Overview

Convert approved requirements into a dependency-aware execution plan. Each task should be a small, coherent vertical slice that a coding agent can implement and verify without rediscovering scope.

## When to Use

- A normalized requirement artifact or clear specification exists.
- The work spans multiple files, components, or behavioral steps.
- Implementation order, checkpoints, or parallelism is unclear.
- Work must be handed to Antigravity, Claude Code, Codex, or another coding agent.

Do not use while product requirements are still materially ambiguous; use `requirement-normalizer` first.

## Workflow

1. Read the approved requirements, repository instructions, and relevant code structure.
2. Map dependencies between data, interfaces, behavior, integration points, and tests.
3. Slice work vertically so each task produces a coherent, testable increment.
4. Write each task as a self-contained task package using the contract below.
5. Order tasks by dependency and mark only genuinely independent tasks as parallelizable.
6. Add review checkpoints where later work would amplify an early mistake.
7. Verify complete requirement and acceptance-criterion coverage.

Default outputs are `tasks/plan.md` and `tasks/todo.md`. Follow an existing tracker or a user-specified location instead of duplicating it.

## Task Package Contract

Each task contains:

```markdown
## TASK-001: [Outcome-oriented title]

- **Requirement coverage:** REQ-..., AC-...
- **Outcome:** [one observable increment]
- **Relevant context:** [specific modules, interfaces, and conventions to inspect]
- **Expected files:** [likely files to add or modify; label uncertainty]
- **Implementation notes:** [constraints and known decisions, not line-by-line code]
- **Test-first proof:** [the failing test or observable check to establish first]
- **Verification:** [focused command/check, expected evidence, then broader regression check]
- **Dependencies:** [task IDs or none]
- **Done when:** [binary completion conditions]
```

## Incremental Implementation Principles

These belong in each coding-agent task package; they do not require a separate coding Skill:

- Start with the smallest failing test or observable proof.
- Make the smallest change that completes the task outcome.
- Keep unrelated refactoring and speculative abstraction out of the task.
- Re-run focused checks after each meaningful change.
- Stop at the task boundary, record evidence, and update the task state before continuing.
- If implementation reveals a requirement conflict, return to the requirement artifact instead of silently changing scope.

## Sizing and Ordering

- Prefer a task that fits one focused coding session.
- Split tasks joined by “and” when either half can fail or ship independently.
- Avoid horizontal layers such as “build all models” followed by “build all APIs” when a vertical slice can prove the integration sooner.
- Put foundations first only when a later slice truly depends on them.
- Do not mark tasks parallel when they edit the same contract, migration, or high-conflict files.

## Common Rationalizations

| Rationalization | Reality |
|---|---|
| “The coding agent can discover the missing context.” | Discovery inside every task creates drift; include the relevant boundaries and conventions. |
| “One large task is simpler to track.” | Large tasks hide partial completion and make failures expensive to localize. |
| “These tasks look independent.” | Shared contracts and files create ordering and merge dependencies even when outcomes differ. |
| “We can decide tests after implementation.” | The task is not verifiable until its proof is defined. |

## Red Flags

- A task title contains multiple independently testable outcomes.
- Tasks are grouped only by technical layer rather than usable increments.
- Dependencies are implicit or circular.
- A done condition says “implemented” without observable evidence.

## Verification

- [ ] Every requirement and acceptance criterion maps to at least one task.
- [ ] Every task has one outcome, explicit dependencies, and binary done conditions.
- [ ] Every behavior-changing task includes test-first proof and verification evidence.
- [ ] The order forms a valid dependency sequence.
- [ ] Parallel labels account for shared interfaces and likely file conflicts.
- [ ] The plan contains no implementation work beyond the approved scope.
