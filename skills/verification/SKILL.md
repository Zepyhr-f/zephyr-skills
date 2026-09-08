---
name: verification
description: Use when work appears complete, a fix is claimed, tests or builds have failed, or fresh evidence is needed before reporting completion or handing work to review.
---

# Verification

## Overview

Establish whether the requested outcome is actually true using fresh, reproducible evidence. Verification checks claims against requirements; when a check fails, it localizes the failure before more work continues.

## When to Use

- Before claiming a task, feature, or fix is complete.
- After implementation or refactoring and before code review.
- When tests, builds, or runtime behavior are unexpected.
- When prior verification may be stale relative to the current changes.

This Skill verifies and diagnoses. It does not broaden scope, silently repair unrelated failures, or replace code review.

## Evidence Ladder

Use the strongest relevant evidence available:

1. Inspect the exact current diff and repository state.
2. Run the focused test or reproduction for the changed behavior.
3. Run the relevant broader suite, build, typecheck, or lint gate.
4. Exercise the real integration or user flow when automated checks do not prove it.
5. Compare results to each acceptance criterion and task completion condition.

Never rely only on an earlier agent's statement, a cached result, or “the code looks right.”

## Failure Triage

When a check fails:

1. Preserve the command, output, environment, and reproduction steps.
2. Reproduce consistently and confirm the failure is relevant to the current scope.
3. Localize the smallest failing component or change boundary.
4. Separate product failure, test failure, environment failure, and unrelated pre-existing failure.
5. Report the cause and next required action. Fix only when the active task authorizes implementation.
6. Re-run the failed check after any authorized fix, then restore the broader verification ladder.

## Verification Report

```markdown
## Verification

- **Baseline:** [revision/diff or workspace state checked]
- **Requirement coverage:** [REQ/AC/TASK IDs]
- **Checks run:** [exact commands or manual flows]
- **Results:** [pass/fail with concise evidence]
- **Unverified areas:** [what remains and why]
- **Conclusion:** verified | partially verified | not verified
```

Use exact check names and results. Do not say “all tests pass” unless the named full suite ran successfully against the current state.

## Common Rationalizations

| Rationalization | Reality |
|---|---|
| “It passed earlier.” | Evidence is stale when the code or environment changed. |
| “The focused test is enough.” | Focused proof does not reveal regressions outside the changed behavior. |
| “The diff looks correct.” | Static inspection cannot prove runtime behavior. |
| “That failure is probably unrelated.” | Classify it with evidence before excluding it from the conclusion. |

## Red Flags

- Completion language appears before fresh checks run.
- Results omit the exact baseline, command, or user flow.
- A partial pass is summarized as fully verified.
- Failed checks are retried without preserving or explaining the original evidence.

## Verification

- [ ] Current changes and relevant repository instructions were inspected.
- [ ] Each completion claim maps to fresh evidence.
- [ ] Focused behavior checks passed for the expected reason.
- [ ] Relevant regression gates passed, or failures are clearly scoped and reported.
- [ ] Manual verification was used where automation could not prove the user-visible outcome.
- [ ] Unverified areas and stale evidence are disclosed.
- [ ] The conclusion matches the evidence without hedging or inflation.
