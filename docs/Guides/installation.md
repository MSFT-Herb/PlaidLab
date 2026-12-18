---
title: Installation
description: Build, install, and validate the self-contained Technical Workspace GA VSIX.
---

# Install Technical Workspace

Technical Workspace is delivered as a self-contained full local VSIX. The package includes
the extension UI and all governance resources required for offline initialization.

## Prerequisites

- A supported desktop VS Code release.
- Node.js and npm versions declared by the repository. Using the extension also requires
  Node.js 22 or later on `PATH` for model routing, Lattice sync (which also needs npm), the
  governance MCP server, and agent hooks that start Node.js; the extension warns at startup when a
  workspace uses one of them and Node.js or npm is missing.
- Git on `PATH`.
- PowerShell 7 for repository build and validation scripts.
- Optional: Docker and the VS Code Dev Containers extension when you intend to reopen the
  generated workspace in its Dev Container.

## Build

From `extension/`:

```powershell
npm ci
npm run package:full -- --environment production
npm run verify:mcp-free-vsix -- Technical-Workspace-<version>.vsix
```

## Install

```powershell
code --install-extension extension/Technical-Workspace-<version>.vsix --force
```

Reload VS Code, open the target folder, and trust it when appropriate.

## Initialize

1. Run **Technical Workspace: Initialize Workspace**.
2. Select the methodology, governance level, and autonomy mode.
3. Keep **Full local (VSIX)** as the deployment.
4. Choose **Continue Locally** or **Open in Dev Container**.
5. Complete the initialization and run **Technical Workspace: Validate Workspace**.

The Dev Container option generates `.devcontainer/devcontainer.json`,
`.devcontainer/install-extension.sh`, and `.devcontainer/extension-cache`. Reopening the folder
in a container additionally requires Docker; local initialization does not.

## Validate the installation

- The Technical Workspace activity-bar view opens.
- Initialization creates `.github/workspace-config.md`.
- Agents, skills, prompts, and guides are copied from the installed VSIX.
- No hosted governance endpoint is required or contacted.
- Ordinary local tool configuration, including `.vscode/mcp.json.example`, remains available.

## Upgrade

Install the newer full VSIX with `--force`, reload VS Code, and reopen the workspace. Activation
syncs bundled governance content when the workspace has not ejected extension-managed governance.
