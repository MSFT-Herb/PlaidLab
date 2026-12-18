---
title: Governed Model Routing
description: How agents delegate work to approved models, how brainstorms get models from different providers, and how the owner confirms costs
---

## How delegation works

Agents in this workspace hand work to other models through two tools from the Technical Workspace extension:

* `agent_workspace_discover_models` (`#workspaceModels`) lists the approved agents, the GitHub Copilot models VS Code offers now with their providers and prices, and the cost settings.
* `agent_workspace_dispatch_agent` (`#governedAgent`) runs an approved agent on the models that the routing policy chooses.

The routing hook blocks native subagents, so every delegation goes through the dispatch tool. The dispatch tool works only after the workspace owner approves the routing policy. For each delegation, the dispatcher:

1. Checks that the policy is approved and unchanged, and that the agent is in it.
2. Walks the policy's `models` list in order and keeps the models that GitHub Copilot offers now. The host/provider, not the dispatcher, decides whether the request fits its context window.
3. Picks the first of them. A brainstorm agent prefers `brainstormCount` models from different providers. A review agent excludes the producing models and prefers another provider. Tier 1 has explicit owner-confirmed recovery paths when that diversity is unavailable, described below.
4. Estimates the cost and, above `confirmAboveUsd`, asks you to confirm it.
5. Sends the request, runs the approved tool calls of agents that have tools, and returns the answers to the calling agent.

For compliance, discovery, policy approval and delegated execution accept only models served through GitHub Copilot (`vendor: "copilot"`). Direct OpenAI, Anthropic and other provider connections are excluded, even if they offer the same model IDs as Copilot. GPT, Claude and other models offered through Copilot remain allowed; "provider" below means the model's maker for review and brainstorm diversity, not a separately connected service. A policy edit cannot enable another vendor, and losing Copilot access never falls back to one.

Routing governs delegated work only. The model you pick in the chat window still answers your own chat; the extension does not control VS Code's main-chat model picker. Use organization-level controls to enforce the same Copilot-only requirement there.

## Cost estimate and confirmation

The estimate for one request uses the selected model's native token counts of input messages and tool names/descriptions, plus a 256-token framing allowance, at the input price. It adds `maxOutputTokens` at the output price as a cost assumption only, not a response limit. Tool schemas are excluded rather than serialized for estimation; host framing is approximate and cache discounts are ignored. Actual billing may exceed the estimate.

Input counts are used only before a request for cost admission, never for diagnostics or extension-side context-window rejection. Prior assistant messages become native inputs when another tool turn needs a request; they are not separately tokenized after generation. The dispatcher does not serialize inputs or outputs for measurement, and it performs no post-generation token, byte or skipped-chunk accounting.

Prices are GitHub's published per-token rates, in US dollars per million tokens. They ship with the extension in `model-prices.json`, which records their source and the date they were last reviewed. When a model has a long-context rate, that rate applies once the input passes its threshold. A model with no published price is estimated at the highest rate in the table, and the confirmation says so.

Two policy settings control spending:

| Setting                  | Default | Effect                                                                    |
|--------------------------|---------|---------------------------------------------------------------------------|
| `confirmAboveUsd`        | 1.00    | Asks you once per delegation, when its estimate first passes this amount. |
| `stopAboveUsdPerSession` | 5.00    | Refuses any request that would take this window's delegations past this.  |

A brainstorm's first request adds up the estimates of all its models, and later tool turns add to the same delegation's total. Once you choose **Proceed**, that delegation does not ask again, but the session limit still applies. If you cancel, no model is called and the agent is told not to retry. Estimates stay counted even when a request fails, because the provider may still bill it. The session total is kept in memory and starts again at zero when the window reloads.

> [!IMPORTANT]
> The extension enforces these estimates before it sends each request, but they are not a billing cap. GitHub bills Copilot by token, and the spending limits in your GitHub billing settings are the hard limits.

To use your own rate for a model, add it under `prices` in the policy (see [Policy fields](#policy-fields)). It applies after you approve the policy.

## Brainstorms and reviews

The provider of a model comes from its id:

| Model id starts with          | Provider  |
|-------------------------------|-----------|
| `claude`                      | anthropic |
| `gpt`, or `o` and a digit     | openai    |
| `gemini`                      | google    |
| `grok`                        | spacex    |
| `mai`                         | microsoft |
| `kimi`                        | moonshot  |

For any other model, the provider is the first word of its id, so `llama-4-scout` and `llama-4-maverick` count as one provider and two variants of one family never look diverse.

A brainstorm asks for `brainstormCount` providers (3 by default). When two or more but fewer than requested are available, it runs on those, and `diversity.note` reports the reduced independence. With only one provider, Tier 1 offers **Approve reduced-diversity brainstorm** before admitting any cost. The result reports the actual provider count and `diversity.ownerApproved`; it is not a multi-provider brainstorm. A distinct-model review or actual human review is still required afterward. Other tiers continue to require at least two providers. When one model fails or reaches the deadline, completed answers are returned with the failures listed.

A review normally supplies `reviewOf`, the producer's `requestId`. Producer model IDs, providers, output hashes and source hashes are retained in VS Code workspace storage across reloads, scoped to the canonical workspace folder. No prompts or responses are stored there. The latest 1,000 producer records are retained; work from before this feature, another workspace, or outside that retention window uses the owner-attested path below. The spending counter still resets on reload; producer provenance does not.

When reviewing the selected output of a brainstorm, also supply `reviewOfModelId` with that output's recorded model ID. Only that output is treated as the producer, allowing the other brainstorm providers to review it. Omit this field only when reviewing the entire combined brainstorm; all its producing models are then excluded.

For main-chat, imported or older work without a producer record, supply `reviewSource` instead of `reviewOf`:

```json
{
  "description": "ADR drafted in the main chat; complete evidence is supplied in context",
  "modelIds": ["gpt-6.1-sol"]
}
```

List every producing model accurately. The owner must choose **Confirm review source**; this is recorded as an owner attestation, not verified dispatch provenance. An empty `modelIds` list means the producer is unknown and requires the Tier 1 human-review path, rather than guessing that a model is independent.

### Tier 1 review recovery

1. Prefer a model from a different provider.
2. If none can take the request, the owner may choose **Approve different-model review** for a distinct model from the same provider, still served through Copilot. The producing model is still excluded. The exception applies only to this request and is reported as `reviewIndependence: "owner-approved-different-model"`.
3. If no distinct model can take the request, the extension offers **Review personally**. It displays the supplied evidence, collects the owner's actual findings and an **Approve** or **Request rework** decision, and asks for **Record my review** confirmation before writing the journal.

Human review returns `status: "human-reviewed"` with `humanReview.outcome`, findings and the journal ID; it does not fabricate model output or imply an agent ran. Cancellation records no approval. A rejected review or failed evidence write does not become success. Supply `reviewRing` only for a ring-exit review; this records the intended role and ring. All other gate criteria, critical findings, workspace trust, policy approval and cost limits remain enforced. Other tiers retain cross-provider model review.

Review and brainstorm agents have no tools. The calling agent supplies everything they need in `context`.

## Set up routing

Governed model routing is required in every Technical Workspace folder. Until a folder's routing is set up and approved, the extension blocks agents and workspace actions there: the Technical Workspace sidebar shows the **Model routing** steps first, and these steps cannot be dismissed. Commands, sidebar actions, the decision log and journal tools, and agent delegation refuse with a message that points to the steps. What stays available: workspace setup and its recovery, the routing steps themselves, Getting Started and the methodology comparison, and account sign-in. Folders that aren't Technical Workspaces are never affected, and each folder of a multi-root window is checked on its own.

You need a VS Code build with the Language Model Tools API and agent hooks (allowed by your organization's policy), a trusted workspace folder, Node.js on the PATH, and a signed-in GitHub Copilot account. In an editor that lacks the Language Model Tools API (`vscode.lm.registerTool` and `vscode.lm.selectChatModels`), the **Model routing** steps name the missing API and offer **Check for VS Code updates**, **Show GitHub Copilot Chat extension** and **Reload window**. Update Visual Studio Code and GitHub Copilot Chat, then reload. Technical Workspace stays blocked in that editor until it can run routing.

Discovery and policy approval use VS Code's native model-selection API, restricted to GitHub Copilot, which can ask for authentication or consent. Discovery never returns an empty model list as a successful result: if no Copilot models are available, sign in to GitHub Copilot through VS Code's Accounts menu or Copilot status-bar icon, check your account's Copilot access, and run discovery again. Signing in to a different provider or declining native authentication or consent does not bypass this requirement. Policy approval also stops when no preferred policy models are available through Copilot. Dispatch checks Copilot access again, including revalidating the selected model before each request. Workspace creation still installs the default policy without a separate sign-in screen; opening the workspace does not require model access.

1. A new workspace gets the routing files during initialization, including an unapproved default policy at `.github/model-routing-policy.json` that lists the agents active for your tier. A workspace created before routing existed shows **Set up routing first** in the sidebar's **Model routing** panel; choose **Set up routing**, or run **Technical Workspace: Set Up Governed Model Routing**. It adds missing routing files and updates unchanged, recognized earlier shipped copies. It preserves unknown or locally edited copies, and the default policy it adds is not approved until you approve it.
2. Review the policy in the editor and save your changes.
3. Run **Technical Workspace: Approve Model Routing Policy** and choose **Approve**.
4. Start a new chat, so the host loads the hooks.

> [!NOTE]
> Before routing is set up, a folder has no routing hook, so the extension cannot stop Copilot Chat itself from answering or starting its own agents there; it blocks only its own commands, tools and sidebar actions. Setting up routing installs the hook, which blocks native subagents until the policy is approved.

The routing files are:

* `.github/hooks/model-routing.json`, which registers the hook.
* `tools/model-routing/model-routing-hook.cjs`, the hook script.
* `.github/instructions/model-routing.instructions.md`, which tells agents how to delegate.
* `docs/Guides/model-routing.md`, this guide.
* The routing policy.

An extension update replaces the hook script, the instructions and this guide only when your copies are unchanged earlier versions. A copy that isn't a recognized shipped version is left alone, and the sidebar offers to restore the shipped version when routing needs it.

### Recover from a hook-version mismatch

Approval and dispatch require the exact shipped hook bytes; approval cannot make an unknown hook trusted. When a check refuses routing, the selected folder's **Model routing** panel offers the appropriate recovery:

* **Update routing files** installs a missing hook or updates a recognized earlier shipped version, after confirmation.
* **Restore shipped version** handles a hook that is not a recognized shipped version. This can mean local edits, different line endings, or another unrecognized copy; the message does not establish which caused it. Copy any edits you need first, then explicitly confirm replacement. Cancelling leaves the file and approval unchanged.
* If setup cannot read or safely replace the hook, it reports the blocker instead of claiming success. Other setup files may already have been written. Resolve file-access problems and retry; setup does not overwrite unknown hook content.

Neither repair path approves the policy or calls a model. Review the policy, approve routing separately with Copilot access available, and start a new chat to load the repaired hook. Save routing-file edits before setup or approval; edits made while confirmation is open also stop the operation.

Generated repository attributes pin `tools/model-routing/model-routing-hook.cjs text eol=lf`, including for Git checkouts using `core.autocrlf=true`. This prevents line-ending conversion only when the rule is effective: later rules or nested attributes can override it, and owner rules are preserved. Adding the rule does not repair an existing CRLF copy or renormalize tracked files. Use the explicitly confirmed restore path for an existing unrecognized hook.

Agents and prompts that list the tools they may use get this extension's tools added to that list when the workspace is created and whenever its governance files are updated: `#recordDecision` and `#appendJournal` always, and `#workspaceModels` and `#governedAgent` where routing is set up. The list can be written in any YAML form: `tools: [a, b]` on one line or several, or `tools:` followed by `- a` lines, with or without comments. A list you remove a tool from gets it back on the next update; an agent with no tool list, or an empty one, already has every tool.

### Policy location

The policy file has two permitted locations: `.github/model-routing-policy.json` (the default) and `.azuredevops/model-routing-policy.json`. Use the second location when the Azure DevOps repository keeps its policy in the `.azuredevops` folder. No other location is recognized. Each step that names the `.github` file applies to the `.azuredevops` file when the policy is kept there.

* If a policy exists in both locations, the extension refuses to use either one. Keep one and remove the other. The extension does not delete or choose a file.
* The approval is recorded against the location you approved. Moving the policy from one location to the other is a manual step, and it needs a new approval.
* A policy that is a link, or that cannot be read, is refused. Use a regular file inside the workspace.

### Update a policy from an earlier version

A policy with `"schemaVersion": 1` is not used. Run **Technical Workspace: Update Model Routing Policy**, or choose **Update routing policy** in the sidebar. After you confirm, it rewrites the policy in the current format and opens it:

* Your agents and their tools stay.
* `maxEstimatedUsdPerTask` becomes `confirmAboveUsd`, and `maxEstimatedUsdPerSession` becomes `stopAboveUsdPerSession`.
* `maxOutputTokens`, `maxTurns` and `maxToolCalls` carry over.
* The model order and the brainstorm count come from this version's default policy.

It also updates the routing files. Nothing is approved until you review the result and approve it.

### Architect Reviewer in an existing Tier 1 workspace

Architect Reviewer is active on every tier, because the decision-review protocol needs it at Tier 1 to review the brainstorm selection and the Solution/IMS/WBS selection (DP-33). Earlier versions activated it only from Tier 2, so a Tier 1 default policy left it out, and delegating to it failed with "Agent architect-reviewer is not active for this workspace tier". After you update the extension:

1. If the policy does not list Architect Reviewer, run **Technical Workspace: Update Model Routing Policy** and choose **Add Architect Reviewer**. The same action is offered in the approval dialog. This adds the review-only, no-tools entry and restores missing instructions without replacing owner edits. Existing models, agents, tools and cost settings are preserved.
2. Run **Technical Workspace: Approve Model Routing Policy**. Approving again also clears the **Agent instructions changed** reminder that a listed Architect Reviewer shows once it is active.
3. To list it under **Active Agents** in `.github/workspace-config.md`, run **Technical Workspace: Select Team Tier** and choose your current tier again. Do not edit that table by hand.

### Tier 1 ring exit evidence

The five required review responsibilities remain: Architect Reviewer, Security Reviewer, Responsible AI, Document Manager and Ops Chief. At Tier 1, Solo Orchestrator covers Responsible AI and Ops Chief in **two separate** journal REVIEW entries, each with `review-type: ring-exit-N`, `reviewing-agent: Solo Orchestrator`, `review-role: Responsible AI` or `Ops Chief`, actual `review-findings`, and `review-outcome`. A generic Solo approval does not satisfy both responsibilities. At Tier 2, where Ops Chief is not active, Program Manager covers the Ops Chief responsibility in its own REVIEW entry with `review-role: Ops Chief`.

Solo does not replace independent Architect or Security review. When the owner personally performs a review through the recovery workflow, the entry identifies `Workspace Owner`, the intended `review-role`, `review-authority: human`, findings and the reviewed source hash. Gate checks read all journal volumes and honor the latest role-specific decision. Missing or rejected evidence still prevents `PASS`; the milestone-close command still requires `PASS` and separate human confirmation. Other tiers keep their existing reviewer assignments.

## Approval

Approval binds the exact text of the policy file and its location. It is stored in VS Code for this workspace folder, not in the repository, so each person approves in their own VS Code. Any change to the policy stops delegation until it is approved again.

Agent files are not part of the approval. The dispatcher reads an agent's current instructions for each delegation, so editing an agent does not revoke approval. The approval does record each agent's instructions as the approval dialog showed them: when one changes, including while the dialog is open, the **Model routing** panel shows a dismissible **Agent instructions changed** reminder that opens the changed files, and approving the policy again records the new instructions. The sidebar reports an agent that the policy lists but whose file is missing or not active for the tier, and that agent cannot be dispatched until its file is back. An agent file that is a link, or that cannot be read safely, blocks routing for the folder.

## The Model routing panel

When routing needs you, a **Model routing** panel appears first in the sidebar. It always has the same two stages, and they are never renumbered:

1. **Review changes** lists every routing file that changed since your last approval, or **Review the policy** on a first approval. Each file shows a status word: **Not opened**, **Opened**, or **Changed since you opened it**. Each file has one button: **Compare** shows the approved version beside the current one, or **Open** opens the current file when no copy of the approved version is kept. Opening files is optional and only recorded; **Continue to approval** is the deliberate step, and the panel states how many files you have not opened. Saving one of these files while you review only marks it **Changed since you opened it**.
2. **Approve** shows everything approving covers: the workspace, the policy you are approving, the configuration and hook files checked with it, the models in order, the cost limits and handoff limits, how long the approval lasts, and when routing was last approved. **Approve routing for &lt;folder&gt;…** asks you to confirm in a short dialog. **Back to review** keeps what you opened.

If a routing file is saved with changes after you continue, nothing is approved: the panel returns to the first stage with **Nothing was approved**, names every file that changed, and keeps your other marks.

A problem the stages cannot fix appears in a **Fix this first** box at the top of the current stage, which reads **Blocked**; the rest of that stage is dimmed until the fix is done. While the box shows, its button is the only primary button. Each fix asks before changing anything:

* **Manage workspace trust**, when the folder is not trusted.
* **Restore routing policy**, when the policy file is missing. It writes this version's default policy, unapproved. Restore your own policy from source control if you have it.
* **Update routing policy**, when the policy uses the earlier format.
* **Update routing files**, when the hook settings or the hook script (the file that checks each handoff) are missing or from an earlier version.
* **Restore shipped version**, when the hook script is not a recognized shipped version, including a copy with different line endings.
* A button that opens the file to fix, for a configuration without a tier.

On the review stage, unsaved routing files and a policy with errors are not put in a box: they are shown on their own rows in the file list, first, with the status **Unsaved** or **Has errors** and an **Open** button. A policy with errors also quotes the errors on its row, followed by **Restore approved version** or **Restore last committed version** when that copy is available.

After you approve, the panel says **Routing approved for &lt;folder&gt;** and reminds you to start a new chat so it loads the routing hook. It starts nothing by itself: when a task is waiting, **Resume** starts it. If another folder still needs approval, it names that folder with a button to show it. The message stays until you dismiss it, routing needs you again, or the window reloads.

With several folders open, the panel shows each folder that needs you as a tile; choose one to see its stages. A workspace that was set up before routing existed gets a dismissible offer to set it up. Screen readers hear stage changes, resets and outcomes once, through one status line; background refreshes stay silent and never move focus away from an editor.

## Policy fields

The policy is JSON with `"schemaVersion": 2`:

| Field                    | Allowed values | Meaning                                                                 |
|--------------------------|----------------|-------------------------------------------------------------------------|
| `models`                 | 1 to 50 ids    | Preferred models, best first. The order decides which model is used.    |
| `brainstormCount`        | 2 to 5         | How many different providers a brainstorm asks for.                     |
| `maxOutputTokens`        | 256 to 64000   | Output-token assumption for pre-call cost estimation; not a response limit. |
| `confirmAboveUsd`        | 0 to 1000      | Ask before a delegation estimated above this amount.                    |
| `stopAboveUsdPerSession` | up to 10000    | Refuse delegation past this amount in one window session.               |
| `maxTurns`               | 1 to 8         | Model requests per delegation, including tool turns.                    |
| `maxToolCalls`           | 0 to 16        | Tool calls per delegation.                                              |
| `prices`                 | optional       | Your own rates for listed models, which replace the shipped rates.      |
| `agents`                 | up to 100      | The agents that can be dispatched.                                      |

`stopAboveUsdPerSession` must be at least `confirmAboveUsd`. Each `agents` entry has an `id`, the `file` of an agent in `.github/agents`, a `taskType` (`brainstorm`, `review`, `implementation`, `analysis`, `documentation` or `mechanical`) and its `tools`. An agent whose id contains `review`, `verif` or `ivv` must use the `review` task type, and review and brainstorm agents must have no tools. A `prices` entry gives `input` and `output` in US dollars per million tokens, and optionally a `longContext` rate that applies above a number of input tokens:

```json
{
  "schemaVersion": 2,
  "models": ["claude-sonnet-5.5", "gpt-6.1-sol", "gemini-4-argon", "grok-4.7"],
  "brainstormCount": 3,
  "maxOutputTokens": 16000,
  "confirmAboveUsd": 1,
  "stopAboveUsdPerSession": 5,
  "maxTurns": 3,
  "maxToolCalls": 4,
  "prices": {
    "gpt-6.1-sol": { "input": 2, "output": 10, "longContext": { "above": 272000, "input": 4, "output": 15 } }
  },
  "agents": [
    { "id": "brainstorm", "file": "planner.md", "taskType": "brainstorm", "tools": [] },
    { "id": "code-reviewer", "file": "code-reviewer.md", "taskType": "review", "tools": [] },
    { "id": "document-manager", "file": "document-manager.md", "taskType": "documentation", "tools": ["copilot_readFile", "copilot_createFile", "copilot_applyPatch"] }
  ]
}
```

A delegate can be given these tools:

* File reading and search: `copilot_readFile`, `copilot_findFiles`, `copilot_findTextInFiles`, `copilot_listDirectory`, `read_file`, `file_search`, `grep_search` and `list_dir`.
* File changes: `copilot_replaceString`, `copilot_multiReplaceString`, `copilot_createFile`, `copilot_applyPatch`, `apply_patch` and `create_file`.
* Public web pages: `copilot_fetchWebPage`.

Shell tools, nested delegation and other tools are not supported. Every tool call is checked against the agent's list and the workspace path rules before it runs.

### Windows paths and validation failures

Equivalent drive-letter, ancestor and workspace-folder casing is accepted only when both root spellings have the same canonical path, device and inode. Both spellings remain in the two-pass physical check. The validator does not lowercase paths or merge distinct case-sensitive directories, and links, protected targets, containment escapes and identity swaps remain denied. Missing output paths are checked through their existing ancestors; authorization does not create them.

A fatal `physical-validation-failed` denial means the target's physical safety or identity could not be verified, not that a link was necessarily found. Its `validation.code` identifies an inspection failure, parent change or target change; `validation.change`, when present, identifies `appeared`, `disappeared` or `identity-changed`. The audit includes only these bounded codes and a workspace-relative target when available, not raw filesystem exception messages, absolute paths or tool arguments. Genuine disallowed links retain `unsafe-link`, including a link, junction or reparse point that resolves outside the workspace. Other containment failures, such as a path that climbs out of the workspace or names another root, retain `outside-workspace`. These failures stay fatal: owner approval or trying another path spelling must not bypass them.

## Owner approval for protected edits

Delegates can read files that steer agents or run automatically, but they cannot change them on their own (DEC-145). The files are `.github/copilot-instructions.md`, `.github/instructions/`, `.github/workspace-config.md` (or `.azuredevops/workspace-config.md`), `.github/skills/`, `.github/prompts/`, `.github/scripts/`, `AGENTS.md`, `.claude/`, `docs/Operations/lattice/config.json`, `.vscode/`, `.devcontainer/` and a root `.devcontainer.json`. Routing controls, agent definitions, live memory, `.git` and environment files stay fully protected and are never offered for approval.

When a delegate tries to create, change, move or delete one of these files, the dispatcher pauses and shows a modal dialog that names the delegate, the tool, the files and the whole change. Hidden characters (controls, bidirectional and zero-width marks, Unicode tag text, variation selectors and line separators) are shown as `<U+XXXX>`. The default button is **View full change**, so a stray Enter never approves. **View full change** opens the change in a read-only editor tab and then asks again in a notification, so you can read the whole change before you answer. A change longer than 2,000 characters must be viewed this way before **Allow change** is offered.

Only **Allow change** lets the exact change shown run, after routing approval is checked again and the call is authorized again. If the target changed while the dialog was open (for example, a folder was swapped for a link), the delegation stops without making the change. **Deny**, closing the dialog, cancellation, the dispatch deadline and any error refuse the change, and the delegate is told not to retry it. A delegation has five minutes from the cost check. Time you spend answering a cost question does not count toward them; time spent in this dialog does.

This control covers governed delegates only. The primary agent, people, Git and other extensions can still change these files.

## The routing hook

The input contract is one UTF-8 JSON envelope, optionally prefixed by a BOM. The hook processes the first complete envelope as it arrives, including across chunk and multi-byte character boundaries; the host need not close stdin. It writes one response and exits. If input remains incomplete for 1.5 seconds after startup, it allows the call and logs a content-free `input-timeout` diagnostic. JSON parsing frames the envelope; it does not add permission checks on command text or tool arguments. The registered host timeout is unchanged.

The hook runs before tool calls in chat and writes nothing. It:

* Blocks native subagent tools and subagent starts, and points the agent to the governed tools.
* Denies tool calls that would change a routing control or an agent definition: `.github/hooks`, `.github/agents`, `.github/model-routing*`, the routing policy, the routing instructions, and the hook script with its folder `tools/model-routing`. For file edit and patch tools, it checks the files that the tool changes, not the text it writes, so a journal entry that mentions the policy is allowed. It recognizes the other names a path can have: an 8.3 short name such as `GITHUB~1`, an NTFS stream suffix, trailing dots and spaces, a drive-relative path such as `C:.github`, a `\\?\`, `\\.\` or volume device path, a PowerShell provider path such as `FileSystem::.github`, and, on Windows, the Git Bash, Cygwin and WSL forms such as `/c/...`. It follows links to where a path really leads, and recognizes the workspace folder by its identity under any other name on this computer, such as `\\localhost\C$\...`. Only the part of a path below the workspace folder counts, so the folder's own name never does.
* Denies a terminal or shell command (including PowerShell and Bash tools, and VS Code's tool that creates and runs a task) that names one of these files or the folders that hold them (`.github`, `.azuredevops`, `.github/instructions`, or `tools`, which holds the hook), that changes directory into `.github` or `.azuredevops`, or that uses a wildcard that could reach a routing control, such as `.git*`, `*.json` or `.github/*`. It reads a command's words as PowerShell, Bash and cmd.exe read them, so quotes, escaped spaces or letters (`` ` ``, `\`, `^`), `-Path:value`, Bash braces such as `{a,b}`, `{a..e}` and `{a..e..2}`, wildcard sets such as `[a-z]` and `[[:alpha:]]`, and Bash extended patterns such as `.git@(h)ub` cannot split or hide a path. It judges a wildcard in the folder that really holds it, and a relative path from any folder, because the shell's current folder is unknown. This applies even when the command only reads, and to a commit message that names one of them, even the word `tools`: write the message to a file with a file edit tool and run `git commit -F` with that file.
* Answers within its 10-second limit, in time that grows no faster than the request: it judges every word by its text before it asks the file system, reads and matches wildcards without backtracking, expands one word's braces at most 64 ways (a word with more is judged as a pattern), and never asks about another computer's paths. It denies a request too large to judge in time, such as a command with more than 10,000 distinct words, or one that names more than 5,000 paths or an existing path more than 256 folders deep, and asks for smaller commands. As a last resort it stops judging after 7 seconds and denies the request, so the host always gets an answer.
* Judges only the names a command writes. These remain open: names a command chooses when it runs (through variables, scripts, loops, regular expressions or filters), encoded commands, character codes and joined strings that spell a name, shares reached by a name other than `localhost`, `127.0.0.1` or this computer's name, mapped network drives (a drive that does not respond can keep the hook past its limit), existing hard links, operations on the whole workspace folder, and tools from other extensions or MCP servers whose names do not mark them as edit, create, write, patch, terminal, shell or task tools.
* Treats the dispatch tool as a tool that changes no files, so a task that names an agent file can still be delegated.
* In a command of the Copilot CLI or SDK PowerShell tool (`powershell` or `pwsh`), judges a name pattern that `-Filter`, `-Include` or `-Exclude` gives `Get-ChildItem` (or `gci`), `Get-Item` or `Test-Path` below the folders that the command names, as PowerShell applies it. All of these must hold:
  * The command line is simple: no variables, script blocks, subexpressions, escapes, arrays, redirection, comments or drive letters.
  * The line does not change folder.
  * No pipe joins the command to another, because piped names such as `-Name` output could be resolved from the current folder.
  * The folders are one positional argument or the values of `-Path` or `-LiteralPath`.
  * Each folder is a plain folder in the workspace. It is not, does not hold and does not lie in a folder of routing controls, and it is not named like the workspace folder.
  * Every other parameter is one of the switches `-Recurse`, `-Force`, `-Name`, `-File`, `-Directory`, `-Hidden`, `-ReadOnly` and `-System`.
  * No symbolic link or junction lies at the folder's top level, or anywhere below it with `-Recurse`. A matched link leads out of the folder, and Windows PowerShell 5.1 follows links when it recurses. At most 50,000 entries are checked in one request.

  `Get-ChildItem -LiteralPath docs -Recurse -Filter '*.md'` is allowed. These keep the usual reading and are denied:
  * `Get-ChildItem -Recurse -Filter '*.md'`, `Get-ChildItem . -Recurse -Filter '*.md'` and `Get-ChildItem -Depth 1 -Filter '*.md'`.
  * Any of these in VS Code's terminal tool, whose shell is not known, or in Bash, which expands the pattern itself.
  * Other commands, including `ls`, `dir`, `gi` and `gc`.

  The folders are found from the workspace folder. As for every relative path the hook judges, it cannot know a folder that an earlier command left the terminal in.
* Counts the hook script by its full name, `model-routing-hook.cjs`, wherever a path puts it. A file whose name only starts like it, such as a test named `model-routing-hook.test.ts`, is not a routing control.

It reads the three hook formats that VS Code chat, the Copilot CLI and SDK, and the VS Code Copilot SDK agent host send. Input that it cannot parse, or that is larger than 1 MiB, is denied, and the hook always exits successfully because a failing hook counts as no decision. The agent host stops at the first hook that prints a JSON object, so an earlier hook can keep this one from running (User Story 5929).

Hooks are not a sandbox against a person or process that can rewrite workspace files. Routing does not rely on the hook alone: changing or removing the routing policy, the hook settings or the hook script stops delegation until the file is restored or the owner approves the policy again, and a changed agent shows the **Agent instructions changed** reminder. Turning hooks off removes the block on native subagents, but the dispatch tool still requires an approved policy. Standalone MCP clients cannot use VS Code models or this dispatcher.

## Response acceptance and resource handling

`maxOutputTokens` does not limit response acceptance. The former token, estimate-times-eight byte, 1,000 skipped-part, 1 MiB skipped-byte and 8 MiB aggregate rejection paths have been removed (AB#7342, AB#7339, AB#7340). They have not been replaced by other size caps or diagnostic counters.

Only native text and tool-call parts are retained. Other parts, including reasoning and provider metadata, are discarded without inspecting, serializing, sizing or counting their payloads. They are never returned or replayed. There are no `response-summary` or `response-limit` measurements.

Accepted parts are retained for tool replay; final text is joined only when an answer is returned, rather than duplicated while the stream arrives. Retained output, tool arguments and replay history still require memory proportional to their size across turns and concurrent models. No finite-memory process can promise unlimited output: provider/host limits, available memory and JavaScript string limits still apply. Catchable host/resource errors propagate through normal dispatch failure reporting; fatal process out-of-memory termination cannot be reliably caught.

Cancellation checks and the five-minute dispatch deadline remain, including a check after final text sanitization and provenance hashing. Cancellation is cooperative: it cannot preempt synchronous JavaScript or force an uncooperative host stream to finish. Metadata-only responses still fail as having no usable answer. A failed response does not execute its queued tools; in a brainstorm, other completed answers can still be returned.

Cost approval/session admission, workspace trust, approved model identity, review independence, turn/tool budgets and tool authorization are unchanged. Existing prompt/output sanitization, provenance hashing, immutable tool-approval binding and the separate tool-result controls remain; their processing is not response-size accounting. Policy schema, defaults and existing approvals do not require migration. Request-schema validation remains separate from model-context checks.

## Troubleshooting

| Message starts with                                         | What to do                                                                      |
|-------------------------------------------------------------|---------------------------------------------------------------------------------|
| Routing policy is not approved or has changed               | Review the policy and approve it.                                               |
| This model routing policy uses the earlier format           | Update the policy, review it and approve it.                                    |
| None of the routing policy's preferred models is available  | Run **Discover Available Models**, add an available model, approve the policy.  |
| No available model from a provider other than               | Add a model from another provider, so reviews have one, and approve the policy. |
| A brainstorm needs models from at least two providers       | Add an available model from another provider and approve the policy.            |
| Session spending limit reached                              | Raise `stopAboveUsdPerSession` and approve, or reload the window.               |
| The workspace owner declined the estimated cost             | Nothing; the agent reports the decision instead of retrying.                    |
| Dispatch requestId was already used                         | The agent sends a new `requestId`.                                              |
| reviewOf does not name a completed governed dispatch        | Delegate the work first, then review it by its `requestId` in the same window.  |

## Validation

Automated tests cover policy parsing and conversion, provider selection, prices and estimates, the cost confirmation and the session limit, dispatch with host doubles, the hook run as a child process, approval and status, and the sidebar panel. A live check in a disposable workspace should confirm that the hooks load, that a native subagent is denied, and that a governed delegation completes and asks before passing the confirmation threshold. Unit tests do not prove live host or provider behavior.
