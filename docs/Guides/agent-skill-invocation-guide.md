# Agent & Skill Invocation Guide

> **Audience:** Workspace owners, engineering leads, program managers, and any developer working inside an technical workspace.
>
> **Purpose:** Defines when and how every agent and skill is invoked — mandatory, conditional, recommended, or on-request — across all tiers and ring phases. Use this guide to understand what the system enforces, what it recommends, and what it leaves to your judgment.
>
> **Last Updated:** 2026-04-03

---

## How to Read This Document

This guide is organized into six parts:

1. **Enforcement Levels** — the four classification tiers that govern whether an agent or skill must, should, or may be used.
2. **Agent Invocation Matrix** — every agent, grouped by function, with enforcement level, trigger, invoker, tier applicability, and ring phase.
3. **Skill Invocation Matrix** — every skill, grouped by domain, with the same attributes.
4. **Ring Gate Requirements** — the specific agent and skill requirements for each ring transition.
5. **Narrative Walkthrough** — a plain-English explanation of how agents and skills interact across the full lifecycle.
6. **Quick-Reference Scenarios** — "When do I use this?" lookup table for common situations.

**Column definitions (used in all matrices):**

| Column            | Meaning                                                                           |
| ----------------- | --------------------------------------------------------------------------------- |
| **Agent/Skill**   | Name of the agent or skill                                                        |
| **Enforcement**   | Classification level (see Section 1)                                              |
| **Trigger**       | The event or condition that causes invocation                                     |
| **Who Invokes**   | The agent or human role responsible for invoking                                  |
| **Tiers**         | Which team structures (1 = Solo, 2 = Standard, 3 = Enterprise, 4 = LSS, 5 = SAFe) use this component |
| **Primary Rings** | The rings (0–5) where this component is most active                               |

---

## 1. Enforcement Levels

Every agent and skill is classified into one of four enforcement levels. These levels determine governance accountability.

| Level           | Symbol | Meaning                                             | What Happens If You Skip It                                  |
| --------------- | ------ | --------------------------------------------------- | ------------------------------------------------------------ |
| **MANDATORY**   | 🔴     | Must be invoked; skipping is a governance violation | Auditable; non-compliance flagged at ring gates              |
| **CONDITIONAL** | 🟡     | Mandatory when specific conditions are met          | If condition met, treated as MANDATORY; otherwise no penalty |
| **RECOMMENDED** | 🔵     | Should be used; can be skipped with justification   | Skip requires documented rationale                           |
| **ON-REQUEST**  | ⚪     | Only invoked when explicitly requested              | No penalty for non-use                                       |

---

## 2. Agent Invocation Matrix

### 2.1 Orchestration Agents

These agents run as persistent background agents for the duration of a session. Exactly one orchestrator is active per tier.

| Agent                       | Enforcement    | Trigger                             | Who Invokes       | Tiers | Primary Rings | Notes                                                 |
| --------------------------- | -------------- | ----------------------------------- | ----------------- | ----- | ------------- | ----------------------------------------------------- |
| Solo Orchestrator           | 🔴 MANDATORY   | Tier 1 session start                | System / User     | 1     | All (0–5)     | Main thread; combines planner + executor + reviewer   |
| Program Manager (Tier 2)    | 🔴 MANDATORY   | Tier 2 session start                | System / User     | 2     | All (0–5)     | Top-level orchestrator; owns ring lifecycle           |
| Program Executive (Tier 3)  | 🔴 MANDATORY   | Tier 3 session start                | System / User     | 3     | All (0–5)     | L0 main thread; manages two L1 branches               |
| Ops Chief (Tier 3)          | 🔴 MANDATORY   | PX delegates at session start       | Program Executive | 3     | All (0–5)     | L1 cadence owner; audits, change control              |
| Program Manager (Tier 3)    | 🔴 MANDATORY   | PX delegates at session start       | Program Executive | 3     | All (0–5)     | L1 delivery chief; cost/schedule/performance          |
| Project Lead (Tier 2)       | 🟡 CONDITIONAL | PM delegates project scope          | Program Manager   | 2     | All (0–5)     | L1 under PM; mandatory if multi-project decomposition |
| Team Lead (Tier 2)          | 🔴 MANDATORY   | Project Lead delegates work package | Project Lead      | 2     | 1–3           | L2 coordinator; decomposes into atomic tasks          |
| Team Lead / Functional Lead | 🔴 MANDATORY   | L1 chief delegates domain work      | Ops Chief or PM   | 3     | 1–3           | L2 domain lead; 5 functional types per branch         |

### 2.2 Reviewer Agents

These agents provide quality gates and decision validation. They follow the **Decision Review Protocol** described below the table.

| Agent              | Enforcement    | Trigger                                                                 | Who Invokes             | Tiers | Primary Rings | Notes                                            |
| ------------------ | -------------- | ----------------------------------------------------------------------- | ----------------------- | ----- | ------------- | ------------------------------------------------ |
| Code Reviewer      | 🔴 MANDATORY   | Code changes submitted for review; PR opened                            | Team Lead; ring owner   | All   | 2–3           | Every code change must be reviewed before merge  |
| Architect Reviewer | 🟡 CONDITIONAL | ADR produced; architecture decision made; brainstorm decision selected  | Ring owner (PM/PX/Solo) | 2, 3  | 0–2           | Mandatory when architecture decision is produced |
| Plan Reviewer      | 🟡 CONDITIONAL | Plan/WBS finalized; brainstorm decision selected; scope change approved | Ring owner (PM/PX/Solo) | All   | 0–2           | Mandatory when plan is produced                  |

**Decision Review Protocol (all three reviewers):**

1. A design decision is produced by Model A.
2. The ring owner identifies the matching reviewer (Architect, Plan, or Code).
3. The ring owner requests an **alternate model** from the **Model Selector**.
4. The reviewer runs on the alternate model.
5. The reviewer produces findings and improvement opportunities as Work Items.
6. The system **stops and waits** for the user to mark each improvement APPROVED, DEFERRED, or REJECTED.
7. Approved improvements enter Ring 1 for remediation.

### 2.3 Architecture Agents

These agents produce designs and decisions. All architecture agents must consult the **Model Selector** before starting work and record the model used, so downstream Decision Reviews can request an alternate model.

| Agent                     | Enforcement    | Trigger                                                     | Who Invokes                   | Tiers | Primary Rings | Notes                                               |
| ------------------------- | -------------- | ----------------------------------------------------------- | ----------------------------- | ----- | ------------- | --------------------------------------------------- |
| Senior Cloud Architect    | 🟡 CONDITIONAL | Architecture decision needed; system design; ADR creation   | PM / Project Lead / Tech Lead | 2, 3  | 0–2           | Decision traceability custodian; no code generation |
| Solution Architect        | 🟡 CONDITIONAL | Solution-scope design; NFR definition; integration architecture | PM / Project Lead / Tech Lead | 2, 3  | 0–4           | End-to-end solution integrity; solution-scope ADRs  |
| API Architect             | 🟡 CONDITIONAL | API layer design in scope; REST/GraphQL connectivity needed | Technical leads               | 2, 3  | 1–2           | Produces working code for service layers            |
| Azure Principal Architect | 🟡 CONDITIONAL | Azure services in scope; WAF assessment needed              | Technology Lead; Project Lead | 2, 3  | 1, 3          | Azure-specific guidance and WAF alignment           |
| Azure SaaS Architect      | 🟡 CONDITIONAL | SaaS product architecture; multitenancy design              | PM; Technology Lead           | 2, 3  | 0–1           | Multitenancy, SaaS business models                  |
| Azure Static Web Apps     | 🟡 CONDITIONAL | SWA project initiated; Azure Functions integration          | Technical leads               | 2, 3  | 1–2, 4        | SWA-specific design and deployment                  |

### 2.4 Specialist Agents

| Agent            | Enforcement    | Trigger                                                               | Who Invokes                 | Tiers | Primary Rings    | Notes                                                   |
| ---------------- | -------------- | --------------------------------------------------------------------- | --------------------------- | ----- | ---------------- | ------------------------------------------------------- |
| Model Selector   | 🔵 RECOMMENDED | Complex task needs model assignment; decision review; brainstorm      | Any agent; ring owners      | All   | All              | Effectiveness-first model assignment                    |
| Document Manager | � MANDATORY   | Ring gate review; session start; documentation needed; artifact compliance check | PM; Project Lead; Team Lead; Solo | All   | All (0–5), continuous | STC-aligned documentation quality and lifecycle **+ artifact compliance watchdog** (per `artifact-watchdog.md`) |
| Tech Debt        | 🔵 RECOMMENDED | Tech debt assessment; code quality issues; refactoring planning       | Team Lead; Project Lead; PM | All   | 2–3              | Generates remediation plans with prioritization         |
| Responsible AI   | 🟡 CONDITIONAL | AI/ML features affecting users; bias assessment; accessibility review | PM; execution agents        | 2, 3  | 1–3              | Mandatory when AI makes decisions affecting people      |
| Planner          | 🔵 RECOMMENDED | Complex objective needs strategic analysis before implementation      | Solo; PM; users             | All   | 0–1              | Thoughtful analysis before coding; optional for routine |

### 2.5 Tier 3–Only Agents (Embedded Enablers)

These agents operate exclusively in Tier 3 under Program Executive authority. Only the PX can deploy an Embedded Enabler.

| Agent                          | Enforcement    | Trigger                                       | Who Invokes       | Tiers | Primary Rings | Notes                                     |
| ------------------------------ | -------------- | --------------------------------------------- | ----------------- | ----- | ------------- | ----------------------------------------- |
| Embedded Enabler — Security    | 🟡 CONDITIONAL | ATO work; threat modeling; security audit     | Program Executive | 3     | 1, 3          | Cross-branch; operates under PX authority |
| Embedded Enabler — Acquisition | 🟡 CONDITIONAL | Procurement; contract management              | Program Executive | 3     | 0–1           | FITARA compliance                         |
| Embedded Enabler — Finance     | 🟡 CONDITIONAL | Budget compliance; fiscal audit               | Program Executive | 3     | Continuous    | FFMIA compliance; audits model costs      |
| Embedded Enabler — ERM         | 🟡 CONDITIONAL | Risk governance; governance integration       | Program Executive | 3     | Continuous    | Enterprise risk management coordination   |
| Embedded Enabler — OIG         | 🟡 CONDITIONAL | Inspector General preparation; audit response | Program Executive | 3     | 3–5           | Pre-audit readiness; evidence assembly    |

---

## 3. Skill Invocation Matrix

### 3.1 Governance & Execution Framework

These skills define the operating system of the workspace. They are consulted continuously and are non-negotiable.

| Skill                 | Enforcement         | When Invoked                                            | Who Uses It               | Tiers | Primary Rings |
| --------------------- | ------------------- | ------------------------------------------------------- | ------------------------- | ----- | ------------- |
| Agent Execution Model | 🔴 MANDATORY        | Every agent invocation; delegation boundaries           | All agents                | All   | Continuous    |
| Ring Management       | 🔴 MANDATORY        | Ring opening; ring closure; gate reviews; status rollup | Ring owners; all leads    | All   | All (0–5)     |
| Task Delegation       | 🔴 MANDATORY        | Every delegation from lead to subagent                  | All lead roles (L0–L2)    | All   | Continuous    |
| Subagent Protocol     | 🔴 MANDATORY        | Every execution agent accepting a task                  | All execution agents (L3) | All   | Per task      |
| Git Hygiene           | 🔴 MANDATORY        | Before any work; every commit; session start/end        | All agents                | All   | Continuous    |
| Work Tracking         | 🔴 MANDATORY        | Every work block start and completion                   | All agents (L0–L3)        | All   | Continuous    |
| Work Item Tracking | 🔴 MANDATORY        | Task creation; status changes; work completion          | All agents                | All   | Continuous    |
| Session Continuation  | 🔴 MANDATORY        | Every session startup before new work                   | Ring owners; all leads    | All   | Session start |
| Program Governance    | 🔴 MANDATORY (T2-3) | Architecture decisions; fiscal accountability; gates    | PM; PX; Architect         | 2, 3  | Continuous    |

### 3.2 Decision & Review Skills

| Skill                 | Enforcement    | When Invoked                                                        | Who Uses It                        | Tiers | Primary Rings        |
| --------------------- | -------------- | ------------------------------------------------------------------- | ---------------------------------- | ----- | -------------------- |
| Decision Traceability | 🔴 MANDATORY   | Every significant decision (architecture, governance, scope, risk)  | All agents; Architect is custodian | All   | Continuous           |
| Decision Review       | 🔴 MANDATORY   | After ADR acceptance; after plan finalized; after code design merge | Ring owners invoke reviewers       | All   | 0→1, 1→2, 2→3, gates |
| ADR                   | 🟡 CONDITIONAL | Architecture decision made; technology selection needed             | Architect (produces); Reviewer     | All   | 1, continuous        |
| Brainstorming         | 🟡 CONDITIONAL | Ring 0 opens for complex/novel objective                            | Ring owners; Model Selector        | All   | 0                    |

### 3.3 Quality & Code Skills

| Skill                    | Enforcement    | When Invoked                                              | Who Uses It                     | Tiers | Primary Rings   |
| ------------------------ | -------------- | --------------------------------------------------------- | ------------------------------- | ----- | --------------- |
| Code Review              | 🔴 MANDATORY   | Every code change; PR opened; code design merged          | Code Reviewer; Team Leads       | All   | 2–3, continuous |
| Testing Strategy         | 🔴 MANDATORY   | Test planning; gate criteria verification (80%+ coverage) | Team Leads; execution agents    | All   | 2–3             |
| TDD                      | 🔵 RECOMMENDED | Feature development; bug fixes with test cases            | Execution agents                | All   | 2               |
| Refactoring              | 🔵 RECOMMENDED | Code review findings; complexity reduction                | Execution agents; Code Reviewer | All   | 2–3             |
| Performance Optimization | 🟡 CONDITIONAL | SLA violations; high resource usage; performance testing  | Technical leads                 | All   | 3–5             |

### 3.4 Architecture & Design Skills

| Skill               | Enforcement         | When Invoked                                                  | Who Uses It            | Tiers | Primary Rings           |
| ------------------- | ------------------- | ------------------------------------------------------------- | ---------------------- | ----- | ----------------------- |
| Architecture Review | 🔵 RECOMMENDED      | System design; design reviews; technical debt assessment      | Architect; Reviewer    | All   | 1, 3                    |
| Evaluation          | 🔵 RECOMMENDED      | Technology selection; framework comparison; vendor evaluation | Architects; tech leads | All   | 1                       |
| Proof of Concept    | 🟡 CONDITIONAL      | High-risk decisions requiring feasibility validation          | Architects; tech leads | All   | 0–1                     |
| Risk Management     | 🔴 MANDATORY (T2-3) | Risk identification events; ring initiation; risk reviews     | PM (owner); Architects | 2, 3  | 0, 1, gates, continuous |

### 3.5 Documentation Skills

| Skill                 | Enforcement    | When Invoked                                                | Who Uses It                        | Tiers | Primary Rings    |
| --------------------- | -------------- | ----------------------------------------------------------- | ---------------------------------- | ----- | ---------------- |
| Artifact Watchdog     | 🔴 MANDATORY   | Ring gate reviews; session start; phase transitions; on-demand audit | Document Manager (invoked by PM/Solo) | All   | All (0–5), gates |
| Documentation Writing | 🔴 MANDATORY   | All documentation creation and review                       | Document Manager; all agents       | All   | 1, 5, continuous |
| API Documentation     | 🟡 CONDITIONAL | API endpoints created or updated; external integration docs | Execution agents; Document Manager | All   | 2, 5             |
| Technical Writing     | 🔵 RECOMMENDED | Technical documents; runbooks; tutorials                    | Document Manager; all agents       | All   | 1, 5             |
| Technical Research    | 🔵 RECOMMENDED | Technology evaluation; feasibility studies                  | Architects; tech leads             | All   | 0–1              |

### 3.6 Delivery & Operations Skills

| Skill              | Enforcement    | When Invoked                                                | Who Uses It                    | Tiers | Primary Rings    |
| ------------------ | -------------- | ----------------------------------------------------------- | ------------------------------ | ----- | ---------------- |
| Release Management | 🔴 MANDATORY   | Promotion decisions; gate reviews; release coordination     | PM; Project Lead; Ops Chief    | All   | 3–5              |
| CI/CD              | 🔵 RECOMMENDED | Build pipeline setup; test automation; deployment workflows | DevOps; technical leads        | All   | 2, 4, continuous |
| Deployment         | 🔵 RECOMMENDED | Deployment pipeline; production releases                    | Ops Chief (T3); PM; tech leads | All   | 4–5              |
| Infrastructure     | 🔵 RECOMMENDED | Cloud provisioning; IaC; disaster recovery planning         | Infrastructure teams           | All   | 1–2, 4–5         |
| Monitoring         | 🔴 MANDATORY   | Observability setup; SLI/SLO definition; alerting; incident response | All agents; operations teams   | All   | 2–5, continuous  |

### 3.7 Specialized Domain Skills

| Skill                | Enforcement    | When Invoked                                             | Who Uses It                  | Tiers | Primary Rings |
| -------------------- | -------------- | -------------------------------------------------------- | ---------------------------- | ----- | ------------- |
| Security Agent       | 🟡 CONDITIONAL | Auth implementation; security reviews; compliance        | Security Enabler; tech teams | All   | 1, 3          |
| Data Agent           | 🟡 CONDITIONAL | Data model design; ETL pipelines; metadata governance    | Data engineers; tech leads   | 2, 3  | 1–2, 5        |
| AI/ML Agent          | 🟡 CONDITIONAL | AI agent building; LLM integration; evaluation pipelines | ML engineers; AI specialists | 2, 3  | 1–2           |
| Business Development | ⚪ ON-REQUEST  | Business strategy; partnership evaluation                | Business leads               | 3     | 0             |

### 3.8 v7 Orchestration & Governance Skills

| Skill               | Enforcement    | When Invoked                                             | Who Uses It           | Tiers | Primary Rings |
| ------------------- | -------------- | -------------------------------------------------------- | --------------------- | ----- | ------------- |
| Agent Teams         | 🔵 RECOMMENDED | Parallel teammate spawning; shared task lists; plan-approval mode | Lead agents (L0–L2)  | All   | Continuous    |
| Context Compaction  | 🔵 RECOMMENDED | Long sessions (>1h T1; required T3–T5); compaction-pause at ring gates | Lead agents            | All   | Continuous    |
| Governance Hooks    | 🔴 MANDATORY   | Brainstorm-mandatory enforcement; consequential decision test; artifact gate checks | Ring owners; gate-checks.ts | All   | Gates         |
| Guardian Agent      | 🔵 RECOMMENDED | Session-start health briefing; scheduled daily checks; on-demand workspace audit | Guardian/DM; CLI/Cowork | All   | Session start |

### 3.9 Meta / Framework Skills

| Skill               | Enforcement    | When Invoked                                             | Who Uses It           | Tiers | Primary Rings |
| ------------------- | -------------- | -------------------------------------------------------- | --------------------- | ----- | ------------- |
| Creating Skills     | ⚪ ON-REQUEST  | Authoring new skills; packaging domain knowledge         | Workspace maintainers | All   | Framework     |
| Technical Lead Role | 🔵 RECOMMENDED | Understanding delegation boundaries in agentic workflows | All lead agents       | All   | Continuous    |

---

## 4. Ring Gate Requirements

Each ring transition has specific requirements that must be satisfied before the gate opens. The tables below list every requirement, its enforcement level, and what it means in practice.

### Ring 0 → Ring 1 (Intake → Planning)

| Requirement              | Enforcement         | Detail                                                                   |
| ------------------------ | ------------------- | ------------------------------------------------------------------------ |
| Ring Management protocol | 🔴 MANDATORY        | Ring 0 closure criteria met; Ring 1 opened                               |
| Decision Traceability    | 🔴 MANDATORY        | Scope decision logged with four pillars                                  |
| Brainstorming            | 🟡 CONDITIONAL      | If offered and accepted: 3 models × 3 strategies; user selects; reviewed |
| Risk identification      | 🔴 MANDATORY (T2-3) | Initial risks registered in risk register                                |

### Ring 1 → Ring 2 (Planning → Development)

| Requirement                        | Enforcement         | Detail                                                                    |
| ---------------------------------- | ------------------- | ------------------------------------------------------------------------- |
| Plan Reviewer decision review      | 🔴 MANDATORY        | Plan/WBS reviewed on alternate model; user approves improvements          |
| Architect Reviewer decision review | 🟡 CONDITIONAL      | If ADRs produced: reviewed on alternate model; user approves improvements |
| ADR completeness                   | 🟡 CONDITIONAL      | If architecture decisions made: ADRs documented, decision log updated     |
| Risk response planning             | 🔴 MANDATORY (T2-3) | All identified risks have response strategies; high risks escalated       |
| Decision log review                | 🔴 MANDATORY        | Architect validates all Ring 1 decisions are logged                       |

### Ring 2 → Ring 3 (Development → IV&V)

| Requirement                   | Enforcement    | Detail                                                                       |
| ----------------------------- | -------------- | ---------------------------------------------------------------------------- |
| Code Review                   | 🔴 MANDATORY   | All code changes reviewed; CRITICAL/MAJOR findings resolved                  |
| Test coverage                 | 🔴 MANDATORY   | 80%+ coverage on business logic; no untested public APIs                     |
| Code Reviewer decision review | 🟡 CONDITIONAL | If code design is a reviewed decision: alternate model review; user approves |
| Decision log review           | 🔴 MANDATORY   | Architect validates all Ring 2 decisions are logged                          |

### Ring 3 → Ring 4 (IV&V → Release Management)

| Requirement             | Enforcement    | Detail                                                        |
| ----------------------- | -------------- | ------------------------------------------------------------- |
| IV&V rating             | 🔴 MANDATORY   | Commissioned by PM; independent verification & validation     |
| Release Management plan | 🔴 MANDATORY   | Promotion pipeline defined; environments ready                |
| Security review         | 🟡 CONDITIONAL | If security-sensitive: Security Enabler (T3) or security scan |

### Ring 4 → Ring 5 (Release → Production)

| Requirement         | Enforcement    | Detail                                                       |
| ------------------- | -------------- | ------------------------------------------------------------ |
| Deployment strategy | 🔴 MANDATORY   | Strategy documented (blue-green, canary, rolling, etc.)      |
| Monitoring active   | 🔴 MANDATORY   | SLIs/SLOs defined; alerting configured; observability verified |
| Release approval    | 🔴 MANDATORY   | Go/No-Go decision logged per decision traceability           |
| Ops Chief approval  | 🟡 CONDITIONAL | Tier 3 only: Ops Chief signs off on operational readiness    |

---

## 5. Narrative: How the System Works End to End

### 5.1 Session Startup

Every session begins with the **Session Continuation** skill. The ring owner (Solo Orchestrator in Tier 1, Program Manager in Tier 2, Program Executive in Tier 3) runs `git pull --rebase`, reconciles the backlog against Work Items, reviews open risks, and establishes the session agenda. No new work starts until this protocol completes.

In Tier 3, the Program Executive immediately activates two L1 background agents — the Ops Chief (cadence, audits, change control) and the Program Manager (cost, schedule, delivery) — who in turn activate their Functional Leads as needed.

### 5.2 Ring 0 — Intake

When a new objective enters the system, the ring owner opens Ring 0. The Decision Traceability skill captures the initial scope decision with all four pillars. The ring owner then offers the user a brainstorming phase for complex or novel objectives. If the user accepts:

1. The Model Selector assigns 3 diverse models (cross-provider preferred).
2. Each model independently produces 3 decompositions (least cost, shortest time, most comprehensive).
3. The user selects a winning decomposition from the 9 options.
4. Both the Plan Reviewer and Architect Reviewer review the selection on alternate models.
5. The user approves, defers, or rejects each improvement opportunity.

### 5.3 Ring 1 — Planning & Architecture

Architecture agents (Senior Cloud Architect, Solution Architect, API Architect, Azure Principal Architect, Azure SaaS Architect) produce decisions, ADRs, and system designs. Each architect consults the Model Selector before starting work and records the model used. The Solution Architect owns solution-scope coherence — translating business intent into a feasible technical design, defining NFRs, and ensuring alignment with enterprise architecture.

The Program Governance skill governs ADR acceptance, fiscal accountability, and quality gate definitions. Every architecture decision is logged per Decision Traceability and feeds into Decision Review — the Architect Reviewer runs on an alternate model to cross-validate. Plans, WBS, and estimates are reviewed by the Plan Reviewer on an alternate model. The user must approve all improvements before Ring 2 opens.

### 5.4 Ring 2 — Development

Team Leads (L2) decompose work packages into atomic tasks and delegate to execution agents (L3) per the Task Delegation skill. Each execution agent follows the Subagent Protocol: parse the task, gather context, plan, execute, verify, report.

The TDD skill is recommended — write tests first, then implement. Every work block is logged per Work Tracking and tracked via Work Item Tracking. Git Hygiene is non-negotiable: pull first, commit with descriptive messages, push.

When code is ready for review, the Code Reviewer is invoked. The reviewer evaluates five dimensions (correctness, maintainability, security, performance, testing) and Tags findings by severity. If the code design is a tracked decision, the Code Reviewer operates on an alternate model per Decision Review.

### 5.5 Ring 3 — Independent Verification & Validation

Testing Strategy is mandatory — 80%+ coverage on business logic, no untested public APIs. The PM commissions IV&V (independent verification & validation). Security reviews are conducted when security is in scope (the Security Enabler in Tier 3, or automated security scans otherwise). Findings feed back through the improvement loop as Work Items tagged for remediation.

### 5.6 Ring 4 — Release Management

Release Management governs the promotion pipeline (dev → smoke → test → QA → staging → production). The Deployment skill guides strategy selection. Monitoring MUST be active — SLIs, SLOs, and alerting configured and verified. In Tier 3, the Ops Chief approves operational readiness. The Go/No-Go decision is logged per Decision Traceability.

### 5.7 Ring 5 — Production

Post-release, the Monitoring skill ensures observability. Hotfixes follow the emergency change process. Post-mortems feed Decision Traceability and the Risk Management risk register. The Architect audits the decision log for completeness.

### 5.8 Continuous Cross-Cutting Concerns

Throughout all rings, these run continuously:

- **Decision Traceability** — every significant decision captured at origin
- **Risk Management** (Tier 2-3) — risks monitored, scored, escalated per thresholds
- **Work Tracking** — every work block logged
- **Work Item Tracking** — single source of truth for task state
- **Git Hygiene** — version control discipline
- **Monitoring** — observability tracked from Ring 2; SLIs/SLOs/alerting verified at Ring 4–5
- **Program Governance** — fiscal accountability, change control, compliance
- **Artifact Watchdog** — Document Manager checks artifact compliance at every gate review and session start (all tiers)
- **Guardian Agent** (v7) — Session-start health briefing covering git, rings, artifacts, FinOps, dependencies, and template/bundle parity
- **Agent Teams** (v7) — Parallel execution with shared task lists; plan-approval mode for write boundaries
- **Context Compaction** (v7) — Per-role summarization for long sessions; compaction-pause at ring gate boundaries
- **Governance Hooks** (v7) — Automated brainstorm enforcement, consequential decision tests, artifact presence checks

---

## 6. Quick-Reference Scenarios

Use this section as a lookup table for common situations.

### Starting a session

- 🔴 **Session Continuation** — hygiene gate
- 🔴 **Git Hygiene** — `git pull --rebase`
- 🔴 Activate tier-appropriate orchestrator (Solo / PM / PX)

### Taking in a new objective

- 🔴 **Ring Management** — open Ring 0
- 🔴 **Decision Traceability** — log scope decision
- 🟡 **Brainstorming** — offer to user for complex objectives
- 🔵 **Model Selector** — assign models for brainstorm

### Making an architecture decision

- 🔵 **Model Selector** — architect consults before task
- 🟡 **Solution Architect** — owns solution-scope decisions; **Senior Cloud Architect** — owns enterprise-scope decisions
- 🟡 **ADR** — document the decision
- 🔴 **Decision Traceability** — log with four pillars
- 🟡 **Architect Reviewer** on alternate model — decision review
- 🔴 User approves improvements — STOP gate

### Creating a plan or WBS

- 🟡 **Plan Reviewer** on alternate model — decision review
- 🔴 **Decision Traceability** — log planning decisions
- 🔴 User approves improvements — STOP gate

### Writing code

- 🔵 **TDD** — write tests first
- 🔴 **Git Hygiene** — pull, commit, push
- 🔴 **Work Tracking** — log the work block
- 🔴 **Work Item Tracking** — update Work Item state

### Reviewing code

- 🔴 **Code Reviewer** agent invoked
- 🔴 **Code Review** skill — five dimensions + severity Tags
- 🟡 **Model Selector** assigns alternate model if decision review applies
- 🟡 Remediation may use alternative model for fixes

### At a ring gate

- 🔴 **Artifact Watchdog** — DM artifact compliance check before gate evaluation
- 🔴 **Ring Management** — gate criteria met?
- 🔴 **Decision Traceability** — Architect audits decision log
- 🔴 **Testing Strategy** — 80%+ coverage verified at Ring 2→3
- 🔴 **Release Management** — Ring 3→4, 4→5
- 🟡 **Risk Management** — risk register reviewed

### Deploying to production

- 🔴 **Release Management** — Go/No-Go logged
- 🔵 **Deployment** — strategy documented
- 🔴 **Monitoring** — SLIs/SLOs/alerting active
- 🟡 **Ops Chief** approval — Tier 3 only

---

## Related Documents

- [getting-started.md](getting-started.md) — Installation, scaffolding, and first session
- [human-decision-points.md](human-decision-points.md) — Every point where the system pauses for human judgment
- [extension-walkthrough.md](extension-walkthrough.md) — Guided tour of the extension features
