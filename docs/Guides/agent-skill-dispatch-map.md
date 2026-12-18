# Agent–Skill Dispatch Map

> Quick-reference showing **which agents invoke which skills**, **what triggers activation**, and **which rings apply**.

---

## Orchestration Agents

| Agent | Skills | Called / Activated By | Ring(s) |
|-------|--------|----------------------|---------|
| **Program Executive** | continuous-trust, brainstorming, ring-management, decision-review, code-review (enforcement), agent-teams (v7), context-compaction (v7) | Session start; strategic objective opening; governance forum; escalation from PM / Ops Chief | All (0–5) |
| **Ops Chief** | work-item-tracking, work-tracking, ring-management, git-hygiene, continuous-trust, context-compaction (v7) | Cadence events; change requests; audit coordination; executive reporting | All (0–5) |
| **Program Manager** | ring-management, work-item-tracking, finops, work-tracking, development-loop, brainstorming, continuous-trust, agent-teams (v7), context-compaction (v7), governance-hooks (v7) | Ring init / gate reviews; team status aggregation; blocker escalation; cost/schedule tracking; effort governance (v7) | All (0–5) |

## Ring 0 — Objective Discovery & Intake

| Agent | Skills | Called / Activated By | Ring(s) |
|-------|--------|----------------------|---------|
| **Program Executive** | brainstorming (3-model divergent), ring-management (Ring 0 init), decision-review | New program objective; customer docs / grounding resources present | 0 |
| **Model Selector** | finops (cost-tier assignment) | PX requests 3 diverse models for brainstorm | 0 |
| **Architect** | threat-model, architecture-review, adr | PX commissions threat model (Ring 0 gate prerequisite) | 0 |
| **Plan Reviewer** | ring-management, evaluation | Decision Review of brainstorm WBS selections | 0 |
| **Architect Reviewer** | architecture-review | Decision Review of brainstorm architecture selections | 0 |

## Architecture & Design Agents

| Agent | Skills | Called / Activated By | Ring(s) |
|-------|--------|----------------------|---------|
| **Senior Cloud Architect** | architecture-review, adr, threat-model, monitoring, reasoning-ledger (custodian), continuous-trust | Architecture decisions; threat model production; design reviews; Ring 3+ audits | 0 (threat model), 1 (design), 2 (feasibility), 3 (IV&V), 5 (prod readiness) |
| **Solution Architect** | adr, infrastructure, proof-of-concept, technical-research, decision-traceability | Initiative setup; design phase; feasibility validation | 0, 1, 1–2 |
| **API Architect** | api-documentation, REST patterns, resilience patterns | API design & code generation; API contract reviews | 1–2 |

## Review Agents

| Agent | Skills | Called / Activated By | Ring(s) |
|-------|--------|----------------------|---------|
| **Code Reviewer** | code-review, test-quality, oss-review, performance-optimization, refactoring, ivv | Delegated PR reviews; ring gate code audits | 1–2, **3 (IV&V)**, 4–5 |
| **Architect Reviewer** | architecture-review, code-review, program-governance, quality-attribute-weighting | Decision Review (alternate model); ring gate audits | All (review-oriented) |
| **Plan Reviewer** | program-governance, ring-management, task-delegation, spec-quality, evaluation | Decision Review for plans / WBS; Ring 0 brainstorm matrix; plan quality gates | All (review-oriented) |
| **Security Reviewer** | security-agent, code-review, ci-cd, continuous-trust, oss-review, ivv | Threat model validation (Ring 0); architecture security (Ring 1); gate audits (Ring 3 IV&V); release prep (Ring 5) | 0, 1, **3 (IV&V)**, 5 |
| **Responsible AI** | Bias testing, accessibility (WCAG), inclusive design | Systems with user-facing AI/ML or accessibility requirements | As deployed |

## Support Agents

| Agent | Skills | Called / Activated By | Ring(s) |
|-------|--------|----------------------|---------|
| **Model Selector** | finops (cost estimation), brainstorming (Ring 0 diversity) | Every lead delegating work; mandatory before multi-task chains | All (continuous) |
| **Document Manager** | documentation-writing, technical-writing, artifact-watchdog (primary), api-documentation, creating-skills, guardian-agent (v7) | Session start (passive watchdog + guardian briefing); ring gate reviews (mandatory artifact audit); on-demand by any lead | All (passive 24/7 + active at gates) |

## Embedded Enablers

| Enabler | Skills | Deployed By | Ring(s) |
|---------|--------|-------------|---------|
| **Security** | security-agent, continuous-trust, oss-review | PX → ATO work, new system components, incidents, security review cycle | 0–1 (design), 3 (IV&V audit), 5 (prod hardening) |
| **Acquisition** (CO + COR) | oss-review, program-governance | PX → New procurement, contract milestone; Ring 3 SOW compliance review | 1 (planning), **3 (SOW compliance)**, 4 (release) |
| **Finance** (CGFS) | finops | PX → Budget cycle, cost overrun signal, fiscal audit; Ring 1 BOM + labor estimate; Ring 3 actuals reconciliation | **1 (BOM estimate)**, **3 (actuals review)**, all ring gates |
| **ERM & Governance** | risk-management | PX → Risk review cycle, governance forum prep, new risk identified | All (as deployed) |
| **OIG Readiness** | program-governance | PX → OIG inquiry, upcoming audit, finding remediation | 3 (audit), as deployed |

## Execution Agents

| Agent | Skills | Called / Activated By | Ring(s) |
|-------|--------|----------------------|---------|
| **Project Lead** | code-review, work-item-tracking, development-loop, task-delegation | PM delegates work package | Assigned per package |
| **Team Lead** (L2) | code-review, work-item-tracking, work-tracking, development-loop, git-hygiene, task-delegation | L1 chief delegates work package | Assigned per package |
| **Execution Agent** (L3) | subagent, work-tracking, git-hygiene, work-item-tracking | Team Lead delegates atomic task | Assigned per task |

## Solo Orchestrator (Tier 1)

| Agent | Skills | Called / Activated By | Ring(s) |
|-------|--------|----------------------|---------|
| **Solo Orchestrator** | ring-management, brainstorming, code-review, architecture-review, work-item-tracking, work-tracking, development-loop, session-continuation | New objective (Ring 0); ring gates; all execution/review; session persistence | All (0–5) |

## LSS Governance Agents (Tier 4)

| Agent | Skills | Called / Activated By | Ring(s) |
|-------|--------|----------------------|---------|
| **Governance Orchestrator (GOA)** | dmaic-gates, lss-governance, risk-tier-classification | LSS Champion (session start); DMAIC gate requests; evidence compilation | All (DMAIC A–E) |
| **Risk & Tier Classifier (RTCA)** | risk-tier-classification, lss-governance | Governance Orchestrator; new agent classification; threshold breach | All (continuous) |
| **Measurement & SPC (MSA)** | measurement-spc, lss-governance | Governance Orchestrator; baseline establishment (Gate B); control monitoring (Gate E) | Measure, Control |
| **Change Classifier (CCA)** | change-governance, lss-governance | Governance Orchestrator; any proposed change to governed agents | All (on change) |
| **Kill-Switch & Degradation (KDCA)** | kill-switch-degradation, lss-governance | Governance Orchestrator; SPC breach signals; incident severity alerts | All (on trigger) |
| **Agent Registry & Portfolio (ARPA)** | lss-governance | Governance Orchestrator; new agent onboarding; dependency graph changes | All (continuous) |
| **Cross-Agent Incident (CIAA)** | lss-governance | Governance Orchestrator; incident correlation requests; systemic risk alerts | All (on incident) |
| **Independent Validation (IVA)** | lss-governance | Governance Orchestrator; risk tier 3–4 agents require IV&V | Analyze, Control |
| **Safety Case Assembler (SCAA)** | lss-governance | Governance Orchestrator; risk tier 4 agents require safety cases | Analyze, Control |

## SAFe Agents (Tier 5)

| Agent | Skills | Called / Activated By | Ring(s) |
|-------|--------|----------------------|---------|
| **Release Train Engineer (RTE)** | safe-governance, safe-pi-planning, safe-art-lifecycle, safe-decision-boundaries, safe-evidence, safe-guard-model, safe-metrics, safe-inspect-adapt, ring-management | Tier 5 session start; PI Planning facilitation; I&A facilitation | All (0–5, PI cadence) |
| **Product Management** | safe-governance, safe-pi-planning, safe-metrics, brainstorming, decision-traceability | RTE delegates at session start; PI Objective definition; WSJF prioritization; backlog management | All (0–5) |
| **System Architect/Engineer** | safe-governance, safe-art-lifecycle, safe-evidence, architecture-review, adr | RTE delegates at session start; architectural runway; enabler stories; ADRs | 0 (architecture), 1 (design), 2 (enablers), 3 (IV&V) |
| **Scrum Master / Team Coach** | safe-governance, safe-art-lifecycle, safe-metrics, development-loop, code-review, tdd | RTE delegates for team execution; iteration facilitation; impediment removal | 2 (iterations), continuous |
| **Business Owner** | safe-governance, safe-pi-planning, safe-inspect-adapt, safe-metrics | PI Planning (value assignment); System Demo (acceptance); I&A (improvement priorities) | 0 (PI Planning), 3–4 (System Demo), 5 (I&A) |
| **Lean Portfolio Management (LPM)** | safe-governance, safe-decision-boundaries, safe-metrics, finops, program-governance | Portfolio strategy; funding decisions; lean budget guardrails; Portfolio Kanban | Cross-cutting (continuous) |

---

## Cross-Cutting Governance — Work Item Tracking

> Mandatory for **all agents at all levels** per `work-item-tracking.md`.

| Trigger | Who | Action | Ring(s) |
|---------|-----|--------|---------|
| **Directive / work-package creation** | L0–L1 (PM, PX, Ops Chief) | Create Work Item with `[Ring-N]` title, Tags (`level`, `type`, `ring`, `status:created`), acceptance criteria; include `WORK ITEM: <Work Item Reference>` in delegation prompt | All |
| **Work-package decomposition** | L1 (Project Lead) | Create child Work Items (`level:L2`, `type:work-package`); reference parent `<directive Work Item Reference>`; update parent with child list | All |
| **Task decomposition** | L2 (Team Lead) | Create child Work Items (`level:L3`, `type:task`); reference parent `<work-package Work Item Reference>`; include Work Item Reference in delegation prompt | All |
| **Execution start (Step 0)** | L3 (Execution Agent) | Change Tag → `status:in-progress`; add comment `Started work. WL-<ID> logged.` | All |
| **Work complete** | L3 (Execution Agent) | Change Tag → `status:in-review`; add comment with commit hash, files changed, WL-<ID> duration | All |
| **Review accept** | L1 or L2 (reviewing lead) | Close Work Item (remove status Tag) | All |
| **Review reject** | L1 or L2 | Add comment with feedback; keep `status:in-review` or set `status:in-progress` for rework | All |
| **Blocker encountered** | Any agent | Add `status:blocked` Tag + comment describing blocker and impact; do NOT close | All |
| **All children closed** | L2 (Team Lead) | Close parent work-package Work Item | All |

### Required Tags

| Category | Tags |
|----------|--------|
| **Level** | `level:L0`, `level:L1`, `level:L2`, `level:L3` |
| **Status** | `status:created`, `status:in-progress`, `status:in-review`, `status:blocked` |
| **Type** | `type:directive`, `type:work-package`, `type:task`, `type:bug`, `type:tech-debt` |
| **Ring** | `ring:0` … `ring:5` |
| **Priority** (optional) | `priority:critical`, `priority:high`, `priority:medium`, `priority:low` |

---

## Cross-Cutting Governance — Git Hygiene

> Mandatory for **all agents at all levels** per `git-hygiene.md`.

| Trigger | Who | Action | Ring(s) |
|---------|-----|--------|---------|
| **Before ANY work** | All agents | `git pull --rebase` — sync with latest main | All |
| **After each meaningful edit** | All agents | `git add . && git commit -m "<type> <Work Item Reference>: <description>"` — small, focused, reversible commits | All |
| **Before committing** | All agents | `npm test` — prevent broken code from entering repo | All |
| **After completing work** | All agents | `git add . && git commit -m "<type> <Work Item Reference>: <description>" && git push` — work isn't done until push succeeds | All |
| **Session end** | All agents | `git add . && git commit -m "<type>: session end — <summary>" && git pull --rebase && git push` | All |

### Commit Message Format

`<type> <Work Item Reference>: <description explaining WHY>`

Types: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`, `style`, `perf`, `ci`

### Branch Convention

- Work on agent branches: `agent/YYYYMMDD-HHMM` (not directly on `main`)
- Keep branches short-lived; merge/close within session when possible
- Delete merged branches

---

## Cross-Cutting Governance — AI FinOps

> Per `finops.md`. Mandatory cost estimation at all tiers.

### Pre-Execution Cost Thresholds

| Level | Threshold | Action |
|-------|-----------|--------|
| 🟢 Low | < $0.05 per invocation | Proceed automatically |
| 🟡 Medium | $0.05 – $0.50 | Log; offer alternatives |
| 🔴 High | > $0.50 | **STOP** — require human approval |

### Ring-Level FinOps Activity

| Ring | Activity |
|------|----------|
| **0** | Estimate AI cost envelope for project scope; document in `finops-config.md` |
| **1** | Include FinOps budget in WBS/IMS cost baseline; Model Selector assigns cost tiers |
| **2** | Pre-execution cost estimates active; flags enforced; approvals logged |
| **3** | IV&V reviews FinOps compliance: flag resolution, approval coverage, cache utilization |
| **4** | FinOps summary in release artifacts; cost-per-ring report |
| **5** | Production budget enforcement; APIM policies deployed; dashboards operational |

### Budget Envelope Breach Protocol

| Threshold | Action |
|-----------|--------|
| 75% consumed | ⚠️ Alert PM |
| 90% consumed | 🟠 Escalate to PM — approve extension or descope |
| 100% consumed | 🔴 **HARD STOP** — no AI invocations until budget extended |

### Ring Gate FinOps Criteria

- **Ring 3 → 4:** All 🔴 High-cost invocations have documented approvals
- **Ring 4 → 5:** `finops-config.md` populated with production budgets
- **Ring 5 → Prod:** APIM token metering policies deployed; budget alerts configured

---

## Cross-Cutting Governance — Decision Review

> Per `decision-review.md`. Every design decision reviewed by alternate model.

| Decision Type | Reviewer Agent | Alternate Model Required |
|--------------|---------------|--------------------------|
| Architecture decisions | Architect Reviewer | Yes |
| Plans / WBS / decompositions | Plan Reviewer | Yes |
| Code designs | Code Reviewer | Yes |
| Brainstorm selections | Plan Reviewer + Architect Reviewer | Both on alternate models |

Improvements → Work Items → presented to user → approved → remediated in Ring 1.

---

## Cross-Cutting Governance — v7 Agent Teams, Compaction & Guardian

> Per `agent-teams.md`, `context-compaction.md`, `governance-hooks.md`, `guardian-agent.md`. All tiers.

| Feature | Who Uses | When | Runtime |
|---------|---------|------|---------|
| **Agent Teams dispatch** | L0–L2 leads | Parallel task delegation; fan-out/fan-in waves | Claude Code Agent Teams; VS Code subagents (fallback) |
| **Plan-approval mode** | L0–L1 leads | Write-boundary enforcement; file conflict prevention | Agent Teams runtime |
| **Context compaction** | L0–L2 agents | Sessions > 1h (T1 opt-in; T3–T5 required) | Model-native compaction; manual session management (fallback) |
| **Effort parameter** | Model Selector | Every agent assignment: low/medium/high/max | Model Selector report; FinOps tracking |
| **Guardian briefing** | DM / Guardian | Session start; scheduled daily; on-demand | CLI script, Claude Code hook, Cowork Dispatch |
| **Governance hooks** | Ring owners / gate-checks.ts | Brainstorm enforcement; consequential decision test; artifact presence | Extension gate-checks + Agent Teams hooks |

---

## Quick Ring Activation Reference

| Ring | Gate Owner(s) | Primary Agents | Key Decisions | Specialist Checkpoints |
|------|--------------|----------------|---------------|----------------------|
| **0** | PX (T3) / SO (T1) / PM (T2) / LSS Champion (T4) / RTE (T5) | PX, Model Selector, Architect; **T4:** GOA, RTCA; **T5:** RTE, Product Mgmt, System Architect, LPM | Objectives, threat model, ADRs initiated, WBS seed, initial cost envelope; **T4:** Project Charter, SIPOC, VOC/CTQ, initial risk tier recommendation; **T5:** PI Planning, PI Objectives, confidence vote, ROAM board | Architect (threat model gate), Plan Reviewer (WBS), Decision Review; **T4:** DMAIC Gate A evidence; **T5:** Guard model validation, evidence schema |
| **1** | PM; **T4:** LSS Champion + GOA; **T5:** RTE + Product Mgmt | PM, Team Leads, Model Selector; **T4:** MSA; **T5:** System Architect, Solution Architect | Detailed design, ADRs finalized, cost estimate, architecture frozen; **T4:** Baseline metrics, Gage R&R, SLO/SLI mapping, LSS Reference Architecture; **T5:** Architectural runway, enabler stories, feature elaboration | Architect Reviewer (design), Code Reviewer (quality), FinOps (cost audit); **T4:** DMAIC Gate B evidence, MSA baseline; **T5:** Guard model, WSJF prioritization |
| **2** | PM; **T4:** LSS Champion + GOA; **T5:** RTE + Scrum Masters | Team Leads, Execution Agents; **T4:** CCA, RTCA, KDCA; **T5:** Scrum Masters, Agile Teams | Implementation, testing, tech validation; **T4:** FMEA, root-cause analysis, risk tier assignment, progressive exposure plan, kill-switch implementation; **T5:** Iteration cadence, Flow metrics (cycle time, WIP, throughput) | Code Reviewer (ongoing), Security Reviewer, Document Manager; **T4:** DMAIC Gates C+D evidence, CCA change log; **T5:** Guard model enforcement, decision boundary validation |
| **3** | PM + Ops Chief; **T4:** LSS Champion + GOA + IVA; **T5:** RTE + Product Mgmt | IV&V agents; **T4:** IVA, SCAA, CIAA; **T5:** System Architect, Business Owners | Independent audit, cost reconciliation, security audit; **T4:** Safety case assembly, kill-switch certification, SPC validation, incident response drill; **T5:** System Demo, IV&V evidence, guard model audit | **IV&V mandatory;** **T4:** Safety Case, IVA evaluation, FMEA re-score, SPC calibration; **T5:** Business Owner acceptance, PI metrics |
| **4** | PM + Ops Chief; **T4:** LSS Champion + GOA + ARPA; **T5:** RTE + LPM | Security Reviewer, Code Reviewer, FinOps; **T4:** MSA, ARPA, CCA; **T5:** All SAFe agents | Release staging, cost finalization; **T4:** Control Plan, SOPs, SPC charts, agent registry, autonomy level approval; **T5:** I&P iteration, release coordination, I&A preparation | FinOps, Security, CI/CD; **T4:** DMAIC Gate E evidence, SPC stability, Cpk/Ppk verification; **T5:** Evidence packet assembly, metrics finalization |
| **5** | PM + Ops Chief + PX; **T4:** + Sponsor; **T5:** RTE + Business Owners | All teams, monitoring owners; **T4:** KDCA, MSA; **T5:** All SAFe agents | Production ops, SLI/SLO tracking; **T4:** Progressive exposure execution, live SPC monitoring, kill-switch production test, autonomy go-live; **T5:** Inspect & Adapt, improvement backlog, next PI intake | Monitoring (Four Golden Signals), FinOps, Document Manager; **T4:** Production kill-switch cert, RTO/RPO validation; **T5:** I&A evidence packet, PI predictability |

---

## LSS DMAIC Gate → Ring Mapping (Tier 4 Only)

> For detailed mapping of every LSS component to rings, see [lss-ring-mapping.md](lss-ring-mapping.md).

| DMAIC Gate | Ring | Key Agents | Key Skills | Evidence Required |
|-----------|------|-----------|-----------|-------------------|
| **A — Define** | 0 | GOA, RTCA | dmaic-gates, lss-governance, risk-tier-classification | Project Charter, SIPOC, VOC/CTQ, Agent Charter, RACI, risk tier recommendation |
| **B — Measure** | 1 | GOA, MSA | dmaic-gates, measurement-spc | Baseline metrics, Gage R&R, Cpk/Ppk baseline, SLO/SLI mapping, data collection plan |
| **C — Analyze** | 2 | GOA, RTCA | dmaic-gates, risk-tier-classification | FMEA (RPN rankings), root-cause analysis, hypothesis testing, formal risk tier assignment |
| **D — Improve** | 2 | GOA, KDCA, CCA | dmaic-gates, kill-switch-degradation, change-governance | Pugh Matrix/DOE, pilot results, progressive exposure plan, kill-switch implementation |
| **E — Control** | 4 | GOA, MSA, ARPA | dmaic-gates, measurement-spc, lss-governance | Control Plan, SPC charts, SOPs, agent registry entry, autonomy approval |

---

## SAFe PI → Ring Mapping (Tier 5 Only)

| PI Phase | Ring | Key Agents | Key Skills | Evidence Required |
|----------|------|-----------|-----------|-------------------|
| **PI Planning** | 0 | RTE, Product Mgmt, System Architect, Business Owners, LPM | safe-pi-planning, safe-governance, safe-metrics | PI Objectives (committed + uncommitted), ROAM board, confidence vote, program board |
| **Feature Elaboration** | 1 | Product Mgmt, System Architect, Solution Architect | safe-art-lifecycle, safe-governance, adr | Architectural runway, enabler stories, feature-to-team mapping, ADRs |
| **Iterations 1–N** | 2 | Scrum Masters, Agile Teams, Product Owners | safe-art-lifecycle, safe-metrics, development-loop | Iteration metrics, Flow (cycle time, WIP, throughput), code + tests |
| **System Demo + IV&V** | 3 | RTE, Business Owners, IV&V agents | safe-inspect-adapt, safe-evidence, ivv | System Demo evidence, IV&V report, guard model audit log |
| **I&P Iteration** | 4 | RTE, All SAFe agents | safe-inspect-adapt, safe-metrics, release-management | I&A evidence packet, release artifacts, metric summaries |
| **Release on Train** | 5 | RTE, Product Mgmt, Business Owners | safe-inspect-adapt, monitoring | Production metrics, I&A findings, next PI intake items |
