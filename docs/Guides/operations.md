---
title: Operations Guide
description: Daily operations and audited extension settings for full local VSIX workspaces and bundled local governance tools.
author: Document Manager
ms.date: 2026-10-14
ms.topic: how-to
---

## Audience And Scope

Use this guide to run Technical Workspace day to day through the self-contained full local VSIX and its bundled local governance tools. See [Deployment Selection](deployment-selection.md) for the supported package and runtime boundaries.

## Deployment Operating Model

| Deployment model | Daily operator focus | Health check |
| --- | --- | --- |
| Full local VSIX | Keep local governance files current and run extension commands | **Technical Workspace: Validate Workspace and Create Report** |

Governance content is bundled in the VSIX. This release does not depend on a hosted governance service. Dev Container setup uses the same full local workflow and adds the container configuration and extension cache.

## Daily Start Checklist

1. Pull latest changes with **Technical Workspace: Sync All** or `git pull --rebase`.
2. Confirm `.github/workspace-config.md` records the expected tier and deployment model.
3. Run **Technical Workspace: Validate Workspace and Create Report**.
4. If a local MCP client is configured, confirm its workspace-local stdio governance tool can read the active configuration.
5. Check the journal tail in [docs/Sessions/journal.md](../Sessions/journal.md).
6. Confirm no active kill switch or gate hold blocks the work.

## Local VSIX Command Groups

| Group | Commands |
| --- | --- |
| Initialize | Initialize Workspace, Initialize Tier 1 through Tier 6, Select Team Tier, View Tier Comparisons |
| Ring lifecycle | Create Agent Branch, Review Ring Gate, Show Ring Status, Scan All Rings, Validate Workspace, Finalize Session, Open Files for Review, Show RTM |
| Governance | Governance Attack Test, Kill Switch, Eject Governance Files, Export Governance Metrics, Governance Dashboard, Add Journal Entry, Journal View |
| Telemetry | Open Dashboard, Open Artifact Log, Open Ring Timeline, Telemetry Dashboard, Emit Trace Event, Ingest Debug Logs, Query Trace Events |
| Local governance tooling | Read the active configuration and next required action, submit evidence, review gates, verify compliance, and write governed journal entries through the bundled stdio tool |

Run commands from the Command Palette or the Technical Workspace sidebar.

## Extension Settings Audit

This configuration inventory records the extension's actual runtime consumers as of 2026-10-14. The manifest contributes **11 settings**, all under `technicalWorkspace`. Consumer paths below are relative to `extension\src`. Legacy command, view, context and storage IDs, and `packageJSON.agentWorkspace` metadata remain unchanged for compatibility; they are not configuration settings.

### Retained Settings And Consumers

| Setting | Default | Scope | Actual runtime consumer |
| --- | --- | --- | --- |
| `technicalWorkspace.telemetry.enabled` | `true` | Application | `telemetry.ts`: gates adoption telemetry alongside VS Code's telemetry preference. An existing explicit opt-out remains effective during migration failures. |
| `technicalWorkspace.quickActions.grouped` | `true` | Window | `views\quickActionsTree.ts`: chooses grouped categories or the flat Tools tree. |
| `technicalWorkspace.autonomyMode` | `human-in-the-loop` | Window | `autonomy-mode.ts`: `getAutonomyMode()` and `isFullyAgentic()` supply runtime autonomy; `setAutonomyMode()` persists the selected mode. |
| `technicalWorkspace.governanceIntensity` | `standard` | Window | `autonomy-mode.ts`: `getGovernanceIntensity()` supplies the selected intensity; `setGovernanceIntensity()` persists it for setup and governance generation. |
| `technicalWorkspace.governanceFailClosed` | `true` | Window | `governance\enforcement.ts`: determines whether failed governance assertions throw instead of only logging. |
| `technicalWorkspace.governanceAttackOnValidate` | `false` | Window | `commands.ts`: enables governance attack diagnostics and their journal destination in Validate Workspace and Create Report. |
| `technicalWorkspace.exportGovernanceMetricsOnValidate` | `true` | Window | `commands.ts`: enables the metrics-export destination in Validate Workspace and Create Report. |
| `technicalWorkspace.memoryMode` | `local` | Window | `commands.ts`: checks the `disabled` policy before validation memory evidence, profile/package export, and memory context operations. Only `local` and `disabled` are offered; a legacy `mcp` value had no separate runtime and migrates to `local`. |
| `technicalWorkspace.journalDelayThresholdMs` | `30000` | Window | `journal-helpers.ts`: reads the delay-breach threshold used by journal instrumentation. |

Application settings apply at the user level. The other settings retain VS Code's default Window scope; their manifest does not introduce a new scope restriction.

MCP-free VSIX verification checks both the enum and default of each memory-mode declaration in either a single configuration object or grouped configuration categories, including the legacy namespace. A later allowed declaration cannot hide an earlier denied value.

### Existing Measurement Overrides

Six additional compatibility keys are deliberately **not contributed as new settings**. `measurement.ts` reads explicit finite values through `readThresholdsFromSettings()` and passes them to `buildGateScorecard()` for threshold resolution. Because they are not contributed, VS Code refuses to write them at any scope, so they are **read in place rather than migrated**: an existing `agentWorkspace.measurement.*` value stays effective, and a hand-edited `technicalWorkspace.measurement.*` value wins at its own scope. Migration attempts no write and logs no warning for them:

| Existing override | Scorecard threshold |
| --- | --- |
| `technicalWorkspace.measurement.archReviewMinScore` | Architecture review minimum score |
| `technicalWorkspace.measurement.specQualityMinScore` | Specification quality minimum score |
| `technicalWorkspace.measurement.artifactCompletenessPct` | Artifact completeness percentage |
| `technicalWorkspace.measurement.testCoveragePct` | Test coverage percentage |
| `technicalWorkspace.measurement.ivvCoveragePct` | Independent verification and validation coverage percentage |
| `technicalWorkspace.measurement.weightedGateMinScore` | Weighted gate minimum score |

### Removed Settings

The following five unused contributed keys have no retained runtime reader. Their deletion follows the delegated removal disposition recorded under DEC-144/DEC-139 in the [decision log](../Governance/decisions/decision-log.md):

| Removed key | Audit finding |
| --- | --- |
| `agentWorkspace.defaultTier` | The former `selectTier` command only wrote this value; no runtime reader used it. That dead write was removed. |
| `agentWorkspace.autoSync` | No extension runtime consumer. |
| `agentWorkspace.workItemProvider` | No extension runtime consumer. |
| `agentWorkspace.azureDevOpsOrg` | No extension runtime consumer. |
| `agentWorkspace.azureDevOpsProject` | No extension runtime consumer. |

Seven Lattice connection settings were also removed: `agentWorkspace.lattice.endpoint`, `agentWorkspace.lattice.tenantId`, `agentWorkspace.lattice.subscriptionId`, `agentWorkspace.lattice.authMode`, `agentWorkspace.lattice.dlpPolicyId`, `agentWorkspace.lattice.audience`, and `agentWorkspace.lattice.scope`. Connection values come only from packaged profiles, not settings, wizard forms, imported configuration, workspace files, or Configure commands. The removed keys are not migrated into replacement settings; any old entries left in user JSON have no connection authority.

Lattice sign-in and extension-owned Lattice use are currently disabled, including in existing workspaces. Sign Out and local cleanup remain available without acquiring an authentication session. TCK remains a recognized legacy tier, but new TCK setup and tier selection are disabled. Its nonselectable native QuickPick separator itself reads `Transformation Catalyst Kit (TCK) - Currently disabled`; the name is not hidden in adjacent context.

Saved initialization answers from a Lattice-enabled version do not block local resume or retry. Recovery still validates the saved checkpoint and file integrity, retains those answers and existing Lattice sections/evidence as inactive metadata, and does not configure or register Lattice. Fresh initialization still rejects unavailable Lattice selections.

`lattice-workspace-runtime.ts` applies the disabled-build boundary on activation, folder addition and Workspace Trust grant, independently of governance sync, version stamps and ejection. It recognizes the packaged runtime's identity and managed npm/bin commands, installs a dependency-free unavailable guard, and invalidates only its known compiled Lattice entry points. Rebuilding an old source tree does not restore the managed `npm run lattice` command. Ordinary resource copying preserves installed managed guards while updating other bundled package fields, including when a later source write fails or manifest retirement was interrupted. It cannot restore the old npm/bin commands before a failed source refresh. Config files, source, existing evidence, local memory and unrelated/customer runners are not overwritten by this boundary; linked runtime directories are not followed. If entry-point updates fail, the extension warns instead of reporting success: restore write access and reload the window to retry.

For paused setup, retirement remains immediate. `lattice-retirement-checkpoint.ts` updates only exact checkpoint-bound file changes whose original bytes or absence and final bytes are verified. Git-excluded artifacts are not added to snapshots; existing entries, ordering, branch and HEAD are retained. User edits, active setup, changed checkpoint identity, unprovable changes, or failed persistence never become accepted setup output. If safe reconciliation fails, the runner remains disabled and the warning directs you to inspect the target and extension output before retrying recovery; it does not claim recovery succeeded.

Native QuickPick does not render a trailing separator. The disabled TCK label therefore precedes the HVE choice, whose own label explicitly starts with `Available methodology:` so it is not presented as TCK.

### Migration, Failures And Recovery

`settings-migration.ts` inspects explicit legacy `agentWorkspace.*` and new `technicalWorkspace.*` values separately at user, workspace and each workspace-folder scope. An explicit new value wins **at the same scope**; otherwise normal cross-scope precedence is preserved. `false`, `0` and empty strings are explicit values, not missing values. Application-scoped settings migrate only at the user scope.

The 11 contributed settings migrate at the user and workspace scopes; a single-folder workspace's `.vscode\settings.json` is its workspace scope. None is folder-scoped, so VS Code rejects folder-level writes and ignores their folder values in multi-root workspaces. Legacy folder values are therefore left in place, unchanged and inert, without failed writes or warnings. VS Code's settings writer can drop a comment placed directly above a migrated key; other comments and unrelated settings are preserved.

The migration writes the new value first and removes the old value only after confirming a new explicit value exists at that scope. Failed writes do not mark migration complete or discard the legacy preference. Readers continue to use the legacy explicit value wherever a new explicit value is absent, rather than allowing contributed defaults to mask it. Startup migration precedes UI and telemetry activation.

Each pass attempts a failing setting/scope at most once. Unchanged durable failures are backed off for **60 seconds**, with deduplicated warnings during that window; there is no polling timer. Later configuration/folder events can retry after backoff, changed values remain eligible, and explicit retry bypasses backoff. A failure remains a failed result, not a successful migration.

To recover, restore write access to the affected settings, then **open the Command Palette and run Technical Workspace: Retry Settings Migration**. If writes still fail, the command warns and directs you to the extension output for errors. It does not report completion while failures remain.

Workspace Trust deferral is separate from write failure: untrusted workspace/folder writes are counted as deferred, not failed, while user-level application preferences can migrate. Granting trust retries the deferred work. The retry command reports trust deferral rather than claiming completion. Listeners are registered before the initial pass so folders or configuration changes arriving during migration are not lost.

Saved or active setup ownership is registered before activation migration. While setup owns an open folder, workspace-scope settings writes are deferred without warning spam; user-level migration can continue and legacy workspace preferences remain effective. After setup finishes and the workspace is trusted, **open the Command Palette and run Technical Workspace: Retry Settings Migration**, or reload the window. Retry reports outstanding ownership/trust deferrals instead of reporting completion. Migration drains requested event-driven rescans, including changes arriving during a later awaited pass; failure backoff still prevents repeated writes to unchanged failing values.

## Local Governance Tool Operations

The bundled `.github/scripts/governance-mcp-server.js` tool communicates with a local MCP client over stdio and reads the workspace files directly. Where needed, configure the client from the generated `.vscode/mcp.json.example`; no hosted governance endpoint is required.

### MCP integration compatibility

| Integration | Owner and transport | Configuration and verification |
|---|---|---|
| Governance | Technical Workspace; local stdio | Node.js starts `.github/scripts/governance-mcp-server.js`. The generated example includes it at every supported tier. Offline CI initializes both script copies with the official MCP SDK, lists tools and calls `governance_getActiveConfig`. |
| WorkIQ | External Microsoft package; local stdio | The repository example pins `@microsoft/workiq@0.4.1` and launches it with `npm exec -- ... mcp`. Node/npm and the publisher's prerequisites are needed. Our offline checks verify configuration, not that package's live service or sign-in. |
| RAI | External service; HTTP | Uses `RAI_MCP_URL` and `RAI_MCP_KEY` environment references. Generated examples include it only at tiers 3-7. The service owner must provide a compatible MCP endpoint and authorization. |
| Azure DevOps | External service; HTTP | The repository example uses `ADO_MCP_URL`; authentication follows the selected server's requirements. It is not automatically added to generated workspaces. |

These are different transports, not different JSON framing preferences. MCP stdio uses one compact UTF-8 JSON message per line, never `Content-Length` headers. The governance server keeps diagnostics on stderr; blank or malformed input produces a stderr diagnostic and does not prevent the next valid line from being processed. Its built-in line reader accepts CRLF and a final JSON line at EOF. HTTP integrations must follow their server's supported MCP HTTP transport, initialization, protocol negotiation and authentication requirements; an ordinary REST endpoint is not automatically MCP-compatible.

For **VS Code**, `.vscode/mcp.json` uses a top-level `servers` object. Portable client files such as `.mcp.json` can use `mcpServers`; do not move examples between clients without checking their schema and environment-variable support. Examples keep credentials as references, never literal keys.

For an existing workspace, updating the extension alone does not guarantee its local script or example was refreshed. The standard governance resource-scaffolding path copies the bundled server, but existing examples are intentionally preserved. If the affected workspace still has the old framing, copy `resources/scripts/governance-mcp-server.js` from the updated extension to `.github/scripts/governance-mcp-server.js`, review that replacement, and restart the configured MCP server. Review existing VS Code configuration separately for the `servers` key, preserving unrelated entries and credentials. Do not overwrite an active configuration or assume an ejected/custom script is managed automatically.

CI checks generated configuration for tiers 1-7, both script copies, independent SDK interoperability and packaged-script parity. The SDK is development-only; the copied server still needs only Node's built-in modules. Lattice's REST client and native VS Code language-model tools are not additional MCP transports. Former hosted deployment modes were removed and are not restored by this repair; historical deployment documents do not establish current support.

**External live status is unverified by these offline checks.** After explicit authorization for the destination and request, the integration owner should check initialization, tool discovery and a publisher-approved read-only tool in the intended client. Report missing configuration, unavailable credentials, incompatible protocol and unreachable endpoints separately; none is a successful verification. Never invoke a write tool merely to prove connectivity.

Start with read-only tools such as `governance_getActiveConfig`, `governance_getNextRequiredAction`, and `governance_verifyCompliance`.

Use write tools only with the authority required by the workspace's current workflow:

* `governance_logWork`
* `governance_logReasoning`
* `governance_logDecision`

Local tool access does not grant a ring transition, policy approval, or release authority. Treat denied or invalid calls as errors rather than successful gate evidence.

## Release And Gate Operations

Before a gate or release claim, confirm:

* The journal has current WORK, REVIEW, and DECISION entries.
* The decision log has the current four-pillar decision when a consequential choice was made.
* Quality docs reflect the current validation baseline.
* The full local VSIX passes MCP-free artifact verification, package inventory checks, and its required smoke journeys.
* No Sev 1 defect remains open and Sev 2 defects are accepted or remediated.

## Historical Quality Baseline

This table records release `10.0.4`; it is not a current test or coverage claim. Use the current candidate's CI and PR evidence for release decisions.

| Gate | Current result |
| --- | --- |
| Typecheck | Passed |
| Lint | Passed with 0 errors and 38 non-blocking warnings |
| Dependency audit | 0 moderate-or-higher vulnerabilities |
| Covered tests | 100 files passed, 2,227 tests passed, 1 skipped |
| Coverage | 91.61 statements, 82.86 branches, 90.46 functions, 92.53 lines |

Record fresh validation evidence after code or package changes; do not reuse this historical table as approval.

## Evidence Locations

| Evidence | Location |
| --- | --- |
| Quality findings | [docs/Quality/audit-findings-log.md](../Quality/audit-findings-log.md) |
| Test summary | [docs/Quality/test-summary-report.md](../Quality/test-summary-report.md) |
| Session journal | [docs/Sessions/journal.md](../Sessions/journal.md) |
| Decision log | [docs/Governance/decisions/decision-log.md](../Governance/decisions/decision-log.md) |
| Gate evidence | [docs/artifacts/gate-evidence](../artifacts/gate-evidence) |

## End-Of-Day Checklist

1. Run the relevant validation gate for your change scope.
2. Append or verify journal evidence.
3. Update affected docs and artifact indexes.
4. Run `git status --short` and inspect all changes.
5. Commit and push through the approved branch or PR path.
