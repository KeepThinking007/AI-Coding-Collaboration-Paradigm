# Project Domain Glossary

This file defines the project-specific language that humans and AI coding agents must use consistently. It is a glossary only. Implementation details, architecture decisions, roadmap notes, and task plans do not belong here.

## Language

**Collaboration Gate**:
A pre-merge condition that proves a human-AI work unit respected project boundaries, review ownership, verification expectations, and integration requirements.
_Avoid_: using this term to mean only a CI job or only a GitHub Actions workflow.

**Task Boundary**:
The declared ownership area for a human-AI work unit, including the behavior, files, interfaces, and review owners that the work unit may change.
_Avoid_: using this term for a vague work category such as frontend or backend when a narrower owner or file set is known.

**Shared Artifact**:
A project asset that multiple work units may depend on, such as shared tests, fixtures, schemas, generated artifacts, snapshots, migrations, lockfiles, or public contracts.
_Avoid_: treating shared artifacts as incidental files that any agent may edit without ownership and integration proof.

**Coordination Note**:
The explicit explanation required when a work unit touches another boundary, changes a shared artifact, creates downstream work, or depends on a specific merge order.
_Avoid_: using this term for a generic status update that does not identify the boundary, reason, owner, and required follow-up.

**Integration Proof**:
Evidence that split work functions after the intended merge order, such as a merge queue result, PR merge simulation, contract test, staging check, or final verification command.
_Avoid_: treating isolated branch tests as integration proof for multi-agent work.

## Flagged Ambiguities

Record any term that has been used inconsistently, then state the chosen meaning.

**Gate**:
Use `Collaboration Gate` for the full pre-merge blocking condition. Use `CI check` only for automated commands that calculate part of the evidence.
_Avoid_: using `gate` to mean GitHub Actions alone.

## Example Dialogue

Developer: "This PR passes tests. Is that enough integration proof?"

Domain expert: "No. For multi-agent work, isolated tests are not integration proof. The merged result must be verified."

Developer: "The billing agent changed a shared fixture. Is that allowed?"

Domain expert: "Only with a coordination note naming the shared artifact owner and required integration proof."
