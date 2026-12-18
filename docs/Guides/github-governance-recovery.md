---
title: GitHub Governance Recovery
description: Fail-closed operations for dual-run checks, JIT runners, mirror parity, and PIM blockers
author: Technical Workspace Team
ms.date: 2026-08-08
ms.topic: troubleshooting
keywords:
  - GitHub Actions
  - governance
  - JIT runners
  - PIM
estimated_reading_time: 7
---

## Required operating contract

Use this procedure when a pull request depends on the
`governance-integrity` check or an ephemeral Azure Container Instances runner.
The controls fail closed. Do not bypass them by reusing a prior job ID,
ignoring one event run, or inspecting working-tree files.

## Refresh job IDs

Every rerun creates a new run attempt and reassigns every job ID. Immediately
before each source-job invocation and each governance gate, run:

```powershell
gh run view <run-id> --repo <owner/repo> --json attempt,jobs
```

Select the job by its exact name from that response. A cached ID can produce
`source-job-denied` even when it belonged to an earlier attempt of the same
run. `Invoke-GovernanceJitJob.ps1` performs this refresh automatically.

## Gate both event runs

A commit can receive `governance-integrity` from both the `pull_request` run
and the `push` run. Both must complete successfully. A cancelled check from
either run keeps the pull request blocked even when the other run passes.

The scaffolded CI workflow runs on every pushed branch and on pull requests to
`main` or `master`. For a same-repository branch, both event runs therefore use
the same pre-merge commit SHA and contain both `build-and-test` and
`governance-integrity`. Concurrency is separated by event and
`cancel-in-progress` is `false`.

The wrapper resolves the newest matching run for each event and gates both. Do
not evaluate only the run shown first in the GitHub UI. A
`dual-run-missing:<event>:<sha>` failure means one event did not run for that
exact commit. Confirm both events with:

```powershell
gh run list --repo <owner/repo> --commit <sha> `
  --json databaseId,event,headSha,workflowName,status,conclusion
```

Do not substitute a run from another commit. Ensure the branch was pushed to
the same repository and that Actions are enabled, then rerun the missing event.
Fork pull requests cannot satisfy this dual-run policy directly; move the
reviewed commit to a trusted same-repository branch before using the wrapper.

## Evaluate merge readiness

Only `governance-integrity` is a required merge check in this operating model.
When it passes in both event runs, a pull request can be merge-ready while the
overall check rollup is `UNSTABLE`. Pending or failed non-required checks must
be investigated, but they do not change the wrapper's readiness result.

## Verify committed mirror parity

Register every canonical-to-mirror contract in
`.github/governance-mirror-pairs.json`:

```json
{
  "schemaVersion": 1,
  "pairs": [
    {
      "canonical": "docs/example.md",
      "mirror": "docs/artifacts/example.md"
    }
  ]
}
```

Document Manager updates must stage both files before validation. Compare the
index blobs, not working-tree bytes. The manifest itself must also be staged;
the guard reads its pair list from the Git index:

```powershell
git rev-parse :docs/example.md
git rev-parse :docs/artifacts/example.md
./.github/scripts/Test-StagedMirrorParity.ps1
```

The two OIDs must be identical. The guard rejects unstaged edits because CI and
artifact contracts read committed blobs through commands such as
`git cat-file blob HEAD:<path>`.

## Run the JIT wrapper alone

Invoke the wrapper as a lone command. Do not chain it with another shell
command, start a second wrapper, or retry an apparent failure before checking
state.

```powershell
./.github/scripts/Invoke-GovernanceJitJob.ps1 `
  -Repository <owner/repo> `
  -SeedRunId <run-id> `
  -SourceJobName build-and-test `
  -JitCommandPath <path-to-jit-provider.ps1>
```

The wrapper does not provision a runner by itself. Supply the workspace's
existing repository-specific provider. It must accept `Repository`, `RunId`,
`JobId`, `SubscriptionId`, `ResourceGroup`, and `ResourcePrefix`, run
synchronously, and throw when it fails. Before each provider call, the wrapper
requires:

* 0 runners registered with the repository
* 0 queued or in-progress runs across the repository
* 0 `pos-jit` containers

The run checks are deliberately repository-wide. Schedule a maintenance window
or wait for unrelated workflows to finish; do not weaken the quiescence gate.
Repositories with permanent self-hosted runners cannot satisfy this contract
until those registrations are removed or moved to a separate runner-owning
repository.

The wrapper performs prefix-bounded cleanup of its runner registration and ACI
container after each provider call, including failed jobs. If both provider and
cleanup fail, it emits `jit-provider-and-cleanup-failed` with both causes. Treat
that as a leaked-resource blocker, perform prefix-bounded manual cleanup, and
confirm quiescence before retrying.

## Stop for expired PIM access

The shared runner pool is external Azure infrastructure:

* Subscription: `e342fa55-088f-47c1-8fa1-1e2e97747137`
* Resource group: `rg-GitHub-Runner-Pool`

Provisioning requires an active eligible role at the resource-group scope.
PIM activation is interactive and MFA-gated. The wrapper never attempts to
elevate, assign a role, or bypass MFA. When access has expired, it prints the
scope and verification command, emits `pim-elevation-required` to the command
log, and stops before invoking the provider.

After a human activates the eligible Azure resource role and completes MFA,
verify access with:

```powershell
az container list `
  --subscription e342fa55-088f-47c1-8fa1-1e2e97747137 `
  --resource-group rg-GitHub-Runner-Pool `
  --output table
```

Then rerun the wrapper as a new lone command.