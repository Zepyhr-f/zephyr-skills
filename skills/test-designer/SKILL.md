---
name: test-designer
description: Use when requirements, a bug report, or an implementation task needs a focused test strategy, test cases, or test-first proof before behavior-changing code is written.
---

# Test Designer

## Overview

Design the smallest set of tests that proves the required behavior and catches meaningful regressions. Tests should trace to requirements, exercise public behavior, and fit the repository's actual test stack.

## When to Use

- Acceptance criteria need to become executable or reviewable test cases.
- A coding task needs a failing test defined before implementation.
- A bug needs a regression test that proves the failure exists.
- Existing tests may not cover changed behavior or important failure paths.

Do not use for running final verification or for judging overall code quality; use `verification` or `code-reviewer` respectively.

## Workflow

1. Discover the repository's language, test framework, commands, naming, and neighboring examples.
2. Extract behaviors from requirements and acceptance criteria.
3. Build a compact test matrix across happy paths, boundaries, failures, and relevant state transitions.
4. Choose the lowest test level that proves each behavior without hiding integration risk.
5. Define the first failing test for each behavior-changing task.
6. Identify required fixtures, external boundaries, cleanup, and sources of nondeterminism.
7. Check traceability and remove redundant cases.

For JavaScript/TypeScript examples covering Jest, React Testing Library, Supertest, and Playwright, read [references/testing-patterns.md](references/testing-patterns.md). Transfer the principles rather than assuming that stack.

## Test Case Contract

```markdown
### TEST-001: [Behavior under condition]

- **Covers:** REQ-..., AC-..., TASK-...
- **Level:** unit | integration | end-to-end
- **Preconditions/fixtures:** ...
- **Action:** ...
- **Expected result:** ...
- **Failure before implementation:** ...
- **Command:** [repository-native focused test command]
```

For a test plan, add a short matrix:

| ID | Requirement | Scenario | Level | Priority | Expected evidence |
|---|---|---|---|---|---|

## Design Rules

- Test observable state and contracts, not private implementation details.
- Prefer real collaborators; mock only slow, nondeterministic, destructive, or external boundaries.
- One test should communicate one behavior, though it may use several assertions for that concept.
- Include negative and boundary cases when they can change user-visible behavior.
- For bug fixes, the regression test must fail for the reported reason before the fix.
- Avoid snapshots when precise assertions express the contract better.
- Make timing, randomness, network access, and shared state deterministic.

## Common Rationalizations

| Rationalization | Reality |
|---|---|
| “The happy path proves the feature.” | Boundaries and failure behavior are part of the contract. |
| “Mocking everything makes tests faster.” | Over-mocking can let incorrect integrations pass. |
| “A passing test is enough.” | A new behavior test must first fail for the expected reason to prove it is meaningful. |
| “Snapshots cover all output.” | Broad snapshots often hide which behavior is actually guaranteed. |

## Red Flags

- Tests assert private calls instead of observable outcomes.
- A bug regression test passes before the fix exists.
- Test commands are guessed rather than discovered from the repository.
- Shared state, time, randomness, or network behavior remains uncontrolled.

## Verification

- [ ] Every in-scope acceptance criterion has test coverage or a documented reason it needs another verification method.
- [ ] Test levels are proportional to risk and avoid unnecessary duplication.
- [ ] Behavior-changing work starts with a test expected to fail for the right reason.
- [ ] Commands and file placement match repository conventions.
- [ ] Fixtures, cleanup, mocks, and nondeterminism are addressed.
- [ ] The plan excludes security, performance, and accessibility audits unless separately requested.
