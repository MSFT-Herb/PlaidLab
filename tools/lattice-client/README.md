# Lattice Runtime Connector

A tier-agnostic TypeScript library **and** thin CLI for Technical Workspace's retained
**Lattice** integration — sending governed content
(the *send* path) and retrieving governed claims (the *receive* path).

This bundle is copied into every scaffolded workspace at
`tools/lattice-client/`. Existing tier metadata and saved evidence remain supported.

> **Currently disabled:** Lattice sign-in, queries, recall, ingestion, watching and background connectivity are unavailable in new and existing workspaces. The package policy blocks the CLI, token providers and HTTP requests before authentication or network access. Settings, imported files and workspace configuration cannot enable them. Local memory, journals, profiles and saved evidence remain available; sign-out clears only extension-local state and does not revoke the shared Microsoft session.
>
> **Retained objective-discovery path:** The extension-managed recall command uses the bundled, integrity-verified JavaScript runtime, not a workspace build. It is also Currently disabled. The reference below documents retained internals, not an available live workflow.

## Install & build

```bash
cd tools/lattice-client
npm ci
npm run build
```

## Configuration

Connection values come only from `connection.json` shipped with the installed package. Endpoint, tenant, subscription, authentication mode, DLP policy, audience and scope cannot be overridden through settings, forms, imports or `docs/Operations/lattice/config.json`. Existing workspace configuration and evidence are preserved but do not control the connection.

Open the Command Palette and run **Technical Workspace: Lattice Configure Live Connection** to see the unavailable notice; this command does not open an editable connection form. Package-managed connection authority remains in force if a future package re-enables the integration.

Config is validated **fail-closed**: an HTTPS endpoint, a GUID `tenantId`, a
known `authMode`, and a non-placeholder `dlpPolicyId` are all required.

## Authentication reference (Currently disabled)

Pluggable `TokenProvider`, selected by `authMode`:

| authMode            | Provider                     | Token source                                   |
| ------------------- | ---------------------------- | ---------------------------------------------- |
| `entra-bearer`      | `AzureIdentityTokenProvider` | `DefaultAzureCredential` (MI in container, `az login` in dev) |
| `easy-auth`         | `EnvBearerTokenProvider`     | `BRAIN_BEARER` (host-supplied)                 |
| `mcp-auth`          | `EnvBearerTokenProvider`     | `BRAIN_BEARER`                                 |
| `customer-override` | `EnvBearerTokenProvider`     | `BRAIN_BEARER`                                 |

- The token scope is `scope` if set, else `${audience}/.default`.
- Interactive device-code sign-in is **opt-in** via `SB_AUTH_DEVICE_CODE=1`, so
  containers never block on a prompt.
- `@azure/identity` is imported lazily; pass-through modes don't need it installed.

Identity is always carried by the **token**. Request-body `tenantId` satisfies
the contract envelope and is validated server-side — the brain never trusts the
body as the source of identity.

## CLI reference (Currently disabled)

```bash
node dist/cli.js init
node dist/cli.js probe
node dist/cli.js query "What is the deployment runbook?" --limit 5
node dist/cli.js receive-lessons "Ship the RSVP reader MVP" --limit 10
node dist/cli.js claims --limit 20
node dist/cli.js sources
# send path (fail-closed DLP — requires an explicit allow):
node dist/cli.js ingest --file docs/Planning/memory/lessons-learned.jsonl \
  --content-type application/json --dlp-allow
```

### Memory-cycle helpers

Two commands compose the base endpoints to close the memory loop:

- `probe` — confirms **source-registry + receive** access by running `GET /api/sources`
  then `query`, reporting each leg independently without mutating server state.
  Exits non-zero if either leg fails (401/403/network),
  so init scripts can gate on connectivity. Library: `probeConnectivity(client)`.
- `receive-lessons "<objective>"` — asks the brain for learnings relevant to the
  workspace objective via `POST /api/lessons/objective` and appends
  permission-trimmed citations to **both**
  `docs/Operations/lattice/received-lessons.jsonl` (machine) and
  `docs/Operations/lattice/received-lessons.md` (human-readable), recall-only.
  Exits non-zero when the brain is unreachable. Library:
  `receiveObjectiveLessons(client, workspaceRoot, { objective })`.

## v1 endpoints

| Method | Route                              | Library method          |
| ------ | ---------------------------------- | ----------------------- |
| POST   | `/api/init`                        | `init`                  |
| GET    | `/api/sources`                     | `listSources`           |
| POST   | `/api/sources`                     | `createUploadSource`    |
| POST   | `/api/ingest/file`                 | `ingestFile`            |
| POST   | `/api/sources/{sourceId}/events`   | `registerSourceEvent`   |
| POST   | `/api/query`                       | `query`                 |
| POST   | `/api/lessons/objective`           | `receiveLessons`        |
| GET    | `/api/claims`                      | `listClaims`            |
| GET    | `/api/chat/sources`                | `getChatSources`        |

## Deferred to v2

`POST /api/chat` (Server-Sent Events) depends on the brain's Azure OpenAI
backend, which is currently unreachable through the central AI gateway. Chat
grounding is deferred until that dependency is unblocked. See
`docs/Planning/blocking-issues.md`.

## Audit

Every operation appends a **tamper-evident, hash-chained** row to
`docs/Operations/lattice/api-audit.md` (timestamp, operation, route, status,
caller oid/sub, tenant, correlation id, plus `Prev`/`This` SHA-256 chain columns).
The log is append-only and machine-written — do not edit it by hand; edits break the
chain and are detectable by `verifyAuditChain`.

## Test

```bash
npm test
```

Unit and integration tests mock `fetch` and inject a `TokenProvider`, so no
network or `@azure/identity` install is required to run them.
