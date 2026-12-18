---
title: Frontier LLM Existing Workspace Migration
description: Step-by-step migration guide for adding frontier model routing, Agent Team plans, context packs, and updated MCP tooling to existing generated workspaces.
author: GitHub Copilot
ms.date: 2026-05-26
ms.topic: how-to
---

## Audience

Use this guide when you already have a generated Technical Workspace
workspace and want to adopt the frontier LLM operating model without
re-scaffolding the whole project.

## Purpose

Bring an existing workspace current with the 10.0.4 frontier optimization slice:
model capability profiles, Agent Team plan contracts, top-agent coordination
packets, typed memory, context packs, and the nine-tool MCP surface.

## Before You Start

1. Create a branch or checkpoint commit for the target workspace.
2. Confirm the workspace has `.github/workspace-config.md` and
   `.github/copilot-instructions.md`.
3. Run the workspace's normal validation command so you know the starting state.
4. Do not edit historical session transcripts, gate evidence, or audit packets.

## Migration Steps

### Step 1: Add Model Routing Policy

1. Copy `docs/Operations/model-config.md` from a newly scaffolded 10.0.4
   workspace or regenerate the workspace with the current template in a
   temporary folder.
2. Review each capability profile and set the local default model only where
   your team has an approved model and budget envelope.
3. Add a short note in the workspace decision log when the default frontier
   profile changes.

### Step 2: Add Agent Team Planning Artifacts

1. Copy `docs/Planning/agent-team-plan.md` into the existing workspace.
2. Add `docs/Planning/top-agent-coordination-packet.md`.
3. For active work that uses parallel agents, fill in lead, teammate, model,
   effort, read boundary, write boundary, dependency graph, fan-in owner, and
   rollback plan before dispatch.
4. Require plan review when two agents could write the same files or ledgers.

### Step 3: Add Context Pack Support

1. Create `docs/Planning/context-packs/`.
2. Copy `docs/Planning/context-packs/context-pack-template.md` into that
   folder.
3. Convert repeated large-context facts into a named context pack rather than
   pasting the same source material into every agent request.
4. Re-check active objective, blockers, write boundaries, decision-point state,
   and current ring or board state after compaction.

### Step 4: Update Skills And Agent Policy

1. Replace the workspace copies of these skills with the current template
   versions:
   * `.github/skills/agent-teams.md`
   * `.github/skills/task-delegation.md`
   * `.github/skills/context-compaction.md`
   * `.github/skills/development-loop.md`
   * `.github/skills/agent-execution-model.md`
   * `.github/skills/finops.md`
2. Replace `.github/agents/model-selector.md` with the current template
   version.
3. Preserve any local policy exceptions by moving them into a local appendix
   rather than overwriting the canonical protocol sections.

### Step 5: Update MCP Clients

1. Confirm the governance MCP endpoint exposes 14 tools:
   * `workspace_status`
   * `workspace_validate`
   * `token_budget`
   * `guardian_check`
   * `context_pack_build`
   * `agent_team_plan_validate`
   * `memory_validate`
   * `memory_record_append`
   * `memory_profile_get`
   * `memory_profile_export`
   * `memory_profile_merge`
   * `governance_logWork`
   * `governance_logReasoning`
   * `governance_logDecision`
2. For standalone MCP clients, update any local allowlist that has not yet been
   expanded to all 14 tools.

## Validation

Run these checks after migration:

```pwsh
cd extension
npm run typecheck
npm test -- src/scaffold-parity.test.ts src/mcp-tools.test.ts
```

For a target workspace that does not include the extension source, run its
workspace validator and invoke `workspace_status`, `token_budget`,
`context_pack_build`, and `agent_team_plan_validate` through the configured MCP
client.

## Rollback

If validation fails, revert only the migration branch or checkpoint commit. Do
not edit historical evidence to hide the attempted migration. File a work item
for the blocked step and keep the generated context pack or Agent Team plan as
diagnostic evidence when it helps explain the failure.
