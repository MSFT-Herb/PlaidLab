# Lattice Operating Guide

> Lattice sign-in and extension-owned use: **Currently disabled**, including existing workspaces. Preserve local export and existing evidence; do not attempt remote calls.

**Last Updated:** 2026-12-18

## Configuration

| Setting | Value | Notes |
|---------|-------|-------|
| Connection profile | package-managed, immutable | Baked into the extension; settings, imports, forms, config.json and Configure cannot override it |
| Lattice sign-in / remote operations | Currently disabled | No session acquisition, cached-token use or network calls |
| Allowed local operations | Memory package dry-run/export, profile export | Respect memory policy; no Lattice connection is needed |
| Existing local recall and evidence | Retained | Read-only context, not approval authority |

## Send Modes

| Mode | Status | Required Before Enablement |
|------|--------|----------------------------|
| Memory package dry-run | Available | Validate checksums, schema, secrets, and recall-only policy |
| Memory package export | Local export available (`agentWorkspace.lattice.exportMemoryPackage`) | Attested, per-file-hashed manifest under `docs/Operations/lattice/memory-packages/` |
| Memory package remote write | Currently disabled | Requires a future packaged enablement, not local configuration |
| Selected file to claims | Currently disabled | Existing evidence retained |
| Watched folder | Currently disabled | Existing evidence retained |
| Watched repository | Currently disabled | Existing evidence retained |
| Cloud Relay | Currently disabled | Existing evidence retained |

## Receive Modes

| Mode | Status | Required Before Enablement |
|------|--------|----------------------------|
| Startup recall | Currently disabled | Existing local recall artifacts remain untrusted until verified |
| Direct query | Currently disabled | No remote query or token acquisition |
| Chat grounding | Currently disabled | No remote chat or token acquisition |
| Lattice MCP tools | Currently disabled | Other workspace governance MCP tools are independent |
| Remote audit export | Currently disabled | Existing local audit files are preserved |

## Extension Commands

| Command | Purpose | Writes |
|---------|---------|--------|
| `Technical Workspace: Lattice Configure Live Connection` | Currently disabled; connections are package-managed and immutable | None; existing config retained without connection authority |
| `Technical Workspace: Lattice Register Watched Repository` | Currently disabled | None |
| `Technical Workspace: Lattice Ingest Selected File` | Currently disabled | None |
| `Technical Workspace: Lattice Export Memory Package` | Bundles `docs/Planning/memory/` into an attested, per-file-hashed recall-only manifest | `docs/Operations/lattice/memory-packages/*.json` |
| `Technical Workspace: Lattice Validate Live Proof` | Currently disabled | None; existing proof retained |

Sign Out and local cleanup remain available without acquiring or removing a shared Microsoft authentication session. Open the Command Palette to use the local export command above. Existing evidence, config files, journals and local memory are not deleted.

## Audit Logs

Two machine-written, append-only, **hash-chained (tamper-evident)** logs capture every operation. Do not hand-edit them — edits break the chain and are detectable:

- `docs/Operations/lattice/api-audit.md` — runtime API calls made by the connector.
- `docs/Operations/lattice/operations-audit.md` — local governance operations (configure, register, ingest-manifest, live-proof, memory-package).

The human-curated evidence below is the narrative record; the two logs above are the tamper-evident machine trail.

## Send / Receive Evidence (human-curated)

| Time | Direction | Modality | Actor | Source / Query | Policy Decision | Package / Source / Claim / Audit IDs | Verification | Follow-up |
|------|-----------|----------|-------|----------------|-----------------|---------------------------------------|--------------|-----------|
| | Send | Memory package / selected file / watched folder / watched repo / Cloud Relay / webhook | | | | | | |
| | Receive | Query / chat / MCP / startup recall / audit export | | | | | | |

## Review Findings

| Finding ID | Reviewer | Severity | Finding | Remediation | Status |
|------------|----------|----------|---------|-------------|--------|
| | | | | | |

## Recall-Only Rule

Lattice output can help locate evidence and accelerate reasoning, but it cannot approve a gate, release to production, authorize spend, or certify source data. Verify retrieved claims against authoritative workspace artifacts before using them in decisions.
