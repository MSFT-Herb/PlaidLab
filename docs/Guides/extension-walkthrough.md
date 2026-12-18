# Technical Workspace Extension — Full Lifecycle Walkthrough

> **Deployment guidance refreshed:** 2026-10-14 — this release uses the self-contained full local VSIX. Start with [deployment-selection.md](deployment-selection.md). The dated lifecycle examples below illustrate the workflow; the installed manifest is the authority for current contributions.
>
> A narrative of the extension from initial installation through a completed Ring 5 delivery, demonstrating every feature along the way.

---

## Manifest surface at v11.4.0

The extension's `package.json` contributes:

| Contribution | Count | Reference |
| ------------ | ----- | --------- |
| Commands | **37** | Full list in [operations.md](operations.md) §Commands — do not duplicate here |
| Sidebar views | **4** | Technical Workspace (setup progress, then Now) · Tools · Library (Artifacts, Guides, Agents, Skills) · Version |
| Webview wizards | **3** | Initialize Workspace · Add Grounding Resources · Telemetry Dashboard |
| Settings | **11** | Eleven retained `technicalWorkspace.*` settings; legacy explicit values migrate at their original scopes |
| Keybindings | **4** | See [operations.md](operations.md) §Keybindings |
| Walkthrough steps | **5** | Initialize Workspace · Choose Team Tier · Start Working · Validate Workspace · Add Grounding Resources |
| Local governance tools | Bundled stdio | Read active configuration, required actions and compliance; submit evidence, review gates and write governed journal entries through `.github/scripts/governance-mcp-server.js` |

---

## Scenarios — pick the one that matches your need

This walkthrough is **scenario-driven**. Each Act below tells a complete story; you do not need to read them in order. For a flat per-command reference, see [operations.md](operations.md). For invocation rules per agent / skill, see [agent-skill-invocation-guide.md](agent-skill-invocation-guide.md).

| If you want to … | Read … |
| ---------------- | ------ |
| **Tier-3 program manager kicks off Ring-1** after a brainstorm-selected Ring-0 decomposition | Acts 1–5 (Installation through Ring 1 planning) |
| **Tier-6 Kanban flow** — pull-based work delivery with WIP limits and cadences | Act 11 (Tier-6 Kanban scenario) |
| **QEI metrics dashboard inspection** — read SLI/SLO status, broker receipts, and gate-evidence health | Act 12 (QEI dashboard scenario) |
| **End-to-end Ring 0 → Ring 5 delivery** (Tier-2 PM-led team) | Acts 3–9 (Session start through Ring 5 staging) |
| **Decision-review under DEC-010** (alt-model reviewer pairing) | Act 4 (brainstorm-selection dual review), Act 5 (plan review), Act 6 (code review), Act 7 (IV&V full pass) |
| **Five-actor ring-exit poll under DEC-006** | Acts 5–9 (the same poll runs at every ring exit; Act 7 covers Ring-3's signature usage) |
| **DEC-016 Wave-0 HOLD impact assessment** | Act 5 (Ring-1 amendment-package finalisation) and Act 9 (Ring-5 → Production gate block) |

> **Why scenarios instead of a flat command reference?** Because what you actually want to know is *"what does the system do when I press this button at this point in the lifecycle?"* not *"what does command #23 of 37 do in isolation?"* The flat reference lives in [operations.md](operations.md) precisely because it is a reference, not a learning path.

---

## Act 1: Installation & First Launch

### Installing the Extension

Install the current `Technical-Workspace-<version>.vsix` in VS Code (or VS Code Insiders) via **Extensions: Install from VSIX**. This release supports one deployment path:

| Deployment path | Local install | Remote governance dependency |
| --------------- | ------------- | ---------------------------- |
| Full local (VSIX) | Full VSIX extension | None |

The Dev Container option uses this same full local workflow. Ordinary local MCP client configuration and the bundled stdio governance tool remain supported. When the VSIX activates, three things happen:

1. A **status bar item** appears at the bottom left — `$(hubot) Technical Workspace` — your persistent entry point to the system.
2. A new **Activity Bar icon** appears in the sidebar: the Technical Workspace sidebar. Before setup it shows what to prepare and the setup progress; after setup and objective discovery it shows **Now**, **Tools**, **Library**, and **Version** (the installed extension version). Before that, the version appears at the right of the sidebar title.
3. An information message confirms: *"Technical Workspace extension activated."*

The extension also registers a **Get Started walkthrough** accessible from the Welcome tab — **five guided steps**: Initialize Workspace, Choose Team Tier, Start Working, Validate Workspace, and Add Grounding Resources.

At this point, you have no workspace scaffolded, so the sidebar offers setup. Once the workspace is set up, **Now** shows the current ring and what is left before its gate, **Library** lists Artifacts, Guides, Agents, and Skills, and **Tools** surfaces a curated subset of the **37 commands** (initialize, validate, grounding import, ring status, gate review, telemetry dashboard, sync); the full command list is in [operations.md](operations.md).

---

## Act 2: Scaffolding a New Workspace

### Initialize Workspace

You click **Initialize Workspace** from Tools (or open the Command Palette and run `Technical Workspace: Initialize Workspace`). The extension presents a dialog:

> **Select team tier for this workspace**
>
> - 1 — Small Team: *Single developer + AI agents*
> - 2 — Multi-Project Team: *PM, Project Leads, Team Leads, Execution Agents*
> - 3 — Enterprise Program Office: *Full program office with PX, multiple PMs*
> - 4 — Lean Six Sigma: *DMAIC-gated governance with statistical process control*
> - 5 — Scaled Agile Framework: *SAFe with Agile Release Trains and PI cadence*

You select **2 — Multi-Project Team**. A progress notification appears: *"Scaffolding technical workspace..."*

Behind the scenes, the scaffolder executes a precise sequence:

1. **Creates 44 directories** — the full workspace structure: `.github/agents/`, `.github/prompts/`, `.github/skills/`, `.github/scripts/`, `docs/Planning/` (with `schedule/`, `staffing/`, `tasks/` subdirs), `docs/Architecture/ADRs/`, `docs/Governance/` (with `audits/`, `decisions/`, `reasoning/`, `responsible-ai/`), `docs/customer-docs/` (with 6 category subdirs), `docs/Guides/Rings/`, `src/Domain/`, `src/Application/`, `src/Infrastructure/`, `tests/Unit/`, `tests/Integration/`, `specs/features/`, `specs/steps/`, `infra/modules/`, `tools/engineering-systems/`, and more.

2. **Copies 32 shared agent definitions** from the bundled templates — these agents are available in every tier:
   - API Architect, Architect, Architect Reviewer, Code Reviewer, Document Manager, Embedded Enabler, Model Selector, Ops Chief, Plan Reviewer, Program Executive, Program Manager, Project Lead, Responsible AI, Security Reviewer, Solo Orchestrator, Solution Architect, Team Lead, and more
   - *(The root templates contain all agents as reference; the tier-specific copy determines which leadership variants you get)*

3. **Copies tier-specific leadership agents** — for Tier 2, this means 3 agents from the `tier2/` directory: Program Manager (Tier 2), Project Lead (Tier 2), Team Lead (Tier 2). These overwrite the shared versions and are copied flat into `.github/agents/`. For Tier 3, 6 agents from the `tier3/` directory: Embedded Enabler, Ops Chief, Program Executive, Program Manager, Project Lead, Team Lead.

4. **Copies 102 skill definitions** recursively — ring-management, brainstorming, decision-review, decision-traceability, risk-management, code-review, subagent, work-tracking, continuous-trust, monitoring, ci-cd, work-item-tracking, azure-devops-work-item-tracking, release-management, task-delegation, human-decision-points, finops, artifact-watchdog, oss-review, architecture-review, agent-skill-invocation-guide, agent-teams, context-compaction, governance-hooks, and more.

5. **Copies 13 prompt templates** — constitution, initialize-workspace, objective-discovery, program-orchestration, program-session, team-session, lss-session, safe-session, research-to-gherkin, and transcript-to-gherkin.

6. **Generates governance and configuration files:**
   - `.github/workspace-config.md` — records "2 — Multi-Project Team" and the initialization date
   - `docs/Governance/decisions/decision-log.md` — decision log seeded with **DEC-001** (tier selection), capturing all four traceability pillars: Decision, Policy, Authority, Accountability
   - `docs/Planning/risk-register.md` — *(Tier 2+ only)* quantitative risk register with Probability × Impact scoring (1–25 scale)
   - `docs/Planning/ring-status.md` — Ring Status Tracker with all six rings in their initial state
   - `docs/Planning/findings.md` — executive findings template for CVP briefings
   - `policy/WORKSPACE-RULES.md` — security guardrails, decision traceability rules, risk management policies
   - `.vscode/settings.json` — format-on-save, rulers, trim whitespace
   - `.vscode/extensions.json` — recommends GitHub Copilot, PowerShell, EditorConfig, Code Spell Checker
   - `.devcontainer/devcontainer.json` — Dev Container with Git, Azure CLI, PowerShell, Copilot
   - `.gitignore` — standard ignores for Node, Python, .NET
   - `.editorconfig` — consistent formatting rules
   - `docs/Guides/getting-started.md` — orientation guide
   - `docs/Governance/reasoning/reasoning-ledger.md` — reasoning ledger seeded with RSN-001
   - `README.md` — basic project README

7. **Initializes a Git repository** — runs `git init`, sets the branch to `main`, stages everything, and creates the initial commit: *"chore: initial technical workspace scaffold."*

8. **Prompts for a GitHub or Azure DevOps remote** — you enter your repo URL (or skip). If provided, the extension adds the remote origin and either tracks the existing remote branch or pushes yours.

The progress notification completes: *"Technical workspace initialized (Tier 2)."* The sidebar refreshes automatically. In **Library**, **Agents** now lists 32+ agents alphabetically and **Skills** shows 102 skills; **Now** shows the current ring.

### Governance at Scaffold Time

The scaffolder enforces governance from the very first commit:

- **Decision Traceability** — `docs/Governance/decisions/decision-log.md` is created with DEC-001 (your tier selection) already recorded. Every subsequent significant decision will be logged here with four pillars: Decision, Policy, Authority, and Accountability.
- **Risk Register** *(Tier 2+)* — `docs/Planning/risk-register.md` is created with the quantitative scoring framework (Probability × Impact, 1–25 scale). Risks are severity-classified and linked to traceable decisions.
- **Workspace Rules** — `policy/WORKSPACE-RULES.md` establishes security rules, decision traceability requirements, and risk management policies that all agents enforce.
- **Model Selection Protocol** — every agent definition includes the Model Selection Protocol, instructing the agent to consult the Model Selector before starting work and record the model used for downstream Decision Reviews.
- **Agent-Skill Invocation Guide** — `.github/skills/agent-skill-invocation-guide.md` provides a complete reference for when every agent and skill is invoked (mandatory, conditional, recommended, or on-request).
- **Reasoning Ledger** — `docs/Governance/reasoning/reasoning-ledger.md` is seeded with RSN-001 (the tier selection reasoning), cross-referencing DEC-001.

---

## Act 3: Starting a Session

### Create an Agent Branch

You click **Create Agent Branch** from Tools. The extension generates a timestamped branch name — `agent/20260221-1430` — and checks you out onto it. A message confirms: *"Created branch: agent/20260221-1430"*.

This isolates your session from `main`. No work touches the mainline until you're ready.

### Create a Session Log

You click **Create Session Log**. The extension creates `docs/Sessions/session-20260221T1430.md` with a pre-formatted template:

```markdown
# Agent Session: 20260221T1430

## Objective

[Describe the session goal]

## Agents Involved

- [ ] Planner
- [ ] Coder
- [ ] Reviewer
- [ ] Tester

## Actions Taken

| Time | Agent | Action | Result |
| ---- | ----- | ------ | ------ |

## Session End

**Status:**
```

The file opens in the editor. You fill in the objective.

### Sync All

Before starting work, you click **Sync All**. A terminal opens and runs `git pull --rebase && git status --short` — ensuring you're up to date with any remote changes.

---

## Act 4: Ring 0 — Intake

### Launching the Session

You open Copilot Chat and paste the Tier 2 kickoff prompt:

```text
Read and execute .github/prompts/program-session.prompt.md

OBJECTIVE: Build an API for customer order management with CQRS pattern

STARTING RING: Ring-0
```

The **Program Manager (Tier 2)** agent activates as the main thread. It reads:

- `.github/workspace-config.md` — confirms Tier 2 is active
- `docs/Planning/ring-status.md` — sees all rings are unstarted
- `.github/skills/ring-management.md` — loads the ring lifecycle protocol

The PM sets Ring-0 to **INITIATION** in `ring-status.md`.

### Optional Brainstorm

Per the brainstorming protocol (`.github/skills/brainstorming.md`), the PM asks:

> *"Would you like to brainstorm this objective before planning?"*

You say **yes**. Ring-0 enters the **BRAINSTORM** phase.

#### Model Selection

The PM sends a **Brainstorm Model Selection Request** to the Model Selector, specifying "3 distinct models with reasoning diversity — deep reasoning, broad context, and structured analysis." The Model Selector returns:

| Model          | Rationale                                                                    |
| -------------- | ---------------------------------------------------------------------------- |
| Claude Opus 4  | Deepest reasoning — will find nuanced trade-offs and edge cases              |
| GPT-4.1        | Largest context — broadest decomposition surface                             |
| Gemini 2.5 Pro | Strong structured analysis — adds a systematically different reasoning style |

#### Independent Decomposition

The PM dispatches the objective to each model independently using the **Brainstorm Dispatch Template** (a structured prompt instructing the model to produce three strategies). Each model works in isolation — **no model sees another's output** — ensuring genuine diversity.

Each model produces exactly **3 decompositions**:

1. **Least Cost** — minimize resources and effort while meeting the objective. The model identifies the minimal viable scope, favors reuse, and estimates relative effort (LOW / MEDIUM / HIGH).
2. **Shortest Time** — minimize elapsed time to the earliest usable delivery. The model identifies the critical path, proposes maximum parallelization, and maps parallel work streams.
3. **Most Comprehensive** — maximize coverage, quality, and completeness. The model includes testing, documentation, security, IV&V readiness, and estimates scope breadth.

For each strategy, the model produces a **structured output**: work packages with dependencies, a ring mapping (which deliverables go in which ring), and an honest trade-off assessment.

**Result: 9 decompositions** (3 models × 3 strategies).

#### Comparison Matrix

The PM assembles the **Brainstorm Comparison Matrix** — a structured grid:

| Model          | Least Cost                         | Shortest Time                            | Most Comprehensive                               |
| -------------- | ---------------------------------- | ---------------------------------------- | ------------------------------------------------ |
| Claude Opus 4  | 5 WPs, LOW effort, defers docs     | 7 WPs, SHORT timeline, parallel streams  | 12 WPs, COMPREHENSIVE, full IV&V                 |
| GPT-4.1        | 4 WPs, LOW effort, minimal testing | 8 WPs, SHORT timeline, accepts tech debt | 14 WPs, COMPREHENSIVE, API + events + monitoring |
| Gemini 2.5 Pro | 6 WPs, LOW effort, no events       | 6 WPs, MEDIUM timeline, phased delivery  | 11 WPs, COMPREHENSIVE, structured layers         |

Below the grid, the PM identifies:

- **Consensus points** — all models agree on core domain model, CQRS separation, and event sourcing
- **Divergence points** — Opus emphasizes security from the start; GPT-4.1 treats it as Ring-3; Gemini phases it
- **Unique insights** — only GPT-4.1 suggested a monitoring dashboard; only Opus proposed a threat model in Ring 0

The PM offers a recommendation (e.g., "GPT-4.1's Shortest Time with Opus's security work package"), but **you make the final selection**.

#### Decision Recording

You select a hybrid: "GPT-4.1's Shortest Time strategy, but add the security review from Opus's Comprehensive strategy." The PM records the **Brainstorm Decision Record** in `docs/Planning/brainstorm-customer-order-api.md`:

- Selected approach and source model/strategy
- Hybrid elements from other decompositions
- Your rationale
- Work packages → Ring 1 WBS mapping with priorities
- Deferred items (noted but not selected for immediate work)

### Requirements Capture

With the brainstorm decision as foundation, the PM delegates to a **Project Lead**, who delegates to a **Team Lead**, who dispatches the **Planner** agent. Requirements are captured as BDD feature files in `specs/features/`:

```gherkin
Feature: Order Creation
  Scenario: Create a new order with valid items
    Given a customer with ID "CUST-001"
    When they submit an order with 3 items
    Then the order is created with status "Pending"
    And an OrderCreated event is published
```

Architecture diagrams are produced in `docs/Architecture/`. Architecture Decision Records (ADRs) are written in `docs/Architecture/ADRs/`.

### Decision Review — Brainstorm Selection

The brainstorm selection triggers a **dual Decision Review** (`.github/skills/decision-review.md` §10). Two reviewer agents are dispatched, each on an **alternate model** — a model different from the one that produced the decision, specifically chosen by the Model Selector to bring a different reasoning style and surface blind spots.

| Reviewer               | Focus                                                                    | Alternate Model Rule                     |
| ---------------------- | ------------------------------------------------------------------------ | ---------------------------------------- |
| **Plan Reviewer**      | Feasibility, completeness, risk coverage, governance alignment           | Must differ from all 3 brainstorm models |
| **Architect Reviewer** | Architecture viability, NFR coverage, pattern consistency, WAF alignment | Must differ from all 3 brainstorm models |

Each reviewer:

1. Reviews the **selected decomposition** (not all 9) against their standard review dimensions
2. Produces **Improvement Opportunities** — each documented with severity (CRITICAL / MAJOR / MINOR / SUGGESTION), category, rationale, estimated impact, and a concrete recommended Ring 1 action
3. Creates a **Work Item** for each improvement at MINOR severity or above, tagged: `type:improvement`, `ring:1`, `source:decision-review`, `status:created`
4. Assembles a **Decision Review Report** with a verdict (AFFIRMED / IMPROVEMENTS IDENTIFIED / REVISE RECOMMENDED), a findings table, and a **Cross-Model Observations** section explaining what the alternate model caught that the producing model likely missed

Both reports are presented to the **user** for approval. The system MUST stop and wait for the user to respond before continuing:

| Disposition | Meaning                                                 | Work Item Action                                            |
| ----------- | ------------------------------------------------------- | -------------------------------------------------------------- |
| **APPROVE** | Valid, impactful, feasible — becomes Ring 1 work        | Tag `status:approved`, assign priority, queue for Ring 1 WBS |
| **DEFER**   | Valid but not urgent — address in a future ring/session | Tag `priority:low`, `status:deferred`, keep open             |
| **REJECT**  | Not applicable or trade-off is acceptable               | Close Work Item with rationale in comment                          |

Approved improvements are added to the Ring 1 WBS as **remediation work packages** with explicit acceptance criteria.

### Ring 0 Gate Review

The PM verifies gate criteria:

- [x] Requirements captured in `.feature` files
- [x] Architecture diagrams produced
- [x] Transcript formatted
- [x] Brainstorm decision recorded

**Gate: PASS.** Ring-0 transitions to CLOSED. Ring-1 opens.

---

## Act 5: Ring 1 — Plan / WBS / Estimate

### Planning Phase

The PM initiates Ring-1 — sets phase to INITIATION in `ring-status.md`, defines scope, assigns the Project Lead.

The selected brainstorm decomposition feeds directly into the **Work Breakdown Structure (WBS)**. The PM (or delegated Planner agent) produces:

- `docs/Roadmap/Macro_Todo.md` — the strategic backlog
- WBS with work packages, dependencies, effort estimates
- Integrated Master Schedule (IMS) in `docs/Planning/integrated-master-schedule.md`
- Cost/schedule baseline

Work packages from the brainstorm are refined into concrete deliverables with acceptance criteria.

### Decision Review on the Plan

The finalized WBS, schedule, and resource allocation constitute a **plan decision**. This triggers the Decision Review protocol again — the PM dispatches the **Plan Reviewer** on an alternate model.

The Plan Reviewer evaluates:

- Are work packages complete and actionable?
- Are dependencies and sequencing realistic?
- Does the schedule account for all risks identified in Ring 0?
- Are cost estimates grounded in prior decomposition data?
- Does the governance model match the tier?

Improvement opportunities are documented, Work Items created for each (MINOR+), and presented to the PM for APPROVE / DEFER / REJECT. The PM records dispositions in a **Decision Review Approval** artifact. Approved improvements are folded into the Ring 1 WBS as additional work packages before the gate review.

### Decision Review on Architecture

Architecture decisions — ADRs, system design choices, integration patterns — trigger the **Architect Reviewer** on an alternate model. The reviewer checks:

- WAF (Well-Architected Framework) pillar alignment: reliability, security, cost optimization, operational excellence, performance efficiency
- ADR compliance — is the decision properly recorded with context, options, and rationale?
- Non-Functional Requirements (NFRs) coverage
- Pattern consistency with existing architecture

Findings become Work Items (`type:improvement`, `source:decision-review`). Approved improvements join the WBS.

### Ring 1 Gate Review

The PM verifies:

- [x] Plan approved by user
- [x] WBS finalized
- [x] IMS updated
- [x] Cost/schedule baseline set
- [x] All APPROVED decision-review improvements resolved or explicitly deferred

**Gate: PASS.** Ring-1 closes. Ring-2 opens.

---

## Act 6: Ring 2 — Development / Managed Development

### Execution Begins

This is where code gets written. The PM delegates work packages to Project Leads, who decompose into tasks for Team Leads, who create atomic units for **execution agents** (L3).

The **Model Selector** agent assigns optimal models to each agent based on task requirements — Frontier models for complex reasoning, efficient models for routine work. Every assignment is logged in the Model Assignment Ledger.

Each execution agent follows **TDD** (per `.github/skills/tdd.md`):

1. Write a failing test
2. Write the minimal code to pass
3. Refactor
4. Commit with the test

Code is structured per convention:

- `src/Domain/` — domain models, value objects, aggregates
- `src/Application/` — use cases, command/query handlers
- `src/Infrastructure/` — persistence, messaging, external services
- `tests/Unit/` — unit tests mirroring src structure
- `tests/Integration/` — integration tests

### Code Review

Every code change goes through review per `.github/skills/code-review.md`:

- **Team-level**: PR descriptions, severity-labeled feedback (CRITICAL/MAJOR/MINOR/NIT), testing evidence, constructive culture
- **Project-level**: branch policies, required reviewers for sensitive areas, build validation
- **Program-level**: reviewer lane definitions (Standard/Platform/Test), periodic structured reviews

The **Code Reviewer** agent reviews changes across five dimensions: correctness, maintainability, security, performance, and testing.

### Decision Reviews on Code

Code design decisions — patterns, module structure, API contracts — trigger the **Code Reviewer** on an alternate model. The alternate model is specifically chosen to be from a **different provider** than the execution agent that wrote the code (e.g., if code was written by Claude, the review uses GPT-4.1 or Gemini).

The Code Reviewer evaluates five dimensions:

1. **Correctness** — does the implementation match the specification?
2. **Security** — are there injection risks, broken access controls, or cryptographic failures?
3. **Performance** — are there N+1 queries, unbounded loops, or memory leaks?
4. **Maintainability** — is the code readable, well-structured, and following project conventions?
5. **Testing** — is test coverage adequate for the changed code?

Each finding at MINOR severity or above becomes a Work Item with:

- Severity label (CRITICAL / MAJOR / MINOR)
- The specific code location and proposed change
- Estimated remediation effort
- Acceptance criteria for the fix

The PM reviews and dispositions each improvement. APPROVED Work Items are queued for remediation — either folded into the current Ring 2 sprint or promoted to Ring 1 backlog if they represent design-level changes.

### Hierarchical Reporting

Status flows upward through four levels:

1. **L3 → L2**: Agent Task Reports (what was accomplished, artifacts, blockers)
2. **L2 → L1**: Team Lead Work Package Reports (task completion %, metrics, trends, blocking issues)
3. **L1 → L0**: Project Lead Status Reports (project-level rollup, cross-team coordination)
4. **L0**: PM Ring Status Report (ring-wide aggregation, gate readiness, portfolio dashboard)

Each level computes trend direction (↑ improving / → stable / ↓ declining) for velocity, quality, risk, and cost.

### Work Tracking

All effort is logged in `docs/Planning/work-log.md` with timestamps, enabling velocity calculation, cost tracking, and earned value metrics.

### Ring 2 Gate Review

The PM verifies:

- [x] Development complete per plan
- [x] All unit tests pass
- [x] Code review completed per `code-review.md` (team + project standards)
- [x] Code committed and pushed

**Gate: PASS.** Ring-2 closes. Ring-3 opens.

---

## Act 7: Ring 3 — Independent Verification & Validation (IV&V)

### IV&V Inspection

Ring-3 is the quality firewall — the first time the deliverable is inspected by agents who were **not involved in building it**. The PM commissions a comprehensive independent review across four lines of inspection:

#### Line 1: Code Review (Code Reviewer — Alternate Model)

The **Code Reviewer** performs a fresh, end-to-end review of the complete delivered code — not incremental PR reviews, but a full-system pass. The reviewer runs on an alternate model (different from the models that wrote the code in Ring 2). The review covers:

- Correctness against the specification
- Security posture (OWASP Top 10 alignment)
- Performance characteristics under expected load
- Maintainability and convention adherence
- Test coverage gaps

Each finding is severity-tagged: **CRITICAL** (must fix before gate), **MAJOR** (must fix or explicitly accept risk), **MINOR** (should fix, low effort), **NIT** (cosmetic, fix at discretion).

#### Line 2: Architecture Validation (Architect Reviewer — Alternate Model)

The **Architect Reviewer** validates the as-built system against the ADRs and design decisions from Rings 0-1:

- Does the implementation match the approved architecture?
- Are WAF pillars (reliability, security, cost optimization, operational excellence, performance) satisfied?
- Are NFRs (non-functional requirements) met?
- Are there architectural drifts that weren't captured as ADR amendments?

#### Line 3: Plan Compliance (Plan Reviewer)

The **Plan Reviewer** confirms deliverables match the WBS:

- Were all planned work packages delivered?
- Do acceptance criteria from Ring 1 pass?
- Are there scope additions that weren't change-controlled?

#### Line 4: Testing & Security Validation

- Integration tests run in `tests/Integration/`
- BDD scenarios in `specs/features/` are validated against step definitions in `specs/steps/`
- Security review via the Security enabler — threat modeling, access controls, dependency scanning, secrets detection

### IV&V Report

Each inspection line produces findings. The PM assembles the consolidated **IV&V Report** with an overall severity rating:

| Rating        | Meaning                                         | Gate Impact                                      |
| ------------- | ----------------------------------------------- | ------------------------------------------------ |
| 🟢 **GREEN**  | No significant findings                         | Gate passes immediately                          |
| 🟡 **YELLOW** | Minor issues, none blocking — all Sev 3/4       | Gate passes; minor findings tracked as follow-up |
| 🔴 **RED**    | Critical or major issues found (Sev 1 or Sev 2) | Gate **blocked** — remediation required          |

### IV&V Remediation

When findings are identified (YELLOW or RED), the remediation workflow activates:

#### Severity-Based Triage

The PM triages each finding:

| Severity             | Category                                                           | Required Action                                                  | Timeline                  |
| -------------------- | ------------------------------------------------------------------ | ---------------------------------------------------------------- | ------------------------- |
| **Sev 1 — CRITICAL** | Security vulnerability, data loss risk, functional failure         | Must fix before Ring 3 gate                                      | Immediate                 |
| **Sev 2 — MAJOR**    | Significant defect, performance degradation, missing test coverage | Must fix or PM explicitly accepts risk with documented rationale | Before gate               |
| **Sev 3 — MINOR**    | Code quality issue, minor bug, incomplete edge case handling       | Should fix; may be tracked as follow-up with a Work Item      | Before Ring 4 or deferred |
| **Sev 4 — NIT**      | Style, naming, cosmetic                                            | Fix at discretion                                                | No deadline               |

#### Remediation Execution

For Sev 1 and Sev 2 findings:

1. PM creates **remediation work packages** and delegates to Project Lead → Team Lead → execution agents
2. Each fix follows TDD: write a failing test that reproduces the finding, then fix, then verify the test passes
3. The fix is committed with a reference to the IV&V finding (e.g., `fix: resolve IV&V finding #3 — SQL injection in order query`)
4. The Code Reviewer (or relevant reviewer) **re-reviews** the fix on the alternate model to confirm the remediation is complete and hasn't introduced new issues

#### Re-Inspection

After all Sev 1/2 findings are remediated:

- The affected inspection lines re-run against the remediated code
- The IV&V Report is updated with remediation status
- If the re-inspection produces new findings, the cycle repeats (rarely more than one iteration if fixes are targeted)

The PM updates the consolidated IV&V rating. The goal is to reach GREEN or YELLOW (no open Sev 1/2).

#### Finding Tracking

All IV&V findings are tracked as Work Items with Tags:

- `type:defect` or `type:improvement`
- `ring:3`
- `source:iv-v`
- `severity:1` through `severity:4`
- `status:open` → `status:remediated` → `status:verified`

This creates a full audit trail from finding through remediation to verification.

### Ring 3 Gate Review

The PM verifies:

- [x] IV&V rating GREEN or YELLOW (no Sev 1/2 open)
- [x] IV&V report delivered to PM with all inspection lines complete
- [x] All Sev 1 findings remediated and re-verified
- [x] All Sev 2 findings remediated or explicitly risk-accepted with documented rationale
- [x] Code review findings resolved or tracked as follow-up Work Items
- [x] Integration tests and BDD scenarios pass

**Gate: PASS.** Ring-3 closes. Ring-4 opens.

---

## Act 8: Ring 4 — Release Management

### Artifact Sync & Versioning

The **Document Manager** agent (or the PM directly) ensures all documentation is current:

- Architecture diagrams updated in `docs/Architecture/`
- ADRs reflect the as-built system
- API documentation current
- Release notes drafted in `docs/Operations/`
- Version tags applied to release artifacts

### Periodic Structured Code Review

Per `code-review.md` §4.2, a **structured review session** is conducted — not for gatekeeping, but for team learning and alignment. The review covers patterns used, lessons learned, and opportunities for standardization.

### Checkpoint

A session checkpoint is saved in `docs/Sessions/` — capturing the full state of the program at this milestone. This enables future session continuation without context loss (using `.github/skills/session-continuation.md`).

### Show Ring Status

At any point, you can click **Show Ring Status** in Tools. The extension opens `docs/Planning/ring-status.md` — showing the progression through rings with phases, owners, and completion percentages.

### Ring 4 Gate Review

The PM verifies:

- [x] Docs synced
- [x] Release artifacts versioned
- [x] Architecture models current
- [x] Periodic structured code review completed (per `code-review.md` §4.2)
- [x] Checkpoint saved

**Gate: PASS.** Ring-4 closes. Ring-5 opens.

---

## Act 9: Ring 5 — Staged for Production

### Deployment Preparation

The final ring before production. Activities include:

- **Deployment plan** documented in `docs/Operations/` — infrastructure requirements, deployment steps, environment configuration
- **Local tooling runbook** documented for configured local clients, including any stdio governance tool
- **Rollback plan** documented with specific rollback procedures and decision criteria
- **Infrastructure as Code** finalized in `infra/modules/` (Terraform, Bicep, ARM templates)
- **Security sign-off** — ATO package reviewed (for Tier 3 workspaces, tracked in `docs/Security/ato/`)

### Stakeholder Notification

All stakeholders are notified of the pending deployment. The deployment approval is obtained — documented in the session log and ring status.

### Go / No-Go Decision

The PM (or PX for Tier 3) conducts the final go/no-go review:

- All gate criteria from Rings 0–4 remain satisfied
- No regression in quality or security posture
- Deployment and rollback plans reviewed and accepted
- Stakeholder approval obtained

### Ring 5 Gate Review

The PM verifies:

- [x] All stakeholders notified
- [x] Deployment approval obtained
- [x] Rollback plan documented

**Gate: PASS.** Ring-5 closes. The deliverable is **cleared for production**.

---

## Act 11: Tier-6 Kanban Flow Scenario

Not every workspace runs Rings 0–5 as a sequential gated waterfall. **Tier-6 (Kanban)** workspaces — selected during `Technical Workspace: Initialize Workspace` — replace the ring-gated cadence with **pull-based continuous flow** while keeping the same governance backbone (DEC-006 5-actor poll, DEC-010 alt-model reviews, broker-receipt evidence, DM watchdog).

### Board, columns, WIP limits, classes of service

At scaffold time the **Flow Manager** (the L0 orchestrator at Tier 6) is activated, and the workspace gets a Kanban board configured per `.github/skills/kanban-board-design.md`:

- **Columns** (typical): Backlog → Ready → In Progress → In Review → Done. Column structure is locally tuned.
- **WIP limits** (typical): In Progress ≤ 3, In Review ≤ 2 per pull stream. Limits set per `.github/skills/kanban-wip-limits.md`.
- **Classes of service**: Standard, Fixed-date, Expedite, Intangible. Each class has its own pull policy and SLE (Service Level Expectation).

### Cadences

Per `.github/skills/kanban-cadences.md`, Tier-6 runs five regular cadences:

| Cadence | Purpose | Frequency |
| ------- | ------- | --------- |
| **Replenishment** | Pull from Backlog → Ready; refresh class-of-service mix | Weekly |
| **Daily Kanban** | Walk the board right-to-left; surface blockers | Daily |
| **Delivery planning** | Forecast next delivery window using throughput / cycle-time histograms | Per delivery cadence |
| **Service delivery review** | Inspect SLE attainment per class of service | Monthly |
| **Operations review** | Cross-service flow review (multi-team Tier 6) | Quarterly |

### Governance overlay — DEC-006, DEC-010, broker, DM watchdog

The standing rules apply unchanged:

- **DEC-006 5-actor poll** runs at **every class-of-service exit gate** (Done column transitions to released): Architect Reviewer, Security Reviewer, Responsible AI, Document Manager, Ops Chief. The poll replaces the ring-gate semantics — but the actors and PASS/BLOCK logic are identical.
- **DEC-010 alt-model review** runs on every architecture / plan / code-design / brainstorm decision exactly as in ring-gated tiers. Tier-6 does not exempt any decision class.
- **Broker-receipt evidence** is produced per card transition. The audit-walker reconciles broker receipts against the journal at each service delivery review.
- **DM watchdog** runs at session start and at every service delivery review.

The Flow Manager focuses on **flow metrics** (throughput, cycle time, lead time, blockers per item, WIP) rather than ring percentages — see `.github/skills/kanban-flow-metrics.md`. The QEI Metrics dashboard (Act 12) renders these flow metrics for the active board.

---

## Act 12: QEI Metrics Dashboard Inspection

The **QEI Metrics** tree view (one of the seven panels in the sidebar) renders the Quality / Engineering / Insight signal set for the current workspace. The dashboard is read-only — it does not write to ledgers — and is one of the **read-only MCP tools** (`workspace_status` + derived metrics) surfaced through the extension UI.

### What the dashboard shows

| Section | Source | What it tells you |
| ------- | ------ | ----------------- |
| **SLI / SLO status** | `docs/Quality/` and broker receipts | Current SLI values against defined SLOs; trend over last N intervals; breach count |
| **Broker receipt health** | `docs/artifacts/gate-evidence/` and journal | Receipt count per ledger; idempotency-key reuse rate; reconciliation status (audit-walker pass/fail) |
| **Gate-evidence completeness** | `docs/artifacts/gate-evidence/ring-N.json` | Per-ring packet check-count (e.g., Ring-3 13/13 passing); missing-evidence flags |
| **Test corpus status** | `extension/vitest.config.ts` results + `lint:journal-test-pollution` | Pass / fail / skipped counts; sandbox-residue alerts; test-pollution allowlist hits |
| **Flow metrics (Tier-6 only)** | Kanban board state | Throughput, cycle time, lead time, WIP per stream and class of service |
| **DM watchdog status** | `docs/Governance/audits/artifact-compliance-log.md` | Last watchdog run; CRITICAL / MAJOR / MINOR finding counts; gate-readiness assessment |
| **DEC-016 HOLD banner** | `docs/Governance/decisions/decision-log.md` | Visible banner if a DEC-NNN HOLD is in effect — currently DEC-016 Wave-0 HOLD |

### Typical inspection flow

1. Open the **QEI Metrics** panel from the Activity Bar.
2. Verify **Broker receipt health** shows the audit-walker last pass as green. A red status here means a ledger entry is missing a broker receipt — investigate before continuing any gate-relevant work.
3. Check **Gate-evidence completeness** for the ring currently in REVIEW phase. Missing-evidence flags here are CRITICAL for the upcoming gate.
4. Skim **SLI / SLO status** for trend reversals. A breach here surfaces in the Ring-5 → Production go/no-go (DP-22 / DP-24).
5. If a **DEC-016 HOLD banner** is visible, route the relevant amendment-package work to Ring-1 before any Wave-0 execution attempt.

The QEI dashboard is a **read-and-act surface**, not a write surface. Any remediation triggered by an inspection flows through the normal subagent-dispatch and broker-write pipelines — there is no "fix from the dashboard" path. This separation keeps the dashboard out of the ledger-write linter's enforcement scope.

---

## Related guides

- [operations.md](operations.md) — Flat reference for the 37-command surface, 13 settings, 4 keybindings, and 5 walkthrough steps
- [getting-started.md](getting-started.md) — Installation and first-session scaffolding
- [agent-skill-invocation-guide.md](agent-skill-invocation-guide.md) — Per-agent / per-skill invocation enforcement (mandatory / conditional / recommended / on-request) plus the 7-tool MCP surface and the `runSubagent` pattern
- [agent-skill-dispatch-map.md](agent-skill-dispatch-map.md) — 71-agent and 76-skill inventory grouped by role-tier and domain
- [human-decision-points.md](human-decision-points.md) — DP-1..DP-42 catalogue with tier filters
- [Enforced-Rules.md](Enforced-Rules.md) §SG-1 — Five-actor ring-exit poll mechanics
- [journal-format.md](journal-format.md) — Broker-as-sole-writer model
- [Rings/Ring-0-Intake.md](Rings/Ring-0-Intake.md) → [Rings/Ring-5-Staged-for-Prod.md](Rings/Ring-5-Staged-for-Prod.md) — Per-ring deep-dive guides

## Act 10: Landing the Plane

### Land the Plane

You click **Land the Plane** from Tools. The extension prompts for a commit message:

> *"Commit message (leave empty to skip commit)"*

You enter: `feat: customer order management API — Ring 5 complete`

A terminal runs: `git add . && git commit -m "feat: customer order management API — Ring 5 complete" && git pull --rebase && git push`

Everything is committed, rebased against the remote, and pushed. The session is clean.

### Final State

Your `docs/Planning/ring-status.md` now shows the complete lifecycle:

| Ring   | Name                  | Phase  | Status | % Complete |
| ------ | --------------------- | ------ | ------ | ---------- |
| Ring-0 | Intake                | CLOSED | 🟢     | 100%       |
| Ring-1 | Plan / WBS / Estimate | CLOSED | 🟢     | 100%       |
| Ring-2 | Dev / Managed Dev     | CLOSED | 🟢     | 100%       |
| Ring-3 | IV&V                  | CLOSED | 🟢     | 100%       |
| Ring-4 | Release Management    | CLOSED | 🟢     | 100%       |
| Ring-5 | Staged for Prod       | CLOSED | 🟢     | 100%       |

Your session log is complete. Your brainstorm decision is recorded. Your ADRs document every choice. Your decision reviews are tracked as Work Items. Your work log shows every task with duration and outcome.

---

## Feature Summary — Commands & UI Elements

<!-- markdownlint-disable MD060 -->

| Feature                      | Trigger                          | What It Does                                                                                          |
| ---------------------------- | -------------------------------- | ----------------------------------------------------------------------------------------------------- |
| **Initialize Workspace**     | Command Palette or Tools | Scaffolds 44 directories, copies agents/skills/prompts, seeds DEC-001 + RSN-001, inits git            |
| **Select Team Tier**         | Command Palette                  | Changes the workspace tier (1-7); TCK remains Currently disabled                                                    |
| **Compare Team Tiers**    | Command Palette or Tools | Opens a side-by-side comparison of Solo, Standard, and Program tiers                                  |
| **Create Agent Branch...**      | Command Palette                  | Creates a timestamped `agent/YYYYMMDD-HHMM` branch                                                    |
| **Add Journal Entry**       | Command Palette                  | Creates and opens a session log in `docs/Sessions/`                                                   |
| **Sync All**                 | Command Palette                  | Runs `git pull --rebase` in a terminal                                                                |
| **Finalize Session: Commit, Pull, Push**           | Command Palette                  | Commits, rebases, and pushes — clean session closure                                                  |
| **Open Ring Status**         | Command Palette or Tools | Opens `docs/Planning/ring-status.md`                                                                  |
| **Refresh Views**            | Command Palette                  | Refreshes the Agents, Skills, and Rings sidebar panels                                                |
| **Agents Panel**             | Activity Bar → Technical Workspace   | Lists all agent `.md` files — click to open                                                           |
| **Skills Panel**             | Activity Bar → Technical Workspace   | Lists all skill `.md` files — click to open                                                           |
| **Ring Lifecycle Panel**     | Activity Bar → Technical Workspace   | Shows Ring-0 through Ring-5 with icons                                                                |
| **Validate Workspace and Create Report**       | Command Palette or Tools | Checks workspace structure, config, and governance files; severity levels: required vs recommended     |
| **Run Ring Gate Review**              | Command Palette or Tools | Runs gate-review checklist for the current ring                                                       |
| **Import Grounding Resources**  | Command Palette or Tools | Imports reference documents for Ring 0 intake (legacy code, objectives, research, transcripts, UX, architecture) |
| **Open Review Packages**     | Command Palette                  | Assembles review packages for governance checkpoints                                                  |
| **Eject Governance Files**         | Command Palette                  | Removes governance files from .gitignore so they become regular tracked project files                  |
| **Tools view**      | Activity Bar → Technical Workspace   | One-click operations grouped by task: Tier Comparisons, Initialize, Validate, Grounding, Ring Status, Review Gate, Telemetry Dashboard |
| **Status Bar Item**          | Always visible (bottom left)     | Opens the Technical Workspace sidebar panel                                                               |
| **Get Started Walkthrough**  | Welcome tab                      | Five-step guided setup                                                                                |
| **Dynamic Objective Discovery** | First workspace activation     | Auto-opens objective-discovery prompt if grounding resources exist and Ring 0 hasn't started          |
| **Governance Sync**          | Extension activation             | Version-aware auto-sync of governance files on workspace open; skipped if files are ejected            |
| **Brainstorming Protocol**   | Ring 0 — offered by PM/PX/Solo   | 3 models × 3 strategies = 9 decompositions; comparison matrix; user selects hybrid                    |
| **Decision Review Protocol** | Every design decision            | Alternate-model review → improvement opportunities → Work Items → PM approval → Ring 1 remediation |
| **Decision Traceability**    | Every significant decision       | Four-pillar logging (Decision, Policy, Authority, Accountability) in decision-log.md                  |
| **Risk Management**          | Tier 2+ — continuous             | Quantitative P×I scoring; risk register maintained; escalation to PM/PX                               |
| **IV&V Remediation**         | Ring 3 — triggered by findings   | Sev 1/2 triage → TDD remediation → re-review on alternate model → re-inspection → verified            |
| **Model Selection Protocol** | Every agent task                 | Model Selector assigns optimal AI model per task; alternate model for Decision Reviews                |
| **AI FinOps**                | Every significant AI invocation  | Pre-execution cost estimates; traffic-light thresholds; budget envelopes; approval gates for >$0.50   |
| **Work Item Tracking**    | Every task at every level        | Work Item lifecycle (Created→In Progress→In Review→Closed); mandatory Tags; cross-linked to commits     |
| **Hierarchical Reporting**   | Every ring — automated by agents | L3→L2→L1→L0 status rollup with trends                                                                 |
| **Ring Gate Reviews**        | Every ring transition            | PM verifies criteria, records PASS/FAIL, advances or remediates                                       |
| **Agent Teams**              | v7 — parallel execution          | Parallel teammate spawning, shared task lists, plan-approval mode for write-boundary enforcement       |
| **Context Compaction**       | v7 — long sessions               | Per-role summarization, pause-after-compaction checkpoints, compaction budget tracking                 |
| **Effort Governance**        | v7 — cost/quality optimization   | `low`/`medium`/`high`/`max` effort parameter per agent; FinOps-integrated cost multipliers             |
| **Governance Hooks**         | v7 — automated enforcement       | Brainstorm-mandatory checks, consequential decision tests, artifact-presence at ring gates             |
| **Open Telemetry Dashboard**      | Command Palette or Tools | CSP-hardened webview showing 70+ event definitions across four sets (Tool Performance, User Activity, Performance & Timings, Operational Milestones); metrics bar, auto-refresh |
| **Telemetry (`trackEvent`)** | v8.5 — continuous                | Dual-write telemetry: App Insights (when configured) + local governance runtime (always); instrumented at activation, gate-review, journal writes, scaffold phases, grounding imports, governance attacks, compliance snapshots, ring transitions |
| **Security Hardening**       | v8.5 — Karpathy loop            | CI/release actions pinned to SHAs; devcontainer images digest-pinned; fail-closed staging guard; journal/telemetry redaction; command URI hardening; import safety (sensitive paths + oversized files skipped); shared `security-utils.ts` redaction helpers |

---

## Tier Comparison — What Changes

| Capability                   | Tier 1 (Small Team)            | Tier 2 (Standard)                     | Tier 3 (Program)                         | Tier 4 (LSS)                      | Tier 5 (SAFe)                      |
| ---------------------------- | ------------------------------ | ------------------------------------- | ---------------------------------------- | ---------------------------------- | ---------------------------------- |
| **Leadership agent**         | Solo Orchestrator              | Program Manager                       | Program Executive + PM                   | Governance Orchestrator + PX       | Release Train Engineer + PX        |
| **Active agents**            | ~32 + 1 tier-specific          | ~32 + 3 tier-specific                 | ~32 + 6 tier-specific                    | ~32 + 9 LSS agents                | ~32 + 6 SAFe agents               |
| **Skills**                   | 100                             | 100                                    | 100                                       | 100                                 | 100                                 |
| **Delegation depth**         | Direct (no hierarchy)          | PM → PL → TL → Agent                 | PX → Ops/PM → Leads → Agents            | GOv → LSS Agents + PX hierarchy   | RTE → SM/PdM/SA → Teams           |
| **Embedded enablers**        | —                              | —                                     | Security, Acquisition, Finance, ERM, OIG | + LSS Governance agents            | + SAFe governance agents           |
| **Session prompt**           | `team-session.prompt.md`       | `program-session.prompt.md`           | `program-orchestration.prompt.md`        | `lss-session.prompt.md`            | `safe-session.prompt.md`           |
| **Agent Teams role**         | Session lead (opt-in)          | Session lead                          | PX = session lead; PM/Ops = team leads   | GOv = team lead; LSS = teammates   | RTE = team lead; SM/PdM = teammates|
| **Effort default**           | `high`                         | `high`                                | L0: `max`, L1/L2: `high`                | `high`                             | `high`                             |
| **Context compaction**       | Optional (>1h sessions)        | Recommended                           | Required (all L0/L1)                     | Required (DMAIC-long sessions)     | Required (PI-long sessions)        |
| **Risk register**            | —                              | Quantitative (P×I)                    | Quantitative (P×I)                       | + FMEA, risk tiers 1–5            | + Risk tiers 0–3, guard model      |
| **Change control**           | Self-managed                   | PM-managed                            | Ops Chief change control board           | LSS change classes A–D            | SAFe via RTE coordination          |
| **Quality gates**            | 2-level                        | 4-level                               | 4-level + enabler review                 | DMAIC Gates A–E                    | PI Planning + iteration gates      |

---

<!-- markdownlint-enable MD060 -->

Technical Workspace v11.4.0
