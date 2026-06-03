# GitHub Copilot Instructions

Follow `AGENTS.md` as the canonical AI coding collaboration contract for this repository.

Use project terms from `CONTEXT.md`.

For non-trivial changes, use the Architecture Reasoning Protocol in `AGENTS.md`, preserve architecture boundaries, update ADRs only when the decision qualifies, and make sure `make verify` passes before considering the work complete.

For non-trivial or multi-agent work, include the V3 Collaboration Gate Protocol evidence from `AGENTS.md`: assigned boundary, changed-file allowlist, coordination note when needed, and integration proof.

For multi-agent or multi-PR work, follow the Human-Led Task Splitting Protocol in `AGENTS.md` and describe the integration proof.
