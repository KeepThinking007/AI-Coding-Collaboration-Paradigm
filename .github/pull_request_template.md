## Summary

- `[Describe what changed.]`

## Fit With Project Contract

- Project brief impact: `[Explain how this fits AGENTS.md.]`
- Architecture reasoning: `[State boundary, owner, public interface impact, data ownership impact, and verification proof.]`
- Domain language impact: `[State whether CONTEXT.md changed or why it did not.]`
- ADR impact: `[State whether a durable decision was added or why one was not needed.]`
- Security impact: `[State security/privacy implications or why none apply.]`
- Multi-agent coordination impact: `[State task split, merge order, conflict risk, and integration proof when this is part of split work.]`

## Collaboration Gate

- Assigned boundary: `[Name the owning module, workflow, interface, data concept, or owner.]`
- Changed-file allowlist: `[List the files, directories, generated artifacts, fixtures, tests, or docs this PR was allowed to edit.]`
- Forbidden files touched: `[State none, or explain each exception.]`
- Shared artifacts touched or consumed: `[List shared tests, fixtures, schemas, generated artifacts, snapshots, migrations, lockfiles, or contracts.]`
- Coordination note: `[Required for cross-boundary edits, shared artifact changes, downstream work, or merge-order dependency.]`
- Integration proof: `[State merge queue result, PR merge simulation, contract test, staging check, or final verification command.]`

## Verification

- [ ] `make verify` passed locally.
- [ ] Tests cover the changed behavior.
- [ ] Changed files match the declared task boundary, or the coordination note explains the exception.
- [ ] Multi-agent or multi-PR work was checked against the intended merged result.
- [ ] Documentation, generated files, and migrations are updated when relevant.
- [ ] No secrets, private data, or untrusted generated content are included.
