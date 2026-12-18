# FTB Modern Data and Analytics Platform MVP: Program Narrative

**Status:** Owner-validated objective with documented open issues; not a ring-gate approval
**Prepared:** 2026-12-18
**Conversion approval:** DEC-002 in the [decision index](../../Governance/decisions/decision-index.md); owner approved the standard source-conversion plan without changes.
**Objective validation:** DEC-003; owner validated the objective as accurate with the listed open issues and no adjustments on 2026-12-18.

## Customer Need and Intended Value

The [SOW](./FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf), version 1.2 dated August 31, 2026, describes an MVP to modernize FTB's data and analytics ecosystem. The desired outcomes are trusted analytical data, improved operational insight, better foundations for fraud analysis, less manual pipeline/deployment work, stronger governance, and readiness for future advanced analytics and AI. These are desired outcomes, not quantified benefits or evidence that AI models will be delivered. (SOW sections 1.1-1.2, printed pages 1-2.)

The stated technical direction is an Azure-based Lakehouse using Azure Databricks, Azure Data Factory, Azure Data Lake Storage, and Power BI. Prioritized SQL Server data feeds Bronze, Silver, and Gold transformations, curated analytical models, and reporting. Scope assumptions cap ingestion at three source systems and thirty prioritized entities and reporting at three dashboards. Fraud data products support investigation and operational analysis; the SOW does not commit to automated fraud adjudication or deployed machine-learning models. (Sections 1.1-1.3, printed pages 1-4.)

## Capacity, Not an Unlimited Feature Promise

The SOW states: "There is no guarantee that all desired business objectives and all initial product backlog items will be completed within the contracted capacity." The backlog is refined with FTB and prioritized against available capacity. Changes to required capacity or duration follow the written change process; all listed epics are not guaranteed deliverables. The estimated high-level timeline is twenty-four weeks relative to the project start, which is not established by the document date. Contract execution, the actual start date, and resource capacity in the associated work order remain unverified. (Sections 1.2-1.3, 2.5-2.6, 3.1, 4.3.)

## Stakeholders and Decision Rights

FTB supplies a product owner, sponsor, business and technical SMEs, information, access, licenses, and environments. Its product owner and Microsoft delivery/product roles jointly refine priorities. The feature team owns development and functional testing; Microsoft owns system testing, and FTB owns UAT with Microsoft guidance. An executive steering committee provides oversight and removes obstacles. These are roles from the SOW, not confirmed named engagement attendees. Public executive listings in the [research profile](../../../02.%20Research/California-Franchise-Tax-Board-FTB/company-profile.md) must not be used as a workshop roster. (SOW sections 2.2-2.3, 3.2-3.4, 5.2-5.4.)

## Delivery and Operating Expectations

Sprint 0 establishes the MVP backlog, architecture inputs, test strategy, definitions of ready/done, SLOs/SLIs, operational readiness criteria, and monitoring approach. Delivery sprints produce tested increments, sprint reviews, completion reports, and capacity reporting. Source control, CI/CD, Terraform infrastructure automation, logging, alerts, operational dashboards, and runbooks apply to delivered MVP assets. Customer-supplied landing-zone controls, identity integration, connectivity, and subscription access are prerequisites, not work silently absorbed by the delivery team. (Sections 1.3, 2.2-2.4, 5.3-5.5.)

Readiness dates in the SOW require the development environment at project start, test by the end of Sprint 1, and production by the end of Sprint 3. These describe environment availability, not permission to deploy or a guarantee of application readiness. Backlog completion without formal item sign-off does not waive workspace reviews, security requirements, objective validation, or production approvals. (Sections 2.4, 5.3; workspace governance.)

## Boundaries and Tensions to Resolve

- Data-quality validation and transformation are included; general data cleansing is excluded. Confirm what happens to failed records without assuming remediation is authorized.
- SQL Server ingestion is included; unspecified data migration is excluded. Confirm the boundary before treating ingestion as a migration program.
- Governance applies to delivered assets, not enterprise-wide governance transformation.
- Formal training, adoption/change-management delivery, unrelated software changes, and existing network/storage remediation are excluded; named in-scope technology remains subject to its explicit scope.
- General delivery text describes two-to-four-week sprints, while the specific delivery-sprint section says no longer than two weeks. Confirm the intended duration rather than silently choosing one.
- Benefit baselines, latency/freshness, quality thresholds, fraud-effectiveness targets, and SLOs are not quantified. Sprint 0 must establish agreed values and measurement methods.
- Source systems/entities, data classification, residency, retention, actual landing-zone readiness, and integration details remain unspecified.
- The SOW contains no explicit WCAG acceptance standard. Workspace WCAG 2.1 AA, keyboard, assistive-technology, and non-color status expectations remain applicable quality expectations; confirm the affected reporting surfaces and verification plan without presenting them as quoted contractual terms.

Sources: SOW sections 1.3-1.4, 2.1-2.3, 5.3-5.5; [workspace accessibility expectations](../../../.github/copilot-instructions.md).

## Public Research as Context, Not Commitment

The populated [TW grounding](../Research-docs/tw-research-grounding.md) supports FTB's public service, compliance, privacy/security, and accountability context. The researcher verified report listings but did not read the strategic-plan or SLAA contents or establish FTB-specific AI deployments, current operating metrics, or international analogues. Global is the requested research lens, not an approved deployment geography. Research gaps remain gaps and do not override the SOW.

## Validated Objective

Within agreed fixed delivery capacity and an estimated twenty-four-week horizon, establish and operationalize the prioritized foundations of a secure, governed Azure Lakehouse MVP for FTB: ingest approved SQL Server data within the stated source/entity caps; transform and govern trusted analytical assets; enable prioritized fraud-analysis datasets and capped reporting; and provide automated delivery and observable operations. Confirm measurable acceptance criteria, customer prerequisites, exclusions, and backlog priorities in Sprint 0. Future AI readiness is an objective, not a commitment to deploy AI.

The [objective summary](./objective-summary.md) and its source-linked Gherkin define the validated objective extraction, with unresolved criteria retained. No technical alternatives have been selected, no ADR accepted, and no ring transition authorized.
