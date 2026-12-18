@objective @source-sow @objective-validated
Feature: Capacity-limited FTB modern data and analytics MVP
  As the FTB product owner
  I want prioritized governed analytics capabilities within agreed capacity
  So that trusted data supports operational insight and fraud analysis

  # Source: docs/customer-docs/Objective/FINAL SOW-Agile-CA-FTB-Data-Estate-Modernization (1).pdf
  # Source version: 1.2, August 31 2026; printed pages 1-23, PDF pages 4-26
  # Priority: High; conversion scope approved in decision-log DEC-002
  # These specify the validated objective, not executed tests or a fixed backlog.
  # No step definitions or platform implementation exist yet.
  # @discovery scenarios capture unresolved criteria, not invented product behavior.
  # @workspace-policy scenarios identify policy provenance distinct from SOW terms.

  @REQ-FTB-001 @goal
  Scenario: Confirm the MVP business outcomes before delivery
    Given the desired outcomes in SOW sections 1.1 and 1.2
    When the product owner and delivery team establish the MVP baseline
    Then the prioritized backlog supports trusted analytics and fraud-analysis foundations
    And operational efficiency and data governance are recorded as desired outcomes
    And future AI readiness is not represented as a promise to deploy AI models

  @REQ-FTB-002
  Scenario: Establish the prioritized Lakehouse foundation
    Given FTB has supplied the agreed landing zone and service access
    When the platform-foundation backlog items are delivered
    Then the agreed MVP platform uses the SOW-named Azure Lakehouse technologies
    And environment structure connectivity and security baseline are addressed
    And only agreed MVP components are included

  @REQ-FTB-003
  Scenario: Ingest only approved prioritized SQL Server entities
    Given the product owner has prioritized approved SQL Server source entities
    And the selected scope is within three source systems and thirty entities
    When the agreed ingestion backlog items are delivered
    Then selected data is ingested into the Bronze layer
    And metadata capture validation and monitoring are included

  @REQ-FTB-003 @constraint
  Scenario: Route ingestion expansion through scope governance
    Given proposed ingestion would exceed three sources or thirty entities
    When the proposal is considered
    Then the additional scope is not treated as an existing MVP commitment
    And any necessary capacity or duration change follows the agreed change process

  @REQ-FTB-004
  Scenario: Transform prioritized data through medallion layers
    Given the agreed MVP analytical use cases and prioritized source entities
    When the transformation backlog items are delivered
    Then Bronze Silver and Gold processing implements the agreed business rules
    And data-quality validations and curated datasets support those use cases
    And general data cleansing is not silently added to delivery scope

  @REQ-FTB-005
  Scenario: Enable prioritized fraud-analysis data products
    Given FTB and Microsoft have prioritized fraud indicators business rules and KPIs
    When fraud-analysis data products are delivered
    Then analytical datasets support the agreed investigation and operational insights
    And no unsupported fraud-reduction percentage is asserted
    And autonomous fraud adjudication is not inferred from the data-product scope

  @REQ-FTB-006
  Scenario: Consume agreed analytical models through capped dashboards
    Given agreed MVP reporting requirements
    When reporting-enablement backlog items are delivered
    Then curated models semantic structures and business-ready data support reporting
    And the committed reporting scope remains within three Power BI dashboards

  @REQ-FTB-007
  Scenario: Authorize access to delivered governed assets
    Given FTB has identified the applicable access and security policies
    When access to an in-scope analytical asset is configured
    Then the delivered governance uses agreed RBAC and Unity Catalog controls
    And applicable personas use the customer-provided identity integration

  @REQ-FTB-007
  Scenario: Reject unauthorized access to governed assets
    Given an identity lacks permission under the agreed access-control policy
    When that identity requests a protected delivered asset
    Then access is denied under the agreed policy
    And verification evidence demonstrates that protected data was not exposed

  @REQ-FTB-008
  Scenario: Track metadata and lineage for delivered assets
    Given data assets have been delivered within the MVP
    When the agreed governance backlog items are verified
    Then metadata lineage and cataloging cover the in-scope assets
    And enterprise-wide governance transformation is not inferred

  @REQ-FTB-009
  Scenario: Automate the agreed deployment lifecycle
    Given the MVP Azure services and Databricks assets are in delivery scope
    When the agreed DevOps backlog items are delivered
    Then source control CI/CD Terraform automation and release processes are established
    And operational runbooks cover the delivered solution
    And unrelated services are not added to the automation commitment

  @REQ-FTB-009 @discovery
  Scenario: Agree the deployment continuity strategy
    Given the delivery approach identifies a zero-downtime deployment strategy
    When the release baseline is prepared
    Then the strategy and its verification criteria are agreed for applicable MVP components
    And the strategy is not converted into an invented availability SLO

  @REQ-FTB-010
  Scenario: Observe failures in delivered pipelines
    Given a delivered MVP ingestion or analytical workload
    When a failure occurs during an agreed verification case
    Then agreed monitoring logging and alerting expose the failure
    And operational dashboards and supportability controls cover the delivered components
    And alert thresholds and routing are verified against agreed criteria

  @REQ-FTB-011 @metric @discovery
  Scenario: Establish a test and readiness baseline in Sprint 0
    Given Sprint 0 has begun
    When product baseline planning is completed
    Then the team defines SLOs SLIs definitions of ready and done and operational readiness criteria
    And blackbox and whitebox monitoring and the in-scope test plan are defined
    And project assumptions are entered into the RAID log for validation

  @REQ-FTB-012
  Scenario: Assign functional system and user acceptance testing
    Given the testing responsibilities in SOW section 2.3
    When in-scope increments are verified
    Then the feature team owns functional testing
    And Microsoft owns system testing
    And FTB owns UAT and its test cases and data with Microsoft guidance
    And UAT feedback is prioritized in the backlog

  @REQ-FTB-013 @constraint
  Scenario: Block milestones for unresolved P1 defects
    Given a P1 blocking defect affects an intended milestone
    When milestone readiness is assessed
    Then the affected milestone cannot proceed until the defect is corrected
    And business priority is not confused with severity classification

  @REQ-FTB-013 @constraint
  Scenario: Block production for unresolved P2 defects
    Given a P2 significant defect remains unresolved
    When production readiness is assessed
    Then the defect must be fixed before moving to production
    And the separate S1 through S4 impact classification is retained

  @REQ-FTB-014
  Scenario: Report sprint delivery and capacity use
    Given a sprint reaches its planned end
    When the review and retrospective occur
    Then the FTB product owner attends the review
    And a completion report records completed work incomplete planned work and risks
    And consumed capacity is reported relative to total project capacity
    And remaining backlog priorities can be adapted

  @REQ-FTB-015 @constraint
  Scenario: Prioritize the backlog within contracted capacity
    Given desired objectives exceed the available contracted capacity
    When FTB and the delivery team refine the backlog
    Then the product owner and delivery product roles prioritize the work
    And not every objective or initial backlog item is guaranteed completion
    And increasing required capacity or duration follows change management

  @REQ-FTB-015 @constraint
  Scenario: Require agreed written changes before changed services
    Given either party proposes an addition deletion or modification to services
    When the change has fee or schedule implications
    Then changed services do not commence before the required signed written amendment
    And absence of acceptance or rejection does not authorize the proposed change

  @REQ-FTB-016 @constraint
  Scenario: Check customer environment prerequisites
    Given FTB is responsible for subscriptions licenses environments identity and connectivity
    When delivery readiness is assessed
    Then development availability is checked for project start
    And test availability is checked for the end of Sprint 1
    And production environment availability is checked for the end of Sprint 3
    And these dates are not interpreted as product release approval

  @REQ-FTB-017 @constraint
  Scenario: Obtain customer inputs and accountable roles
    Given delivery depends on FTB people information policies and access
    When Sprint 0 and delivery planning identify dependencies
    Then an FTB sponsor and product owner are identified
    And customer inputs and decisions follow the agreed response timeframes
    And external dependencies and non-Microsoft delivery resources remain customer responsibilities

  @REQ-FTB-018
  Scenario: Monitor delivery risks and use the escalation path
    Given a delivery risk issue or dependency is identified
    When project governance reviews progress
    Then risks and issues are tracked and reassessed weekly
    And status meeting and report frequency follows the communication plan
    And unresolved matters can follow the SOW escalation path

  @REQ-FTB-019 @constraint
  Scenario: Keep knowledge transfer within the agreed delivery boundary
    Given operational runbooks are in the targeted scope
    When knowledge transfer and operating handover are planned
    Then runbook delivery is preserved
    And knowledge transfer is informal
    And formal training materials and end-user adoption delivery are not silently included

  @REQ-FTB-020 @metric @discovery
  Scenario: Keep unagreed benefit and operational targets unresolved
    Given the SOW gives desired outcomes but no quantified benefit baselines
    When metrics are extracted for the MVP
    Then latency freshness reliability data quality manual effort and fraud effectiveness targets remain unagreed until validated
    And measurement owners methods and baselines must be agreed before those targets become acceptance criteria
    And scope caps are not reported as business-benefit targets

  @REQ-FTB-021 @workspace-policy @accessibility @discovery
  Scenario: Define accessibility verification for affected reporting surfaces
    Given delivered reports or controls are user-facing
    When acceptance criteria and verification are agreed
    Then workspace WCAG 2.1 AA keyboard and assistive-technology expectations are addressed
    And information does not rely only on color icon or position
    And the criteria are identified as workspace policy rather than an explicit SOW WCAG clause
    And any contractual scope implications are referred for resolution

  @REQ-FTB-022 @constraint
  Scenario: Follow customer notification for access to personally identifiable information
    Given FTB determines that Microsoft or its agents will access personally identifiable information
    When the SOW notification obligation applies
    Then FTB must inform Microsoft within three days that further access requires FTB-owned or supplied equipment
    And the delivery team confirms applicable handling requirements before affected access proceeds

  @CON-FTB-001 @constraint
  Scenario: Preserve the estimated rather than fixed project timeline
    Given the SOW describes a twenty-four-week high-level timeline
    When a schedule baseline is prepared
    Then the timeline is relative to the actual agreed project start
    And dates durations and resource capacity are not invented from the document date
    And delays and changed assumptions are evaluated through change control

  @CON-FTB-002 @constraint
  Scenario Outline: Preserve explicitly excluded delivery areas
    Given "<area>" is excluded unless specifically brought into scope
    When the MVP backlog is extracted
    Then that work is not represented as an unconditional delivery commitment
    And explicit named in-scope exceptions are preserved

    Examples:
      | area                                                   |
      | general data cleansing                                 |
      | data migration not identified as a deliverable          |
      | deployment and configuration of unrelated FTB software  |
      | unrelated third-party software and interface changes   |
      | existing network and storage remediation                |
      | hardware and product licenses or subscriptions          |
      | organizational redesign and process re-engineering      |
      | formal training end-user adoption and communications    |
      | product upgrades patches fixes and design requests      |
      | browser compatibility testing not added to the backlog  |
      | unrelated application and service testing               |

  @CON-FTB-003 @constraint
  Scenario: Honor the agreed project completion conditions
    Given the SOW project term and contracted capacity govern delivery
    When capacity is consumed the term expires all activities and backlog items finish or the work order is terminated
    Then the applicable completion condition is recorded
    And completion does not imply that every original desired objective was delivered

  @CON-FTB-004 @constraint
  Scenario: Distinguish item completion from workspace approval gates
    Given the SOW does not require formal acceptance of each completed backlog item
    When a delivery increment is marked complete
    Then the item-completion term is preserved
    And it is not interpreted as permission to bypass required workspace reviews or production approvals

  @CON-FTB-005 @constraint
  Scenario: Confirm customer security and connectivity dependencies
    Given the customer provides the landing zone and required integration path
    When platform access is prepared
    Then customer network isolation identity logging and encryption requirements are confirmed
    And late security clearance or access requirements are recorded as potential schedule dependencies
    And a particular endpoint topology region or data residency is not invented

  @CON-FTB-006 @constraint
  Scenario: Preserve communication and staffing assumptions
    Given the SOW provides for English delivery communications and documentation
    When delivery staffing and collaboration are planned
    Then FTB supplies required localization support
    And any customer restrictions on resource location and required onboarding are confirmed
    And training and nonstandard-tooling capacity impacts are made explicit

  @CON-FTB-008 @constraint
  Scenario: Confirm delivery-insight retention and disposal obligations
    Given SOW section 5.5 describes delivery insights on mutually accessible platforms
    When authorized handling procedures are agreed
    Then FTB access to gathered project data and insights is preserved
    And the obligation to purge on explicit FTB request or project end is recorded
    And applicable retention and disposal controls are confirmed before execution
    And source text alone is not treated as an instruction to delete workspace evidence now

  @CON-FTB-009 @constraint
  Scenario: Confirm interruptions against the assumed delivery calendar
    Given the SOW assumes delivery without schedule breaks
    When the delivery calendar and planned interruptions are agreed
    Then the four-week advance scheduling condition for breaks is recorded
    And any capacity or commercial effect is referred to authorized project governance

  @CON-FTB-010 @constraint
  Scenario: Confirm customer response windows without assuming approval
    Given customer information and change responses have defined timeframes
    When response obligations are baselined
    Then information is due within three business days or as mutually agreed
    And a proposed change requires an acceptance or rejection response within three consecutive business days
    And silence is never treated as approval of changed services

  @ISS-FTB-001 @discovery
  Scenario: Resolve inconsistent sprint-duration statements
    Given general delivery text describes two-to-four-week sprints
    And the delivery-sprint section specifies no longer than two weeks
    When the delivery baseline is agreed
    Then the intended sprint duration is explicitly confirmed
    And neither statement is silently discarded

  @ISS-FTB-002 @discovery
  Scenario: Clarify included validation versus excluded cleansing
    Given data-quality validations are targeted
    And general data cleansing is excluded
    When quality-failure handling is defined
    Then the team records the authorized validation and remediation boundary
    And no unagreed cleansing obligation is inferred

  @ISS-FTB-003 @discovery
  Scenario: Clarify included ingestion versus excluded migration
    Given prioritized SQL Server ingestion is targeted
    And unspecified data migration is excluded
    When source onboarding is defined
    Then the team records which activities are authorized ingestion deliverables
    And any additional migration work follows scope governance

  @ISS-FTB-004 @discovery
  Scenario: Keep source data and analytics schema details unresolved
    Given source systems entities classifications and business rules are not enumerated
    When the source inventory and analytical designs are prepared
    Then named schemas retention residency refresh cadence and entity mappings require confirmation
    And conceptual diagrams are not treated as selected physical schemas

  @ISS-FTB-005 @discovery
  Scenario: Confirm contractual and capacity baseline evidence
    Given the SOW refers to a separate work order and expiry terms
    When project readiness is assessed
    Then execution status actual start approved resource capacity and named accountable owners are confirmed
    And the SOW version date alone is not treated as proof of contract execution
