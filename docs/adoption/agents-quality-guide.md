# Writing A Useful AGENTS.md

This guide helps adopters fill `AGENTS.md` with facts that AI coding agents can actually use. The goal is not to write a long manual. The goal is to give agents concise project facts, boundaries, stop conditions, verification proof, and review paths.

Weak instructions produce weak AI behavior. If `AGENTS.md` says "keep code clean" or "make it scalable" without project-specific boundaries, each tool will guess differently. Strong instructions tell agents where code belongs, what must not change, what must be verified, and when to ask.

AI Coding Collaboration Paradigm principle: the template is a way for a team to build its own project-specific AI coding rules and collaboration gates. It should align the architecture reasoning of different humans using different AI tools, and it should make boundary, coordination, and integration evidence reviewable before merge.

## Evidence Base

This guidance is based on software-engineering governance patterns that remain important when AI agents write code: clear ownership, task splitting, review gates, contract tests, CI evidence, and validation of the merged result.

Useful references for adopters:

- DORA software delivery metrics: `https://dora.dev/guides/dora-metrics/`
- Google Engineering Practices on code review and small changes: `https://google.github.io/eng-practices/`
- GitHub pull request reviews: `https://docs.github.com/en/github/collaborating-with-issues-and-pull-requests/about-pull-request-reviews`
- GitHub required status checks: `https://docs.github.com/articles/about-status-checks`
- GitHub protected branches: `https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches`
- GitHub merge queue: `https://docs.github.com/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue/`
- GitHub CODEOWNERS: `https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners`
- Pact contract testing: `https://docs.pact.io/`
- SWE-bench: `https://github.com/SWE-bench/SWE-bench`
- SWE-bench Verified: `https://openai.com/index/introducing-swe-bench-verified/`
- SWE-CI: `https://arxiv.org/abs/2603.03823`
- CooperBench: `https://cooperbench.com/`
- SpecBench: `https://arxiv.org/abs/2605.21384`

Practical takeaways from that evidence:

- Measure both throughput and instability. A collaboration template should not optimize only for faster code generation; it should also measure regressions, rework, verification failures, and integration failures.
- Keep work units small and reviewable. Human-led task splitting is part of the architecture, not a scheduling detail.
- Treat public interfaces as contracts. Generated schemas, SDKs, event payloads, shared types, and API fixtures need contract tests or owner review before parallel work depends on them.
- Validate the merge result, not only each isolated branch. Multi-agent work needs merge queue behavior, PR merge simulation, or an equivalent integration check.
- Do not trust visible tests as the whole objective. Benchmarks and real projects both need hidden or downstream checks that catch boundary violations, reward hacking, and accidental coupling.
- Evaluate agents as collaborators. Multi-agent success depends on role division, answered questions, kept commitments, conflict handling, and verifiable coordination notes.

## Adoption Constraints

Adopters should treat this as the operating conclusion: the template can align reasoning better than an unstructured prompt, but it cannot by itself guarantee unified AI programming behavior across a project. Effectiveness requires executable constraints and review gates.

Recommended constraints:

- Assign owners for shared test files, fixtures, schemas, generated artifacts, and migration files, not only application directories.
- Add boundary checks that fail when a PR edits outside its assigned task boundary without an explicit coordination note.
- Add contract tests or generated-artifact checks before downstream agents consume changed public interfaces.
- Run PR merge simulation or merge queue checks for multi-agent work before approving any individual PR.
- Add an automated reviewer that checks PR template completeness, architecture reasoning, assigned boundary, changed-file allowlist, verification evidence, and missing ADR or glossary impact.
- Score coordination as a first-class quality signal. A PR that passes tests but creates unexplained conflicts or hidden downstream work is not a successful collaboration unit.

## Collaboration Gate Pattern

A collaboration gate is the pre-merge condition that proves a work unit respected the project contract. It is not the same thing as GitHub Actions. A CI job can calculate evidence, but branch protection, rulesets, merge queues, CODEOWNERS, and human owner review decide whether the work may merge.

For non-trivial work, require every PR or agent handoff to state:

- Assigned boundary: the owning module, workflow, interface, data concept, or owner.
- Changed-file allowlist: the files, directories, generated artifacts, fixtures, tests, or docs this work unit may edit.
- Forbidden files: private modules, shared assets, generated artifacts, migrations, secrets, or directories this work unit must not edit.
- Shared artifacts: shared tests, fixtures, schemas, generated artifacts, snapshots, migrations, lockfiles, or public contracts touched or consumed.
- Coordination note: the reason, owner, and follow-up when the work crosses a boundary or changes a shared artifact.
- Integration proof: merge queue result, PR merge simulation, contract test, staging check, or final verification command on the merged result.

Recommended default policy:

- Cross-boundary edits are blocked unless the PR includes a coordination note and the required owner review or integration proof.
- Isolated branch verification is not enough for multi-agent work.
- A PR that changes shared tests, fixtures, schemas, generated artifacts, snapshots, migrations, lockfiles, or contracts must identify the shared artifact owner.
- The integration owner must keep shared tests, fixtures, contract checks, and generated artifacts compatible with the final merged behavior.
- A downstream PR may consume a changed contract only after the contract owner has provided the contract or generated-artifact proof.
- An automated reviewer should fail the PR when the changed files do not match the declared boundary and no coordination note exists.

Strong boundary declaration:

```md
Assigned boundary: `backend/billing` invoice summary behavior.
Changed-file allowlist: `backend/billing/**`, billing tests, and generated billing fixtures.
Forbidden files: `backend/accounts/store.ts`, frontend helpers, shared contract files unless the contract owner approves.
Shared artifacts: consumes `shared/contracts/invoice-summary.ts`; does not edit it.
Coordination note: frontend needs a follow-up PR after the shared contract owner lands the generated type.
Integration proof: contract tests plus PR merge simulation in shared, backend, frontend order.
```

Weak boundary declaration:

```md
This is a backend task. I ran tests.
```

Why it matters: isolated PRs can pass their own checks while still creating integration failures, merge conflicts, or unexplained cross-boundary changes.

## AI Coding Collaboration Paradigm Fill-In Checklist

Use this checklist when adapting the template to a real repository. A section is not complete until it names real owners, directories, interfaces, commands, or review evidence.

- Project brief: name the project, primary users, non-goals, target scale, performance targets, security requirements, and likely future direction.
- Architecture boundaries: map top-level directories and important modules to ownership, allowed dependencies, forbidden dependencies, public interfaces, data ownership, and review ownership.
- Durable rules: rewrite each important rule with scope, decision rule, stop condition, and proof.
- Multi-agent task splitting: define shared goal, PR boundaries, contract order, shared artifact ownership, conflict risk, review path, and integration proof.
- Collaboration gates: define assigned boundary, changed-file allowlist, forbidden files, shared artifacts, coordination note, and integration proof for non-trivial work.
- Governance: connect the rules to `make verify`, CODEOWNERS, branch protection, merge queue or merge simulation, automated reviewer output, and human owner review.

Weak fill-in:

```md
Project structure: frontend, backend, shared.
Verification: run tests.
Multi-agent work: split tasks clearly.
```

Strong fill-in:

```md
Project structure: `frontend/` owns browser routes and UI state; `backend/billing/` owns invoice generation; `shared/contracts/` owns generated billing DTOs.
Verification: `make verify` runs format, typecheck, unit tests, boundary import checks, contract compatibility checks, and generated-artifact consistency.
Multi-agent work: contract owner lands `shared/contracts/**` first; backend and frontend PRs consume it; merge queue verifies the combined result before merge.
```

Use the weak form only as a drafting note. The strong form is the level of detail required before relying on AI agents to make consistent project decisions.

## Isolated Paradigm Testing

This template does not ship a benchmark harness by default. Teams that want stronger evidence should run isolated experiments outside the application template:

- Compare at least two or three conditions, such as no shared contract, the published collaboration contract, and a proposed change to that contract.
- Keep the same tasks, model, seed, and replication count across conditions.
- Measure final merged verification, coordination defects, merge conflicts, hard failures, boundary violations, and review cost.
- Include hidden checks for shared artifacts and downstream contract drift, not only visible unit tests.
- Treat the benchmark as a falsification tool. Passing tests should not be used as proof unless the checks cover the collaboration rule being claimed.

## Good AGENTS.md Criteria

A useful `AGENTS.md` should be:

- Specific enough that two different agents choose the same directory for the same change.
- Specific enough that two different human-AI work units identify the same owner, public interface impact, stop condition, and verification proof.
- Concrete enough that reviewers can reject a PR for violating it.
- Short enough to load reliably in agent context.
- Project-specific rather than a generic coding style essay.
- Clear about what is unknown and must be asked before implementation.

## Strong Structured Rule Criteria

Every durable rule should answer:

- Scope: which boundary, module, data concept, public interface, workflow, or owner does the rule govern?
- Decision rule: what must an agent do or avoid?
- Stop condition: when must an agent pause and ask instead of implementing?
- Proof: what test, check, review, owner approval, generated artifact, migration, or document proves the rule was followed?

Weak:

```md
Keep billing and accounts separate.
```

Strong:

```md
Scope: `backend/billing` and `backend/accounts`.
Decision rule: billing may read account status only through `backend/accounts/public.ts`; it must not import account stores or update account lifecycle state.
Stop condition: pause before changing account status meanings, account lifecycle transitions, or persisted account data.
Proof: boundary import check passes, billing tests cover the integration, and CODEOWNERS for billing and accounts approve shared behavior changes.
```

Why it matters: agents can follow rules only when rules produce a decision. A rule without proof cannot reliably become review evidence.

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

## Architecture Reasoning Protocol

For non-trivial work, `AGENTS.md` should require agents to state the same reasoning path before editing or in the PR:

- Goal: what behavior changes?
- Boundary: who owns the behavior and files?
- Public interface: does this affect API, schema, event, CLI, package, generated contract, migration, or documented workflow?
- Data ownership: whose data is read or written, and through what stable interface?
- Domain language: does `CONTEXT.md` need a new or changed term?
- ADR impact: is there a hard-to-reverse trade-off?
- Security and privacy: does this affect auth, secrets, PII, audit, logging, validation, or compliance?
- Dependency and operations: does this add or alter dependencies, services, queues, caches, jobs, build steps, deployment, performance, or observability?
- Verification: what checks and owner reviews prove the change safe?
- Stop or proceed: what unresolved fact would block safe implementation?

This protocol is the main mechanism for aligning different AI tools. Tool adapters should point to it instead of copying the project rules.

## Task Splitting Protocol

For multi-agent or multi-PR work, humans should lead the architecture split and AI should check it.

Before assigning parallel AI tasks, record:

- Shared goal: the final integrated behavior.
- PR boundaries: what each PR owns.
- Public contract order: which schema, shared type, SDK, event, or migration must land first.
- Shared artifact ownership: who may edit shared tests, fixtures, generated artifacts, snapshots, schemas, migrations, or lockfiles.
- Conflict risk: which files or interfaces may be touched by multiple PRs.
- Review path: which owners approve each PR and the final integration.
- Integration proof: which merge queue, staging check, contract test, or PR merge simulation proves the pieces work together.

Weak:

```md
Three agents can work on frontend, backend, and shared code.
```

Strong:

```md
Shared PR updates `shared/contracts/openapi.yaml` and generated types first.
Backend PR implements the new response from the generated type only.
Frontend PR consumes the generated client only.
Merge order is shared, backend, frontend.
Integration proof is contract tests plus `make verify` on the merge result.
```

Why it matters: prior benchmark runs showed that independent agent work can pass local verification while still failing final integration or producing merge conflicts.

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

## Recommended Executable Constraints

The template stays tool-neutral, but teams should map important rules to project-specific checks where practical:

- Boundary checks: forbidden imports, package dependency rules, private module access, service call direction, direct data writes.
- Contract tests: OpenAPI, GraphQL, protobuf, SDK generation, event schemas, shared types, fixtures, consumer-driven contracts.
- Generated-artifact checks: clients, migrations, snapshots, schemas, docs, lockfiles, codegen consistency.
- Security checks: secrets, unsafe logging, auth-sensitive paths, dependency risk, prompt-injection-like content in untrusted files.
- PR checks: required `make verify`, CODEOWNERS, branch protection, merge queue, PR template completeness.
- Review checks: architecture impact, glossary impact, ADR impact, verification evidence, security impact, multi-agent coordination impact.

If a rule cannot be automated, state the human review evidence required to accept the risk.

## Rule Readiness Checklist

Before treating the template as ready for a real project, confirm:

- `AGENTS.md` names the project, users, problem, non-goals, scale, performance targets, security requirements, and future direction.
- Every top-level application directory and important internal module has an owner and responsibility.
- Allowed and forbidden dependencies are explicit enough to review or check.
- Public interfaces and compatibility expectations are named.
- Data ownership prevents direct cross-module writes or private-state access.
- `CONTEXT.md` defines project domain terms without implementation details.
- ADR rules are understood and used only for durable decisions.
- `make verify` runs the real checks required before merge.
- Important rules name proof: automated check, owner review, generated artifact, migration, security review, or other evidence.
- CODEOWNERS maps critical directories to human reviewers.
- Branch protection requires the verify check and code owner review.
- Multi-agent task splitting defines owner, merge order, conflict risk, and integration proof.
- Tool adapters point to `AGENTS.md` and the Architecture Reasoning Protocol.

If these checks are not true, the template is installed but not yet operational.

## Legacy Review Checklist For Adopters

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
