# Normalized Requirement Schema

Use this structure when the project has no stronger convention. Omit empty optional sections instead of filling them with boilerplate.

```markdown
# [Feature or Change Name]

## Objective
[Who needs what outcome, and why?]

## Context
[Current behavior, problem, and relevant evidence.]

## Scope

### In scope
- ...

### Out of scope
- ...

## Actors and Scenarios
- **[Actor]:** [primary scenario]

## Functional Requirements
- **REQ-001:** [observable required behavior]

## Constraints
- **CON-001:** [technical, product, policy, compatibility, or time constraint]

## Acceptance Criteria
- **AC-001** (`REQ-001`): Given [precondition], when [action], then [observable result].

## Edge Cases and Failure Behavior
- ...

## Assumptions
- **ASM-001:** [assumption and what changes if it is false]

## Open Questions
- **Q-001:** [question, owner if known, and blocking impact]

## Capability Map
| Capability | Responsibility | Depends on | Can ship independently? |
|---|---|---|---|
| ... | ... | ... | Yes/No |
```

## Quality Rules

- One requirement describes one behavior.
- Use measurable language; replace “fast”, “easy”, and “robust” with observable thresholds or leave them as open questions.
- Acceptance criteria describe outcomes, not internal functions or file names.
- A constraint narrows the solution space; it is not a desired behavior.
- An assumption is reversible and visibly labeled.
- An open question remains only when answering it would materially change scope, behavior, or acceptance.

