---
title: Work tracking with Azure Boards
description: How Technical Workspace tracks Work Items and Ring Milestones in Azure Boards, what changed for ring criteria, and what existing customer workspaces need to do. GitHub work tracking is deprecated until AB#6491 restores it.
ms.date: 2026-10-21
ms.topic: how-to
---

# Work tracking with Azure Boards

> **GitHub work tracking is deprecated (US 6483).** Azure Boards is the only supported Work Tracker. Follow-up stories AB#6491, AB#6492, and AB#6493 restore GitHub support. Until then, a `**Work Tracking:** GitHub` line is ignored, and the git remote decides.

Technical Workspace tracks every task as a **Work Item** and every ring as a **Ring Milestone** in the workspace's **Work Tracker**. The Work Tracker is Azure Boards (work items and Epics). Agents, prompts, skills, gate reviews, and extension commands use the same terms (AB#6308, DEC-157).

The full protocol and command reference is in `.github/skills/work-item-tracking.md`.

## Terms

| Term | Azure Boards |
| --- | --- |
| **Work Tracker** | Azure Boards |
| **Work Item** | Top-level Work Items (directives, gate findings): the work item type of the project's `Microsoft.RequirementCategory` default (`User Story` in Agile, `Product Backlog Item` in Scrum, `Issue` in Basic, `Requirement` in CMMI; `Task` if the process has none). Decomposed Work Items: `Task` |
| **Ring Milestone** | Epic `Ring N — Name` in the workspace's Area Path, tagged `ring:N; type:ring-milestone; tw-workspace:<id>`, parent of the ring's top-level Work Items. Every Work Item in the ring has the `ring:N` Tag |
| **Tag** | Tag (for example `ring:2`, `status:in-progress`) |
| **Work Item Reference** | `AB#123` |
| **Work Tracker Preflight** | `az account show`, `az devops project show --project "<project>"` |

## How the Work Tracker is chosen

The Work Tracker is always Azure Boards.

1. The `origin` remote supplies the organization and project. `dev.azure.com`, `ssh.dev.azure.com`, and `<org>.visualstudio.com` remotes are recognized.
2. A `**Work Tracking:** Azure Boards` line in `.github/workspace-config.md` is allowed. A `**Work Tracking:** GitHub` line is ignored.
3. You can add `**Work Tracking Org:** https://dev.azure.com/<org>` and `**Work Tracking Project:** <project>`. The org must be a `https://dev.azure.com/<org>` or `https://<org>.visualstudio.com` URL. Any other value is rejected with a message, and no Microsoft sign-in token is sent.

If the open Work Item list is incomplete (more than 2000 open items) or Azure Boards is unavailable, the extension stops with an error. It does not guess.

### How Work Items attach to a Ring Milestone in Azure Boards

An Azure Boards work item can have only one Parent. Every Work Item gets the `ring:N` Tag, and ring progress is queried by that Tag. Only top-level Work Items, such as directives and the findings created by gate reviews, are children of the ring Epic. Work packages and tasks are children of the Work Item they were decomposed from.

## One backlog per workspace

Each Technical Workspace workspace (a folder with its own `.github/workspace-config.md`) tracks exactly one backlog: one **Area Path** in Azure Boards (AB#6314, ADR-017). Several workspaces can share one Azure DevOps project, each with its own ring Epics, findings, and ring progress.

### Azure Boards: set the Area Path

The Area Path is required. Setup asks for it next to the repository address, on the Repository step of the setup editor, in the Classic setup wizards, and in the **Initialize Workspace (Classic)** prompts, and records it in the `## Work Tracking` section of `.github/workspace-config.md`. For a workspace created before setup asked, add it yourself:

```markdown
## Work Tracking

**Work Tracking Area Path:** Fabrikam\Payments
```

- The path starts with the project name and names an Area **below** the project root. The root (`Fabrikam` alone) is shared by every workspace and is not allowed.
- Create the Area first in Azure DevOps: **Project settings** > **Boards** > **Project configuration** > **Areas**.
- Technical Workspace does not ask for an Azure DevOps team. To show the workstream on a team's backlog and boards, include the Area Path in that team's area settings in Azure DevOps.
- Without a valid Area Path, every Azure Boards action stops with a message that explains how to fix it. Nothing falls back to the whole project.

Supported setups:

| Setup | Configuration |
| --- | --- |
| One workstream per Azure DevOps project | One Area Path below the project root, for example `Payments\Payments` |
| Several workstreams in one project | One Area Path per workspace, for example `Fabrikam\Payments` and `Fabrikam\Identity` |

### What the extension does with the Area Path

- **Exact match.** Every query filters on the exact Area Path, so `Fabrikam\Payments` and `Fabrikam\Payments\Core` are separate backlogs. Items moved by hand into a child Area are not seen by that workspace.
- **Every Work Item** the extension creates gets the Area Path and a `tw-workstream:<name>` Tag. The name is the Area Path below the project, joined with hyphens and lowercase (`Fabrikam\Payments\Core` → `tw-workstream:payments-core`). Use it for reports across workstreams, for example `[System.Tags] CONTAINS 'tw-workstream:payments-core'`. It never decides what a workspace sees.
- **Ring Epics** also get `tw-workspace:<id>`. Technical Workspace records this random internal ID as `**Work Tracking Workspace ID:**` during Azure Boards setup, before the setup commit and workflow handoff. Older workspaces retain an automatic first-use fallback when an extension ring operation needs it. Never ask users to supply this ID. Setup preserves a recorded ID, including one carried into the new `.github` configuration from a valid older `.azuredevops/workspace-config.md`; the old file is unchanged. Commit the configuration so clones share that identity. Creating the ID does not create ring Epics, request sign-in, or bypass Sync's ownership checks.
- **Shared Area Path check.** Before **Sync Ring Milestones** creates Epics, it looks for ring Epics at the Area Path. If they belong to another workspace, or have no `tw-workspace:` Tag, Sync stops and names them. Choose a different Area Path, or add this workspace's Tag to Epics that belong to it.
- **No duplicate or orphaned findings.** If the open findings cannot be listed, or the ring Epic lookup fails, **Create Finding Work Items** creates nothing and shows an error.
- Ring Epics left at the project root from earlier testing belong to no workspace and are ignored.
- Changing the tier keeps the `## Work Tracking` section. Older configurations that kept Work Tracking lines under **Active Tier** have them moved into the section on the next tier change.

### Multi-root VS Code windows

Each folder uses its own `.github/workspace-config.md`:

- Commands run in the pinned folder, the active editor's folder, or the only folder.
- The **Rings** view follows the same folder and names it for screen readers. When several folders are open and none is selected, it asks you to select one in Quick Actions.
- Governance resources (agents, skills, prompts, guides) are synced in every set-up folder when the extension activates, when a folder is added, and when the workspace is trusted.

### Accepted limits in this release

These are tracked in AB#6494:

- Editing the Area Path line moves the workspace to a new backlog. Existing Work Items stay where they were, and the next **Sync Ring Milestones** creates a new set of ring Epics.
- Two workspaces that sync the same empty Area Path at the same moment can each create ring Epics. The next Sync detects it; clean up by hand.
- Clones initialized independently before the workspace ID is committed can still get different IDs. Setup now records it sooner; clone-stable identity remains separate hardening.
- Duplicate ring Epics with the same title in one Area Path: the oldest is used.
- Renamed Azure DevOps projects, setup that is still pending in several folders at once, and agent-side ownership checks are not handled.

## Prerequisites

| Who | Azure Boards workspace |
| --- | --- |
| **Agents** (session prompts, skills) | Azure CLI with the `azure-devops` extension, signed in: `az extension add --name azure-devops`, then `az login`. Optional: `az devops configure --defaults organization=https://dev.azure.com/<org> project="<project>"` |
| **Extension buttons** (Sync Ring Milestones, Create Finding Work Items, Close Ring Milestone) | Your Microsoft account in VS Code. The first Azure Boards action asks once; VS Code keeps the session |
| **Permissions** | Contributor on the Azure DevOps project (create and edit work items) |

The extension calls the Azure DevOps REST API directly. On Windows the Azure CLI is a `.cmd` script that an extension cannot start without a command shell, and passing Work Item text through a shell is unsafe.

## Capability mapping

| Capability | Where | Before | Now |
| --- | --- | --- | --- |
| Session start preflight | Session prompts for every tier | `gh auth status` and `gh issue list`; 🔴 HARD STOP on failure, so every Azure DevOps workspace stopped | Run the Azure Boards preflight. The HARD STOP applies only when that preflight fails |
| Every task is tracked | `work-item-tracking.md`, all agents | Every task is a GitHub Issue with labels | Every task is an Azure Boards Work Item with Tags |
| Rings are tracked | `ring-management.md` §1a | GitHub Milestone per ring | Ring Epic per ring |
| Fully Agentic mode | `human-decision-points.md` §5, session prompts | A GitHub Issue per todo, decision, and gate | A Work Item per todo, decision, and gate, on the Azure Boards board |
| Sync Ring Milestones | Extension command | GitHub only; reported success even when creation failed | Creates only the missing Ring Epics and reports how many were created and how many already existed. Failures show an error |
| Create Finding Work Items (gate follow-up) | Run Ring Gate Review | GitHub only. Never worked: it passed an unsupported `--json` flag to `gh issue create`, so nothing was created | Creates a Work Item per failed check, tagged `type:finding` and `ring:N`, and linked to the Ring Epic. It uses the type from the project's `Microsoft.RequirementCategory` (for example `User Story` in Agile), or `Task` if there is none. Re-running the review skips checks that already have an open finding Work Item for that ring. If the Ring Epic does not exist yet, the Work Items are still created and a warning asks you to run **Sync Ring Milestones**. Partial failures show an error instead of success |
| Close Ring Milestone (gate follow-up) | Run Ring Gate Review | GitHub only. Showed success even when GitHub failed or the milestone did not exist | Closes the Ring Epic. It uses the process's completed state (`Closed` or `Done`). Any failure, including a missing Ring Epic, shows an error |
| Create Work Items from validator findings | Extension command | GitHub only | Azure Boards; partial failures show a warning |
| Workspace startup check | `.github/scripts/workspace-startup.ps1` (scaffolded) | Always checked `gh` | Checks `az` sign-in and the `azure-devops` extension only |
| Dev Container | `.devcontainer/devcontainer.json` (scaffolded) | Azure CLI without Azure DevOps commands | Azure CLI feature installs the `azure-devops` extension |
| Commit and log references | `work-item-tracking.md` §6 | `#NNN` | `AB#NNN` |

## Impact on ring criteria

Only Ring 1 exit criteria changed.

| Ring 1 criterion (before) | Ring 1 criterion (now) | Effect |
| --- | --- | --- |
| GitHub Issues referenced in work artifacts (work-log, decision-log, or issue-baseline) | Work Item References in work artifacts (`AB#NNN`, in work-log, decision-log, or issue-baseline) | Needs an `AB#NNN` reference; a GitHub-style `#NNN` (for example a PR number) no longer counts |
| GitHub Issue templates exist (`.github/ISSUE_TEMPLATE/`) | Work Tracker configured for structured Work Items | Passes when the organization and project are known (from the `origin` remote or `**Work Tracking Org:**` / `**Work Tracking Project:**`) and `**Work Tracking Area Path:**` names an Area below the project root, because Azure Boards forms come from the project's process. Before, Azure Boards workspaces could never pass this check |

No other ring criteria changed. Two Ring 2 criteria are still GitHub-specific, but they concern pull requests and CI, not Work Items: "GitHub PR template exists (`.github/pull_request_template.md`)" and "CI workflow exists (`.github/workflows/ci.yml`)". Scaffolded workspaces include both files, so they do not block Azure DevOps workspaces. Recognizing Azure Repos PR templates and Azure Pipelines is a separate follow-up.

Historical gate evidence (for example `docs/artifacts/gate-evidence/*.json`) keeps the old criterion names. Do not edit it.

## Impact on customer workspaces

### Azure DevOps-hosted workspaces

1. Install the Azure CLI and the Azure DevOps extension, then sign in: `az extension add --name azure-devops` and `az login`.
2. Update the extension. Agents, skills, and prompts in `.github/` are extension-managed and refresh when the extension activates.
3. Create an Area for the workspace in Azure DevOps. New workspaces get the Area Path from setup; for an existing workspace, add `**Work Tracking Area Path:** <project>\<area>` to the `## Work Tracking` section of `.github/workspace-config.md` (see [One backlog per workspace](#one-backlog-per-workspace)).
4. Run **Sync Ring Milestones** and sign in with your Microsoft account when VS Code asks. After ownership checks, six Epics, `Ring 0 — Intake` through `Ring 5 — Production`, are created in the Area Path. Setup has already recorded the internal ID; older workspaces get it automatically here if needed. Commit `.github/workspace-config.md`. If the command is unavailable, report the extension version and setup/availability issue; do not invent an ID or create the first ring Epics directly as a workaround.
5. Optional: replace `.github/scripts/workspace-startup.ps1` with the version from a newly scaffolded workspace.
6. Use `AB#NNN` in commits, the journal, and the decision log.

### GitHub-hosted workspaces

GitHub work tracking is deprecated until AB#6491 restores it. A GitHub-hosted repository can track work in Azure Boards. Add `**Work Tracking:** Azure Boards`, `**Work Tracking Org:**`, `**Work Tracking Project:**`, and `**Work Tracking Area Path:**` to `.github/workspace-config.md`. Existing GitHub Issues and Milestones are not migrated. Move open work by hand.

References to `github-issue-tracking.md` still resolve; the file points to `work-item-tracking.md`.

## Compatibility risks and limits

| Risk | Effect | Mitigation |
| --- | --- | --- |
| Custom Azure Boards process without `Task` or `Epic` types, or without a completed state | Creating or closing Ring Milestones fails | The error names the type. Built-in Basic, Agile, Scrum, and CMMI processes and their inherited processes include both. If the process has no `Microsoft.RequirementCategory` default type, findings are created as `Task` |
| More than 2000 open Work Items, or Azure Boards unavailable | The extension stops with an error; it does not use a partial list | Close or archive old Work Items, or retry when Azure Boards is reachable |
| Work packages and tasks are not shown under the ring Epic in backlog hierarchy views | Ring Epic children show only top-level Work Items | Azure Boards allows one Parent per work item. Use the `ring:N` Tag query for complete ring progress |
| Microsoft sign-in blocked (Conditional Access, wrong tenant, account picker cancelled) | Extension Azure Boards actions stop with a sign-in message | Sign in with the account you use for Azure DevOps in the browser. Agents' `az` commands are not affected |
| Organization policy blocking OAuth app access | The extension may be refused | Not yet verified for VS Code's first-party sign-in; agents' `az` commands are not affected |
| `System.Tags` is written as a whole by `az boards work-item update` | Agents could drop Tags | `work-item-tracking.md` §4 says to read the Tags and write the full list. The extension merges Tags itself |
| `@project` in `az boards query` WIQL | The CLI does not bind it, so queries return nothing | Skills use `[System.TeamProject] = '<project>' AND [System.AreaPath] = '<area path>'` |
| Existing GitHub Issues and Milestones | Not migrated to Azure Boards | Out of scope. Move open work by hand |
| Journal field `github-issue` | Kept as the field key for compatibility | Use it for the Work Item Reference |
| Arabic strings for the new button and message text | Written without native-speaker review | Needs native-speaker review before release |
