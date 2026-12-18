# Enforced Rules Reference

> **~145+ rules** across **24 categories**, sourced from policy files, skills, prompts, and copilot instructions.

---

## Enforcement Summary

| Type                   | Count | Description                                                                                               |
| ---------------------- | ----- | --------------------------------------------------------------------------------------------------------- |
| **Programmatic**       | ~3    | Branch policies (Tier 2+), CI build gates                                                                 |
| **Mandatory Protocol** | ~10   | Explicitly marked MUST/MANDATORY (testing, trust self-check, human decision points, Work Item tracking, etc.) |
| **Convention**         | ~117  | Enforced through prompt instructions, skill definitions, and agent self-checks                            |

---

## 1. Git Hygiene

| #   | Rule                                                                   | Source                                              | Enforcement |
| --- | ---------------------------------------------------------------------- | --------------------------------------------------- | ----------- |
| 1.1 | `git pull --rebase` before ANY work — non-negotiable                   | git-hygiene.md, constitution.prompt.md, subagent.md | Convention  |
| 1.2 | Commit messages must explain WHY; format: `<type> <Work Item Reference>: <desc>` | git-hygiene.md, copilot-instructions.md             | Convention  |
| 1.3 | Push when work is complete — work is NOT done until push succeeds      | git-hygiene.md, subagent.md                         | Convention  |
| 1.4 | Never say "ready to push when you are" — agent MUST push               | git-hygiene.md                                      | Convention  |
| 1.5 | Session end: `git add . → commit → pull --rebase → push → verify`      | git-hygiene.md                                      | Convention  |
| 1.6 | After each meaningful edit: `git add . && git commit`                  | git-hygiene.md                                      | Convention  |
| 1.7 | Run `npm test` before `git commit`; fix failures before committing     | copilot-instructions.md                             | Convention  |

## 2. Testing

| #    | Rule                                                                           | Source                          | Enforcement |
| ---- | ------------------------------------------------------------------------------ | ------------------------------- | ----------- |
| 2.1  | **Every code change MUST include tests** — no exceptions                       | copilot-instructions.md         | Mandatory   |
| 2.2  | Write/update a failing test BEFORE writing code (TDD)                          | copilot-instructions.md, tdd.md | Convention  |
| 2.3  | All tests must pass before commit                                              | copilot-instructions.md         | Convention  |
| 2.4  | 80%+ coverage on business logic; no untested public API endpoints              | copilot-instructions.md         | Convention  |
| 2.5  | New `.ts`/`.tsx` file = new `.test.ts`/`.test.tsx` file                        | copilot-instructions.md         | Convention  |
| 2.6  | Unit → `tests/Unit/`, Integration → `tests/Integration/`, BDD → `specs/steps/` | copilot-instructions.md         | Convention  |
| 2.7  | Test stack: Vitest + `@testing-library/react`                                  | copilot-instructions.md         | Convention  |
| 2.8  | Testing pyramid: 70% unit, 20% integration, 10% E2E                            | testing-strategy.md             | Convention  |
| 2.9  | TDD cycle: Red → Green → Refactor                                              | tdd.md                          | Convention  |
| 2.10 | PRs lacking test results must not be approved                                  | code-review.md                  | Convention  |

## 3. Security

| #   | Rule                                                                   | Source                                     | Enforcement |
| --- | ---------------------------------------------------------------------- | ------------------------------------------ | ----------- |
| 3.1 | Never commit secrets — use env vars or Key Vault                       | WORKSPACE-RULES.md, constitution.prompt.md | Convention  |
| 3.2 | Commit only `*.example` variants of config files                       | WORKSPACE-RULES.md                         | Convention  |
| 3.3 | Agents MUST NOT echo/log/embed secrets in any output                   | continuous-trust.md                        | Convention  |
| 3.4 | Credentials in tool results must be flagged and redacted               | continuous-trust.md                        | Convention  |
| 3.5 | NEVER modify security-sensitive files without ring owner authorization | continuous-trust.md                        | Convention  |
| 3.6 | Review: inputs validated, no injection, auth correct, deps current     | code-review.md                             | Convention  |
| 3.7 | Zero-trust model: verify every request, assume breach, least privilege | security-agent.md                          | Convention  |

## 4. Code Style & Code Review

| #    | Rule                                                                                 | Source                  | Enforcement      |
| ---- | ------------------------------------------------------------------------------------ | ----------------------- | ---------------- |
| 4.1  | Prefer clarity over cleverness                                                       | copilot-instructions.md | Convention       |
| 4.2  | Small, focused functions                                                             | copilot-instructions.md | Convention       |
| 4.3  | Descriptive naming                                                                   | copilot-instructions.md | Convention       |
| 4.4  | Document public APIs                                                                 | copilot-instructions.md | Convention       |
| 4.5  | **Code review MANDATORY for ALL tiers**                                              | code-review.md          | Mandatory        |
| 4.6  | Label severity: `NIT`, `SUGGESTION`, `MINOR`, `MAJOR`, `CRITICAL`                    | code-review.md          | Convention       |
| 4.7  | Target 1 working day review turnaround                                               | code-review.md          | Convention       |
| 4.8  | Five review dimensions: correctness, maintainability, security, performance, testing | code-review.md          | Convention       |
| 4.9  | One logical change per PR; PRs must be small and focused                             | code-review.md          | Convention       |
| 4.10 | PR description: Why / What / How Tested / Risks                                      | code-review.md          | Convention       |
| 4.11 | Tier 2+: min 2 reviewers, no self-approval, build validation required                | code-review.md          | **Programmatic** |
| 4.12 | CRITICAL severity blocks merge                                                       | code-review.md          | Convention       |

## 5. Continuous Trust

| #    | Rule                                                                           | Source                                  | Enforcement |
| ---- | ------------------------------------------------------------------------------ | --------------------------------------- | ----------- |
| 5.1  | **All agents MUST run Continuous Trust Self-Check before submitting reports**  | WORKSPACE-RULES.md, continuous-trust.md | Mandatory   |
| 5.2  | No agent may access/modify resources outside delegated scope                   | continuous-trust.md                     | Convention  |
| 5.3  | Every tool invocation must be traceable to the delegation contract             | continuous-trust.md                     | Convention  |
| 5.4  | Agents MUST use assigned model; no switching without re-consulting             | continuous-trust.md                     | Convention  |
| 5.5  | No swallowed errors — failures must be reported                                | continuous-trust.md                     | Convention  |
| 5.6  | Never report COMPLETED when artifacts are missing                              | continuous-trust.md                     | Convention  |
| 5.7  | Elevated access requires escalation; no self-authorization                     | continuous-trust.md                     | Convention  |
| 5.8  | Three monitored categories: security misuse, tool drift, silent failures       | WORKSPACE-RULES.md                      | Convention  |
| 5.9  | Ring gates MUST include a Trust Audit — CRITICAL/MAJOR exceptions block gate   | WORKSPACE-RULES.md                      | Convention  |
| 5.10 | Targets: 100% self-check compliance, <5% exception rate, >80% self-report rate | continuous-trust.md                     | Convention  |

## 6. Human Decision Points

| #   | Rule                                                                                          | Source                                           | Enforcement |
| --- | --------------------------------------------------------------------------------------------- | ------------------------------------------------ | ----------- |
| 6.1 | **Agents do NOT make human decisions** — STOP, PRESENT, WAIT, RECORD, PROCEED                 | human-decision-points.md, constitution.prompt.md | Mandatory   |
| 6.2 | No timeout, no default, no auto-approve at decision gates                                     | human-decision-points.md                         | Convention  |
| 6.3 | Bypassing a human decision point = CRITICAL trust exception                                   | human-decision-points.md                         | Convention  |
| 6.4 | 39 defined decision points across all tiers (v7: +4 for Agent Teams, effort, DMAIC, PI)            | human-decision-points.md                         | Convention  |
| 6.5 | No autonomous work without human session objectives (DP-30)                                   | human-decision-points.md                         | Convention  |
| 6.6 | Ring gate reviews require explicit approval before advancing                                  | human-decision-points.md                         | Convention  |
| 6.7 | Production decisions: present evidence, state authorization scope, wait for explicit approval | human-decision-points.md                         | Convention  |

## 7. Decision Traceability

| #   | Rule                                                                    | Source                                       | Enforcement |
| --- | ----------------------------------------------------------------------- | -------------------------------------------- | ----------- |
| 7.1 | **Four pillars required**: Decision, Policy, Authority, Accountability  | WORKSPACE-RULES.md, decision-traceability.md | Mandatory   |
| 7.2 | Canonical location: `docs/Governance/decisions/decision-log.md`         | decision-traceability.md                     | Convention  |
| 7.3 | Scope changes, risk acceptances, policy exceptions MUST be logged       | WORKSPACE-RULES.md                           | Convention  |
| 7.4 | Nine decision categories require traceability                           | decision-traceability.md                     | Convention  |
| 7.5 | ADRs MUST have a corresponding DEC-NNN entry                            | decision-traceability.md                     | Convention  |
| 7.6 | Targets: 100% capture rate, 100% four-pillar completeness               | decision-traceability.md                     | Convention  |
| 7.7 | Agents MUST never decide outside delegated authority without escalation | decision-traceability.md                     | Convention  |

## 8. Decision Review

| #   | Rule                                                                       | Source                                     | Enforcement |
| --- | -------------------------------------------------------------------------- | ------------------------------------------ | ----------- |
| 8.1 | **Every design decision reviewed by matching reviewer on alternate model** | constitution.prompt.md, decision-review.md | Mandatory   |
| 8.2 | Cross-provider preferred (e.g., Anthropic → OpenAI)                        | decision-review.md                         | Convention  |
| 8.3 | Improvements captured as Work Items, user approves                      | decision-review.md                         | Convention  |
| 8.4 | System MUST stop and wait for user approval after review                   | decision-review.md                         | Convention  |

## 9. Agent Behavior & Execution Model

| #    | Rule                                                                        | Source                   | Enforcement |
| ---- | --------------------------------------------------------------------------- | ------------------------ | ----------- |
| 9.1  | Lead roles (PM, PL, TL) run as **background agents** for full session       | agent-execution-model.md | Convention  |
| 9.2  | Execution agents (L3) run **locally** and terminate after task              | agent-execution-model.md | Convention  |
| 9.3  | Background agents accept multiple rounds — do NOT terminate after one cycle | agent-execution-model.md | Convention  |
| 9.4  | Reports flow upward, directives flow downward                               | agent-execution-model.md | Convention  |
| 9.5  | All agents MUST read `workspace-config.md` at session start                 | copilot-instructions.md  | Convention  |
| 9.6  | Main thread MUST NOT execute implementation work — delegate to subagents    | technical-lead-role.md   | Convention  |
| 9.7  | Exception: trivial work (<5 lines, typos, status checks)                    | technical-lead-role.md   | Convention  |
| 9.8  | Propose plans before sweeping changes                                       | WORKSPACE-RULES.md       | Convention  |
| 9.9  | Default to smallest model meeting quality requirements; v7: effort parameter (low/med/high/max) controls reasoning depth | program-governance.md, model-selector.md | Convention  |
| 9.10 | Opus for L3 agents requires L1 chief approval + PM cost tracking            | program-governance.md    | Convention  |

## 10. Subagent Protocol

| #    | Rule                                                          | Source      | Enforcement |
| ---- | ------------------------------------------------------------- | ----------- | ----------- |
| 10.1 | Step 0: `git pull --rebase` BEFORE anything, then start timer | subagent.md | Mandatory   |
| 10.2 | Update Work Item to `status:in-progress`                   | subagent.md | Convention  |
| 10.3 | "Done" = Complete + Correct + Committed + Pushed + Synced     | subagent.md | Convention  |
| 10.4 | Follow existing patterns — match surrounding code style       | subagent.md | Convention  |
| 10.5 | Stay in scope — only change what's specified                  | subagent.md | Convention  |
| 10.6 | Be complete — no TODOs or placeholders unless specified       | subagent.md | Convention  |
| 10.7 | Self-review before committing                                 | subagent.md | Convention  |

## 11. Documentation

| #    | Rule                                                                 | Source                   | Enforcement |
| ---- | -------------------------------------------------------------------- | ------------------------ | ----------- |
| 11.1 | **All docs follow STC Body of Knowledge standards**                  | copilot-instructions.md  | Mandatory   |
| 11.2 | Audience-first writing                                               | documentation-writing.md | Convention  |
| 11.3 | Working examples for every non-trivial concept                       | documentation-writing.md | Convention  |
| 11.4 | Active voice, consistent terminology (Microsoft Writing Style Guide) | documentation-writing.md | Convention  |
| 11.5 | Document decisions alongside code                                    | constitution.prompt.md   | Convention  |

## 12. Monitoring & Observability

| #    | Rule                                                              | Source             | Enforcement |
| ---- | ----------------------------------------------------------------- | ------------------ | ----------- |
| 12.1 | **Every application MUST implement observability**                | WORKSPACE-RULES.md | Mandatory   |
| 12.2 | Three pillars: metrics, logs, traces                              | WORKSPACE-RULES.md | Convention  |
| 12.3 | Four Golden Signals tracked: latency, traffic, errors, saturation | WORKSPACE-RULES.md | Convention  |
| 12.4 | Tier-scaled requirements (Tier 1: basic → Tier 3: full suite)     | WORKSPACE-RULES.md | Convention  |
| 12.5 | Monitoring readiness is a gate criterion at Ring 4→5              | WORKSPACE-RULES.md | Convention  |

## 13. Risk Management

| #    | Rule                                                                     | Source                                 | Enforcement |
| ---- | ------------------------------------------------------------------------ | -------------------------------------- | ----------- |
| 13.1 | Risks scored quantitatively: Probability (1–5) × Impact (1–5)            | WORKSPACE-RULES.md, risk-management.md | Convention  |
| 13.2 | Escalation thresholds: Low→TL, Medium→PM, High→PM+Architect, Critical→PX | WORKSPACE-RULES.md                     | Convention  |
| 13.3 | Risk acceptances are traceable decisions (DEC-NNN)                       | WORKSPACE-RULES.md                     | Convention  |

## 14. Ring Management & Lifecycle

| #    | Rule                                                                          | Source                | Enforcement |
| ---- | ----------------------------------------------------------------------------- | --------------------- | ----------- |
| 14.1 | Ring lifecycle: INITIATION → ACTIVE → REVIEW → CLOSED                         | ring-management.md    | Convention  |
| 14.2 | Phase transition requires PM approval                                         | ring-management.md    | Convention  |
| 14.3 | Each ring gate has specific non-negotiable criteria (Ring 0→1 through 5→Prod) | ring-management.md    | Convention  |
| 14.4 | Gate criteria are non-negotiable — cannot promote without satisfying all      | release-management.md | Convention  |

## 15. Work Item Tracking

| #    | Rule                                                              | Source                   | Enforcement |
| ---- | ----------------------------------------------------------------- | ------------------------ | ----------- |
| 15.1 | **No task exists unless it has a Work Item**                   | work-item-tracking.md | Mandatory   |
| 15.2 | No status change without updating the Work Item                       | work-item-tracking.md | Convention  |
| 15.3 | Four lifecycle states: CREATED → IN PROGRESS → IN REVIEW → CLOSED | work-item-tracking.md | Convention  |
| 15.4 | Every Work Item MUST have Tags: level, status, type, ring           | work-item-tracking.md | Convention  |

## 16. Work Tracking

| #    | Rule                                                      | Source           | Enforcement |
| ---- | --------------------------------------------------------- | ---------------- | ----------- |
| 16.1 | **No work is complete until a work-log entry is written** | work-tracking.md | Mandatory   |
| 16.2 | Work log is append-only — never delete entries            | work-tracking.md | Convention  |
| 16.3 | Log committed in same commit as work output               | work-tracking.md | Convention  |

## 17. Constitution Principles

| #    | Rule                                                                  | Source                  | Enforcement |
| ---- | --------------------------------------------------------------------- | ----------------------- | ----------- |
| 17.1 | Quality over speed                                                    | constitution.prompt.md  | Convention  |
| 17.2 | Clarity over cleverness                                               | constitution.prompt.md  | Convention  |
| 17.3 | Collaboration over autonomy                                           | constitution.prompt.md  | Convention  |
| 17.4 | Safety over capability                                                | constitution.prompt.md  | Convention  |
| 17.5 | **Ruthless Simplicity**: no stubs, no placeholders, working code only | constitution.prompt.md  | Convention  |
| 17.6 | **Test Before Present**: validate all work before presenting          | constitution.prompt.md  | Convention  |
| 17.7 | **Capture at Origin**: document decisions where they're made          | copilot-instructions.md | Convention  |

## 18. CI/CD

| #    | Rule                                                                    | Source   | Enforcement |
| ---- | ----------------------------------------------------------------------- | -------- | ----------- |
| 18.1 | **CI/CD MANDATORY for ALL tiers**                                       | ci-cd.md | Mandatory   |
| 18.2 | Tier 1: CI (build+test+lint) on every push                              | ci-cd.md | Convention  |
| 18.3 | Tier 2: + automated deploy + branch protection + security scanning      | ci-cd.md | Convention  |
| 18.4 | Tier 3: multi-environment pipeline + manual approval gates + compliance | ci-cd.md | Convention  |
| 18.5 | Tier 4: + DMAIC gate evidence validation in CI; Tier 5: + PI metric collection | ci-cd.md | Convention  |
| 18.6 | Agents MUST NOT merge code lacking a passing CI pipeline                | ci-cd.md | Convention  |

## 19. Release Management

| #    | Rule                                                                      | Source                | Enforcement |
| ---- | ------------------------------------------------------------------------- | --------------------- | ----------- |
| 19.1 | Six-environment pipeline: DEV→SMOKE→TEST→QA→STAGING→PROD — none skippable | release-management.md | Convention  |
| 19.2 | Forward-only progression; failed builds fixed in DEV                      | release-management.md | Convention  |
| 19.3 | Immutable artifacts — no rebuilds between environments                    | release-management.md | Convention  |
| 19.4 | Rollback first, investigate second                                        | release-management.md | Convention  |

## 20. Architecture

| #    | Rule                                                                                                                                                            | Source                                        | Enforcement |
| ---- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------- | ----------- |
| 20.1 | ADRs required for significant architecture decisions                                                                                                            | adr.md, program-governance.md                 | Convention  |
| 20.2 | **ADR acceptance requires human approval at ALL tiers (DP-12)** — agents MUST NOT auto-accept                                                                   | human-decision-points.md, adr.md              | Mandatory   |
| 20.3 | Accepted ADRs are non-negotiable — non-compliance escalated to PX                                                                                               | program-governance.md                         | Convention  |
| 20.4 | Review across five dimensions: structural integrity, ISO 25010 quality attributes, WAF alignment, ADR completeness, documentation currency                      | architecture-review.md                        | Convention  |
| 20.5 | **When customer docs are present: architecture, WBS, and IMS MUST each go through create options → hybrid/optimal → human choice** — no single-option artifacts | brainstorming.md §2.2, constitution.prompt.md | Mandatory   |

## 20a. Open Source & Dependency Review

| #     | Rule                                                                                                     | Source                            | Enforcement |
| ----- | -------------------------------------------------------------------------------------------------------- | --------------------------------- | ----------- |
| 20a.1 | **Ring 3 IV&V gate requires OSS review PASS** — no incompatible licenses or unpatched CRITICAL/HIGH CVEs | oss-review.md, ring-management.md | Mandatory   |
| 20a.2 | **New dependency installs require immediate license + vulnerability check before commit**                | oss-review.md §7.2                | Mandatory   |
| 20a.3 | Dependencies with GPL/AGPL in non-copyleft projects are BLOCKED — agent must STOP and escalate           | oss-review.md §4                  | Mandatory   |
| 20a.4 | Packages with no declared license may not be used                                                        | oss-review.md §4                  | Mandatory   |
| 20a.5 | Weak copyleft (LGPL, MPL) requires human review before adoption                                          | oss-review.md §4                  | Convention  |
| 20a.6 | Dependency version upgrades must re-check license and CVE status                                         | oss-review.md §7.3                | Convention  |

## 21. Backlog & Task Management

| #    | Rule                                                                                 | Source                   | Enforcement |
| ---- | ------------------------------------------------------------------------------------ | ------------------------ | ----------- |
| 21.1 | **Every task MUST be a backlog Work Item** — no exceptions                               | work-item-tracking.md | Mandatory   |
| 21.2 | Workflow: Decompose → Author Work Items → Delegate → Review → Close                      | work-item-tracking.md | Convention  |
| 21.3 | Delegate execution work taking >5 minutes to subagents                               | task-delegation.md       | Convention  |
| 21.4 | Never delegate: task creation, planning, architectural decisions, editorial judgment | task-delegation.md       | Convention  |

## 20b. AI FinOps Governance

| #     | Rule                                                                                                                             | Source               | Enforcement |
| ----- | -------------------------------------------------------------------------------------------------------------------------------- | -------------------- | ----------- |
| 20b.1 | **🔴 High-cost AI invocations (> $0.50) require documented human approval** before execution                                     | finops.md §2.2, §4.3 | Mandatory   |
| 20b.2 | **Pre-execution cost estimates MUST be surfaced** for multi-step task delegations, RAG workflows, and batch processing           | finops.md §2.3       | Mandatory   |
| 20b.3 | **Expensive-pattern flags (`LARGE_CONTEXT`, `UNCACHED_RAG`, `OVERSPEC_MODEL`) MUST be surfaced** — agents may not suppress flags | finops.md §3         | Mandatory   |
| 20b.4 | **Budget envelopes (100% consumed) trigger a HARD STOP** — no further AI invocations until human approves extension              | finops.md §5.3       | Mandatory   |
| 20b.5 | Model Selector MUST include cost tier in every model assignment; Premium models require justification                            | finops.md §6.2       | Convention  |
| 20b.6 | Ring status reports SHOULD include a FinOps summary (cost, invocations, cache hit rate, downgrades)                              | finops.md §5.2       | Convention  |

## 22. Session Management

| #    | Rule                                                                             | Source                    | Enforcement |
| ---- | -------------------------------------------------------------------------------- | ------------------------- | ----------- |
| 22.1 | Session start: `git pull --rebase` → read state → ask user for objectives → wait | program-session.prompt.md | Convention  |
| 22.2 | Check git status + backlog state BEFORE starting new work                        | session-continuation.md   | Convention  |
| 22.3 | Session end: update status docs → write session notes → commit and push          | program-session.prompt.md | Convention  |

## 23. v7: Agent Teams & Effort Governance

| #    | Rule                                                                                          | Source              | Enforcement |
| ---- | --------------------------------------------------------------------------------------------- | ------------------- | ----------- |
| 23.1 | Agent Teams plan-approval mode: teammates plan read-only; lead approves before execution       | agent-teams.md      | Convention  |
| 23.2 | No two teammates may edit the same file simultaneously (write-boundary enforcement)            | agent-teams.md      | Convention  |
| 23.3 | Effort parameter (low/medium/high/max) assigned to every agent task; `max` on non-strategic tasks triggers FinOps flag | finops.md §13, model-selector.md | Convention |
| 23.4 | Effort overrides require PM/PX written justification in `model-assignments.md`                | model-selector.md   | Convention  |
| 23.5 | Context compaction: mandatory for L0/L1 agents in T3–T5; pause after compaction at ring gates | context-compaction.md | Convention |
| 23.6 | Compaction iterations >5 per session flagged as FinOps cost concern                           | context-compaction.md | Convention |

## 24. v7: Guardian Agent & Governance Hooks

| #    | Rule                                                                                          | Source                | Enforcement |
| ---- | --------------------------------------------------------------------------------------------- | --------------------- | ----------- |
| 24.1 | **Guardian runs read-only** — never modifies workspace files, never executes commands          | guardian-agent.md     | Convention  |
| 24.2 | Guardian session-start briefing recommended at every session                                   | guardian-agent.md     | Convention  |
| 24.3 | **Brainstorm offer MANDATORY when `docs/customer-docs/grounding-manifest.md` exists**         | governance-hooks.md   | Mandatory   |
| 24.4 | Consequential decisions without documented alternatives trigger GOV-002 flag                   | governance-hooks.md   | Convention  |
| 24.5 | Template ↔ bundle parity verified at task completion (Claude Code hook) and CI                 | governance-hooks.md   | Convention  |

---

## Enforcement Philosophy

The vast majority of rules are enforced **by convention** — baked into agent prompts, skill files, and the continuous trust self-check protocol rather than hard-coded gates. The template relies on agents self-auditing against these rules at every task boundary through the **Continuous Trust Self-Check** (§5).

v7 adds **runtime enforcement** via Agent Teams (plan-approval mode), Claude Code hooks (parity checks, guardian briefings), and CI pipeline gates (Azure Pipelines). These complement — not replace — the convention-based model.
Only a small number of rules are **programmatically enforced** via repository branch policies and CI pipeline gates. This design choice keeps the system flexible while maintaining accountability through transparent, traceable governance.
