# Branch Protection And Rulesets

Documentation alone cannot enforce an AI coding collaboration contract. Configure GitHub branch protection or repository rulesets so non-compliant work cannot merge.

## Required Settings

For the default branch:

- Require pull requests before merging.
- Require at least one approval.
- Require review from CODEOWNERS when matching files change.
- Require status checks to pass before merging.
- Require the `make verify` GitHub Actions job.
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

## Initial Setup Checklist

1. Replace `[OWNER_HANDLE]` in `CODEOWNERS`.
2. Enable GitHub Actions for the repository.
3. Confirm the `Verify / make verify` check appears on pull requests.
4. Add that check to branch protection or a repository ruleset.
5. Confirm a test pull request cannot merge when `make verify` fails.

