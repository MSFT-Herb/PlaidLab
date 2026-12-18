# FTB MVP: Validated Objective and Conversion Traceability

**Status:** Canonical owner-validated objective with documented open issues; not gate-approved
**Prepared:** 2026-12-18
**Approved conversion scope:** DEC-002 in the [decision index](../../Governance/decisions/decision-index.md); approval authorizes extraction, not implementation or a ring transition.
**Objective validation:** DEC-003, 2026-12-18. Owner response: "Validate as accurate with the listed open issues"; adjustments: "None".

## Validated Objective

Within agreed fixed delivery capacity and an estimated twenty-four-week horizon, deliver the prioritized foundations of a secure, governed Azure Lakehouse MVP for FTB: approved SQL Server ingestion within three sources and thirty entities; medallion processing and trusted analytical assets; prioritized fraud-analysis datasets; up to three Power BI dashboards; and automated, observable operations. Agree measurable criteria and customer prerequisites in Sprint 0. Preserve variable scope and exclusions; future AI readiness does not commit to deployed AI.

Read the [narrative](./program-narrative.md), [SOW feature](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature), [research feature](../../../specs/features/Research-docs-tw-research-grounding.feature), and [candidate diagrams](../../Architecture/ftb-objective-views.md) together.

## Source Register and Priority

| Key | Source | Treatment |
| --- | --- | --- |
| SOW | [SOW v1.2, August 31, 2026](./FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf) | Primary explicit customer intent; 26 PDF pages, printed content pages 1-23; locally text-extracted with existing tooling |
| TW | [Populated TW grounding](../Research-docs/tw-research-grounding.md) and linked [profile](../../../02.%20Research/California-Franchise-Tax-Board-FTB/company-profile.md) | Secondary public-source context; partial findings and explicit gaps |
| WP | [Workspace instructions](../../../.github/copilot-instructions.md) and [configuration](../../../.github/workspace-config.md) | Governance provenance, not quoted customer contractual requirements |

All six actual source subfolders were enumerated. Objective contains one SOW; Research-docs contains one grounding document. Architecture-docs, Legacy-Code, transcripts, and UX-Figma are empty. Root handling guidance and the import manifest are metadata, not feature sources. No deep-interview request was found.

The SOW was read in full as extracted text. Its graphical timeline was not visually interpreted; the twenty-four-week estimate is also explicit in section 2.6. Table extraction may not preserve visual layout, so unresolved table ambiguities require source confirmation. No named attendee roster was found.

## Requirements

All rows below belong to the owner-validated objective extraction. SOW-targeted epics remain backlog candidates subject to prioritization and capacity, not guaranteed deliverables. Unresolved acceptance targets still require agreement. Tags map to scenarios in the linked feature files.

| ID / scenario tag | Requirement | Source | Priority | Gherkin feature |
| --- | --- | --- | --- | --- |
| REQ-FTB-001 | Baseline desired outcomes and prioritized MVP scope | SOW 1.1-1.3 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-002 | Enable agreed Lakehouse platform foundation | SOW 1.1, 1.3 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-003 | Ingest approved prioritized SQL Server data with metadata, validation, monitoring; preserve caps | SOW 1.3 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-004 | Deliver prioritized Bronze/Silver/Gold rules, validations and curated datasets | SOW 1.3 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-005 | Enable jointly prioritized fraud-analysis data products, rules and KPIs | SOW 1.3 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-006 | Deliver agreed analytical/semantic models and capped dashboards | SOW 1.3 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-007 | Apply agreed RBAC/Unity Catalog and customer identity integration; verify access denial | SOW 1.3, 5.5 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-008 | Provide metadata, lineage and cataloging for delivered assets | SOW 1.3 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-009 | Establish in-scope source control, CI/CD, Terraform, releases and runbooks | SOW 1.3, 5.5 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-010 | Expose MVP pipeline/platform failures through agreed monitoring, logs, alerts, dashboards | SOW 1.3 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-011 | Define Sprint 0 SLO/SLI, ready/done, operational readiness, monitoring and test baseline | SOW 2.2 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-012 | Assign functional/system/UAT responsibilities and prioritize feedback | SOW 2.3 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-013 | Preserve P1 milestone and P2 production blockers, distinct from severity | SOW 2.3, printed page 11 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-014 | Review sprints, report completion/remaining work, risks and capacity consumption | SOW 2.4 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-015 | Prioritize within fixed capacity; require written amendments before changed services | SOW 1.2-1.3, 2.2, 4.3 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-016 | Validate customer-supplied environment prerequisites and dates | SOW 5.2-5.3 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-017 | Confirm FTB sponsor/product owner, timely inputs, access and external dependencies | SOW 2.2, 3.3, 5.4 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-018 | Track and reassess risks/issues weekly; use agreed communication/escalation | SOW 4.1-4.4 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-019 | Preserve operational runbooks and informal knowledge transfer, not formal training | SOW 1.3-1.4, 5.5 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-020 | Agree missing baselines, targets, methods and metric owners; do not fabricate them | SOW 1.2, 2.2; extraction gap | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-021 | Confirm accessibility verification for affected user-facing surfaces | WP accessibility expectations; SOW-specific detail absent | Policy, pending scope reconciliation | [SOW, policy-tagged](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |
| REQ-FTB-022 | Apply FTB notification/equipment condition for PII access | SOW 5.5, printed page 23 | High | [SOW](../../../specs/features/Objective-FTB-Data-Estate-Modernization.feature) |

## Constraints

| ID | Constraint | Source | Impact |
| --- | --- | --- | --- |
| CON-FTB-001 | Twenty-four weeks is an estimate relative to start; exact capacity comes from separate WO | SOW 2.6, 3.1 | No invented dates, staffing effort or guaranteed completion |
| CON-FTB-002 | Exclusions include general cleansing, unspecified migration, unrelated software/interfaces, network/storage remediation, hardware/licenses, organizational/process redesign, formal training/adoption/communications, product fixes, unrelated testing; browser testing requires backlog addition | SOW 1.4 | Preserve explicit named in-scope exceptions and customer responsibilities |
| CON-FTB-003 | Completion can follow capacity consumed, term expiry, all work complete, or WO termination | SOW 2.5 | Completion does not imply all original objectives delivered |
| CON-FTB-004 | No formal acceptance per completed PBI; workspace gates still apply | SOW 2.4; WP | Do not waive security, reviews, objective validation or production approvals |
| CON-FTB-005 | Customer supplies landing zone, identity/security baseline, subscriptions and on-prem connectivity | SOW 1.3, 5.3-5.5 | Prerequisite readiness and ownership must be verified |
| CON-FTB-006 | English communications; FTB supplies localization; resource-location/onboarding/security needs must be identified | SOW 5.5 | Capacity and staffing implications, not global-data-hosting authorization |
| CON-FTB-007 | Up to 3 sources / 30 entities / 3 dashboards, and governance/DevOps/monitoring limited to delivered MVP | SOW 1.3 | Caps and boundaries, not guaranteed minimum quantities |
| CON-FTB-008 | Data/insights made available to FTB and purged on explicit request or project end, subject to confirmed handling controls | SOW 5.5 | Confirm retention/disposal obligations; do not delete imported evidence without direction |
| CON-FTB-009 | Project schedule assumes uninterrupted delivery; breaks require four weeks' advance scheduling per SOW | SOW 5.5 | Confirm calendar and capacity implications |
| CON-FTB-010 | Information due within three business days or agreed timeframe; change response within three consecutive business days; silence does not approve change | SOW 4.3, 5.4 | Track response obligations without manufacturing consent |
| CTX-FTB-002 | Public privacy/security and taxpayer-rights principles are context, not a complete legal-control mapping | TW public sources | Obtain authoritative controls |
| CTX-FTB-005 | Global research lens is not solution geography | Research request / TW | Residency and geography require confirmation |
| CTX-FTB-007 | Public executives are not assumed engagement attendees or approvers | TW profile | Confirm named roles and currency |

CON-FTB-007 is exercised by REQ-FTB-003/006/008/009/010. CON-FTB-008/009/010 have explicit handling/calendar/response scenarios; they do not authorize any present deletion or external transfer. REQ-FTB-009 also captures agreement of the zero-downtime deployment strategy without inventing an availability target.

## Metrics

No business-benefit or operational-performance target below has been invented. The numeric scope and schedule values are explicitly distinguished from success KPIs.

| ID | Metric | Target | Measurement method | Source |
| --- | --- | --- | --- | --- |
| MET-FTB-001 | In-scope SQL Server systems/entities | At most 3 systems and 30 prioritized entities | Approved source inventory and delivered lineage/catalog against backlog | SOW 1.3 |
| MET-FTB-002 | Dashboard scope | At most 3 | Approved reporting backlog and delivered inventory | SOW 1.3 |
| MET-FTB-003 | Delivery horizon | Estimated 24 weeks, relative to agreed start; not a benefit KPI | Agreed baseline and change log | SOW 2.6 |
| MET-FTB-004 | Pipeline timeliness/freshness and processing time | [GAP] Agree baseline/target | Agree timestamps, sampling window and owner in Sprint 0 | SOW 1.2-1.3, 2.2 |
| MET-FTB-005 | Reliability/SLOs and alert effectiveness | [GAP] Agree values | Define SLI numerator/denominator, observation window and monitors | SOW 2.2 |
| MET-FTB-006 | Data quality and trust | [GAP] Agree rules, thresholds and failure handling | Validation results against prioritized rules | SOW 1.3 |
| MET-FTB-007 | Manual effort/operational efficiency | [GAP] Agree baseline and target | Agree effort measurement before/after delivery | SOW 1.2 |
| MET-FTB-008 | Fraud-analysis effectiveness | [GAP] Agree indicators/KPIs; no fraud-reduction commitment | FTB-validated analytical measures and permitted evaluation data | SOW 1.2-1.3 |
| MET-FTB-009 | Capacity consumption and remaining backlog | Within contracted capacity; exact capacity [GAP] | Sprint completion report and capacity burndown | SOW 2.4, 3.1 |
| MET-FTB-010 | Environment availability | Development at start, test end Sprint 1, production end Sprint 3 | Customer readiness checks; not release approval | SOW 5.3 |
| MET-FTB-011 | Public FTB performance / AI comparator outcomes | [GAP] Not verified | Retrieve authoritative reports before using values | TW |
| MET-FTB-012 | Customer information / change-response windows | Three business days for information unless otherwise agreed; three consecutive business days for change response | Request and response records; no implied approval on timeout | SOW 4.3, 5.4 |
| MET-FTB-013 | PII-access equipment notification | Within three days of FTB determination; source does not say business days | Confirm determination/notification records and equipment requirements | SOW 5.5 |

## Goals

| ID | Goal | Proposed success criteria, subject to backlog/target agreement | Timeframe | Source |
| --- | --- | --- | --- | --- |
| GOAL-FTB-001 | Governed scalable enterprise-data foundation | Prioritized platform and access/catalog controls verified | Estimated MVP horizon | SOW 1.2-1.3 |
| GOAL-FTB-002 | Trusted analytics and operational insight | Agreed curated assets and reporting validated by FTB | Prioritized delivery sprints | SOW 1.2-1.3 |
| GOAL-FTB-003 | Better fraud-analysis foundations | Prioritized data products/rules support agreed workflows; efficacy target [GAP] | Prioritized delivery sprints | SOW 1.2-1.3 |
| GOAL-FTB-004 | Less manual work, more reliable operations | Automated ingestion/deployment and agreed observability; benefit target [GAP] | Prioritized delivery sprints | SOW 1.2-1.3 |
| GOAL-FTB-005 | Future AI/ML readiness | Analytical data foundation established; deployed models not committed | Foundation within MVP, later AI unspecified | SOW 1.2 |
| CTX-FTB-001 | Align with public service/compliance mission | Contextual alignment only, not a new service-channel project | Engagement preparation | TW / FTB About us |

## Issues

Severities are intake triage proposals, not accepted risk dispositions. High means resolve before affected design or delivery commitment.

| ID | Issue | Severity | Impact | Proposed resolution | Source |
| --- | --- | --- | --- | --- | --- |
| ISS-FTB-001 | General 2-4-week versus specific <=2-week sprint statements | Medium | Schedule/capacity ambiguity | Confirm intended sprint duration during baseline planning | SOW 2.1-2.2 |
| ISS-FTB-002 | Validation versus excluded cleansing boundary | High | Scope and bad-data handling uncertainty | Agree authorized actions, owners, and acceptance evidence | SOW 1.3-1.4 |
| ISS-FTB-003 | Included ingestion versus excluded unspecified migration | High | Scope expansion risk | Record authorized ingestion work and any changed services | SOW 1.3-1.4 |
| ISS-FTB-004 | Source/entity inventory, classifications, retention, residency, cadence and schemas unknown | High | Data-access and physical-design decisions unsupported | FTB supplies inventory and policies in Sprint 0 | SOW 1.3, 5.4-5.5 |
| ISS-FTB-005 | Execution status, start, WO capacity and named accountable roles unverified | High | Cannot finalize delivery baseline | Obtain authorized baseline evidence; do not infer execution from filename/date | SOW introduction, 2.6, 3.1 |
| ISS-FTB-006 | KPI/SLO baselines, targets, methods and owners unspecified | High | Benefits/readiness cannot be measured | Agree MET-FTB-004 through 009 details | SOW 2.2 |
| ISS-FTB-007 | Landing-zone, source connectivity and environment readiness unverified | High | Delivery blocked if prerequisites absent | Verify customer readiness and dependencies | SOW 1.3, 5.3-5.5 |
| ISS-FTB-008 | Accessibility/user populations not specified in SOW | High for affected UI | User-facing acceptance lacks detail | Confirm policy-aligned criteria and scope implications | WP; SOW gap |
| ISS-FTB-009 | Substantive strategy, recent metrics and AI analogues not retrieved | Medium | Research cannot support these assertions | Retain gaps; retrieve sources only if needed for a decision | TW |
| ISS-FTB-010 | Data-quality/compliance details and PII-access equipment process unconfirmed | High | Affected processing/access cannot be assumed authorized | Confirm FTB policies, permitted data and equipment workflow | SOW 5.4-5.5 |
| ISS-FTB-011 | Timeline graphic not visually reviewed | Medium | Detailed visual milestone content not relied upon | Confirm graphic if used for scheduling; textual 24-week estimate is available | SOW 2.6 |
| ISS-FTB-012 | No implemented step definitions, runtime tests or deployment evidence | High before implementation acceptance | Gherkin is a proposed specification, not a passing product test | Implement and test approved behavior in subsequent authorized work | Current workspace |
| ISS-FTB-013 | Retention/disposal handling and uninterrupted calendar assumptions need confirmation | High before affected operation | Do not infer deletion permission or an agreed delivery calendar | Confirm responsibilities, retention constraints and schedule breaks | SOW 5.5 |

## Inclusion and Accessibility

| ID | Need | Provenance | Verification / open detail |
| --- | --- | --- | --- |
| IA-FTB-001 | WCAG 2.1 AA expectations for changed user-facing surfaces | WP, not an explicit SOW clause | Confirm dashboard/report surface inventory and applicable tests |
| IA-FTB-002 | Keyboard navigation, descriptive labels, assistive-technology support | WP | Test interactive report paths with keyboard and assistive technology; evidence pending |
| IA-FTB-003 | Do not use color/icon/position alone for state; actionable error messages | WP | Review report/status/error presentations; evidence pending |
| IA-FTB-004 | Identify affected users, language needs and fairness implications | TW mission context plus workspace inclusion expectations | Validate populations; no taxpayer-facing app inferred |
| IA-FTB-005 | English delivery and FTB-provided localization | SOW 5.5 | Confirm necessary backlog/localization work without assuming it is included |

No autonomous taxpayer decision-making or demographic inference is authorized. Any future AI proposal needs its own validated objective and responsible-AI assessment.

## Conversion Decisions

| Decision | User direction | Applied |
| --- | --- | --- |
| Conversion scope | Approve proposed plan | Objective high priority; Research-docs medium |
| Excluded folders/files | No additional exclusions | Four empty folders skipped; root handling/index metadata not converted |
| Priority overrides | Keep proposed priorities | No change |
| Additional pillars | None beyond standard dimensions | Requirements, Constraints, Metrics, Goals, Issues, Inclusion and Accessibility |
| Other instructions | None | No additional scope inferred |

## Conversion Traceability

| Source | Proposed features / dimensions | Qualification |
| --- | --- | --- |
| SOW 1.1-1.3 | REQ-FTB-001 through 010; scope-cap and goal scenarios | Variable scope and capacity apply |
| SOW 1.4 | CON-FTB-002; ISS-FTB-002/003 | Specific in-scope exceptions preserved |
| SOW 2.1-2.6 | REQ-FTB-011 through 016/020; CON-FTB-001/003/004; ISS-FTB-001 | Sprint duration, targets and actual start require confirmation |
| SOW 3-4 | REQ-FTB-015/017/018 | Roles identified, people not confirmed |
| SOW 5.2-5.5 | REQ-FTB-016/017/019/022; CON-FTB-005/006/008/009; ISS-FTB-004/005/010/013 | Prerequisites and assumptions, not proof of readiness |
| TW grounding / profile | CTX-FTB-001 through 008 | Public facts and explicit evidence gaps only |
| Workspace accessibility expectations | REQ-FTB-021; IA-FTB-001 through 004 | Separate policy provenance; confirm customer-facing scope |

## Lattice Prior Learnings

Skipped: Lattice is explicitly disabled by the objective-discovery prompt, and the workspace configuration has no enabled objective-learnings flag. No sign-in, recall, query, send, or ingestion occurred.

## Validation and Handoff State

- Research profile and populated grounding verified; public research remains partial.
- Conversion plan approved and applied. Narrative, two feature files, and candidate static/dynamic Mermaid views produced.
- Gherkin specifies intended acceptance behavior and unresolved discovery questions; it is not an implemented test suite.
- Candidate diagrams depict source constraints only. No architecture decision, ADR, WBS, IMS, development authorization, security signoff or ring exit is implied.
- **Completed:** Owner validated the objective with the documented open issues and no adjustments, recorded as DEC-003. Research-artifact verification and objective discovery are complete; the pending TW research marker can be retired.
- **Pending:** Architecture/security review, required alternatives/brainstorming, threat modeling, and all other Ring 0 exit controls remain outstanding before any ring transition. Objective validation does not accept a technical design or authorize implementation.
