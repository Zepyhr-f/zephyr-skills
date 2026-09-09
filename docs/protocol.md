# Zephyr Prompts Protocol

## Purpose

Zephyr Prompts is a lightweight prompt protocol for multi-model software development. It does not try to teach every model how to code. It defines how phases hand context to one another through files.

## Core Rule

Every phase must read the agreed input files and write its output file before handing off. Chat history is helpful, but the documents are the durable context.

## Phase Files

| Phase | Prompt | Required output |
|---|---|---|
| Define | `prompts/01-requirement-normalizer.md` | `SPEC.md` |
| Plan | `prompts/02-task-decomposer.md` | `TASKS.md` |
| Test design | `prompts/03-test-designer.md` | `TEST_PLAN.md` |
| Implement | `prompts/04-implementer.md` | `IMPLEMENTATION_LOG.md` |
| Verify | `prompts/05-verifier.md` | `VERIFY.md` |
| Review | `prompts/06-reviewer.md` | `REVIEW.md` |

## Decoupling Contract

- A downstream agent must be able to continue from the files alone.
- Each phase writes only the file it owns, except implementation agents that also change product code and tests.
- Task decomposition must avoid overlapping file ownership unless the order is explicit.
- Implementation agents record changed files, decisions, commands, and blockers in `IMPLEMENTATION_LOG.md`.
- Verification and review agents judge against documented requirements, not prior chat.

## Recommended Model Routing

Use stronger reasoning models for define, plan, verify, and review. Use coding-optimized models for implementation. The protocol does not require specific model names.

Example:

```text
define      -> strongest reasoning model
plan        -> strongest reasoning or planning model
test-design -> careful reasoning model
implement   -> coding model
verify      -> independent reasoning model
review      -> strongest reviewer model
```

## Repository-Level Usage

Copy templates into the target project root:

```text
SPEC.md
TASKS.md
TEST_PLAN.md
IMPLEMENTATION_LOG.md
VERIFY.md
REVIEW.md
```

Then run each phase by giving the matching prompt file to the model together with the current repository.

