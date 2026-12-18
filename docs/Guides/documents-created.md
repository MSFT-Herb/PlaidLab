# Documents Created by Agents, Skills & Prompts

> Complete inventory of all documents and artifacts produced across Tier 1 (Small Team), Tier 2 (Standard), Tier 3 (Enterprise Program Office), Tier 4 (Lean Six Sigma), and Tier 5 (Scaled Agile Framework) team models.

---

## Named File Artifacts (canonical paths)

| Document                                                     | Created By                               | Tier   | Ring     | Purpose                                                 |
| ------------------------------------------------------------ | ---------------------------------------- | ------ | -------- | ------------------------------------------------------- |
| `docs/Planning/ring-status.md`                               | PM (T2/T3), Solo (T1)                    | All    | 0–5      | Ring lifecycle tracking, gate PASS/FAIL, overview table |
| `docs/Roadmap/Macro_Todo.md`                                 | PM (T2), PX (T3), Solo (T1)              | All    | All      | Strategic backlog                                       |
| `docs/Planning/work-log.md`                                  | Every agent (L0–L3, E)                   | All    | All      | Append-only work effort ledger (v7: partitioned by ring/project/team) |
| `docs/Planning/program-status.md`                            | PM (T2), PX (T3)                         | T2, T3 | All      | Program-level status tracking                           |
| `docs/Planning/dependency-matrix.md`                         | PM (T2), Ops Chief (T3)                  | T2, T3 | All      | Cross-project/branch dependencies                       |
| `docs/Planning/blocking-issues.md`                           | PM (T2), PX (T3)                         | T2, T3 | All      | Active blockers and resolution                          |
| `docs/Planning/scope-changes.md`                             | PM (T2), Ops Chief (T3)                  | T2, T3 | All      | Change control log                                      |
| `docs/Planning/risk-register.md`                             | PM (T2/T3), ERM Enabler                 | T2, T3 | All      | Risk identification, assessment, mitigation             |
| `docs/Planning/integrated-master-schedule.md`                | PM (T3)                                  | T3     | All      | IMP/IMS, cost/schedule baselines                        |
| `docs/Planning/requirements-traceability.md`                 | Req & Policy Chief (L2)                  | T3     | All      | Requirements traceability matrix                        |
| `docs/Planning/brainstorm-[slug].md`                         | PX (T3), PM (T2), Solo (T1)              | All    | Ring 0   | Brainstorm selection + comparison matrix                |
| `docs/Architecture/ADRs/ADR-NNN-*.md`                        | Architect, PX (accepts), PM (T2 accepts) | All    | Any      | Architecture Decision Records                           |
| `docs/Architecture/` (diagrams)                              | Senior Cloud Architect, Solution Architect, Document Manager | All    | Any      | Architecture documentation with Mermaid diagrams        |
| `docs/Sessions/`                                             | PX (T3), PM (T2), Solo (T1)              | All    | All      | Session handoff documentation                           |
| `docs/Operations/promotion-log.md`                           | TL/PL/PM                                 | All    | All      | Append-only promotion audit trail                       |
| `docs/Operations/train-[ID].md`                              | PM (T3 only)                             | T3     | Ring 4–5 | Release train manifest                                  |
| `docs/Governance/responsible-ai/RAI-ADR-NNN-*.md`            | Responsible AI agent                     | All    | Any      | Responsible AI decision records                         |
| `docs/Governance/responsible-ai/responsible-ai-evolution.md` | Responsible AI agent                     | All    | Any      | RAI evolution log                                       |
| `docs/Security/ato/`                                         | Security Enabler, Tech & Data Lead       | T3     | Any      | Authority to Operate documentation                      |
| `docs/Governance/audits/`                                    | OIG Readiness Enabler                    | T3     | Any      | Audit evidence and response packages                    |
| `docs/Quality/`                                              | ME&L Lead (L2)                           | T3     | Any      | KPI/OKR dashboards, performance narratives              |
| `docs/Operations/model-assignments.md`                       | Model Selector; PM                       | T2+    | All      | Model + effort + thinking mode assignments per agent role (v7) |
| `docs/Quality/v6-baseline-metrics.md`                        | PM; Architect                            | All    | —        | v6.5 baseline for v7 improvement comparison             |
| `docs/Quality/performance-dashboard.md`                      | ME&L Lead (L2); PM                        | T3+    | All      | ME&L metrics + v7 comparison (tokens, compaction, effort) |
| `plugin-manifest.json`                                       | Workspace Initializer                    | All    | —        | Claude Code plugin packaging descriptor (v7)            |
| `.github/workspace-config.md`                                | Workspace Initializer                    | All    | —        | Active team structure config                            |
| `.github/copilot-instructions.md`                            | Workspace Initializer                    | All    | —        | Project conventions, Team Structure, key principles     |
| `docs/Governance/decisions/decision-log.md`                  | Workspace Initializer; Architect         | All    | All      | Decision log seeded with DEC-001 (tier selection)       |
| `policy/WORKSPACE-RULES.md`                                  | Workspace Initializer                    | All    | —        | Security, governance, risk, CI/CD, code review policies |
| `docs/Planning/findings.md`                                  | Workspace Initializer; Ring Owner        | All    | All      | Executive findings template for CVP briefings           |
| `docs/Guides/getting-started.md`                             | Workspace Initializer                    | All    | —        | Orientation guide for new workspace users               |
| `README.md`                                                  | Workspace Initializer                    | All    | —        | Basic project README with structure overview            |

---

## Inline / Structured Reports (no fixed path)

| Report                          | Created By                   | Tier   | Ring    | Purpose                                                        |
| ------------------------------- | ---------------------------- | ------ | ------- | -------------------------------------------------------------- |
| Solo Session Status             | Solo Orchestrator            | T1     | All     | Ring status, tasks, quality, risks, effort                     |
| Program Status Report           | PM                           | T2     | All     | Ring status, trends, projects, dependencies, model assignments |
| PM Branch Status                | PM                           | T3     | All     | Cost/schedule/performance, RTM, ATO, KPIs, risks               |
| Ops Chief Branch Status         | Ops Chief                    | T3     | All     | Cadence, workplan, ring statuses, audits, exec reports         |
| PX Portfolio Dashboard          | PX                           | T3     | All     | Cross-ring aggregated portfolio view                           |
| Project Status Report           | Project Lead (L1)            | T2, T3 | All     | Per-delegation-cycle project status                            |
| Work Package Report             | Team Lead (L2)               | T2, T3 | All     | Per-work-package metrics, trends, blockers                     |
| Agent Task Report               | Execution Agent (L3)         | All    | All     | Task output, blockers, out-of-scope findings                   |
| Enabler Report                  | Embedded Enablers            | T3     | Any     | Severity-leveled findings + recommendations                    |
| Decision Review Report          | Architect/Code/Plan Reviewer | All    | Ring 1  | Alt-model review: verdict, findings, cross-model observations  |
| Decision Review Approval        | User                         | All    | Ring 1  | APPROVE/DEFER/REJECT disposition per improvement               |
| Architecture Review Report      | Architect Reviewer           | All    | Any     | WAF scores, ADR compliance, gap analysis                       |
| Code Review Report              | Code Reviewer                | All    | Ring 2+ | Multi-dimension findings (correctness, security, perf, etc.)   |
| Plan Review Report              | Plan Reviewer                | All    | Any     | Completeness, feasibility, risk, governance alignment          |
| Model Assignment Report         | Model Selector               | All    | Any     | Task analysis, selected model, comparison matrix               |
| Model Assignment Ledger         | Model Selector               | All    | Any     | Session running ledger of all model assignments                |
| Guardian Briefing               | Guardian Agent / CLI script   | All    | Session | Workspace health: git, rings, artifacts, FinOps, parity (v7) |
| Session Handoff                 | PX (T3), PM (T2)             | T2, T3 | All     | End-of-session state: completed, in-progress, blocked, next    |
| Research Document               | Any agent                    | All    | Any     | Structured findings: context, criteria, recommendation         |
| PoC Documentation               | Any agent                    | All    | Any     | Problem, success criteria, results, recommendation             |
| Performance Optimization Record | Any agent                    | All    | Any     | Before/after metrics, root cause, solution                     |
| Evaluation / Scoring Matrix     | Any agent                    | All    | Any     | Weighted criteria scoring across candidates                    |
| Tech Debt Remediation Plan      | Tech Debt agent              | All    | Any     | Ease/Impact/Risk scored plan with implementation steps         |
| Threat Model (STRIDE)           | Security Enabler             | T3     | Any     | Assets, entry points, threats, mitigations                     |

---

## Work Items (as tracking artifacts)

| Work Item Type        | Created By      | Ring   | Purpose                                      |
| ----------------- | --------------- | ------ | -------------------------------------------- |
| Directive (L0)    | PM/PX           | Any    | `[Ring-N]` top-level objectives              |
| Work Package (L1) | Project Lead    | Any    | Child Work Items with `level:L2`                 |
| Task (L2)         | Team Lead       | Any    | Atomic L3 tasks                              |
| Improvement       | Reviewer agents | Ring 1 | `type:improvement`, `source:decision-review` |
| Tech Debt Chore   | Tech Debt agent | Any    | Remediation tracking                         |

---

## Enabler-Specific Artifacts (Tier 3 only)

| Document                                                                             | Enabler Type     | Purpose                      |
| ------------------------------------------------------------------------------------ | ---------------- | ---------------------------- |
| Threat models, security reviews, ATO sections, incident response plans               | Security         | Technical security assurance |
| Acquisition plans, SOWs/PWS, contract compliance reports, contractor evals           | Acquisition      | Procurement governance       |
| Budget status, obligation/expenditure tracking, fiscal compliance, FinOps dashboards | Finance          | Fiscal management            |
| Risk heatmaps, control assessments, governance review packages, trend analysis       | ERM & Governance | Enterprise risk              |
| Audit readiness assessments, OIG response packages, CAPs, finding closure docs       | OIG Readiness    | Inspector General prep       |

---

## Summary

| Category                        | Count |
| ------------------------------- | ----- |
| Named file paths                | ~32   |
| Inline report types             | ~25   |
| Work Item types              | 5     |
| Enabler-specific artifacts (T3) | ~25   |
