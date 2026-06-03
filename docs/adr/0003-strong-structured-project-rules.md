# Use Strong Structured Project Rules

Status: accepted

We use a strong structured rule template as the core of this AI coding collaboration paradigm because teams need to build their own project-specific AI coding rules while keeping different humans and different AI tools aligned on architecture reasoning. Prior isolated benchmarks in `test/` showed that a plain document contract did not prove effectiveness: single-agent and multi-agent Treatment runs failed the defined thresholds. This means the template must require each durable rule to name scope, decision rule, stop condition, and proof instead of relying on broad prose.

We considered keeping the template as a lightweight free-text rulebook, making executable CI gates the main product, or only expanding the benchmark suite. Free text preserves flexibility but was too weak in benchmarked behavior. CI gates are necessary but too tool-specific to be the template's universal core. More benchmarking improves evidence but does not itself improve adoption quality. External engineering references point in the same direction: mature delivery systems measure both speed and instability, use small reviewable changes, protect branches with required checks and owners, validate public contracts, and test the merged result when concurrent work is risky.

The consequence is that `AGENTS.md` remains the canonical contract, but adopters must fill it as a project-specific rule system. Tool adapters point agents to the shared Architecture Reasoning Protocol. Executable checks such as boundary checks, contract tests, merge simulation, automated review, CODEOWNERS, and branch protection are recommended proof mechanisms, not hard-coded technology choices.

The V2 rerun reinforced this trade-off. Strong structured rules improved multi-agent average score, but did not eliminate coordination defects or merge conflicts. Therefore this ADR does not claim that documentation alone unifies AI coding behavior. It establishes the rule layer that executable checks, reviewer gates, and merge-result validation must enforce.
