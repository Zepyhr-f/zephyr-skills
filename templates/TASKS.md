# TASKS

## Source

Requirement document: `SPEC.md`
Routing document: `ROUTING.md`

## Status

draft | ready | needs-revision | complete

## Task Graph

```text
T1 -> T2 -> T3
```

## Tasks

| Task | Title | Status | Depends On | Can Parallelize | Task File |
|---|---|---|---|---|---|
| T001 |  | pending | None | yes/no | tasks/T001.md |

## File Coordination

Shared files requiring serialization or explicit coordination:

- None

## Parallelization Notes

Tasks that can run independently:

Tasks that must be serialized:

## Task Package Rules

- Every `tasks/Txxx.md` must include `Context Package`.
- Every `tasks/Txxx.md` must include `File Ownership`.
- Every `tasks/Txxx.md` must include `Parallelization`.
- If a task requires a shared file, this file must list the coordination rule.

## Handoff Notes

What test-design and implementation agents must know:

