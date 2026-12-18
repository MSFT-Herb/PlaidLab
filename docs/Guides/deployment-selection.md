---
title: Deployment Selection
description: Install and run Technical Workspace as the self-contained full local VSIX.
---

# Deployment Selection

Technical Workspace GA supports one release artefact: the self-contained full local VSIX.
It includes the extension UI, governance content, guides, agents, skills, prompts, and the
local scripts needed to initialize and operate a workspace without a hosted governance service.

## Build the GA artefact

From `extension/`:

```powershell
npm ci
npm run package:full -- --environment production
npm run verify:mcp-free-vsix -- Technical-Workspace-<version>.vsix
```

The verifier must pass before the VSIX can be published.

## Install

```powershell
code --install-extension extension/Technical-Workspace-<version>.vsix --force
```

Reload VS Code after installation.

## Initialize locally

1. Open the target folder in VS Code.
2. Open the Command Palette and run **Technical Workspace: Initialize Workspace**.
3. Choose the methodology, governance, and autonomy options.
4. Keep **Full local (VSIX)** as the deployment.
5. Choose whether to continue on the current computer or generate the Dev Container setup.
6. Complete initialization and validate the generated workspace.

The Dev Container choice is part of the full local workflow. It creates the same governed
workspace and adds `.devcontainer/devcontainer.json`, `install-extension.sh`, and the extension
cache needed to reopen it in a container.

## Runtime behavior

- Governance resources are read directly from the installed VSIX.
- Activation does not fetch a governance bundle or call a hosted governance service.
- Ordinary local tool configuration remains supported, including scaffolded MCP client examples
  and the bundled local stdio governance tool.
- Lattice is **Currently disabled**, including sign-in, recall, sharing and background use in existing workspaces. Its connection profile is package-managed and cannot be changed through workspace files or settings.
- RAI, WorkIQ, ADO, GitHub, and other configured tools retain their existing local integration behavior.

## Release evidence

Before publication, record:

- production VSIX path, byte size, file count, and SHA-256;
- successful MCP-free artefact verification;
- full-local initialization result;
- Dev Container scaffold parity result;
- pipeline test, lint, and typecheck results.
