# Architecture Decision Records

ADRs record durable decisions that future developers and AI coding agents should not rediscover.

Create an ADR only when all three conditions are true:

1. The decision is hard to reverse.
2. The decision would be surprising without context.
3. The decision came from a real trade-off between plausible options.

Do not write ADRs for routine implementation details, small library choices, or decisions that can be safely changed in one pull request.

## Naming

Use sequential files:

```text
0001-short-title.md
0002-short-title.md
```

## Minimal Template

```md
# Short Decision Title

Status: accepted

We chose `[decision]` for `[context]` because `[reason]`. This means `[important consequence]`.
```

Optional sections such as considered options or consequences are allowed only when they add real value.

