---
title: Junior Engineer Onboarding
description: Learn the full-local Technical Workspace extension safely.
---

# Junior Engineer Onboarding

## What you are working with

Technical Workspace GA is a self-contained VS Code extension. The full VSIX
contains the user interface, agents, prompts, skills, guides, policies, and other
governance resources needed to initialize a workspace without a hosted
governance dependency.

The workspace may continue on the current computer or use the generated Dev
Container. This choice does not change where governance content comes from.

## First setup

1. Install the current production full VSIX.
2. Open an empty target folder.
3. Open the Command Palette and run **Technical Workspace: Initialize Workspace**.
4. Select the required methodology, governance level, and autonomy mode.
5. Keep **Full local (VSIX)** as the deployment.
6. Choose **Continue Locally** or **Open in Dev Container**.
7. Open the Command Palette and run **Technical Workspace: Validate Workspace and Create Report**.

## Important code areas

- `extension/src/extension.ts` activates the extension and registers services.
- `extension/src/commands.ts` registers command handlers.
- `extension/src/init-config.ts` validates configuration-as-code input.
- `extension/src/scaffold-resources.ts` writes bundled resources to a workspace.
- `extension/src/governance-resource-provider.ts` exposes only bundled resources.
- `extension/resources/` contains files that ship in the VSIX.
- `extension/src/test/` and colocated `*.test.ts` files define expected behavior.

## Safe change workflow

1. Read the workspace instructions and the tests nearest the behavior.
2. Add or update a failing test.
3. Make the smallest complete implementation.
4. Run focused tests and typecheck.
5. Run lint and the full suite before handoff.
6. Build the production full VSIX.
7. Run the MCP-free VSIX verifier.
8. Inspect `git status` and keep generated session or trace files out of the
   change unless they are explicitly in scope.

## Preserved local tools

Ordinary local tool configuration remains supported. This includes the
scaffolded `.vscode/mcp.json.example`, the bundled local stdio governance tool,
Lattice authentication configuration, approved third-party tool references,
and `memoryMode = "mcp"`. Do not confuse these local tools with a deployment
mode.

## Dev Container checks

When initialization uses the Dev Container choice, confirm these are generated:

- `.devcontainer/devcontainer.json`
- `.devcontainer/install-extension.sh`
- `.devcontainer/extension-cache`

Docker is needed only to reopen in the container, not to verify the generated
files.

## Before requesting review

- Typecheck, lint, and tests pass apart from documented baseline environment
  failures.
- The full VSIX builds successfully.
- The artefact verifier passes.
- Customer-facing documentation describes full-local behavior only.
- Hosted and thin deployment-mode source remains absent from the current tree.
