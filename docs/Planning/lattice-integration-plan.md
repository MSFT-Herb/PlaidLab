# Lattice Integration Plan

> Lattice sign-in, send, receive, query and startup recall: **Currently disabled**, including in existing workspaces. Connections are **package-managed** and **immutable** through workspace settings, forms, imports or Configure commands.

**Last Updated:** 2026-12-18

## Objective

Keep local memory package export and existing evidence available without enabling Lattice. Any future Lattice enablement requires an updated packaged availability policy, not local connection edits. Existing recall artifacts are untrusted context, not approval authority.

## Workstreams

| Workstream | Scope | Owner | Status | Evidence |
|------------|-------|-------|--------|----------|
| LATTICE-WS-01 Memory package export | Build and validate local Option 3/4 memory packages from `docs/Planning/memory/` | Lattice Connector | Local export available | `agentWorkspace.lattice.exportMemoryPackage` |
| LATTICE-WS-02 Selected file to claims | Remote claim extraction | Lattice Connector | Currently disabled | Existing evidence retained |
| LATTICE-WS-03 Watched folder | One-shot or watch registration | Lattice Connector | Currently disabled | Existing evidence retained |
| LATTICE-WS-04 Watched repository | Repository registration and ingestion | Lattice Connector | Currently disabled | Existing evidence retained |
| LATTICE-WS-05 Cloud Relay | Relay status and connectivity | Lattice Connector + Security Reviewer | Currently disabled | Existing evidence retained |
| LATTICE-WS-06 Direct query and chat | Remote claim query and chat | Lattice Connector | Currently disabled | No auth/token/network calls |
| LATTICE-WS-07 Startup recall | Automatic remote lessons and memory recall | Lattice Connector + Document Manager | Currently disabled | Existing local recall artifacts retained |
| LATTICE-WS-08 Test and review hardening | Validate enabled contracts and remediate findings | Test Manager + Code Reviewer | Not started | |
| LATTICE-WS-09 Live proof validation | Live readiness validation | Test Manager + Lattice Connector | Currently disabled | Existing proof retained |

## Blocker Backlog

| Item | Trigger | Continue-Elsewhere Action | Owner | Status |
|------|---------|---------------------------|-------|--------|
| SB-BLK-001 | Lattice availability policy is disabled | Continue with local export/evidence; package-managed immutable connections cannot be changed through Configure | Lattice Connector | Currently disabled |
| SB-BLK-002 | Write-mode signature verification unavailable | Use dry-run validation only; do not import as authoritative memory | Lattice Connector | Open |
| SB-BLK-003 | Required DLP/content-safety gate unavailable | Keep path disabled and log provider gap | Security Reviewer | Open |
| SB-BLK-004 | Broad Graph scope requested | Reject by default and escalate for security review | Security Reviewer | Open |

## Acceptance Criteria

- [ ] Each enabled send modality has deterministic tests and audit evidence.
- [ ] Each enabled receive modality returns evaluable claim text, citations, relevance evidence, confidence, and audit identifiers where available.
- [ ] Recall-only content is verified against authoritative artifacts before gate, release, spend, or production decisions.
- [ ] Document Manager has synced plan, guide, audit, and contract artifacts into `docs/artifacts/`.
- [ ] Review hardening findings are resolved or tracked with explicit backlog items.
