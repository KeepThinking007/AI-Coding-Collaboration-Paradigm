# Adopting This Template For A Frontend/Backend Project

This guide explains how to use the AI Coding Collaboration Template in a project with separated frontend and backend code.

The template files are governance and instruction infrastructure. They are not application code. Your real product code should live in directories that you create for your project, then describe in `AGENTS.md`.

## Recommended Layout

A simple frontend/backend project can start with this layout:

```text
.
├── AGENTS.md
├── CONTEXT.md
├── Makefile
├── SECURITY.md
├── CODEOWNERS
├── frontend/
├── backend/
├── shared/
├── docs/
└── .github/
```

Directory responsibilities:

- `frontend/`: owns browser UI, routes, components, client-side state, frontend tests, and frontend build configuration.
- `backend/`: owns APIs, business services, persistence, authentication, authorization, background jobs, backend tests, and backend deployment configuration.
- `shared/`: owns stable cross-boundary contracts such as generated API types, schema definitions, SDKs, or simple shared value types.
- `docs/`: owns architecture notes, ADRs, governance guidance, runbooks, and adoption documentation.
- `.github/`: owns CI, PR templates, Copilot instructions, and repository governance.

The existing template files stay at the repository root so every AI agent can discover the same collaboration contract before editing either side of the application.

## Alternative Monorepo Layout

If the project expects multiple applications or packages, use an `apps/` and `packages/` layout:

```text
.
├── apps/
│   ├── web/
│   └── api/
├── packages/
│   └── shared/
├── AGENTS.md
├── CONTEXT.md
├── Makefile
├── SECURITY.md
├── CODEOWNERS
├── docs/
└── .github/
```

Use this when the project may grow into multiple frontends, workers, CLIs, SDKs, or services. Record the choice in an ADR if switching later would be expensive or surprising.

## What Code Goes Where

Put frontend code in `frontend/` or `apps/web/`:

- Pages, routes, layouts, and navigation.
- UI components and styling.
- Browser-side state management.
- API clients that call stable backend interfaces.
- Frontend tests and fixtures.

Put backend code in `backend/` or `apps/api/`:

- HTTP, RPC, GraphQL, or event handlers.
- Business workflows and domain services.
- Database access and migrations.
- Authentication and authorization.
- Background jobs, queues, scheduled tasks, and integrations.
- Backend tests and fixtures.

Put shared contracts in `shared/` or `packages/shared/`:

- Generated API types.
- Schema definitions.
- SDK entry points.
- Simple value objects that are intentionally shared.

Do not use `shared/` as a dumping ground. Shared code should be stable, small, and contract-oriented. UI components, database access, environment-specific configuration, and business workflows should stay out of `shared/`.

## AGENTS.md Example

Fill the `Architecture Boundaries` section in `AGENTS.md` with project-specific rules. Example:

```md
Project structure:
- `frontend/`: owns the browser UI, routes, components, client-side state, frontend tests, and frontend build configuration.
- `backend/`: owns APIs, business services, persistence, auth, background jobs, backend tests, and backend deployment configuration.
- `shared/`: owns stable cross-boundary contracts such as generated API types, schema definitions, SDKs, and simple shared value types.

Ownership rules:
- Frontend behavior is owned by the frontend team.
- Backend behavior, data access, auth, and integrations are owned by the backend team.
- Shared contracts are jointly owned and require review from both frontend and backend owners.

Allowed dependencies:
- `frontend/` may depend on `shared/`.
- `backend/` may depend on `shared/`.
- `shared/` must not depend on `frontend/` or `backend/`.

Forbidden dependencies:
- `frontend/` must not import backend internals.
- `backend/` must not import frontend components or browser-only code.
- `shared/` must not contain UI logic, database access, secrets, runtime environment loading, or service clients that hide network boundaries.

Public interfaces:
- Backend APIs and shared schemas are public contracts.
- Breaking API or schema changes require tests, migration notes, and owner review.

Data ownership:
- Backend owns persisted business data.
- Frontend may cache server data but must not redefine backend-owned business rules.
```

These rules tell AI agents where code belongs before they start editing. If a requested change would cross one of these boundaries, the agent should stop and ask or propose an ADR-backed design.

## CODEOWNERS Example

Use `CODEOWNERS` to make the ownership boundary enforceable in pull requests:

```text
/frontend/ @org/frontend-team
/backend/ @org/backend-team
/shared/ @org/frontend-team @org/backend-team
/AGENTS.md @org/architecture
/CONTEXT.md @org/product @org/architecture
/docs/adr/ @org/architecture
/.github/workflows/ @org/platform
/SECURITY.md @org/security
```

With GitHub branch protection set to require code owner review, an AI-generated pull request can change `backend/`, but it cannot merge until the backend owner approves it.

## make verify Example

Keep `make verify` as the only command that CI and agents need to know. Delegate to stack-specific commands inside it:

```make
.PHONY: verify verify-frontend verify-backend verify-shared

verify: verify-frontend verify-backend verify-shared

verify-frontend:
	cd frontend && npm run lint && npm test && npm run build

verify-backend:
	cd backend && make verify

verify-shared:
	cd shared && npm test
```

The exact commands should match your stack. The contract is that `make verify` proves the whole project is ready for review.

## API Contract Guidance

Choose one explicit place for cross-boundary contracts:

- OpenAPI, GraphQL schema, protobuf, or typed RPC definitions.
- Generated SDKs or generated types.
- Shared test fixtures that validate frontend/backend compatibility.

Avoid letting the frontend copy backend response shapes by hand. Avoid letting the backend import frontend types. If a contract changes, update the schema, generated artifacts, tests, and PR description together.

## ADR Triggers

Create an ADR when a frontend/backend decision is durable and non-obvious, such as:

- Choosing `frontend/` and `backend/` versus `apps/` and `packages/`.
- Choosing REST, GraphQL, typed RPC, or event-driven integration.
- Choosing where authentication sessions are owned.
- Choosing how generated API clients are produced and versioned.
- Introducing a shared package that many modules will depend on.

Do not create ADRs for routine component placement, simple endpoint additions, or reversible folder cleanup.

## Pull Request Flow

For a typical AI-assisted change:

1. The agent reads `AGENTS.md`, `CONTEXT.md`, relevant ADRs, and nearby code.
2. The agent identifies whether the work belongs in `frontend/`, `backend/`, or `shared/`.
3. For non-trivial work, the agent writes a short plan before editing.
4. The agent changes code inside the smallest ownership boundary.
5. The agent runs `make verify`.
6. The PR explains architecture, glossary, ADR, verification, and security impact.
7. CI runs `make verify`.
8. CODEOWNERS requests the right human reviewers.
9. Branch protection prevents merge until CI and required reviews pass.

This is how the template turns AI-generated code into governed collaboration instead of unbounded code generation.

## Multi-Agent Task Splitting

For parallel AI work across frontend, backend, and shared contracts, humans should define the split before agents start:

- The shared-contract PR owns schema, generated types, and compatibility notes.
- The backend PR owns API behavior, persistence, auth, jobs, and backend tests.
- The frontend PR owns UI behavior, client state, and frontend tests.
- Merge order should put shared contract changes before producers and consumers when compatibility requires it.
- Integration proof should include `make verify` on the final merged result and contract tests when public interfaces change.

Do not let each agent independently decide the cross-boundary contract. That produces local PRs that may pass in isolation but fail when merged.
