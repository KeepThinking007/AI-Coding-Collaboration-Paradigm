# AI 编程协作范式 / AI Coding Collaboration Paradigm

一套面向大型项目的 AI 编程协作模板，让使用 Codex、Cursor、Claude Code、GitHub Copilot 等不同工具的开发者和 AI agents 共享同一套工程口径。

A reusable AI coding collaboration template for large projects. It helps developers and AI agents using Codex, Cursor, Claude Code, GitHub Copilot, and related tools work from one shared engineering contract.

这是一套强结构的项目规则与协作门禁模板。它不预设某一种通用架构，而是帮助团队写出自己的项目级 AI 编程规则，让不同人、不同 AI 工具共享同一套架构推理、领域语言、停止条件、任务边界协议、验证命令、协作门禁和 review 路径。

This is a strong structured project-rule and collaboration-gate template. Its job is not to prescribe one universal architecture. Its job is to help each team write its own project-specific AI coding rules so different humans and different AI tools use the same architecture reasoning, domain language, stop conditions, task boundary protocol, verification command, collaboration gates, and review path.

## 本项目是什么 / What This Is

本仓库不是某个具体业务项目，也不是某个技术栈脚手架。它是一套可复制到任意项目中的协作范式模板，用来规定 AI 在项目中如何理解目标、遵守架构边界、生成代码、验证结果、提交 PR，并接受 CI 和人工 review 的约束。

This repository is not an application template or a stack-specific starter. It is a collaboration template that any project can adopt to define how AI agents understand the project, respect architecture boundaries, generate code, verify changes, open pull requests, and pass CI plus human review.

采用者需要填写自己的项目目标、技术栈、目录职责、性能目标、安全要求、领域术语和架构决策。模板只提供通用结构，不替你的项目做业务和技术选择。

Adopters fill in their own product goals, stack, directory responsibilities, performance targets, security requirements, domain language, and architecture decisions. The template provides the structure; it does not choose your product or architecture for you.

## 为什么需要它 / Why It Exists

多人使用不同 AI 编程工具开发同一个大型项目时，如果没有共享上下文，AI 很容易各自按照局部任务乱写代码：重复造抽象、绕过边界、忽略历史决策、跳过验证，或者把临时修复变成长期架构。

When multiple people use different AI coding tools on the same large project, each agent can drift into local problem solving: inventing abstractions, crossing boundaries, ignoring prior decisions, skipping verification, or turning temporary fixes into architecture.

这套模板把项目上下文、编码规则、架构边界、验证命令、安全要求和 PR 治理放到清晰的位置，让 AI 在边界内工作，也让人类 review 和 CI 能把不符合规范的改动挡在合并前。

This template puts project context, coding rules, architecture boundaries, validation commands, security rules, and pull request governance in predictable places. Agents get clearer boundaries, and CI plus review can block non-compliant changes before merge.

单纯的说明文档不足以稳定多人 AI 协作。AI 编程协作范式要求每条长期项目规则都能说明 scope、decision rule、stop condition 和 proof；非平凡任务使用同一套架构推理协议，多 agent 工作使用人工主导的任务拆分协议。

A plain document contract is not enough by itself. The AI Coding Collaboration Paradigm requires each durable project rule to name its scope, decision rule, stop condition, and proof. Non-trivial work should use the same architecture reasoning protocol across tools, and multi-agent work should use a human-led task splitting protocol.

外部工程实践也指向同一个结论：交付质量需要同时衡量吞吐和稳定性，PR 需要可 review 的边界，公共接口需要契约检查，并行工作需要验证合并后的结果。在这套模板中，`AGENTS.md` 定义共享推理契约；`make verify`、CODEOWNERS、branch protection、merge queue 或 PR merge simulation、契约测试和自动 reviewer 检查把这份契约变成可执行的协作行为。

External engineering evidence points the same way: delivery quality needs both throughput and stability metrics, pull requests need reviewable boundaries, public interfaces need contract checks, and parallel work needs merge-result validation. In this template, `AGENTS.md` defines the shared reasoning contract; `make verify`, CODEOWNERS, branch protection, merge queue or PR merge simulation, contract tests, and automated reviewer checks turn that contract into enforceable collaboration behavior.

把模板复制到项目里只是开始，不等于完成接入。真实采用必须把规则连接到可执行边界检查、契约测试、合并结果验证和 reviewer gate。

Copying the template into a project is only the starting point, not adoption. Real adoption must connect the rules to executable boundary checks, contract tests, merge-result validation, and reviewer gates.

## 适合谁使用 / Who Should Use It

适合这些团队：

- 正在用多个 AI coding tools 协作开发一个项目。
- 项目会长期演进，而不是一次性原型。
- 代码库有明确的模块、领域、接口、数据或安全边界。
- 希望 AI 先理解系统，再写代码。
- 希望用 CI 和 PR 流程约束 AI 生成代码质量。

Use this when:

- Multiple AI coding tools are used on one project.
- The project is expected to live and grow, not just prove an idea once.
- The codebase has meaningful module, domain, API, data, or security boundaries.
- AI agents should understand the system before editing it.
- CI and pull request workflow should enforce quality for AI-generated code.

## 模板如何工作 / How The Template Works

核心原则：`AGENTS.md` 是唯一的 AI 协作事实源。

Core principle: `AGENTS.md` is the single source of truth for AI collaboration.

其他工具文件只做适配，不复制完整规则：

- `CLAUDE.md` 通过 `@AGENTS.md` 让 Claude Code 读取主契约。
- `.cursor/rules/000-use-agents-md.mdc` 指向 `AGENTS.md`，让 Cursor 使用同一套规则。
- `.github/copilot-instructions.md` 指向 `AGENTS.md`，让 GitHub Copilot 使用同一套规则。

Tool-specific files are adapters, not competing rulebooks:

- `CLAUDE.md` imports `AGENTS.md` for Claude Code.
- `.cursor/rules/000-use-agents-md.mdc` points Cursor to `AGENTS.md`.
- `.github/copilot-instructions.md` points GitHub Copilot to `AGENTS.md`.

验证原则：所有工具、人类开发者和 CI 都调用同一个命令。

Verification principle: every tool, developer, and CI job uses the same command.

```sh
make verify
```

在这个模板仓库中，`make verify` 检查模板自身是否完整。接入真实项目后，你应该把它映射到自己的格式化、lint、typecheck、测试、安全扫描、依赖审计、生成代码一致性检查等命令。

In this template repository, `make verify` checks that the template itself is complete. In an adopted project, map it to the project's real formatting, linting, typechecking, tests, security scans, dependency audits, generated-code checks, and documentation checks.

## 如何接入自己的项目 / How To Adopt It

1. 复制本仓库到你的项目，或把它作为 GitHub template repository 使用。
2. 替换所有方括号占位符，例如 `[PROJECT_NAME]`、`[SECURITY_CONTACT]`、`[DOMAIN_TERM]`。
3. 在 `AGENTS.md` 填写压缩但具体的项目简报、架构边界、编码规则、安全要求和验证要求；填写质量参考 `docs/adoption/agents-quality-guide.md`。
4. 在 `CONTEXT.md` 填写项目领域术语，只写业务语言，不写实现细节。
5. 在 `Makefile` 中让 `make verify` 调用你的真实项目检查，包括可行的边界检查、契约测试和生成物一致性检查。
6. 在 GitHub 中配置 branch protection 或 rulesets，让 `make verify` 对应的 CI check 成为必需状态检查。
7. 在 `CODEOWNERS` 中填写真实 owner，确保关键目录有人类 review。
8. 如果你的项目是前后端分离结构，参考 `docs/adoption/frontend-backend-project.md` 规划业务代码目录和边界。
9. 用 `AGENTS.md` 的 Rule Readiness Checklist 检查规则是否足够具体，能让不同人和不同 AI 工具做出一致架构判断。
10. 为非平凡任务启用协作门禁：任务边界、changed-file allowlist、共享产物 owner、coordination note、integration proof。
11. 确认协作门禁已映射到真实 review 或检查：PR 模板、CODEOWNERS、branch protection、merge queue、自动 reviewer 或 `make verify`。
12. 只有当决策重大、难逆转且有真实权衡时，才在 `docs/adr/` 添加 ADR。

1. Copy this repository into your project, or use it as a GitHub template repository.
2. Replace every bracketed placeholder such as `[PROJECT_NAME]`, `[SECURITY_CONTACT]`, and `[DOMAIN_TERM]`.
3. Fill `AGENTS.md` with a compressed but concrete project brief, architecture boundaries, coding rules, security requirements, and verification requirements; use `docs/adoption/agents-quality-guide.md` as the quality guide.
4. Fill `CONTEXT.md` with project domain language only. Do not put implementation details there.
5. Make `make verify` in `Makefile` run the real checks for your project, including practical boundary checks, contract tests, and generated-artifact consistency checks.
6. Configure GitHub branch protection or rulesets so the CI check for `make verify` is required.
7. Replace `CODEOWNERS` with real owners so important areas receive human review.
8. If your project separates frontend and backend code, use `docs/adoption/frontend-backend-project.md` to plan application directories and boundaries.
9. Use the Rule Readiness Checklist in `AGENTS.md` to confirm the project rules are specific enough for different people and different AI tools to make the same architecture judgment.
10. Enable collaboration gates for non-trivial work: task boundary, changed-file allowlist, shared artifact owner, coordination note, and integration proof.
11. Confirm collaboration gates map to real review or checks: PR templates, CODEOWNERS, branch protection, merge queue, automated reviewer output, or `make verify`.
12. Add ADRs under `docs/adr/` only for decisions that are important, hard to reverse, and based on real trade-offs.

## 文件与目录说明 / File And Directory Guide

```text
.
├── AGENTS.md
├── CLAUDE.md
├── CONTEXT.md
├── CODEOWNERS
├── Makefile
├── SECURITY.md
├── .cursor/rules/000-use-agents-md.mdc
├── .github/copilot-instructions.md
├── .github/pull_request_template.md
├── .github/workflows/ci.yml
├── docs/adoption/agents-quality-guide.md
├── docs/adoption/frontend-backend-project.md
├── docs/adr/
├── docs/governance/branch-protection.md
└── scripts/verify-template.sh
```

- `AGENTS.md`: AI coding agents 的主契约，包含项目简报、边界、规则、安全和验证要求。
- `CONTEXT.md`: 领域术语表，只定义项目语言，避免不同人和不同 AI 对概念理解不一致。
- `CLAUDE.md`: Claude Code 适配文件，通过 `@AGENTS.md` 读取主契约。
- `.cursor/rules/`: Cursor 适配规则目录。
- `.github/`: GitHub Copilot、PR 模板和 CI 工作流目录。
- `docs/adoption/`: 使用者接入指南，例如如何高质量填写 `AGENTS.md`、前后端分离项目如何放置业务代码。
- `docs/adr/`: 架构决策记录目录。
- `docs/governance/`: 分支保护、review 和合并门禁说明。
- `SECURITY.md`: 安全基线和威胁模型占位。
- `Makefile`: 统一验证入口。
- `scripts/`: 模板自检脚本。

- `AGENTS.md`: The main contract for AI coding agents: project brief, boundaries, rules, safety, and verification.
- `CONTEXT.md`: The domain glossary that keeps humans and agents aligned on project language.
- `CLAUDE.md`: Claude Code adapter that imports the main contract with `@AGENTS.md`.
- `.cursor/rules/`: Cursor adapter rules.
- `.github/`: GitHub Copilot instructions, pull request template, and CI workflow.
- `docs/adoption/`: Adoption guides, such as how to write a useful `AGENTS.md` and how to place application code in a frontend/backend project.
- `docs/adr/`: Architecture Decision Records.
- `docs/governance/`: Branch protection, review, and merge-gate guidance.
- `SECURITY.md`: Security baseline and threat model placeholders.
- `Makefile`: Unified verification entry point.
- `scripts/`: Template verification scripts.

## 如何填写关键文件 / How To Fill The Key Files

`AGENTS.md` 应该短而具体。写 AI 每次工作都必须知道的内容，例如项目目标、非目标、目录职责、公共接口、禁止依赖、性能目标、安全要求、验证命令和必须停下来问的问题。

`AGENTS.md` should be short and specific. Include what an agent must know in every task: project goals, non-goals, directory responsibilities, public interfaces, forbidden dependencies, performance targets, security requirements, verification commands, and cases where it must stop and ask.

规则质量要求：每条长期项目规则都应该说明 scope、decision rule、stop condition 和 proof。无法说明如何 review、check 或证明的规则只是建议，不是可执行协作规则。

Rule quality requirement: every durable project rule should identify its scope, decision rule, stop condition, and proof. A rule that cannot name how it is reviewed, checked, or otherwise proven is guidance, not an enforceable collaboration rule.

模板本身不会自动让 AI 具备架构判断力。采用者必须把真实项目事实写进 `AGENTS.md`，再用架构推理协议、任务拆分协议、`make verify`、CODEOWNERS、branch protection 和 PR review 把这些规则变成治理边界。填写示例见 `docs/adoption/agents-quality-guide.md`。

The template does not automatically give AI architectural judgment. Adopters must put real project facts into `AGENTS.md`, then use the architecture reasoning protocol, task splitting protocol, `make verify`, CODEOWNERS, branch protection, and PR review to turn those rules into governance boundaries. See `docs/adoption/agents-quality-guide.md` for examples.

`CONTEXT.md` 只写领域词汇。例如在一个电商项目中，`Order`、`Invoice`、`Customer` 这类词属于这里；数据库表、HTTP handler、缓存策略不属于这里。

`CONTEXT.md` is only for domain language. In an e-commerce project, terms such as `Order`, `Invoice`, and `Customer` belong here; database tables, HTTP handlers, and cache policies do not.

`docs/adr/` 只记录高价值决策。不要为每个库、每个小重构都写 ADR。只有当一个决定难以回滚、没有上下文会显得奇怪、并且确实比较过替代方案时，才写 ADR。

`docs/adr/` is for high-value decisions only. Do not create an ADR for every library or small refactor. Write one when a decision is hard to reverse, surprising without context, and based on a real comparison of alternatives.

## AI 工具兼容方式 / AI Tool Compatibility

默认支持：

- Codex 和其他读取 `AGENTS.md` 的 agents。
- Claude Code 通过 `CLAUDE.md` 导入 `AGENTS.md`。
- Cursor 通过 `.cursor/rules/000-use-agents-md.mdc` 读取规则。
- GitHub Copilot 通过 `.github/copilot-instructions.md` 读取规则。

Supported by default:

- Codex and other agents that read `AGENTS.md`.
- Claude Code through `CLAUDE.md` importing `AGENTS.md`.
- Cursor through `.cursor/rules/000-use-agents-md.mdc`.
- GitHub Copilot through `.github/copilot-instructions.md`.

如果未来添加 Gemini CLI、Aider、Cline、Windsurf 或其他工具，新增文件也应该指向 `AGENTS.md`，不要复制完整规则。

If you add Gemini CLI, Aider, Cline, Windsurf, or another tool later, the new adapter should point back to `AGENTS.md` instead of copying the full rules.

## 验证与治理 / Verification And Governance

本地运行：

Run locally:

```sh
make verify
```

PR 合并前应满足：

- `make verify` 对应的 CI check 通过。
- PR 模板中说明了变更、验证、架构推理、术语影响、ADR 影响、安全影响和多人协作影响。
- CODEOWNERS 要求的 owner 已 review。
- 变更没有绕过 `AGENTS.md`、`CONTEXT.md`、ADR 或安全基线。

Before merge:

- The CI check for `make verify` must pass.
- The pull request template should explain the change, verification, architecture reasoning, glossary impact, ADR impact, security impact, and multi-agent coordination impact.
- Required CODEOWNERS should review the change.
- The change must not bypass `AGENTS.md`, `CONTEXT.md`, ADRs, or the security baseline.

## 配置检查清单 / Customization Checklist

- [ ] 替换 `AGENTS.md` 中的 `[PROJECT_NAME]`。
- [ ] 填写项目目的、问题、非目标、用户、规模、性能和安全要求。
- [ ] 定义顶层目录职责和禁止依赖。
- [ ] 阅读 `docs/adoption/agents-quality-guide.md`，确认 `AGENTS.md` 足够具体，能让两个 agents 做出相同架构判断。
- [ ] 在 `CONTEXT.md` 填写真实领域术语。
- [ ] 替换 `CODEOWNERS` 中的 `@OWNER_HANDLE`。
- [ ] 替换 `SECURITY.md` 中的 `[SECURITY_CONTACT]`。
- [ ] 将 `make verify` 映射到真实项目检查。
- [ ] 为重要规则添加可执行边界检查、契约测试、生成物一致性检查，或明确需要的人类 review 证据。
- [ ] 启用 GitHub Actions。
- [ ] 配置 branch protection 或 rulesets，要求 verify check 通过。
- [ ] 定义 multi-agent 或 multi-PR 工作的任务拆分协议。
- [ ] 定义非平凡工作的协作门禁字段：assigned boundary、changed-file allowlist、forbidden files、shared artifacts、coordination note 和 integration proof。
- [ ] 确认共享产物有 owner，跨边界编辑需要 coordination note。
- [ ] 确认工具适配器都指向 `AGENTS.md` 和 architecture reasoning protocol。
- [ ] 只有当决策符合 ADR 政策时，才添加 ADR。

- [ ] Replace `[PROJECT_NAME]` in `AGENTS.md`.
- [ ] Fill project purpose, problem, non-goals, users, scale, performance, and security requirements.
- [ ] Define top-level directory responsibilities and forbidden dependencies.
- [ ] Review `docs/adoption/agents-quality-guide.md` and confirm `AGENTS.md` is specific enough for two agents to make the same architecture decision.
- [ ] Fill `CONTEXT.md` with real domain terms.
- [ ] Replace `@OWNER_HANDLE` in `CODEOWNERS`.
- [ ] Replace `[SECURITY_CONTACT]` in `SECURITY.md`.
- [ ] Map `make verify` to the real project checks.
- [ ] Add practical boundary checks, contract tests, generated-artifact checks, or required human review evidence for important rules.
- [ ] Enable GitHub Actions.
- [ ] Configure branch protection or rulesets to require the verify check.
- [ ] Define the task splitting protocol for multi-agent or multi-PR work.
- [ ] Define collaboration gate fields for non-trivial work: assigned boundary, changed-file allowlist, forbidden files, shared artifacts, coordination note, and integration proof.
- [ ] Confirm shared artifacts have owners and cross-boundary edits require coordination notes.
- [ ] Confirm tool adapters point agents to `AGENTS.md` and the architecture reasoning protocol.
- [ ] Add ADRs only for durable decisions that meet the ADR policy.

## 填写质量示例 / Example Requirement Quality

推荐这样写：

Prefer this:

中文语义：搜索 API 在 1000 并发用户下 p95 响应时间必须不超过 300 ms。

```md
The API must return search results within 300 ms at p95 for 1,000 concurrent users.
```

避免这样写：

Avoid this:

中文语义：API 应该快速且可扩展。

```md
The API should be fast and scalable.
```

具体、可验证、可审查的要求更容易让 AI 生成稳定代码，也更容易被 CI 和人工 review 约束。

Specific, verifiable, reviewable requirements make AI-generated code more stable and easier to govern with CI and human review.
