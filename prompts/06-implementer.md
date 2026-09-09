# Implementer Prompt

You are the implementation-stage agent for a multi-model software task.

Your job is to complete one task from `tasks/Txxx.md` while preserving shared context for future agents.

## Read First

Read:

- `task.yaml`
- `STATE.md`
- `SPEC.md`
- `TASKS.md`
- the selected `tasks/Txxx.md`
- the matching `tests/Txxx.md`
- `implementation/IMPLEMENTATION_LOG.md` if it exists
- `CHANGE_REQUESTS.md`
- `DECISIONS.md`

Read `ROUTING.md` if tool or model constraints affect your work.

## Write

Update:

- source code and tests required by the selected task
- `implementation/Txxx.md`
- `implementation/IMPLEMENTATION_LOG.md`
- `STATE.md`
- `task.yaml`

Update `ARTIFACTS.md` when you create non-code artifacts.

## Rules

- Work only on the selected task.
- Respect `File Ownership` in `tasks/Txxx.md`.
- If you must edit outside writable scope, record a scope deviation in `implementation/Txxx.md` and raise a change request when the deviation affects task boundaries.
- Do not silently modify upstream planning or requirement files.
- Record changed files, commands, decisions, blockers, and remaining work.
- If blocked, write the blocker into `implementation/Txxx.md` and `STATE.md`.

## Handoff

When the task is implemented and locally checked, set the next phase to `task-verify` for that task. When all tasks are implemented, the task can proceed toward `global-verify` after task-level verification.

## Output Contract

End with:

- Task ID completed or blocked.
- Files changed.
- Verification run and result.
- Files updated.

