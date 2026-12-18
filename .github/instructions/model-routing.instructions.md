---
description: "Governed delegation: use the routing tools; the owner confirms costs above the policy threshold"
applyTo: "**"
---

# Governed Model Dispatch

Delegate work with agent_workspace_dispatch_agent; native subagent tools are blocked
in this workspace. Use agent_workspace_discover_models to see the approved agents,
the available models and the cost settings. Supply an approved agentId, a bounded
task and context, and a new UUID requestId. For a review, set reviewOf to the
producer requestId retained for this workspace across window reloads. To review
one selected brainstorm output, also supply its reviewOfModelId. For main-chat,
imported or older work, supply reviewSource with description and all producing
modelIds; the owner must attest to this source. At Tier 1 an empty modelIds list
means unknown provenance and requires human review. Supply complete evidence.
Reviews prefer a different provider and never use a producing model. Tier 1
may use a distinct same-provider model only with explicit owner consent.
If no distinct model is available, the extension collects actual human findings
and a decision; honor human-reviewed outcomes, including rework-required.
Use reviewRing only for ring-exit reviews so human evidence names the right ring.
A Tier 1 single-provider brainstorm also requires explicit reduced-diversity
consent and still needs independent or human review; never claim full diversity.
Before any model is called, the extension
estimates the cost, and above the owner's threshold the owner must confirm it.
Do not retry a declined or refused delegation, and do not replace it with native
delegation or direct model calls; report it to the owner.
The owner approves the routing policy (.github/model-routing-policy.json, or
.azuredevops/model-routing-policy.json where the repository keeps it) with
Technical Workspace: Approve Model Routing Policy. See docs/Guides/model-routing.md.
