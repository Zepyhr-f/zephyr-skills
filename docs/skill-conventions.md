# Skill Conventions

## MVP Boundary

This repository's MVP contains five workflow Skills:

| Phase | Skill | Primary output |
|---|---|---|
| Define | `requirement-normalizer` | Approved requirement artifact (default `SPEC.md`) |
| Plan | `task-decomposer` | Ordered task packages (default `tasks/plan.md`, `tasks/todo.md`) |
| Test design | `test-designer` | Traceable tests or test plan |
| Verify | `verification` | Fresh evidence and a verification conclusion |
| Review | `code-reviewer` | Prioritized findings and an integration verdict |

Coding remains the responsibility of the host coding agent. Incremental implementation principles are embedded in each task package rather than implemented as a separate Skill.

## Directory Contract

Each Skill lives at `skills/<skill-name>/SKILL.md`. The directory name and frontmatter `name` must match and use lowercase hyphenated names. Put substantial, conditionally needed material in `references/` and link to it directly from `SKILL.md`. Do not create empty resource directories.

## Frontmatter

Every `SKILL.md` starts with:

```yaml
---
name: lowercase-hyphenated-name
description: Use when [specific triggering conditions].
---
```

The description is for discovery. It states when to load the Skill without summarizing the workflow.

## Content Rules

- Keep the main file focused on decisions, constraints, workflow, and observable exit criteria.
- Prefer outcomes over tool-specific instructions unless a tool is essential.
- Preserve user intent and distinguish facts, assumptions, and recommendations.
- Reference sibling Skills by name; do not duplicate their full workflows.
- Keep references self-contained inside the owning Skill for portable installation.
- Require evidence for completion claims.
- Avoid adding security, performance, accessibility, release, CI/CD, or persona behavior to the MVP Skills.

## Orchestration Boundary

Skills define **how** work is performed. Commands or user intent decide **when** to invoke a Skill. Personas define **who** performs work and are not part of this MVP.

Recommended lifecycle:

```text
DEFINE → PLAN → BUILD/TEST → VERIFY → REVIEW
```

The Skill mapping is:

```text
DEFINE      requirement-normalizer
PLAN        task-decomposer
BUILD/TEST  host coding agent + test-designer
VERIFY      verification
REVIEW      code-reviewer
```

## Validation

Before accepting a Skill change:

1. Validate YAML frontmatter and directory naming.
2. Check every local reference link.
3. Confirm descriptions are discriminating and begin with `Use when`.
4. Check that the workflow hands off cleanly to the next phase.
5. Add trigger and behavioral evals in the post-MVP quality phase.

