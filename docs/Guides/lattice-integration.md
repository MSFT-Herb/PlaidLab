---
title: Lattice Integration Guide
audience: Workspace leads, architects, document managers, test managers, and agents integrating generated workspaces with Lattice
purpose: Define how generated workspaces send content to Lattice and receive governed recall, claim, query, chat, and audit context.
lastUpdated: 2026-07-01
---

# Lattice Integration Guide

**Currently disabled:** Technical Workspace blocks Lattice sign-in and use in new and existing workspaces, before authentication, cached-token use or network access. The choices remain visible but nonselectable in setup. Local memory, journals, profiles and saved evidence remain available. Sign-out clears extension-local state without revoking the shared Microsoft session. Settings, forms, imported files and workspace configuration cannot enable Lattice or override its packaged connection.

Lattice is a governed memory and claims system. The retained integration design below covers sending workspace content for claim extraction or memory import, and receiving permission-trimmed claims, chat grounding, lessons learned, and audit context. Remote workflows are reference-only while disabled; local memory export remains available.

## Send Workflows

| Modality | Template Workspace Behavior | Lattice Contract | Required Evidence |
|----------|-----------------------------|-----------------------|-------------------|
| Memory package | Build immutable Option 3 snapshot plus Option 4 structured export from `docs/Planning/memory/` | Memory Import package with recall-only authority | Package ID, source commit, checksums, signature status, policy decision |
| Selected file | Submit an explicitly selected file for conversion to claims | File ingest claim extraction | File path, source ID, claim IDs, DLP result |
| Watched folder | Register a folder source in one-shot or watch mode | Source Registry create/changeMode | Folder path, mode, source state, owner approval |
| Watched repository | Register a repository source for docs, issues, PRs, decisions, lessons, and code facts | Source Registry plus repository connector | Repo URL, branch/filter policy, source state, backlog item for unsupported providers |
| Cloud Relay | Use OneDrive app-folder or selected-folder relay when configured | Cloud Relay configure/status/notification/fetch | Relay mode, scopes, notification proof, fetch status |
| Webhook capture | Capture M365 changes when tenant policy allows it | Graph webhook plus raw capture pipeline | Subscription, notification, DNC/DLP result, raw capture ID |

## Receive Workflows

| Modality | Template Workspace Behavior | Lattice Contract | Required Evidence |
|----------|-----------------------------|-----------------------|-------------------|
| Direct query | Ask for eligible claims under current identity | `/api/query` or MCP `lattice.query` | Query, user/tenant, result count, claim ids |
| Chat grounding | Use cited chat response for exploration or drafting | `/api/chat` or Copilot `queryLattice` | Prompt, response citations, confidence, audit ID |
| Claim listing | Review created/imported/shared buckets | `/api/claims` or MCP `lattice.listClaims` | Claim IDs and source buckets |
| Cloud Relay status | Check app-folder or selected-folder relay health | Cloud Relay status endpoint or MCP tool | Relay state, expiry, reauth guidance |
| Lessons learned | Load recalled lessons during workspace initiation | `/api/lessons/objective` ranked, source-diverse recall-only claims | Derived customer/industry/geography/problem profile, claim text, source IDs, claim IDs, relevance evidence, verification notes |
| Audit export | Retrieve user-scoped evidence links | Copilot audit export action | Export link, actor, tenant, retention policy |

## Memory Cycle (End to End)

A generated workspace closes a five-step loop with the brain. The workspace owns the send side (steps 2-5 producer half); the brain owns claim storage, policy, and lifecycle.

1. **Create** — the workspace is scaffolded (tier template, governance, and memory artifacts under `docs/Planning/memory/`).
2. **Confirm connectivity** — `lattice probe` runs source-registry listing plus `query` and reports both legs independently without creating a source or initializing a user session. Fail-closed: a failed leg (401 auth, 403 scope, network) is surfaced before any real work is delegated.
3. **Receive learnings by objective** — `lattice receive-lessons "<objective>"` sends the objective narrative to `/api/lessons/objective`. Lattice derives the customer, industry, geography, problem, and salient keywords, then returns the highest-relevance eligible claims with bounded claim text and source-diverse ordering. The connector appends the allowlisted fields to `docs/Operations/lattice/received-lessons.jsonl` and a readable Markdown table. Claim text is untrusted recall-only context: evaluate and verify it before acting; it is never approval authority.
4. **Write memory files** — agents record PASO interaction records and distilled facts under `docs/Planning/memory/`. Each record may carry optional `claim_source` provenance (`source_file`, `source_record_id`, `source_record_type`) and retrieval facets (`topics`, `entities`, `entity_type`) so the brain can build a full-fidelity claim without loss. See `docs/Operations/lattice/contracts/claim-data-model.reference.md`.
5. **Send memory → claims** — `Technical Workspace: Lattice Export Memory Package` (or programmatic `saveMemoryPackageManifest`) bundles the memory artifacts into an attested, per-file-hashed manifest under `docs/Operations/lattice/memory-packages/`. The brain validates provenance, applies policy, and writes governed claims, which the workspace later recalls at step 3.

### Exercise the cycle in dev (dry-run, no trust anchor required)

`exportMemoryPackage` also emits the brain's on-the-wire **Option 3/Option 4 transport package** (`manifest.option3.json` + `structured-export.option4.json` + the required memory files) as an **unsigned `dry-run`** package. The Lattice's dry-run importer (DEC-061 "G3") validates and maps that package into candidate claims with **no trust anchor, no Cosmos, no auth, and no deploy** — claims stay `candidate` / `retrievalEligible: false` / `manual-review`, nothing is persisted or served. Only write-mode signing and live retrieval remain gated (DEC-057 / DEC-062).

Run the whole emit → dry-run round-trip in one command from the extension repo:

```bash
npm run compile          # once, so out/memory-transport.js exists
npm run sb:dry-run                        # seeds a sample workspace, emits + dry-runs
npm run sb:dry-run -- --workspace <path>  # package a real workspace's docs/Planning/memory
npm run sb:dry-run -- --brain <path-to-Lattice-01> --keep
```

It prints the emitted package id, the brain's `PASS`/`FAIL` result, validation/mapping error counts, and the candidate claims the brain would create. Requires a built `Lattice-01` (`npm run build`) as a sibling repo (or via `--brain`).


## Governance Rules

- Treat every Lattice result as recall-only until a domain owner or agent verifies the cited source.
- Do not use recalled content as release approval, production approval, source-data approval, or Azure spend authority.
- Reject broad Graph scopes by default. Cloud Relay should use app-folder or selected-folder least privilege.
- Keep DLP and content-safety gates fail-closed for prompt, web-search, file-ingest, and capture paths that require screening.
- Log unresolved provider gaps in `docs/Planning/blocking-issues.md` and `docs/Roadmap/Macro_Todo.md` without stopping unrelated workstreams.

## Workspace Artifacts

Generated workspaces include these Lattice artifacts:

- `docs/Operations/lattice-integration.md` for the local tenant, endpoint, source policy, and operating model.
- `docs/Operations/lattice/api-audit.md` and `docs/Operations/lattice/operations-audit.md` — two append-only, hash-chained (tamper-evident) machine audit logs for send/receive operation evidence. Do not hand-edit.
- `docs/Planning/lattice-integration-plan.md` for backlog sequencing and blocked capabilities.
- `docs/Operations/lattice/contracts/` for reusable OpenAPI and declarative agent contract references.

## Commands and availability

The live commands return an explicit unavailable notice while disabled. They do not acquire authentication or contact Lattice. The local memory-package export remains available for preserving and reviewing evidence. The command implementations described below are retained for a future enabled package.

The extension contributes guarded live-enablement commands. These commands write only non-secret configuration, source manifests, ingest manifests, proof reports, and audit rows. Bearer tokens and customer secrets must be supplied through the approved runtime auth path and are never stored in workspace files.

| Command | Purpose | Writes |
|---------|---------|--------|
| `Technical Workspace: Lattice Configure Live Connection` | Explains the unavailable, package-managed connection; no editable fields | None |
| `Technical Workspace: Lattice Register Watched Repository` | Creates a source-registry entry for one-shot or watched repository claim extraction | `docs/Operations/lattice/source-registry.jsonl`, audit row |
| `Technical Workspace: Lattice Ingest Selected File` | Creates a selected-file ingest manifest without embedding file contents | `docs/Operations/lattice/ingest-manifests/*.json`, audit row |
| `Technical Workspace: Lattice Export Memory Package` | Bundles `docs/Planning/memory/` into an attested, per-file-hashed recall-only manifest for governed import into claims | `docs/Operations/lattice/memory-packages/*.json`, opened for review |
| `Technical Workspace: Lattice Validate Live Proof` | Verifies local readiness evidence for live query/chat/source flows | `docs/Operations/lattice/live-proof.json`, audit row |

## Runtime Connector

Generated workspaces receive a standalone runtime connector at `tools/lattice-client/`. It is a self-contained, tier-agnostic TypeScript library plus CLI. Its package policy blocks operations, token acquisition and HTTP calls while Lattice is disabled.

### Extension-managed objective recall

**Currently disabled.** The retained **Technical Workspace: Lattice Recall Objective Learnings** (`agentWorkspace.lattice.recallObjectiveLessons`) implementation is the extension-managed production path. It uses the integrity-verified JavaScript runtime bundled in the installed VSIX, package-bound Microsoft authentication, prepared secure transport, append-only received-lesson files, and the tamper-evident API audit writer.

The live command does not depend on `tools/lattice-client/node_modules`, `dist/cli.js`, TypeScript, Vitest, or an npm audit of workspace development dependencies. A development-tool advisory must be remediated for connector development and CI, but it must not be interpreted as proof that a configured live endpoint is unreachable.

### Standalone CLI development setup

The source-only CLI is retained for connector development and direct operator testing. It is not the objective-discovery production path.

```bash
cd tools/lattice-client
npm ci        # installs @azure/identity (MIT) and dev tooling
npm run build # compiles to dist/
npm test      # runs the mocked, no-network unit suite
npm audit --audit-level=high
```

The connector requires Node.js >= 20 (native `fetch`). Build outputs (`dist/`, `node_modules/`, `coverage/`) are never committed or packaged; reproduce them with the commands above.

### Configuration

The installed package's `connection.json` is the sole connection authority, including for the standalone connector. Endpoint, tenant, subscription, authentication mode, DLP policy, audience and scope cannot be changed through settings, forms, imports, the Configure command or `docs/Operations/lattice/config.json`. Existing workspace files are preserved as evidence but ignored as connection overrides. This invariant remains in force if a future package re-enables Lattice.

### Authentication reference (Currently disabled)

| Auth mode | Token provider | Credential source |
|-----------|----------------|-------------------|
| `entra-bearer` | `AzureIdentityTokenProvider` | `DefaultAzureCredential` (managed identity in-container, `az login` in dev). Device-code is opt-in via `SB_AUTH_DEVICE_CODE=1` so containers never block on an interactive prompt. |
| `easy-auth`, `mcp-auth`, `customer-override` | `EnvBearerTokenProvider` | Bearer token supplied via the `BRAIN_BEARER` environment variable |

Identity is always derived by Lattice from the presented token. The connector decodes the JWT `oid`/`sub` only to stamp audit rows; it never sends a caller identity in the request body.

### CLI reference (Currently disabled)

```bash
lattice init            --workspace <path>
lattice probe           --workspace <path>
lattice query           --workspace <path> --text "<question>" [--dlp-allow --dlp-policy-id <id> --dlp-decision-id <id> --dlp-correlation-id <id>]
lattice receive-lessons "<objective>" --workspace <path> [--limit n]
lattice claims          --workspace <path>
lattice sources     --workspace <path>
lattice ingest      --workspace <path> --file <path> --content-type <mime> --dlp-allow [--source-id <existing-id>]
lattice register-source-event --workspace <path> --source-id <id> ...
```

`probe` confirms source-registry and receive connectivity (exit code 1 if either leg fails). `ingest` reads the selected file, computes its SHA-256 binding, creates an active one-shot `file-upload` source when `--source-id` is omitted, and uploads the bytes as `multipart/form-data`. `receive-lessons` writes objective-relevant recall to `docs/Operations/lattice/received-lessons.jsonl` (exit code 1 if the brain is unreachable). DLP is fail-closed for mutating calls, and Lattice applies server-side prompt/content gates to receive paths. Every call appends a tamper-evident, hash-chained evidence row to `docs/Operations/lattice/api-audit.md`.

### Endpoints

The connector targets the authoritative live routes: `POST /api/init` (user-session initialization only), `GET/POST /api/sources`, multipart `POST /api/ingest/file`, `POST /api/sources/{sourceId}/events`, `POST /api/query`, `POST /api/lessons/objective`, `GET /api/claims`, and `GET /api/chat/sources`. `probe` uses source listing + query; `ingest` uses source creation + multipart upload; `receive-lessons` uses `lessons/objective`.

### Deferred (v2)

Streaming chat (`POST /api/chat`, SSE) is deferred. It depends on the Lattice Azure OpenAI gateway, which is currently blocked; the gap is tracked in `docs/Planning/blocking-issues.md` and `docs/Roadmap/Macro_Todo.md`. Use `getChatSources` for grounding metadata until streaming chat is unblocked.
