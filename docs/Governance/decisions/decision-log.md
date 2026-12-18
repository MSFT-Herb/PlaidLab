# Decision Log

> Canonical record of all traceable decisions. Maintained by the **Architect**.
> Each entry captures the four pillars: **Decision**, **Policy**, **Authority**, **Accountability**.
>
> See `.github/skills/decision-traceability.md` for the full framework.
> `decision-index.md` lists every decision on one line. Record new decisions with the `agent_workspace_record_decision` tool (`#recordDecision`), which assigns the next DEC number; do not edit existing records.

## Decision Records

### DEC-001: Workspace Tier Selection

| Field | Value |
|-------|-------|
| **ID** | DEC-001 |
| **Date** | 2026-12-18 |
| **Category** | Governance |
| **Decision** | Initialize workspace at Tier 1 — Small Team |
| **Policy** | Workspace Configuration (`.github/workspace-config.md`) |
| **Authority** | User (workspace creator) |
| **Accountable** | Architect (decision traceability custodian) |
| **Context** | Initial workspace scaffolding — tier determines governance depth, agent roster, and planning artifacts |
| **Alternatives** | Tier 1 (Small Team), Tier 2 (Multi-Project Team), Tier 3 (Enterprise Program Office) |
| **Consequences** | Governance, agents, and planning artifacts are configured for the selected tier |
| **Reasoning** | Template provides pre-configured governance depth matching team size and compliance needs; higher tiers add ceremony justified by coordination overhead |
| **Assumptions** | Team structure and compliance requirements match the selected tier for the project duration |
| **Invalidation** | If team grows beyond tier capacity or compliance requirements change, re-evaluate tier selection |
| **Status** | Active |
| **Linked Artifacts** | `.github/workspace-config.md`, RSN-001 |

### DEC-002: Approve objective-discovery source conversion scope

| Field | Value |
| --- | --- |
| **ID** | DEC-002 |
| **Date** | 2026-12-18 |
| **Category** | Process |
| **Decision** | Approve proposed plan: convert the one Objective SOW at high priority and the one Research-docs grounding at medium priority; skip the four empty source folders. Use standard Requirements, Constraints, Metrics, Goals, Issues, Inclusion and Accessibility dimensions. No additional exclusions or priorities. |
| **Policy** | .github/prompts/objective-discovery.prompt.md Step 2; .github/skills/decision-traceability.md |
| **Authority** | Workspace Owner via ask_user: Approve proposed plan; No additional exclusions; Keep proposed priorities; None beyond standard dimensions; None. |
| **Accountability** | Solo Orchestrator owns faithful source extraction, evidence boundaries, approval traceability and final objective validation. |
| **Context** | Explicit source-conversion approval only, not a technical design selection, fixed backlog commitment, contract execution confirmation or ring-gate approval. |
| **Alternatives** | Modify source exclusions/priorities/dimensions; defer conversion. Owner selected the proposed processing plan. |
| **Status** | Active |
| **Linked Artifacts** | docs/Sessions/journal.md (RSN-001, RSN-002); docs/customer-docs/Objective/; docs/customer-docs/Research-docs/ |
| **Reasoning** | Prioritize explicit customer intent over secondary public context. Preserve capacity limits and unresolved issues. |

---

### DEC-003: Validate FTB program objective with documented open issues

| Field | Value |
| --- | --- |
| **ID** | DEC-003 |
| **Date** | 2026-12-18 |
| **Category** | Scope |
| **Decision** | Owner validates the extracted FTB MVP objective as accurate with the listed open issues, with no adjustments. The narrative, objective summary and source-linked acceptance specifications become the validated objective baseline; targeted backlog items remain subject to capacity, prioritization and acceptance-detail agreement. |
| **Policy** | .github/prompts/objective-discovery.prompt.md Step 6; .github/skills/decision-traceability.md; Human-in-the-Loop configuration. |
| **Authority** | Workspace Owner via ask_user: Validate as accurate with the listed open issues; adjustments: None. |
| **Accountability** | Solo Orchestrator maintains the objective baseline and outstanding issues. FTB product owner and delivery roles must confirm unresolved delivery criteria and priorities through authorized planning. |
| **Context** | Explicit objective validation only. Candidate diagrams remain pending architecture review; no ADR, implementation plan, budget, production deployment, risk acceptance or Ring 0 exit is approved. |
| **Alternatives** | Request adjustments before validation. Owner validated the objective with documented gaps unchanged. |
| **Consequences** | Objective-discovery handoff can be recorded. Required architecture/security/alternatives/gate work remains outstanding; no ring transition occurs. |
| **Status** | Active |
| **Linked Artifacts** | docs/customer-docs/Objective/program-narrative.md; docs/customer-docs/Objective/objective-summary.md; specs/features/Objective-FTB-Data-Estate-Modernization.feature; specs/features/Research-docs-tw-research-grounding.feature; docs/Architecture/ftb-objective-views.md |
| **Reasoning** | Owner reviewed the summarized objective, all 22 requirements, constraints, metrics, goals, open issues and applied conversion decisions. |
| **Invalidation** | Changed source evidence, corrected scope interpretation or owner-directed objective changes require renewed validation. |

---
