---
title: Maintenance Guide
description: Maintain and release the self-contained Technical Workspace GA extension.
---

# Maintenance Guide

## Supported release

GA supports the full local VSIX. Governance resources ship in the package and are
read locally. The existing Dev Container option remains an execution choice
within full-local initialization.

## Required validation

From `extension/`, run the repository commands already used by CI:

```powershell
npm ci
npm run typecheck
npm run lint
npm test
npm run package:full -- --environment production
npm run verify:mcp-free-vsix -- Technical-Workspace-<version>.vsix
```

The release is not ready if the artefact verifier reports a deferred
deployment-mode file, symbol, or documentation term.

## Package maintenance

- Update `package.json`, bundled resources, and the full package manifest together.
- Preserve `.vscode/mcp.json.example` and the bundled local stdio governance tool.
- Preserve the four Lattice environment package variants.
- Keep hosted and thin deployment-mode source out of the current tree; recover it only from the
  `archive/mcp-mode-pre-ga` Git tag when the owner authorizes future integration.
- Confirm the VSIX file count and contents after packaging changes.

## Governance content

Extension-managed workspaces receive governance content from the installed VSIX.
When content changes, update its tests and mirrors, rebuild the full package, and
verify initialization in a clean profile.

## Dev Container maintenance

When container scaffolding changes, verify that initialization writes:

- `.devcontainer/devcontainer.json`
- `.devcontainer/install-extension.sh`
- `.devcontainer/extension-cache`

Reopening in a container requires Docker, but generating and comparing these
files does not.
