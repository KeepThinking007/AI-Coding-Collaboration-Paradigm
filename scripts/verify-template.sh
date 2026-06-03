#!/bin/sh
set -eu

fail() {
  printf '%s\n' "verify-template: $1" >&2
  exit 1
}

require_file() {
  [ -f "$1" ] || fail "missing required file: $1"
}

require_text() {
  file="$1"
  text="$2"
  grep -Fq "$text" "$file" || fail "missing text in $file: $text"
}

required_files='
README.md
AGENTS.md
CONTEXT.md
CLAUDE.md
Makefile
SECURITY.md
CODEOWNERS
.cursor/rules/000-use-agents-md.mdc
.github/copilot-instructions.md
.github/pull_request_template.md
.github/workflows/ci.yml
docs/adoption/agents-quality-guide.md
docs/adoption/frontend-backend-project.md
docs/adr/README.md
docs/adr/0001-agents-md-as-canonical-instruction-source.md
docs/adr/0002-make-verify-as-validation-contract.md
docs/adr/0003-strong-structured-project-rules.md
docs/governance/branch-protection.md
scripts/verify-template.sh
'

for file in $required_files; do
  require_file "$file"
done

require_text README.md "AI Coding Collaboration Paradigm"
require_text README.md "make verify"
require_text AGENTS.md "AI Coding Collaboration Contract"
require_text AGENTS.md "AI Coding Collaboration Paradigm"
require_text AGENTS.md "Adopter Fill-In Workflow"
require_text AGENTS.md "Missing Information Policy"
require_text AGENTS.md "AI Safety Rules"
require_text AGENTS.md "make verify"
require_text AGENTS.md "Architecture Reasoning Protocol"
require_text AGENTS.md "Human-Led Task Splitting Protocol"
require_text AGENTS.md "Recommended Executable Constraints"
require_text AGENTS.md "Rule Readiness Checklist"
require_text AGENTS.md "Shared artifact ownership"
require_text AGENTS.md "Collaboration Gate Protocol"
require_text AGENTS.md "Changed-file allowlist"
require_text AGENTS.md "Coordination note"
require_text AGENTS.md "Integration proof"
require_text CONTEXT.md "glossary only"
require_text CONTEXT.md "Collaboration Gate"
require_text CONTEXT.md "Task Boundary"
require_text CONTEXT.md "Shared Artifact"
require_text CONTEXT.md "Coordination Note"
require_text CONTEXT.md "Integration Proof"
require_text CLAUDE.md "@AGENTS.md"
require_text CLAUDE.md "Architecture Reasoning Protocol"
require_text CLAUDE.md "Collaboration Gate Protocol"
require_text .cursor/rules/000-use-agents-md.mdc "AGENTS.md"
require_text .cursor/rules/000-use-agents-md.mdc "Human-Led Task Splitting Protocol"
require_text .cursor/rules/000-use-agents-md.mdc "Collaboration Gate Protocol"
require_text .github/copilot-instructions.md "AGENTS.md"
require_text .github/copilot-instructions.md "Architecture Reasoning Protocol"
require_text .github/copilot-instructions.md "Collaboration Gate Protocol"
require_text .github/pull_request_template.md "Collaboration Gate"
require_text .github/pull_request_template.md "Changed-file allowlist"
require_text .github/pull_request_template.md "Coordination note"
require_text .github/pull_request_template.md "Integration proof"
require_text .github/workflows/ci.yml "make verify"
require_text docs/adoption/frontend-backend-project.md "frontend/"
require_text docs/adoption/frontend-backend-project.md "backend/"
require_text docs/adoption/frontend-backend-project.md "shared/"
require_text docs/adoption/frontend-backend-project.md "AGENTS.md"
require_text docs/adoption/frontend-backend-project.md "CODEOWNERS"
require_text docs/adoption/frontend-backend-project.md "make verify"
require_text docs/adoption/frontend-backend-project.md "Multi-Agent Task Splitting"
require_text README.md "docs/adoption/frontend-backend-project.md"
require_text docs/adoption/agents-quality-guide.md "Good AGENTS.md Criteria"
require_text docs/adoption/agents-quality-guide.md "Directory Responsibilities"
require_text docs/adoption/agents-quality-guide.md "Public Interfaces"
require_text docs/adoption/agents-quality-guide.md "Stop Conditions"
require_text docs/adoption/agents-quality-guide.md "Strong Structured Rule Criteria"
require_text docs/adoption/agents-quality-guide.md "Architecture Reasoning Protocol"
require_text docs/adoption/agents-quality-guide.md "Task Splitting Protocol"
require_text docs/adoption/agents-quality-guide.md "Rule Readiness Checklist"
require_text docs/adoption/agents-quality-guide.md "Adoption Constraints"
require_text docs/adoption/agents-quality-guide.md "Collaboration Gate Pattern"
require_text docs/adoption/agents-quality-guide.md "AI Coding Collaboration Paradigm Fill-In Checklist"
require_text docs/adoption/agents-quality-guide.md "Isolated Paradigm Testing"
require_text docs/adoption/agents-quality-guide.md "changed-file allowlist"
require_text README.md "docs/adoption/agents-quality-guide.md"
require_text docs/governance/branch-protection.md "Require status checks"
require_text docs/governance/branch-protection.md "GitHub Implementation Pattern"
require_text docs/governance/branch-protection.md "collaboration gate"
require_text SECURITY.md "AI-Assisted Development Baseline"
require_text docs/adr/README.md "hard to reverse"
require_text docs/adr/0003-strong-structured-project-rules.md "strong structured rule template"

grep -Eq '^verify:' Makefile || fail "Makefile must define verify target"

if grep -RIn -E '[T]ODO|[F]IXME' README.md AGENTS.md CONTEXT.md CLAUDE.md Makefile SECURITY.md CODEOWNERS .cursor .github docs >/tmp/verify-template-todos.txt 2>/dev/null; then
  cat /tmp/verify-template-todos.txt >&2
  fail "template should use explicit placeholders, not task markers"
fi

if grep -RIn -E '\bV[0-9]+\b' README.md AGENTS.md CONTEXT.md CLAUDE.md Makefile SECURITY.md CODEOWNERS .cursor .github docs scripts >/tmp/verify-template-version-tags.txt 2>/dev/null; then
  cat /tmp/verify-template-version-tags.txt >&2
  fail "release-facing template docs should use stable paradigm names, not version labels"
fi

if find . -name .DS_Store -print | grep -q .; then
  find . -name .DS_Store -print >&2
  fail "remove macOS .DS_Store files before publishing the template"
fi

printf '%s\n' "Template verification passed."
