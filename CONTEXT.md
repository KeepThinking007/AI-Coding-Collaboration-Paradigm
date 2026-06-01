# Project Domain Glossary

This file defines the project-specific language that humans and AI coding agents must use consistently. It is a glossary only. Implementation details, architecture decisions, roadmap notes, and task plans do not belong here.

## Language

**`[DOMAIN_TERM]`**:
`[Define the business or product concept in one or two sentences. State what it is, not how it is implemented.]`
_Avoid_: `[Synonyms or overloaded words the project should not use for this concept.]`

**`[RELATED_DOMAIN_TERM]`**:
`[Define the related concept and how it differs from the first term.]`
_Avoid_: `[Words that blur the distinction.]`

## Flagged Ambiguities

Record any term that has been used inconsistently, then state the chosen meaning.

Example:

**Account**:
Use `Account` only for the billing relationship. Use `User` for an authenticated person.
_Avoid_: using `Account` to mean both a company and a login identity.

## Example Dialogue

Developer: "When a `[DOMAIN_TERM]` changes, which `[RELATED_DOMAIN_TERM]` records are affected?"

Domain expert: "`[Answer using the canonical terms above.]`"

Developer: "So the code should not call this a `[DISALLOWED_SYNONYM]`?"

Domain expert: "Correct. Use `[DOMAIN_TERM]` because `[brief reason]`."

