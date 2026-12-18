# Getting Started — Technical Workspace

> **Audience:** Developers, engineering leads, and program managers setting up an AI technical workspace.
>
> **Covers:** Seven selectable tiers, from Small Team through Hypervelocity Engineering. TCK (tier 8) remains visible but is **Currently disabled** for new setup.
>
> **Last Updated:** 2026-10-23

---

## What You Will Have When Done

By the end of this guide your workspace will contain:

- A scaffolded directory with agents, skills, prompts, and **all** planning artifacts matched to your tier
- A `.github/workspace-config.md` with no placeholders — every agent and artifact marked **Active**
- A `.github/copilot-instructions.md` with the Team Structure section already set
- A decision log seeded with your first traceable decision (DEC-001: tier selection)
- A risk register and program planning artifacts (Tier 2 and above)
- A Git repository in the mode you choose: connected and pushed to Azure DevOps, or local only until you connect later
- (Optional) Grounding resources imported into `docs/customer-docs/` for Ring 0 intake
- (Optional) A Dev Container running Git, Azure CLI, PowerShell, and Copilot
- A session prompt ready to paste into Copilot Chat

> **No separate initialization step required.** The scaffolder collects all inputs upfront and produces a fully configured workspace in one operation.

### Choose how Git connects

The Repository step requires one explicit choice:

- **Azure DevOps repository** validates the address, creates the setup commit, and pushes it.
- **Local only for now (connect Azure DevOps later)** creates the setup commit locally when setup creates the repository, adds no `origin`, and never pushes. In an existing repository, setup never stages or commits files automatically.

An empty address is not treated as local mode. You must choose **Local only for now** explicitly. Agents keep working in local mode and record intended Azure Boards work in the journal, but Ring 1 and Ring 2 cannot close until you follow the manual connection steps in Step 7.

---

## Prerequisites

Install these before you begin. Every item is required unless marked optional.

| Prerequisite                                                        | Required | Notes                                                  |
| ------------------------------------------------------------------- | -------- | ------------------------------------------------------ |
| **VS Code** v1.96.0+ (or VS Code Insiders)                          | Yes      | Download from https://code.visualstudio.com            |
| **GitHub Copilot** extension                                        | Yes      | Install from Extensions Marketplace; sign in to GitHub |
| **GitHub Copilot Chat** extension                                   | Yes      | Install from Extensions Marketplace                    |
| **Git** on your PATH                                                | Yes      | Verify: open a terminal and run `git --version`        |
| **GitHub CLI** (`gh`) signed in with `gh auth login`                | Yes, for GitHub-hosted workspaces | Agents create Work Items (Issues) and Ring Milestones with it |
| **Azure CLI** with the `azure-devops` extension (`az extension add --name azure-devops`), signed in with `az login` | Yes, for Azure DevOps-hosted workspaces | Agents create Azure Boards Work Items with it. The extension's Azure Boards actions also ask once for your Microsoft account in VS Code |
| **PowerShell 7+**                                                   | Yes      | Workspace tasks require it; verify: `pwsh --version`   |
| **Technical Workspace** extension (`.vsix` file)               | Yes      | This is the extension package you received             |
| **Docker Desktop** running                                          | Optional | Required only if you want to use a Dev Container       |
| **Dev Containers** extension (`ms-vscode-remote.remote-containers`) | Optional | Required only if you want to use a Dev Container       |

> **Tip:** If you are not sure whether to use a Dev Container, skip it for now. You can add one later by reopening in a container at any time.

---

## Step 1 — Install the VSIX Extension

1. Open VS Code.
2. Open the Command Palette and run **Extensions: Install from VSIX...**.
3. Browse to the `.vsix` file and select it.
4. Wait for the notification: _"Extension 'Technical Workspace' was successfully installed"_.
5. Reload VS Code if prompted.

**Verify:** A robot icon (🤖) appears in the Activity Bar on the left side — this is the **Technical Workspace** sidebar.

> If the icon does not appear, open the Command Palette and run **Extensions: Show Installed Extensions**, then search for "Technical Workspace" to confirm installation.

---

## Step 2 — Create a New Empty Folder

Create a folder where your project will live. This can be anywhere on your machine:

```powershell
New-Item -ItemType Directory -Path "C:\Projects\MyProject" -Force
```

> Replace the path with your preferred location and project name.

**Do not** put files in this folder — the scaffolder expects an empty directory.

---

## Step 3 — Initialize the Technical Workspace

### Run Setup

Setup is a guided flow in an editor tab. It asks one question at a time and writes nothing until you confirm the final step.

1. Open the Command Palette and run **"Technical Workspace: Initialize Workspace"**.
2. If no folder is open, VS Code will prompt you to **Select Workspace Folder** — pick the empty folder from Step 2.
3. Setup opens in an editor tab. Answer:
   - **Project name** — a short name for your project (e.g., `Customer API`)
   - **Use case** — New Project or Platform Migration
   - **Methodology** — Lightweight, Program Office, Lean Six Sigma, SAFe, or Kanban
   - **Autonomy mode** — Human-in-the-Loop or Fully Agentic
   - **Deployment** — Local or Dev Container
   - **Repository** — choose Azure DevOps and paste its repository address, or explicitly choose Local only for now
   - **Grounding resources** — import customer docs, or skip for now
4. Confirm the final step. Setup creates everything in one operation.
5. VS Code opens the new workspace folder when complete.

If the **Folder** step reports uncommitted Git changes, resolve them before continuing.
When every change is a deleted file, choose **Commit the deletions** to have setup
commit those deletions for you. This happens only when you click the button; the files
remain recoverable from Git history. If edited or new files are also present, use
**Open Source Control** to review them, then **Check again**. Git failures appear in
setup so you can correct the problem and retry without leaving it.

### Methodologies

Setup asks you to choose the methodology (team tier) that matches your needs:

| Tier       | Name               | Top Role              | Best For                                     |
| ---------- | ------------------ | --------------------- | -------------------------------------------- |
| **Tier 1** | Small Team         | Solo Orchestrator     | Individual developers, small projects        |
| **Tier 2** | Multi-Project Team | Program Manager       | Coordinated multi-feature projects           |
| **Tier 3** | Program Office     | Program Executive     | PM-led teams, cross-cutting reviews          |
| **Tier 4** | Lean Six Sigma     | LSS Champion          | DMAIC-gated governance, SPC, risk tiers      |
| **Tier 5** | SAFe               | Release Train Engineer | ARTs, PI Planning, WSJF prioritization      |
| **Tier 6** | Kanban             | Flow Manager          | Continuous flow, WIP limits, pull delivery   |
| **Tier 7** | Hypervelocity Engineering | RPI Orchestrator | Bounded research, planning and implementation (Technical Workspace implementation informed by hve-core; see Tier 7 below) |
| **Tier 8** | Transformation Catalyst Kit (TCK) — **Currently disabled** | TCK Navigator | Existing workspaces remain supported; not selectable |

Lattice also remains visible with a **Currently disabled** label in setup. Sign-in, sharing and recall are unavailable, including in existing workspaces. Local memory, journals and saved evidence remain available; connection values come only from the installed package.

### What the Scaffolder Creates

The tier you selected determines the scope of files generated:

| Category                       | Tier 1 (~70 files) | Tier 3 (~110 files)       | Tier 4 (~130 files)       | Tier 5 (~130 files)       | Tier 6 (~115 files)       | Tier 7 (~100 files)       |
| ------------------------------ | ------------------ | ------------------------- | ------------------------- | ------------------------- | ------------------------- | ------------------------- |
| Agents                         | Shared + 1 (Solo)  | Shared + 6 tier hierarchy | Shared + 9 LSS agents     | Shared + 6 SAFe agents    | Shared + 4 Kanban agents  | Shared + 1 RPI Orchestrator |
| Skills                         | 100 definitions     | 100 definitions            | 100 + 6 LSS definitions    | 100 + 8 SAFe definitions   | 100 + 5 Kanban definitions | 100 definitions            |
| Prompts                        | `team-session`     | `program-orchestration`   | `lss-session`             | `safe-session`            | `kanban-session`          | `hve-orchestration`       |
| Constitution                   | Core principles    | Core principles           | Core principles           | Core principles           | Core principles           | Core principles           |
| `workspace-config.md`          | Fully populated    | Fully populated           | Fully populated           | Fully populated           | Fully populated           | Fully populated           |
| `copilot-instructions.md`      | Team Structure set | Team Structure set        | + LSS conventions         | + SAFe conventions        | + Kanban conventions      | + HVE conventions         |
| Decision log                   | DEC-001 seeded     | DEC-001 seeded            | DEC-001 seeded            | DEC-001 seeded            | DEC-001 seeded            | DEC-001 seeded            |
| Risk register                  | —                  | Yes                       | + FMEA risk tiers         | + SAFe risk tiers         | Yes                       | —                         |
| IMS, RTM, ATO, audit           | —                  | Yes                       | Yes                       | Yes                       | —                         | —                         |
| LSS artifacts (DMAIC, SPC)     | —                  | —                         | Yes                       | —                         | —                         | —                         |
| SAFe artifacts (PI, ROAM)      | —                  | —                         | —                         | Yes                       | —                         | —                         |
| Kanban artifacts (WIP, flow)   | —                  | —                         | —                         | —                         | Yes                       | —                         |
| HVE artifacts (RPI evidence)   | —                  | —                         | —                         | —                         | —                         | Yes                       |
| Ring status tracker            | Yes                | Yes                       | Yes                       | Yes                       | Yes                       | Yes                       |
| Dev Container + VS Code config | Yes                | Yes                       | Yes                       | Yes                       | Yes                       | Yes                       |
| Git repo + initial commit      | Yes                | Yes                       | Yes                       | Yes                       | Yes                       | Yes                       |
| `.gitignore` + `.editorconfig` | Yes                | Yes                   | Yes                       | Yes                       | Yes                       |
| Git repo + initial commit      | Yes                | Yes                   | Yes                       | Yes                       | Yes                       |

**Governance enforced at scaffold time:**

- **Decision Traceability** — DEC-001 is automatically created in `docs/Governance/decisions/decision-log.md` recording your tier selection with all four pillars (Decision, Policy, Authority, Accountability).
- **Risk Management** (Tier 2+) — `docs/Planning/risk-register.md` is created with the quantitative scoring framework (Probability × Impact, 1–25 scale).
- **Workspace Rules** — `policy/WORKSPACE-RULES.md` establishes security, decision traceability, and risk management policies.
- **Workspace Config** — `.github/workspace-config.md` is fully populated with active agents, governance, and planning artifact tables — no placeholders, no manual step needed.
- **Copilot Instructions** — `.github/copilot-instructions.md` includes the Team Structure section for your tier.

---

## Step 4 — (Optional) Add Grounding Resources

Immediately after scaffolding, the extension offers to import **grounding resources** — raw inputs that Ring 0 will structure into actionable artefacts.

1. When prompted _"Add grounding resources for Ring 0?"_, click **Add Resources** (or **Skip** to continue without them).
2. For each category, a file picker opens. Select files or cancel to skip that category:

| Category                   | What to Add                                                       | Destination                        |
| -------------------------- | ----------------------------------------------------------------- | ---------------------------------- |
| **Legacy Code**            | Existing code, scripts, or technical artefacts to migrate         | `docs/customer-docs/Legacy-Code`   |
| **Objective / Requirements** | Business objectives, SOWs, requirements docs                    | `docs/customer-docs/Objective`     |
| **Research Documents**     | Research papers, competitive analysis, technical specs            | `docs/customer-docs/Research-docs` |
| **Transcripts / Meeting Notes** | Meeting transcripts, interview notes, stakeholder conversations | `docs/customer-docs/transcripts`  |
| **UX / Figma**             | Wireframes, mockups, Figma exports                                | `docs/customer-docs/UX-Figma`     |
| **Architecture Documents** | Architecture diagrams, system design docs, infrastructure specs   | `docs/customer-docs/Architecture-docs` |

3. A confirmation appears: _"Added N grounding resource(s) for Ring 0 intake."_
4. A manifest is created at `docs/customer-docs/grounding-manifest.md` documenting what was imported and when.

> **You can add more resources later** by opening the Command Palette and running **"Technical Workspace: Import Grounding Resources"**.

> **Skip this step** if you don't have any existing materials yet. Ring 0 will still work — you'll just define everything from scratch.

---

## Step 5 — (Optional) Reopen in Dev Container

The scaffold includes a `.devcontainer/devcontainer.json` pre-configured with Git, Azure CLI, PowerShell, and Copilot extensions.

1. Open the Command Palette and run **"Dev Containers: Reopen in Container"**.
2. Docker will build the container image (first time takes 1–3 minutes).
3. VS Code will reload inside the Dev Container.
4. Wait for the terminal to display _"Workspace ready"_.

**Verify:** The bottom-left corner of VS Code shows **Dev Container: technical-workspace**.

> **Skip this step** if you prefer to work locally without Docker. Everything works the same either way.

> **If the "Dev Containers" command is missing:** Install the Dev Containers extension (`ms-vscode-remote.remote-containers`) from the Extensions Marketplace and retry.

---

## Step 6 — Verify the Scaffold

Open the Explorer sidebar (`Ctrl+Shift+E`) and confirm the key files are present.

### All Tiers

```
✅ .github/agents/                            — Agent persona definitions
✅ .github/prompts/                           — Session and initialization prompts
✅ .github/prompts/constitution.prompt.md     — Governing principles
✅ .github/skills/                            — 102 skill definitions
✅ .github/workspace-config.md                — Fully populated tier config (no placeholders)
✅ .github/copilot-instructions.md            — Project conventions + Team Structure section
✅ docs/Governance/decisions/decision-log.md  — Decision log (DEC-001 seeded)
✅ docs/Roadmap/Macro_Todo.md                 — Task backlog
✅ docs/Planning/ring-status.md               — Ring lifecycle tracker
✅ docs/Planning/findings.md                  — Executive findings template
✅ policy/WORKSPACE-RULES.md                  — Security + governance rules
✅ .devcontainer/devcontainer.json            — Dev Container config
```

### Tier 2 and Tier 3 — Additional Files

```
✅ docs/Planning/risk-register.md             — Risk register with scoring framework
✅ docs/Planning/program-status.md            — Project status dashboard
✅ docs/Planning/dependency-matrix.md         — Cross-project dependencies
✅ docs/Planning/blocking-issues.md           — Active blockers
✅ docs/Planning/scope-changes.md             — Change control log
```

### Tier 3 — Additional Files

```
✅ .github/agents/program-executive.md        — L0 Program Executive
✅ .github/agents/ops-chief.md                — L1 Ops Chief
✅ .github/agents/program-manager.md          — L1 Program Manager
✅ .github/agents/team-lead.md                — L2 Functional Leads
✅ .github/agents/project-lead.md             — L2 Project Lead
✅ .github/agents/embedded-enabler.md         — Cross-cutting Enablers
✅ docs/Planning/integrated-master-schedule.md — IMS with milestones
✅ docs/Planning/requirements-traceability.md — RTM
✅ docs/Security/ato/ato-tracking.md          — ATO milestones
✅ docs/Governance/audits/audit-tracker.md    — OIG readiness
✅ docs/Quality/performance-dashboard.md      — ME&L metrics
```

### Technical Workspace Sidebar

Click the **Technical Workspace** icon (🤖) in the Activity Bar. Before setup is finished, the sidebar shows what to prepare and the setup progress. After setup and objective discovery, it shows:

- **Now** — the current ring, what is left before its gate, and the next actions
- **Tools** — the workspace commands grouped by task, with their current status
- **Library** — Artifacts, Guides, Agents, and Skills (all 102 skill definitions) in searchable lists

---

## Step 7 — Connect Azure DevOps After a Local-Only Start

To make remote checks available and close Ring 1 and Ring 2:

1. Create an empty Azure DevOps repository. Do not add a README or `.gitignore`, and make sure you have **Contribute** permission.
2. In the VS Code terminal:

```bash
git remote add origin https://dev.azure.com/your-org/your-project/_git/your-repo
git push -u origin <branch>
```

3. Create the work items recorded in `docs/Sessions/journal.md` in Azure Boards.
4. Run the gate review again.

---

## Step 8 — Launch Your First Session

Open Copilot Chat and paste the session prompt for your tier.

### 1 — Small Team Team

```
Read and execute .github/prompts/team-session.prompt.md

OBJECTIVE: [describe what you want to build]
```

### 2 — Multi-Project Team

```
Read and execute .github/prompts/program-session.prompt.md

OBJECTIVE: [describe what you want to build]

STARTING RING: Ring-0
```

### 3 — Enterprise Program Office

```
Read and execute .github/prompts/program-orchestration.prompt.md

OBJECTIVE: [describe what you want to build]

STARTING RING: Ring-0

Intake the objective, decompose across the full hierarchy
(PX → Ops Chief + PM → L2 Leads → L3 Agents + Embedded Enablers),
and drive work through rings — enforcing ring gates, 4-level quality
gates + enabler reviews, code review standards, TDD, change control,
governance forums, and RTM traceability. Promote deliverables through
Ring-0 → Ring-5, updating IMS, risk register, ring-status, and
program-status at each transition.
```

### 4 — Lean Six Sigma

```
Read and execute .github/prompts/lss-session.prompt.md

OBJECTIVE: [describe what you want to build]

STARTING RING: Ring-0
```

### 5 — Scaled Agile Framework (SAFe)

```
Read and execute .github/prompts/safe-session.prompt.md

OBJECTIVE: [describe what you want to build]

STARTING RING: Ring-0
```

### 6 — Agile Kanban

```
Read and execute .github/prompts/kanban-session.prompt.md

OBJECTIVE: [describe what you want to build]

STARTING RING: Ring-0
```

### 7 — Hypervelocity Engineering (HVE)

> **About HVE in this workspace:** Technical Workspace does not bundle upstream hve-core agents, skills, prompts or instructions. Tier 7 is Technical Workspace's own implementation, informed by hve-core's Research → Plan → Implement → Review approach and lifecycle documentation. hve-core is a separate upstream project at https://github.com/microsoft/hve-core; review it under your organization's OSS policy before use.

```
Read and execute .github/prompts/hve-orchestration.prompt.md

OBJECTIVE: [describe what you want to build]
STARTING RING: Ring-0
```

> Replace `[describe what you want to build]` with your actual objective (e.g., _"Build a REST API for customer management with Azure Functions and Cosmos DB"_).

### What Happens Next

The orchestrator for your tier reads all governance and planning artifacts, activates the agent hierarchy, and begins Ring-0 (Intake). Work flows through the ring lifecycle:

| Ring   | Name                  | What Happens                                                                              |
| ------ | --------------------- | ----------------------------------------------------------------------------------------- |
| Ring-0 | Intake                | Objective captured; scope decision logged; brainstorming offered for complex objectives   |
| Ring-1 | Planning              | Architecture decisions (ADRs), WBS, estimates; Plan Reviewer validates on alternate model |
| Ring-2 | Development           | TDD, code review on every change; decision reviews on alternate models                    |
| Ring-3 | IV&V                  | Independent verification & validation; 80%+ test coverage enforced                        |
| Ring-4 | Release Management    | Promotion pipeline; deployment strategy; monitoring setup                                 |
| Ring-5 | Staged for Production | UAT, Go/No-Go decision, production deployment                                             |

Each ring transition is a **gate** — specific criteria must be met before the ring advances. See [agent-skill-invocation-guide.md](agent-skill-invocation-guide.md) for the complete gate requirements.

---

## Governance Rules Enforced by Tier

The following rules are active from the moment your workspace is initialized. They are enforced by agents and skills automatically — you do not need to configure them.

| Rule                        | Tier 1 | Tier 3 | Tier 4 | Tier 5 | Tier 6 | Tier 7 | Enforcement                                                   |
| --------------------------- | ------ | ------ | ------ | ------ | ------ | ------ | ------------------------------------------------------------- |
| Git Hygiene                 | ✅     | ✅     | ✅     | ✅     | ✅     | ✅     | Pull before work, commit with WHY, push when done             |
| Decision Traceability       | ✅     | ✅     | ✅     | ✅     | ✅     | ✅     | Every significant decision logged with four pillars           |
| Ring Lifecycle              | ✅     | ✅     | ✅     | ✅     | ✅     | ✅     | Ring gates enforced; criteria must pass before advancement    |
| Code Review                 | ✅     | ✅     | ✅     | ✅     | ✅     | ✅     | Every code change reviewed before merge                       |
| Testing (80%+ coverage)     | ✅     | ✅     | ✅     | ✅     | ✅     | ✅     | Mandatory at Ring 2→3 gate                                    |
| Decision Review (alt model) | ✅     | ✅     | ✅     | ✅     | ✅     | ✅     | Architecture, plan, and code decisions cross-validated        |
| Work Item Tracking        | ✅     | ✅     | ✅     | ✅     | ✅     | ✅     | Every task tracked as a Work Item with lifecycle Tags    |
| AI FinOps                   | ✅     | ✅     | ✅     | ✅     | ✅     | ✅     | Cost estimates + effort governance; >$0.50 requires approval |
| OSS Review                  | ✅     | ✅     | ✅     | ✅     | ✅     | ✅     | License and vulnerability checks on every new dependency     |
| Security Hardening          | ✅     | ✅     | ✅     | ✅     | ✅     | ✅     | CI secret scans, fail-closed staging, redaction, pinned actions |
| Telemetry                   | ✅     | ✅     | ✅     | ✅     | ✅     | ✅     | Four telemetry sets tracked; dashboard available              |
| Risk Management             | —      | ✅     | ✅     | ✅     | ✅     | —      | Quantitative scoring (P×I); risk register maintained         |
| Change Control              | —      | ✅     | ✅     | ✅     | ✅     | —      | Scope/schedule/resource changes require formal approval      |
| Embedded Enablers           | —      | ✅     | ✅     | ✅     | ✅     | —      | Security, Acquisition, Finance, ERM, OIG — PX-authorized    |
| DMAIC Gates                 | —      | —      | ✅     | —      | —      | —      | Gate A–E with evidence and SPC control                       |
| SAFe PI Planning            | —      | —      | —      | ✅     | —      | —      | PI objectives, WSJF, program board, I&A                      |
| WIP Limits / Flow Metrics   | —      | —      | —      | —      | ✅     | —      | Per-column limits, pull discipline, cycle time tracking      |
| Parity Testing              | —      | —      | —      | —      | —      | ✅     | Automated source-vs-target comparison at Ring 3 IV&V         |
| Max Autonomy / No Brainstorm| —      | —      | —      | —      | —      | ✅     | Straight-line execution, agent-owned decisions               |

> For the complete invocation rules for every agent and skill, see [agent-skill-invocation-guide.md](agent-skill-invocation-guide.md).

---

## Quick Reference

| Action                 | How                                                                    |
| ---------------------- | ---------------------------------------------------------------------- |
| Add grounding resources | Open the Command Palette and run "Technical Workspace: Import Grounding Resources"        |
| View tier comparisons  | Open the Command Palette and run "Technical Workspace: Compare Team Tiers"            |
| Start a session        | Paste the kickoff prompt for your tier into Copilot Chat               |
| Create an agent branch | Open the Command Palette and run "Technical Workspace: Create Agent Branch..."                |
| Create a session log   | Open the Command Palette and run "Technical Workspace: Add Journal Entry"                 |
| Check ring status      | Open the Command Palette and run "Technical Workspace: Open Ring Status"                   |
| Validate workspace     | Open the Command Palette and run "Technical Workspace: Validate Workspace and Create Report"                 |
| Review ring gate       | Open the Command Palette and run "Technical Workspace: Run Ring Gate Review"                   |
| Eject governance       | Open the Command Palette and run "Technical Workspace: Eject Governance Files"             |
| Sync with remote       | Open the Command Palette and run "Technical Workspace: Sync All"                           |
| Telemetry dashboard    | Open the Command Palette and run "Technical Workspace: Open Telemetry Dashboard"                 |
| End a session cleanly  | Open the Command Palette and run "Technical Workspace: Finalize Session: Commit, Pull, Push"                     |
| Change team tier       | Re-run `.github/prompts/initialize-workspace.prompt.md` to reconfigure |
| View active config     | Open `.github/workspace-config.md`                                     |
| Refresh sidebar views  | Open the Command Palette and run "Technical Workspace: Refresh Views"                      |

---

## Troubleshooting

| Problem                                 | Fix                                                                                                         |
| --------------------------------------- | ----------------------------------------------------------------------------------------------------------- |
| No 🤖 icon in Activity Bar              | Open the Command Palette and run "Extensions: Show Installed Extensions" → search "Technical Workspace" to confirm installation |
| "Dev Containers" command not found      | Install the **Dev Containers** extension (`ms-vscode-remote.remote-containers`)                             |
| Container build fails                   | Ensure Docker Desktop is running with 4 GB+ memory allocated                                                |
| `git push` fails                        | Create an empty Azure DevOps repository first, confirm Contribute permission, then retry `git remote add origin <url>` and `git push -u origin <branch>` |
| Copilot doesn't read the prompt files   | Ensure GitHub Copilot and Copilot Chat extensions are installed and signed in                               |
| Planning artifacts missing              | Re-run the scaffolder — it creates all tier-specific files                                                  |
| Agent says "workspace-config not found" | Re-run the scaffolder or check `.github/workspace-config.md` exists                                         |
| Dev Container missing extensions        | The `.devcontainer/devcontainer.json` auto-installs Copilot, PowerShell, and the workspace extension        |

---

## Next Steps

- **Invocation rules:** See [agent-skill-invocation-guide.md](agent-skill-invocation-guide.md) for when every agent and skill is invoked — mandatory, conditional, recommended, or on-request
- **Human decision points:** See [human-decision-points.md](human-decision-points.md) for every point where the system pauses for human judgment
- **Extension architecture:** See [extension-walkthrough.md](extension-walkthrough.md) for how the ring lifecycle, brainstorming, and decision review protocols work
- **Documents inventory:** See [documents-created.md](documents-created.md) for a complete list of all artifacts the system produces
