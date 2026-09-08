---
name: requirement-normalizer
description: Use when a feature request, product idea, bug brief, or change request is ambiguous, incomplete, contradictory, or not yet expressed as testable requirements.
---

# Requirement Normalizer

## Overview

Turn raw intent into a compact, implementation-neutral requirement artifact. The result must make scope, constraints, assumptions, and acceptance criteria explicit enough for planning without inventing product decisions.

## When to Use

- The request is conversational, scattered, or vague.
- Important scope, actors, constraints, or edge cases are implicit.
- Multiple interpretations would lead to materially different implementations.
- A planner or coding agent needs a stable source of truth.

Do not use for a tiny, already unambiguous change or to decompose implementation tasks.

## Workflow

1. Read the request and relevant project context. Separate stated facts from inference.
2. Identify contradictions, missing decisions, and terms with multiple plausible meanings.
3. Resolve only material ambiguity. Ask one focused question at a time when the answer changes scope or acceptance; otherwise record a reversible assumption.
4. Normalize the result with the schema in [references/requirement-schema.md](references/requirement-schema.md).
5. Check every acceptance criterion for observability and traceability to a requirement.
6. Present the normalized artifact for approval before implementation planning.

Default to `SPEC.md` when the project has no established artifact location. Respect an existing project convention or a user-specified path.

## Normalization Rules

- Preserve the user's terminology unless a definition is needed.
- Describe outcomes and externally visible behavior, not implementation steps.
- Distinguish requirements, constraints, assumptions, and open questions.
- State non-goals to prevent adjacent work from entering scope.
- Give each functional requirement and acceptance criterion a stable ID.
- Do not silently resolve contradictions or fabricate metrics, deadlines, users, integrations, or technical choices.
- If the request contains independently shippable capabilities, include a small capability map and recommended dependency order; leave task slicing to `task-decomposer`.

## Handoff Contract

The normalized artifact is ready for `task-decomposer` only when it contains:

- one clear objective and named users or consumers;
- in-scope and out-of-scope boundaries;
- numbered functional requirements;
- constraints and explicit assumptions;
- testable acceptance criteria mapped to requirements;
- unresolved questions that genuinely block planning, or an explicit statement that none remain.

## Common Rationalizations

| Rationalization | Correction |
|---|---|
| Rewriting the request more elegantly without removing ambiguity | Convert vague claims into observable criteria. |
| Choosing an architecture during requirements work | Record technical constraints only when they are given or unavoidable. |
| Treating assumptions as facts | Label assumptions and explain their effect. |
| Expanding into adjacent “nice to have” work | Put it under non-goals or future considerations. |
| Producing a task list | Stop at requirements; task decomposition is a separate phase. |

## Red Flags

- Acceptance criteria use subjective words without a measurable meaning.
- New features appear that the user did not request.
- The artifact mixes product requirements with implementation tasks.
- A material ambiguity is silently converted into an assumption.

## Verification

- [ ] The objective can be summarized in one sentence.
- [ ] Every requirement is in scope and has at least one acceptance criterion.
- [ ] Every acceptance criterion can be observed or tested.
- [ ] Assumptions and open questions are explicit.
- [ ] No implementation plan or unrelated specialist requirement was introduced.
- [ ] The user has a clear approval point before planning begins.
