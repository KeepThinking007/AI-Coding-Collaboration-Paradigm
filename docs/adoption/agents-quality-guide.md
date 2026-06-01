# Writing A Useful AGENTS.md

This guide helps adopters fill `AGENTS.md` with facts that AI coding agents can actually use. The goal is not to write a long manual. The goal is to give agents concise project facts, boundaries, and stop conditions.

Weak instructions produce weak AI behavior. If `AGENTS.md` says "keep code clean" or "make it scalable" without project-specific boundaries, each tool will guess differently. Strong instructions tell agents where code belongs, what must not change, what must be verified, and when to ask.

## Good AGENTS.md Criteria

A useful `AGENTS.md` should be:

- Specific enough that two different agents choose the same directory for the same change.
- Concrete enough that reviewers can reject a PR for violating it.
- Short enough to load reliably in agent context.
- Project-specific rather than a generic coding style essay.
- Clear about what is unknown and must be asked before implementation.

## Project Brief

Weak:

```md
Purpose: Build a scalable SaaS platform.
```

Strong:

```md
Purpose: Provide self-service subscription billing for B2B teams that sell usage-based plans.
Problem: Finance teams currently reconcile invoices manually across CRM, payment, and product-usage exports.
Non-goals: This project does not own CRM lead management or payment card vaulting.
Target scale: 500 tenants, 5 million usage events per day, invoice generation under 10 minutes per tenant.
```

Why it matters: agents need to know what the project is not trying to solve. Non-goals prevent local fixes from expanding the system in the wrong direction.

## Directory Responsibilities

Weak:

```md
Project structure: frontend, backend, and shared code.
```

Strong:

```md
Project structure:
- `frontend/`: owns browser routes, UI components, client-side state, and frontend tests.
- `backend/`: owns APIs, business workflows, persistence, auth, background jobs, and backend tests.
- `shared/`: owns generated API types and schema definitions only.
```

Why it matters: agents should be able to decide where a change belongs before editing. A vague directory list does not create an ownership boundary.

## Dependency Rules

Weak:

```md
Keep modules separated.
```

Strong:

```md
Allowed dependencies:
- `frontend/` may depend on `shared/`.
- `backend/` may depend on `shared/`.
- `shared/` must not depend on `frontend/` or `backend/`.

Forbidden dependencies:
- `frontend/` must not import backend internals.
- `backend/` must not import browser-only code.
- `shared/` must not contain UI logic, database access, secrets, or runtime environment loading.
```

Why it matters: allowed and forbidden dependencies turn architecture into something reviewers and CI can check.

## Public Interfaces

Weak:

```md
Avoid breaking APIs.
```

Strong:

```md
Public interfaces:
- REST routes under `/api/v1` are stable external contracts.
- OpenAPI schemas in `shared/contracts/openapi.yaml` are the source of truth.
- Breaking API changes require an ADR, migration notes, compatibility tests, and review from frontend and backend owners.
```

Why it matters: agents need to know which interfaces are stable and what extra work is required when they change.

## Data Ownership

Weak:

```md
Use the database carefully.
```

Strong:

```md
Data ownership:
- `backend/billing` owns invoices, invoice lines, credits, and payment status.
- `backend/accounts` owns tenants, users, roles, and account lifecycle.
- Other modules may reference billing data by stable IDs but must not update billing tables directly.
```

Why it matters: data ownership prevents agents from fixing one module by reaching into another module's tables or private state.

## Verification Contract

Weak:

```md
Run tests before finishing.
```

Strong:

```md
Verification:
- Run `make verify` before claiming completion.
- `make verify` must run format checks, lint, typecheck, unit tests, integration tests, contract tests, and dependency audit.
- If a migration changes persisted data, also run `make verify-migrations`.
```

Why it matters: one stable command lets every agent, developer, and CI job use the same definition of done.

## Stop Conditions

Weak:

```md
Ask when unsure.
```

Strong:

```md
Pause and ask before proceeding when:
- A change crosses frontend/backend/shared boundaries.
- A public API, schema, event, or migration compatibility rule is unclear.
- A security, privacy, or compliance impact is possible.
- A new dependency, service, storage layer, queue, or code generator seems necessary.
- The requested behavior conflicts with an ADR or existing domain glossary term.
```

Why it matters: agents are useful when they can continue safely, but architecture-sensitive ambiguity should stop implementation.

## Review Checklist For Adopters

Before treating the template as ready for a real project, confirm:

- `AGENTS.md` names the project, users, problem, non-goals, scale, performance targets, and security requirements.
- Every top-level application directory has an owner and responsibility.
- Allowed and forbidden dependencies are explicit.
- Public interfaces and compatibility expectations are named.
- Data ownership is clear enough to prevent direct cross-module writes.
- `CONTEXT.md` defines project domain terms without implementation details.
- `make verify` runs the real checks required before merge.
- `CODEOWNERS` maps critical directories to human reviewers.
- Branch protection requires the verify check and code owner review.
- ADR rules are understood and used only for durable decisions.

If these checks are not true, the template is installed but not yet operational.

