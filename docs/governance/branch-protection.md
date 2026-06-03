# Branch Protection And Rulesets

Documentation alone cannot enforce an AI coding collaboration contract. Configure collaboration gates so non-compliant work cannot merge. In GitHub, Actions calculate check results; branch protection, rulesets, CODEOWNERS, and merge queue decide whether those results block merging.

## Required Settings

For the default branch:

- Require pull requests before merging.
- Require at least one approval.
- Require review from CODEOWNERS when matching files change.
- Require status checks to pass before merging.
- Require the `make verify` GitHub Actions job.
- Require the collaboration gate check if the project has one for changed-file allowlists, shared artifact ownership, PR template completeness, or automated reviewer output.
- Enable merge queue, or run an equivalent PR merge simulation, for repositories with frequent parallel AI changes.
- Require branches to be up to date before merging when the repository has high merge conflict risk.
- Block force pushes.
- Block deletion of the default branch.
- Restrict who can dismiss reviews.

## Recommended Review Gates

Reviewers should reject a pull request when:

- It violates `AGENTS.md`.
- It uses domain language that conflicts with `CONTEXT.md`.
- It changes a hard-to-reverse decision without an ADR.
- It bypasses or weakens `make verify`.
- It changes security-sensitive behavior without a security review.
- It adds dependencies, services, storage, queues, or deployment changes without explaining the trade-off.
- It is part of multi-agent work but does not explain the assigned boundary, merge order, conflict risk, downstream contract dependency, and integration proof.
- Its changed files do not match the declared task boundary and it lacks a coordination note naming the owner, reason, and follow-up.
- It changes shared tests, fixtures, schemas, generated artifacts, snapshots, migrations, lockfiles, or contracts without naming the shared artifact owner.

## Multi-Agent Merge Gates

Parallel AI work should be judged on the integrated result, not only on each isolated PR. For split work that touches shared contracts, migrations, generated types, or cross-owner interfaces, require one of these proofs before merge:

- GitHub merge queue with required checks on merge groups.
- A local or CI PR merge simulation that applies the planned merge order and runs `make verify`.
- Contract tests that prove providers and consumers agree after generated artifacts are refreshed.
- Owner review from every boundary affected by the final integrated behavior.

## GitHub Implementation Pattern

Use GitHub Actions for automated evidence and GitHub rules for merge blocking:

- `make verify` runs format, lint, tests, contract checks, generated-artifact checks, and security checks.
- A collaboration gate job checks changed-file allowlists, shared artifact ownership, PR template fields, and automated reviewer output when the project supports those checks.
- Branch protection or rulesets require both jobs before merging.
- CODEOWNERS requires owner review for sensitive boundaries and shared artifacts.
- Merge queue runs required checks on merge groups so the integrated result, not just isolated branches, is validated.

## Initial Setup Checklist

1. Replace `[OWNER_HANDLE]` in `CODEOWNERS`.
2. Enable GitHub Actions for the repository.
3. Confirm the `Verify / make verify` check appears on pull requests.
4. Add that check to branch protection or a repository ruleset.
5. Add a collaboration gate check when the project has changed-file allowlists or automated reviewer output.
6. Configure merge queue or PR merge simulation for high-conflict repositories.
7. Confirm a test pull request cannot merge when `make verify` or the collaboration gate fails.
