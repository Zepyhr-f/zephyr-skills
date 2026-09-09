# ROUTING

## Routing Policy

balanced

Allowed values: quality-first | balanced | low-cost | fastest

## Phase Routing

| Phase | Preferred | Acceptable | Avoid | Required | Reason |
|---|---|---|---|---|---|
| Define |  |  |  | no |  |
| Routing |  |  |  | no |  |
| Plan |  |  |  | no |  |
| Test Design |  |  |  | no |  |
| Implement |  |  |  | no |  |
| Verify |  |  | same-model-as-implementer | yes | independent verification |
| Review |  |  | same-model-as-implementer | yes | final gate |

## Independence Rules

- Verify should use a different model/tool from Implement when possible.
- Review should use a different model/tool from Implement when possible.

## Routing Exceptions

- None

## Handoff Notes

What later agents must know about model or tool choices:

