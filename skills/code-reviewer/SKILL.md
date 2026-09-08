---
name: code-reviewer
description: Use when reviewing a completed change, pull request, patch, or agent-produced implementation for requirement compliance, correctness, maintainability, and test adequacy before integration.
---

# Code Reviewer

## Overview

Review the actual change against its approved requirements and repository conventions. Prioritize actionable defects that could change behavior or raise maintenance risk; do not turn review into a speculative rewrite.

## When to Use

- A completed implementation is ready for review.
- A pull request, patch, or diff needs an independent quality assessment.
- Another agent produced code that must be checked before integration.
- A bug fix needs both its change and regression test reviewed.

Security, performance, accessibility, release, and CI/CD audits are outside this MVP Skill unless the user explicitly requests a separate specialist review.

## Review Order

1. Read the requirement artifact, task package, repository instructions, and verification report.
2. Establish the review baseline and inspect the complete diff, including tests and generated or dependency files.
3. Review tests first to understand the promised behavior and missing cases.
4. Review implementation for correctness, edge cases, failure behavior, clarity, and fit with existing boundaries.
5. Reproduce or run focused checks when a finding depends on behavior rather than static inspection.
6. Report only evidence-backed findings, ordered by severity, then give a verdict.

## Review Dimensions

### Requirement compliance

- Does the change implement every in-scope requirement and no material out-of-scope behavior?
- Do behavior, defaults, and failure cases match acceptance criteria?

### Correctness

- Are state transitions, boundaries, error paths, and data handling correct?
- Can concurrency, ordering, null/empty input, or partial failure break the contract?

### Maintainability

- Does the change follow existing conventions and module boundaries?
- Are names, control flow, duplication, and abstractions proportionate to the task?
- Is unrelated refactoring mixed into the change?

### Test adequacy

- Do tests prove externally meaningful behavior and the reported bug or feature?
- Are important negative paths and regression risks covered?
- Could tests pass while the implementation remains wrong?

## Finding Contract

Lead with findings. Each finding must contain:

```markdown
### [P0-P3] Short defect title

- **Location:** `path/to/file:line`
- **Problem:** [specific behavior or maintainability defect]
- **Impact:** [who or what fails, and under which condition]
- **Evidence:** [code path, requirement, or reproduced result]
- **Recommendation:** [smallest viable correction]
```

Severity:

- **P0:** catastrophic or blocks all use/integration.
- **P1:** major correctness issue or likely data/contract break.
- **P2:** real defect with bounded impact.
- **P3:** worthwhile maintainability improvement; not mere taste.

If no actionable findings exist, say so directly and state residual test or verification gaps. Do not invent a finding to appear thorough.

## Verdict

End with one of:

- **Approve** — no blocking findings; verification supports integration.
- **Approve with follow-ups** — only non-blocking P3 items remain.
- **Request changes** — one or more P0-P2 findings remain.
- **Unable to verify** — required context, diff, or evidence is missing.

## Common Rationalizations

| Rationalization | Reality |
|---|---|
| “It is not how I would write it.” | Style preference is not a defect without a concrete impact or convention violation. |
| “Tests pass, so the code is correct.” | Tests can omit required behavior or assert the wrong contract. |
| “The author will understand what I mean.” | A finding must state the condition, impact, evidence, and smallest correction. |
| “A broader rewrite would be cleaner.” | Review recommendations stay proportional to the approved change. |

## Red Flags

- Findings lack precise locations or reproducible conditions.
- Severity is based on taste rather than impact.
- The review ignores tests or reads only selected files from the diff.
- The verdict conflicts with unresolved P0-P2 findings.

## Verification

- [ ] The entire relevant diff and its tests were reviewed.
- [ ] Findings cite precise locations and explain user-visible or maintenance impact.
- [ ] Severity reflects impact, not preference.
- [ ] Recommendations stay within the approved requirement scope.
- [ ] The verdict is consistent with the findings and verification evidence.
