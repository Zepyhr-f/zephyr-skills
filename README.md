# z-skills MVP

A compact Skill pack for the AI-assisted development lifecycle:

```text
Define → Plan → Build/Test → Verify → Review
```

## Included Skills

- `requirement-normalizer` — turns ambiguous requests into approved, testable requirements.
- `task-decomposer` — converts requirements into ordered coding-agent task packages.
- `test-designer` — designs focused, traceable tests and test-first proof.
- `verification` — validates completion claims with fresh evidence.
- `code-reviewer` — reviews completed changes and returns prioritized findings and a verdict.

See [docs/skill-conventions.md](docs/skill-conventions.md) for the shared contract and phase boundaries.

## Deliberately Not Included

- A thick coding Skill. Antigravity, Claude Code, Codex, or another host agent performs implementation using the incremental rules in each task package.
- Personas and slash-command wrappers.
- Security, performance, accessibility, shipping, CI/CD, and other specialist workflows.
- Trigger and behavioral evals; these are the next quality phase after the MVP flow is exercised end to end.

## Sources

The MVP is adapted from the structure and workflow ideas in Addy Osmani's agentic engineering materials, especially its specification, planning, TDD, debugging, and code-review Skills. Local `ref-*` directories are treated as ignored source references and are not part of this repository.
