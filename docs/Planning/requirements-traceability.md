# Requirements Traceability Matrix (RTM)
<!-- rtm-cell-escaping: backslash-and-pipe -->

> Live traceability chain from governance through delivery.
> Each row traces: Governance Source → Control → Grounding → Feature → Plan → Work Package → Evidence.
> Updated at each ring gate. Links point to reviewable artifacts.

**Last Updated:** 2026-12-18

**FTB objective validation:** DEC-003 validates the extracted objective with its documented open issues. FTB rows marked Proposed remain capacity-prioritized backlog candidates, not implementation commitments or passing-test evidence.

| Req ID | Governance Source | Control | Grounding Source | Feature | Plan Ref | Work Package | Evidence | Status |
|--------|-------------------|---------|------------------|---------|----------|--------------|----------|--------|
| REQ-001 | governance | [Decision traceability mandatory](.github/skills/decision-traceability.md) | — | — | — | — | — | Mapped |
| REQ-002 | governance | [Code review before merge](.github/skills/code-review.md) | — | — | — | — | — | Mapped |
| REQ-003 | governance | [CI/CD pipeline required](.github/skills/ci-cd.md) | — | — | — | — | — | Mapped |
| REQ-004 | governance | [Testing mandatory (80%+ coverage)](.github/skills/test-quality.md) | — | — | — | — | — | Mapped |
| REQ-005 | governance | [Architecture review at ring gates](.github/skills/architecture-review.md) | — | — | — | — | — | Mapped |
| REQ-006 | governance | [Human decision points enforced](.github/skills/human-decision-points.md) | — | — | — | — | — | Mapped |
| REQ-007 | governance | [OSS license and vulnerability review](.github/skills/oss-review.md) | — | — | — | — | — | Mapped |
| REQ-008 | governance | [Monitoring and observability](.github/skills/monitoring.md) | — | — | — | — | — | Mapped |
| REQ-009 | — | — | [Categories](docs/customer-docs/Categories) | — | — | — | — | Imported |
| REQ-010 | — | — | [Import — 2026-12-18](docs/customer-docs/Import-2026-12-18) | — | — | — | — | Imported |
| REQ-011 | — | — | [Objective / Requirements](docs/customer-docs/Objective-Requirements) | — | — | — | — | Imported |
| REQ-012 | — | — | [Research Documents](docs/customer-docs/Research-Documents) | — | — | — | — | Imported |
| REQ-FTB-001 | Customer SOW 1.1-1.3 | Desired outcomes and variable scope | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-001](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | [Validated objective](../customer-docs/Objective/objective-summary.md) | Objective validated; backlog acceptance pending |
| REQ-FTB-002 | Customer SOW 1.1, 1.3 | Lakehouse foundation | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-002](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-003 | Customer SOW 1.3 | Approved ingestion, 3-source / 30-entity cap | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-003](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-004 | Customer SOW 1.3 | Prioritized medallion transformations and validation | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-004](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-005 | Customer SOW 1.3 | Fraud-analysis data foundations, not autonomous adjudication | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-005](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-006 | Customer SOW 1.3 | Curated models and up to 3 dashboards | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-006](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-007 | Customer SOW 1.3, 5.5 | RBAC, Unity Catalog and customer identity integration | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-007](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-008 | Customer SOW 1.3 | Metadata, lineage and catalog for delivered assets | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-008](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-009 | Customer SOW 1.3, 2.1, 5.5 | CI/CD, Terraform, deployment strategy and runbooks | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-009](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-010 | Customer SOW 1.3 | Observable MVP pipeline/platform failures | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-010](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-011 | Customer SOW 2.2 | Sprint 0 measurable test and readiness baseline | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-011](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-012 | Customer SOW 2.3 | Functional/system/UAT responsibilities | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-012](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-013 | Customer SOW 2.3 | P1 milestone and P2 production blockers | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-013](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-014 | Customer SOW 2.4 | Sprint outcomes, risks and capacity reports | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-014](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-015 | Customer SOW 1.2-1.3, 4.3 | Capacity prioritization and written changes | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-015](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-016 | Customer SOW 5.2-5.3 | Customer environment prerequisites, not release dates | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-016](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-017 | Customer SOW 2.2, 3.3, 5.4 | Customer roles, timely inputs and dependencies | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-017](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-018 | Customer SOW 4 | Weekly risk/issue reassessment and escalation | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-018](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-019 | Customer SOW 1.3-1.4, 5.5 | Runbooks and informal knowledge transfer boundary | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-019](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-020 | Customer SOW 1.2, 2.2 | Unagreed metrics remain gaps | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-020](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
| REQ-FTB-021 | Workspace accessibility policy | Confirm WCAG 2.1 AA verification; not a quoted SOW clause | [Policy](../../.github/copilot-instructions.md) | [@REQ-FTB-021](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed; scope reconciliation required |
| REQ-FTB-022 | Customer SOW 5.5 | PII-access notification and equipment condition | [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | [@REQ-FTB-022](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) | — | — | — | Proposed |
