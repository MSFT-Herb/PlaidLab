# Human Decision Points in the Technical Workspace Lifecycle

> **Audience:** Senior technical leadership, engineering managers, hands-on developers, testers, documentation owners, and release managers.
>
> **Purpose:** Identifies every point in the end-to-end workspace lifecycle where agent execution pauses and requires a human response. Understanding these points is essential for planning capacity, establishing accountability, and preventing delivery bottlenecks.
>
> **Last Updated:** 2026-04-03

---

## How to Read This Document

The table below enumerates every moment across rings, phases, and tasks where the system stops and waits for a human. Each row is a discrete decision point — a gate where agent autonomy ends and human judgment begins. The narrative that follows explains each decision point in full: what the human is deciding, why the system cannot proceed without them, and what happens downstream when they respond.

**Column definitions:**

| Column                    | Meaning                                                                                                                        |
| ------------------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| **Ring**                  | The ring (0–5 + Production) in the ring lifecycle model                                                                        |
| **Phase**                 | The phase within that ring (Initiation, Brainstorm, Active, Review, Closed) or the promotion pipeline stage (DEV through PROD) |
| **Task / Decision Point** | The specific action requiring a human response                                                                                 |
| **Tier Applicability**    | Which team structures (1, 2, 3, 4, 5) encounter this decision point                                                                  |
| **Who Decides**           | The human role that owns the decision                                                                                          |
| **Agent Waiting**         | The agent role that is blocked until the human responds                                                                        |

---

## Table of Human Decision Points

| #   | Ring     | Phase                    | Task / Decision Point                                                                                                                                                                                                                                                                                                                                                                                                                           | Tier    | Who Decides                              | Agent Waiting                                                        |
| --- | -------- | ------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------- | ---------------------------------------- | -------------------------------------------------------------------- |
| 1   | Pre-Ring | Workspace Initialization | **Select team tier** (1, 2, 3, 4, or 5). The initializer agent presents all five structures and stops. It cannot scaffold the workspace until the human chooses.                                                                                                                                                                                                                                                                                     | 1, 2, 3, 4, 5 | Workspace Owner                          | Workspace Initializer                                                |
| 2   | 0        | Initiation               | **Define the program objective.** The lead agent (TL / PM / PX) reads the current state and asks the human what work to pursue this session. No agent can plan or execute without a stated objective.                                                                                                                                                                                                                                           | 1, 2, 3 | Workspace Owner                          | TL / PM / PX                                                         |
| 3   | 0        | Initiation → Brainstorm  | **Accept or decline brainstorming.** The ring owner asks: "Would you like to brainstorm this objective before planning?" If yes, a multi-model decomposition is launched. If no, the ring proceeds directly to Active.                                                                                                                                                                                                                          | 1, 2, 3 | Workspace Owner                          | Ring Owner (TL / PM / PX)                                            |
| 4   | 0        | Brainstorm               | **Select the winning decomposition.** After three models each produce three strategies (9 total), the Comparison Matrix is presented. The human selects one strategy — or a hybrid — to drive Ring 1 planning.                                                                                                                                                                                                                                  | 1, 2, 3 | Workspace Owner                          | Ring Owner (TL / PM / PX)                                            |
| 5   | 0        | Review                   | **Approve Ring 0 → Ring 1 gate.** The PM/PX verifies that requirements are captured in feature files and architecture diagrams are produced. The ring cannot advance without explicit approval.                                                                                                                                                                                                                                                 | 2, 3    | PM / PX                                  | PM / PX (self-gate)                                                  |
| 6   | 0        | Review                   | **Approve or reject decision-review improvements.** After architecture or brainstorm decisions, the alternate-model reviewer produces improvement opportunities as Work Items. The system stops and waits for the human to mark each improvement APPROVED, DEFERRED, or REJECTED.                                                                                                                                                            | 2, 3    | Workspace Owner                          | Decision Reviewer                                                    |
| 7   | 1        | Active                   | **Approve the plan / WBS.** The PM or PL produces a work breakdown structure, integrated master schedule, and cost/schedule baseline. The human must approve before development begins.                                                                                                                                                                                                                                                         | 2, 3    | Workspace Owner                          | PM / PL                                                              |
| 8   | 1        | Review                   | **Approve Ring 1 → Ring 2 gate.** Gate criteria include plan approval, WBS finalization, IMS update, and all approved decision-review improvements resolved or deferred. Explicit human sign-off required.                                                                                                                                                                                                                                      | 2, 3    | PM / PX                                  | PM / PX                                                              |
| 9   | 1        | Review                   | **Approve or reject plan-review improvements.** The Plan Reviewer (on an alternate model) reviews the WBS and produces improvement opportunities. The system pauses for human disposition of each improvement.                                                                                                                                                                                                                                  | 2, 3    | Workspace Owner                          | Plan Reviewer                                                        |
| 10  | 2        | Active                   | **Approve scope changes (Change Requests).** Any scope, schedule, or resource change during development requires a Change Request. Routine changes: Ops Chief decides. Significant changes: PX decides. The change control process halts until the human approves or rejects.                                                                                                                                                                   | 3       | PX / Ops Chief                           | Ops Chief / PM                                                       |
| 11  | 2        | Active                   | **Resolve cross-project blocking issues.** When a dependency across projects or branches cannot be resolved by agents, the PM or PX escalates to the human for a binding decision.                                                                                                                                                                                                                                                              | 2, 3    | PM / PX                                  | PM / PX / PL                                                         |
| 12  | Any      | Any                      | **ADR acceptance.** Architecture decisions documented as ADRs require human acceptance at ALL tiers. No agent may change an ADR from Proposed to Accepted without explicit human approval. For Tier 1, the Workspace Owner approves. For Tier 2, the PM approves (acting as ARB). For Tier 3, the PX approves (acting as ARB). Solution-scope ADRs are authored by the Solution Architect; enterprise-scope ADRs by the Senior Cloud Architect. | 1, 2, 3 | Workspace Owner / PX / PM                | Solution Architect / Senior Cloud Architect / Technology & Data Lead |
| 13  | 2        | Review                   | **Approve Ring 2 → Ring 3 gate.** Gate criteria: development complete per plan, all unit tests pass, code review completed, code committed and pushed. PM/PX verifies and signs off.                                                                                                                                                                                                                                                            | 2, 3    | PM / PX                                  | PM / PX                                                              |
| 14  | 2        | Review                   | **Approve or reject code-review improvements.** The Code Reviewer (on an alternate model) reviews merged code designs and produces improvement opportunities. The system waits for human disposition.                                                                                                                                                                                                                                           | 2, 3    | Workspace Owner                          | Code Reviewer                                                        |
| 15  | 3        | Active                   | **Accept or return IV&V findings.** The IV&V project conducts independent validation. Findings are presented to the PM/PX. Sev 1/2 findings are blocking — the human must decide on remediation or acceptance.                                                                                                                                                                                                                                  | 2, 3    | PM / PX                                  | IV&V Project Lead                                                    |
| 16  | 3        | Active                   | **Accept or return Security Enabler findings.** The Security Enabler reviews security-sensitive deliverables. Critical findings block quality gates. The human determines remediation priority.                                                                                                                                                                                                                                                 | 3       | PX                                       | Security Enabler                                                     |
| 17  | 3        | Review                   | **Approve Ring 3 → Ring 4 gate.** Gate criteria: IV&V rating GREEN or YELLOW (no Sev 1/2 open), IV&V report delivered, code review findings resolved or tracked.                                                                                                                                                                                                                                                                                | 2, 3    | PM / PX                                  | PM / PX                                                              |
| 18  | 4        | Active                   | **Accept documentation and release artifacts.** The PM/PX verifies that docs are synced, release artifacts are versioned, and architecture models are current.                                                                                                                                                                                                                                                                                  | 2, 3    | PM / PX                                  | PM / PL                                                              |
| 19  | 4        | Active                   | **Approve periodic structured code review.** The PM may commission a periodic structured review (targeted + random sampling). Findings require human disposition before the ring can close.                                                                                                                                                                                                                                                     | 1, 2, 3 | PM / PX                                  | Code Reviewer                                                        |
| 20  | 4        | Review                   | **Approve Ring 4 → Ring 5 gate.** Gate criteria: docs synced, release artifacts versioned, architecture models current, periodic code review completed, checkpoint saved.                                                                                                                                                                                                                                                                       | 2, 3    | PM / PX                                  | PM / PX                                                              |
| 21  | 5        | Active (QA)              | **UAT sign-off.** Human stakeholders conduct manual exploratory testing, accessibility review, and policy compliance verification in the QA environment. The promotion pipeline halts until UAT is signed off.                                                                                                                                                                                                                                  | 2, 3    | Project Lead / Stakeholders              | PL / PM                                                              |
| 22  | 5        | Active (STAGING)         | **Go / No-Go decision for production.** After staging verification (load test, rollback drill, final integration), the PM (Tier 2) or PX (Tier 3) makes the final ship decision.                                                                                                                                                                                                                                                                | 2, 3    | PM / PX                                  | PM / PX                                                              |
| 23  | 5        | Active (STAGING)         | **Approve CAB brief and enabler findings (Tier 3).** The PX reviews the Change Advisory Board brief, all enabler findings, and the IV&V report before authorizing production deployment.                                                                                                                                                                                                                                                        | 3       | PX                                       | Ops Chief / PM                                                       |
| 24  | 5        | Review                   | **Approve Ring 5 → Production gate.** Gate criteria: all stakeholders notified, deployment approval obtained, rollback plan documented.                                                                                                                                                                                                                                                                                                         | 2, 3    | PM / PX                                  | PM / PX                                                              |
| 25  | Prod     | Deployment               | **Authorize production deployment execution.** TL executes the deployment, but only under explicit PM (Tier 2) or PX (Tier 3) authorization. For Tier 1, this is TL self-approval.                                                                                                                                                                                                                                                              | 1, 2, 3 | TL / PM / PX                             | TL (executing)                                                       |
| 26  | Prod     | Post-Deploy              | **Approve hotfix (emergency).** When a Sev 1/2 incident occurs in production, the PM (Tier 2/3) or TL (Tier 1) must declare and approve the hotfix. Automated tests run, but UAT is waived for Sev 1.                                                                                                                                                                                                                                           | 1, 2, 3 | TL / PM                                  | TL / PM                                                              |
| 27  | Any      | Cross-cutting            | **Approve Embedded Enabler deployment.** Only the PX can deploy Embedded Enablers (Security, Acquisition, Finance, ERM, OIG). Agents cannot invoke enablers without PX authorization.                                                                                                                                                                                                                                                           | 3       | PX                                       | Any requesting agent                                                 |
| 28  | Any      | Cross-cutting            | **Resolve L1 chief disputes.** When the Ops Chief and Program Manager disagree on a cross-branch matter, the PX must render a binding decision.                                                                                                                                                                                                                                                                                                 | 3       | PX                                       | Ops Chief / PM                                                       |
| 29  | Any      | Cross-cutting            | **Accept or reject ERM & Governance findings.** The ERM Enabler produces risk register updates and governance review findings. Advisory findings must be addressed within 2 sprints or explicitly accepted by PX.                                                                                                                                                                                                                               | 3       | PX                                       | ERM Enabler                                                          |
| 30  | Any      | Session boundary         | **Provide session objectives.** At the start of every session, the lead agent reads the current state and asks the human what to work on. No autonomous work begins without this directive.                                                                                                                                                                                                                                                     | 1, 2, 3 | Workspace Owner                          | TL / PM / PX                                                         |
| 31  | 0        | Review                   | **Accept Security architecture model review.** Security Reviewer validates threat model and security architecture produced by Senior Cloud Architect. CRITICAL findings block Ring 0 → Ring 1 gate. MAJOR findings tracked for Ring 2 remediation.                                                                                                                                                                                              | 1, 2, 3 | Workspace Owner (T1) / PM (T2) / PX (T3) | Security Reviewer                                                    |
| 32  | 3        | Active                   | **Accept/return Security Reviewer IV&V findings.** Security Reviewer conducts full 11-dimension security review during IV&V. Sev 1/2 findings block Ring 3 → Ring 4 gate.                                                                                                                                                                                                                                                                       | 1, 2, 3 | Workspace Owner (T1) / PM (T2)           | Security Reviewer                                                    |
| 33  | 1        | Review                   | **Accept architectural model updates and gap analysis.** Plan Reviewer, Architect Reviewer, and Security Reviewer update architectural models and identify gaps after solution/IMS/WBS selection. Must complete before Ring 3 IV&V. CRITICAL gaps block Ring 1 → Ring 2 gate.                                                                                                                                                                   | 1, 2, 3 | Workspace Owner (T1) / PM (T2) / PX (T3) | Plan Reviewer + Architect Reviewer + Security Reviewer               |
| 34  | Any      | Cross-cutting            | **Approve high-cost AI invocation (> $0.50).** Per `finops.md`, any AI agent invocation estimated above $0.50 requires human approval before execution. The agent surfaces the estimate, offers alternatives (model downgrade, caching, context pruning), and STOPS until the human approves, selects an alternative, or cancels.                                                                                                               | 1, 2, 3 | Workspace Owner (T1) / PM (T2) / PX (T3) | Any executing agent                                                  |
| 35  | Any      | Cross-cutting            | **Extend or accept AI budget envelope HARD STOP.** When the FinOps budget envelope reaches 100% consumed, all AI agent invocations halt. The PM (or PX) must approve a budget extension, descope remaining work, or end the session. No further AI work proceeds until the human responds.                                                                                                                                                       | 1, 2, 3 | Workspace Owner (T1) / PM (T2) / PX (T3) | All agents (HARD STOP)                                               || 36  | Any      | Cross-cutting            | **Approve Agent Teams plan before execution (v7).** When teammates operate in plan-approval mode, they propose changes (read-only). The lead must review for file conflicts, architecture alignment, and approve before execution proceeds. This enforces write-boundary partitioning at runtime.                                                                                                                                                  | 1, 2, 3, 4, 5 | Lead agent (TL/PM/PX/GOv/RTE)            | Any teammate in plan-approval mode                                   |
| 37  | Any      | Cross-cutting            | **Approve effort override (v7).** When the PM overrides the Model Selector's default effort level (e.g., upgrading `medium` to `max` for a non-strategic task, or downgrading `high` to `low`), the override must be justified in writing and recorded in `docs/Operations/model-assignments.md`. `max` effort on non-strategic tasks triggers a FinOps flag.                                                                                      | 2, 3, 4, 5 | PM / PX                                  | Model Selector                                                       |
| 38  | 4        | DMAIC Gates              | **Approve DMAIC gate transition (Tier 4).** Each DMAIC phase (Define → Measure → Analyze → Improve → Control) requires gate approval with evidence per `dmaic-gates.md`. The Governance Orchestrator presents evidence; the Sponsor/Champion approves.                                                                                                                                                                                            | 4       | Executive Sponsor / LSS Champion          | Governance Orchestrator                                              |
| 39  | 5        | PI Planning              | **Approve PI objectives and confidence vote (Tier 5).** At PI Planning, the RTE presents PI objectives and conducts a confidence vote. Teams must achieve ≥3 average confidence for the PI to proceed. The RTE facilitates re-planning if confidence is low.                                                                                                                                                                                       | 5       | Product Management / RTE                  | Release Train Engineer                                               |
| 40  | 0        | Active                   | **Acknowledge RAI objective assessment findings (v7).** After the Responsible AI agent produces the RAI Impact Assessment at Ring 0 (post-objective), the PM/PX reviews findings. Informational at this stage — findings inform brainstorm and architecture decisions. Per `rai-lifecycle.md` §4 Checkpoint 1.                                                                                                                                       | 3, 4, 5, 6 | PM / PX                                  | SE: Responsible AI                                                   |
| 41  | 0        | Active → Review          | **Acknowledge RAI post-brainstorm findings (v7).** After the Responsible AI agent assesses the selected brainstorm strategy, the PM/PX reviews findings. Sev 1/2 findings require remediation plans before Ring 0→1 gate. Per `rai-lifecycle.md` §4 Checkpoint 2.                                                                                                                                                                                   | 3, 4, 5, 6 | PM / PX                                  | SE: Responsible AI                                                   |
| 42  | 3        | Active                   | **Accept or return RAI IV&V findings (v7).** During IV&V, the Responsible AI agent produces a full RAI review. Sev 1/2 findings are blocking — the PM/PX must decide on remediation or PX-approved deferral. Sev 3/4 require acknowledgement. Per `rai-lifecycle.md` §4 Checkpoints 3–4.                                                                                                                                                           | 3, 4, 5, 6 | PM / PX                                  | SE: Responsible AI                                                   |
---

## Narrative: Understanding Each Decision Point

The following narrative is written for senior technical professionals — engineering directors, test leads, documentation managers, release engineers, and hands-on developers — who need to understand not just _where_ agents stop and ask, but _why it matters_, _what the human is accepting responsibility for_, and \*how each decision ripples through the delivery lifecycle.

---

### 1. Workspace Tier Selection (Pre-Ring)

**Scope of Impact:** Total. This single choice determines the governance overhead, the number of agent layers, the planning artifacts produced, the review gates enforced, and the roles available for the remainder of the workspace's life.

**Responsibility:** The person selecting the tier is making a binding architectural decision about how much autonomous agent authority they are granting versus how much human oversight they require. Tier 1 places nearly all authority in a single Team Lead with minimal ceremony. Tier 3 erects a full program office with five embedded enablers, formal change control, audit readiness, and multiple human gate approvals. There is no wrong answer — but there is a consequential one. Under-governing a complex, compliance-sensitive program is as dangerous as over-governing a simple prototype.

**Effect on Process:** Every subsequent decision point in this document is filtered through tier applicability. Choosing Tier 1 eliminates roughly 60% of the human decision points listed above. Choosing Tier 3 activates all of them.

---

### 2. Defining the Program Objective (Ring 0 — Initiation)

**Scope of Impact:** Session-scoped, but cumulative. The objective defines what agents will plan, build, test, document, and release in the current session. Over multiple sessions, these objectives compose the program's trajectory.

**Responsibility:** The human is acting as the product owner. By stating the objective, they accept responsibility for the direction of effort — every model token spent, every line of code generated, and every test written will trace back to this statement. Vague objectives produce diffuse work; precise objectives produce focused delivery.

**Effect on Process:** The entire agent hierarchy — from the lead orchestrator down to atomic execution agents — derives its work from this objective. An objective that is too broad will cause agents to decompose into too many parallel streams. An objective that is too narrow may underutilize the session. The human's skill in framing objectives directly controls the efficiency of agent execution.

---

### 3. Brainstorming Opt-In (Ring 0 — Initiation to Brainstorm)

**Scope of Impact:** Moderate. Accepting brainstorming adds a multi-model decomposition phase before planning begins. Declining skips directly to planning from whatever requirements exist.

**Responsibility:** The human is deciding whether the problem merits diverse AI perspectives before committing to a plan. For novel, high-risk, or architecturally significant objectives, brainstorming generates nine independent decompositions that expose trade-space dimensions the team might not otherwise consider. For routine work, it adds overhead without proportional value.

**Effect on Process:** If brainstorming is accepted, Ring 0 enters a BRAINSTORM phase. Three different AI models are selected (cross-provider when possible) and each independently produces three strategies: Least Cost, Shortest Time, Most Comprehensive. This generates a 9-cell Comparison Matrix that the human evaluates at Decision Point 4. The selected strategy becomes the foundation for the Ring 1 WBS. If brainstorming is declined, the WBS is built from requirements captured through normal Ring 0 intake.

---

### 4. Selecting the Winning Decomposition (Ring 0 — Brainstorm)

**Scope of Impact:** High. The selected decomposition — or hybrid — shapes the entire development plan: scope boundaries, team structure, ring mapping, effort estimates, and risk profile.

**Responsibility:** The human is making a strategic trade-off decision with full visibility into the cost, speed, and scope implications of nine alternatives. They may select one strategy wholesale or construct a hybrid. By choosing, they accept the trade-offs inherent in that choice: a Least Cost selection sacrifices scope; a Shortest Time selection accepts higher cost and risk; a Most Comprehensive selection commits to the longest timeline.

**Effect on Process:** The selected decomposition feeds directly into Ring 1 as the WBS skeleton. Work packages, dependencies, milestones, and ring mappings all derive from this choice. A poor selection here does not surface as a problem until Ring 2 development reveals gaps or infeasibilities — by which time significant effort has been invested.

---

### 5. Ring Gate Approvals (Rings 0–5)

**Scope of Impact:** Critical. Each ring gate is a formal quality checkpoint. Work cannot advance to the next ring until the gate criteria are verified and the human signs off.

**Responsibility:** The human approving a ring gate is asserting — with their professional judgment — that the gate criteria have been met. For Ring 0 → 1, this means requirements and architecture are captured. For Ring 1 → 2, the plan is sound. For Ring 2 → 3, the code is complete and tested. For Ring 3 → 4, independent validation has passed. For Ring 4 → 5, documentation and release artifacts are ready. For Ring 5 → Production, everything is deployment-ready.

**Effect on Process:** A premature gate approval allows deficient work to flow downstream, where it is exponentially more expensive to remediate. A gate that is too conservative creates bottlenecks that stall all parallel work streams waiting on the transition. Senior leaders should view ring gate approval as analogous to a milestone review in traditional program management: it is a commitment that the program state matches the documented state.

---

### 6. Decision Review Dispositions (Rings 0–2)

**Scope of Impact:** Variable, but potentially high. Decision reviews surface improvement opportunities identified by an alternate AI model reviewing decisions made by the original model. Each improvement becomes a Work Item. The human decides the fate of each.

**Responsibility:** The human is acting as the final arbiter of engineering judgment. An APPROVED improvement becomes a remediation work package in Ring 1. A DEFERRED improvement is tracked but deprioritized. A REJECTED improvement is closed with documented rationale. The human is accepting risk for every improvement they defer or reject — and accepting cost for every improvement they approve.

**Effect on Process:** Approved improvements directly expand the Ring 1 WBS, which increases development scope, timeline, and cost. Deferred improvements create a known technical debt register. Rejected improvements are closed but remain visible in the Work Item history for audit purposes. This decision point is the primary mechanism by which the system prevents single-model blind spots from propagating through the entire delivery lifecycle.

---

### 7. Plan Approval (Ring 1)

**Scope of Impact:** High. The approved plan — WBS, IMS, cost/schedule baseline — is the contract between the human and the agent hierarchy for what will be built, when, and at what cost.

**Responsibility:** The human approving the plan is committing to the scope, timeline, and resource allocation it describes. If the plan is approved with known gaps, the human owns those gaps. If the plan is approved with optimistic estimates, the human owns the schedule risk.

**Effect on Process:** Once approved, the plan drives all Ring 2 execution. Team Leads decompose work packages into atomic tasks. Execution agents receive delegated tasks with acceptance criteria derived from the plan. Any deviation from the approved plan requires a formal Change Request (Tier 3) or PM-directed scope change (Tier 2). Approving the plan is the single most consequential decision in the delivery lifecycle after tier selection.

---

### 8. Scope Changes and Change Control (Ring 2 — Active)

**Scope of Impact:** Variable. Small scope changes within a work package are handled by L2 leads. Cross-branch or budget-affecting changes require PX approval.

**Responsibility:** The human approving a Change Request is modifying the baseline. They are accepting new scope, revised estimates, and altered risk posture. Every approved change adjusts the cost/schedule trajectory that EVM metrics track. Repeated scope changes without corresponding schedule or cost adjustments produce an unrealistic baseline.

**Effect on Process:** Approved changes flow through the Ops Chief's change control protocol and are implemented by the affected branch. The PM updates cost/schedule tracking. The dependency matrix may need revision. If the change affects security-sensitive components, the Security Enabler must review. Change control is the primary mechanism for maintaining plan integrity during execution.

---

### 9. ADR Acceptance (All Rings — All Tiers)

**Scope of Impact:** Architectural. An accepted ADR is binding on all branches and all agents. It constrains how code is structured, which technologies are used, and what patterns are followed.

**Responsibility:** The human accepting an ADR is making a design commitment that may be difficult or expensive to reverse. ADRs shape the technical foundation of the deliverable. An ADR accepted without adequate review can embed architectural debt that compounds through every subsequent ring. This decision point applies to **all tiers** — including Tier 1 (Small Team) — because even solo projects make consequential architecture decisions that the human must own.

- **Tier 1 (Small Team):** The Workspace Owner reviews and approves the ADR.
- **Tier 2 (Multi-Project Team):** The PM approves (acting as Architecture Review Board).
- **Tier 3 (Enterprise Program Office):** The PX approves (acting as Architecture Review Board).

**Effect on Process:** All execution agents must comply with accepted ADRs. The Technology & Data Lead verifies adherence. The Security Enabler validates security-relevant ADRs independently. Non-compliance is a blocking issue escalated to the PX. ADRs also feed into decision reviews — each accepted ADR triggers an alternate-model review (Decision Point 6).

---

### 10. IV&V and Security Findings (Ring 3)

**Scope of Impact:** Quality-critical. IV&V and Security reviews are the independent verification layer. Their findings directly determine whether the deliverable can proceed to release management.

**Responsibility:** The human reviewing IV&V and Security findings is performing oversight over the agent hierarchy's own quality processes. Sev 1/2 findings are blocking by design — they cannot be ignored or deferred without explicit human acceptance of the associated risk. The human is effectively signing off on the product's fitness for release.

**Effect on Process:** Unresolved Sev 1/2 findings prevent the Ring 3 → Ring 4 gate from passing. Remediation work flows back to Ring 2 execution agents. The IV&V and Security reviews are intentionally independent — they cannot be influenced by the PM or PL to prevent organizational pressure from overriding quality concerns. This is the system's primary safeguard against shipping defective or insecure deliverables.

---

### 11. UAT Sign-Off (Ring 5 — QA Environment)

**Scope of Impact:** User-facing. UAT is the only point in the lifecycle where the deliverable is evaluated from the end-user's perspective through human exploratory testing.

**Responsibility:** The human signing off on UAT is asserting that the deliverable meets user expectations — not just that it passes automated tests. They are validating usability, accessibility, and policy compliance. This is fundamentally a human judgment that cannot be delegated to agents.

**Effect on Process:** Without UAT sign-off, the build cannot promote from QA to STAGING. This is the bottleneck most likely to cause release delays because it depends on human availability and subjective assessment rather than automated pass/fail criteria. Organizations should plan UAT capacity explicitly when scheduling releases.

---

### 12. Go / No-Go for Production (Ring 5 — STAGING)

**Scope of Impact:** Total for the release. This is the final ship/no-ship decision.

**Responsibility:** The PM (Tier 2) or PX (Tier 3) making this decision is accepting organizational responsibility for putting the deliverable in front of users. They are affirming that all gates have passed, all findings are resolved, the rollback plan is documented, and stakeholders have been notified. In regulated environments, this decision may carry personal accountability.

**Effect on Process:** A "Go" triggers production deployment execution — the TL deploys under explicit PM/PX authorization. A "No-Go" halts the release and sends the build back for remediation. The decision is logged in the promotion log with the approver's identity and the evidence reviewed. For Tier 3 release trains, this decision also includes CAB brief review, all enabler findings, and IV&V assessment.

---

### 13. Hotfix Authorization (Production — Emergency)

**Scope of Impact:** Narrow but urgent. Hotfixes address production incidents — system-down, data-loss, or security-breach scenarios.

**Responsibility:** The human declaring and approving a hotfix is authorizing an abbreviated release process. UAT is waived for Sev 1 incidents. The normal gate sequence is compressed. The human accepts the risk that a less-thoroughly-validated fix is going to production because the cost of delay exceeds the cost of reduced verification.

**Effect on Process:** The hotfix bypasses the normal release cadence and enters a fast-tracked DEV → SMOKE → TEST → PROD path. The fix must be backported to the main development branch — production-only patches are prohibited. A post-incident review must occur within 48 hours. The hotfix is logged in the promotion log with a HOTFIX flag for audit traceability.

---

### 14. Embedded Enabler Deployment (Tier 3 — Any Ring)

**Scope of Impact:** Cross-cutting. Enablers (Security, Acquisition, Finance, ERM, OIG Readiness) operate independently across both branches. Their findings can block quality gates at any level.

**Responsibility:** The PX authorizing enabler deployment is activating independent oversight. Enabler findings carry severity levels: Info, Advisory, Warning, Critical. Critical findings are blocking — the affected deliverable cannot pass quality gates. The PX must also resolve situations where enabler findings conflict with delivery timelines.

**Effect on Process:** Enablers report directly to the PX, not through the branch hierarchy. This ensures independence but creates a coordination challenge: enabler findings may surface late and require remediation work that disrupts the current sprint. Advisory findings that are not addressed within two sprints require explicit PX acceptance. Organizations with active Tier 3 governance should expect enabler-driven scope adjustments as a normal part of delivery.

---

### 15. Session Objective Setting (Every Session)

**Scope of Impact:** Session-scoped. Without a stated objective, no agent in the hierarchy will begin autonomous work.

**Responsibility:** The human providing session objectives is steering incremental progress. Across many sessions, these objectives compose the program's delivery trajectory. Consistency, specificity, and alignment with the approved plan are the human's responsibility.

**Effect on Process:** The lead agent (TL / PM / PX) reads the current program state — status documents, backlog, blocking issues — and then asks the human for direction. This is the lightest-weight decision point but also the most frequent. It occurs at the boundary of every working session and directly controls whether agent capacity is applied productively.

---

### Decision Point 31: Accept Security Architecture Model Review (Ring 0: Review — All Tiers)

**What happens:** During Ring 0 REVIEW, the Security Reviewer validates the threat model and security architecture produced by the Senior Cloud Architect. The review covers threat modeling completeness, security control mapping, compliance alignment, and attack surface analysis.

**Who decides:** Workspace Owner (Tier 1) / Program Manager (Tier 2) / Program Executive (Tier 3).

**Effect on Process:** CRITICAL findings block the Ring 0 → Ring 1 gate until remediated. MAJOR findings are tracked as work items for Ring 2 remediation. This ensures the security posture is validated before planning begins.

---

### Decision Point 32: Accept/Return Security Reviewer IV&V Findings (Ring 3: Active — All Tiers)

**What happens:** During Ring 3 IV&V, the Security Reviewer conducts a full 11-dimension security review covering identity, networking, secrets, data protection, secure coding, threat modeling, CI/CD hardening, dependency security, infrastructure security, logging/monitoring, and incident response.

**Who decides:** Workspace Owner (Tier 1) / Program Manager (Tier 2).

**Effect on Process:** Sev 1/2 findings block the Ring 3 → Ring 4 gate. This is the most comprehensive security review in the lifecycle and serves as the final quality gate for security before documentation and release preparation.

---

### Decision Point 33: Accept Architectural Model Updates and Gap Analysis (Ring 1: Review — All Tiers)

**What happens:** After the user selects the solution, IMS, and WBS in Ring 1, three reviewer agents — Plan Reviewer, Architect Reviewer, and Security Reviewer — are dispatched on alternate models. Each reviewer updates the architectural models in `docs/Architecture/` to reflect the selected decisions and produces a gap analysis identifying architectural concerns, missing NFRs, unresolved risks, and misalignments with WAF pillars. Findings are severity-labeled (CRITICAL/MAJOR/MINOR/NIT) and tracked as Work Items.

**Who decides:** Workspace Owner (Tier 1) / Program Manager (Tier 2) / Program Executive (Tier 3).

**Effect on Process:** CRITICAL gaps block the Ring 1 → Ring 2 gate until remediated. MAJOR gaps must be resolved before Ring 3 IV&V begins. This ensures the architecture is current and gap-free before development starts, preventing IV&V from reviewing work products built on stale or incomplete architectural foundations.

---

### Decision Point 34: Approve High-Cost AI Invocation (Any Ring — All Tiers)

**What happens:** Per `finops.md`, when any agent estimates an AI invocation will cost more than $0.50, execution halts. The agent surfaces the cost estimate, the reason for the expense (large context, multi-step delegation, RAG workflow), and concrete alternatives: model downgrade, semantic caching, context pruning, or task splitting. The human must approve, select an alternative, or cancel.

**Who decides:** Workspace Owner (Tier 1) / Program Manager (Tier 2) / Program Executive (Tier 3).

**Effect on Process:** This is the FinOps cost-control gate. Without approval, the agent cannot proceed — it remains blocked on the expensive path. If the human selects an alternative, the agent reconfigures and retries at lower cost. Approvals are logged in `docs/Operations/finops-approvals.md` with the cost estimate, alternatives offered, and the human's decision. Repeated approvals at high-cost thresholds signal that the project's cost envelope may need revision. At Ring 3, IV&V reviews all high-cost approvals as part of FinOps compliance verification.

---

### Decision Point 35: Extend or Accept AI Budget Envelope HARD STOP (Any Ring — All Tiers)

**What happens:** Per `finops.md`, each project has a budget envelope for AI agent invocations. When cumulative cost reaches 100% of the envelope, **all AI agent invocations halt immediately** (HARD STOP). No agent at any level may execute AI-powered work. The PM (or PX) is presented with three options: (1) extend the budget envelope to a new cap, (2) descope remaining work to fit within budget, or (3) end the session.

**Who decides:** Workspace Owner (Tier 1) / Program Manager (Tier 2) / Program Executive (Tier 3).

**Effect on Process:** This is the hardest stop in the system — harder than a ring gate, because it halts all work instantly regardless of ring or phase. The 75% and 90% thresholds provide advance warning (alerts and escalations), but at 100% the system enforces a complete halt. The human's decision directly shapes whether the session continues (with extended budget), pivots (with descoped work), or ends. Budget extensions are logged as cost-baseline changes and affect EVM (Earned Value Management) metrics. In Tier 3, budget envelope breaches may trigger an ERM (Enterprise Risk Management) review.

---

### Decision Point 36: Approve Agent Teams Plan Before Execution (v7 — Any Ring — All Tiers)

**What happens:** In v7, when Agent Teams runs in plan-approval mode, teammates propose file changes in read-only mode. The lead agent reviews the proposed changes for file conflicts, architectural alignment, and write-boundary violations. The lead must explicitly approve before any teammate can execute.

**Who decides:** The lead agent at each level — Solo Orchestrator (Tier 1), PM (Tier 2), PX (Tier 3), Governance Orchestrator (Tier 4), RTE (Tier 5).

**Effect on Process:** This is the v7 runtime enforcement of write-boundary partitioning. Without approval, teammates remain blocked — preventing file conflicts and ensuring architectural coherence. In practice, most approvals are fast (seconds), but the gate prevents the "two agents editing the same file" race condition that occurs without enforcement. If Agent Teams is unavailable, this falls back to agent self-discipline per `.github/skills/task-delegation.md`.

---

### Decision Point 37: Approve Effort Override (v7 — Any Ring — Tier 2+)

**What happens:** In v7, every agent assignment includes an effort parameter (`low`/`medium`/`high`/`max`). The Model Selector assigns defaults per role. When the PM or PX overrides these defaults — typically to increase effort on critical tasks or reduce it on routine work — the override must be justified and recorded.

**Who decides:** PM (Tier 2+) or PX (Tier 3+).

**Effect on Process:** Overrides directly affect cost and quality. Upgrading to `max` effort increases token consumption by ~50% but provides the deepest reasoning. Downgrading to `low` saves ~50% but reduces reasoning depth. Unjustified `max` effort on mechanical tasks triggers a FinOps flag. All overrides are tracked in `docs/Operations/model-assignments.md` for audit and FinOps review.

---

### Decision Point 38: Approve DMAIC Gate Transition (Tier 4 — LSS)

**What happens:** In Tier 4, each DMAIC phase (Define → Measure → Analyze → Improve → Control) has a formal gate requiring evidence and approval. The Governance Orchestrator assembles the evidence package (project charter, SPC data, FMEA results, control plans, etc.) and presents it to the gate authority.

**Who decides:** Executive Sponsor + LSS Champion (Gate A), Champion + AI System Owner (Gate B), Safety & Risk Authority (Gate C), Architecture + Operations Owner (Gate D), Sponsor + Operations Owner (Gate E).

**Effect on Process:** Failed gates prevent the DMAIC phase from advancing. Evidence gaps require remediation before re-submission. This is the primary governance mechanism in Tier 4 — it replaces the simpler ring gate model with DMAIC-specific quality criteria while retaining the ring lifecycle for delivery.

---

### Decision Point 39: Approve PI Objectives and Confidence Vote (Tier 5 — SAFe)

**What happens:** In Tier 5, PI Planning events require team confidence votes on PI objectives. Teams vote 1–5 on their confidence in delivering the planned objectives. Average confidence below 3 triggers re-planning.

**Who decides:** Product Management sets objectives; teams vote; RTE facilitates.

**Effect on Process:** Low confidence scores (< 3) block PI commitment. The RTE facilitates scope negotiation, risk identification, and re-planning until teams achieve sufficient confidence. This prevents overcommitment and ensures teams own their delivery commitments. PI objectives feed into the SAFe metrics framework (flow, outcomes, competency).

---

## Summary for Leadership

Across the full lifecycle, a Tier 3 workspace presents **up to 39 discrete human decision points** (including v7 additions). A Tier 4 (LSS) workspace adds DMAIC gate approvals. A Tier 5 (SAFe) workspace adds PI Planning confidence votes. A Tier 1 workspace presents **approximately 15**. The distribution is not uniform — decision density is highest in Ring 0 (strategic choices), Ring 1 (plan approval), Ring 3 (quality verification), and Ring 5 (release authorization).

The system is designed so that agents handle execution — planning, coding, testing, documenting, reviewing — while humans retain authority over direction, trade-offs, quality acceptance, and risk. This is not a limitation of the tooling; it is an intentional governance model. The human decision points are the control surfaces by which the organization steers autonomous agent work toward outcomes that meet its standards for quality, security, compliance, and value.

**For developers:** Your primary interaction points are session objectives, brainstorming choices, and plan approvals. The agents handle the execution; you handle the direction.

**For testers:** UAT sign-off (Decision Point 21) is your highest-stakes contribution. It is the only human evaluation of user-facing quality, and no automated test can substitute for it.

**For documentation owners:** Ring 4 documentation acceptance (Decision Point 18) is where you verify that docs, architecture models, and release artifacts are current. Documentation completeness is a gate criterion — incomplete docs block release.

**For release managers:** The promotion pipeline (Decision Points 21–25) is your domain. UAT, staging verification, go/no-go, and deployment authorization form a sequential chain where each approval enables the next. Delays at any point hold the entire release.

**For leadership:** Ring gate approvals (Decision Points 5, 8, 13, 17, 20, 24) and the Go/No-Go decision (Decision Point 22) are the program-level control surfaces. These are where you exercise fiduciary responsibility over the program's quality, cost, and schedule baseline.

---

_Standards alignment: STC Body of Knowledge (https://www.stc.org/body-of-knowledge/), Microsoft Writing Style Guide (https://learn.microsoft.com/style-guide/welcome/)_
