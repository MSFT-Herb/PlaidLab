---
title: Troubleshooting
description: Resolve full-local Technical Workspace installation and initialization problems.
---

# Troubleshooting

| Symptom | Likely cause | Recovery |
| --- | --- | --- |
| VSIX cannot be found | Package was not built or the versioned name is stale | Run `npm run package:full -- --environment production`, then install the generated VSIX |
| Sidebar is missing | Extension is not installed, VS Code needs a reload, or the workspace is untrusted | Reinstall with `--force`, reload, and trust the workspace |
| Initialization does not start | A prior workspace configuration or cached UI state is active | Use **Technical Workspace: Clear Extension State**, then retry deliberately |
| Validation reports missing resources | The installed VSIX is stale or initialization was interrupted | Install the current production VSIX and rerun initialization |
| Dev Container reopen is unavailable | Docker or the Dev Containers extension is missing | Continue locally, or install the prerequisite before reopening |
| Lattice recall reports sign-in failure | Microsoft authentication or Lattice configuration is incomplete | Sign in, configure the connection, and retry recall |
| Package verification fails | A deferred deployment-mode artefact or term entered the VSIX | Use the verifier findings to remove it from the GA package, then rebuild |

## Diagnostic sequence

1. Record the extension version and VS Code version.
2. Open **View: Output** and select **Technical Workspace**.
3. Open the Command Palette and run **Technical Workspace: Validate Workspace and Create Report**.
4. Reproduce the smallest failing command.
5. If packaging is involved, rebuild the full VSIX and run the MCP-free verifier.
6. Include sanitized logs and exact recovery steps in the incident record.

Never include access tokens, secrets, or customer data in troubleshooting output.
