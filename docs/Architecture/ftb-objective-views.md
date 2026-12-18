# FTB Objective Views

**Status:** Candidate source-derived views; awaiting objective validation and architecture review.
**No approval implied:** Not an ADR, selected physical design, release authorization, or ring-gate approval.
**Diagram-team provenance:** Read-only governed request `fd4f9e84-ea0e-479d-9cef-538291d3a05f`, `planner`, `claude-sonnet-5.5`. Parent corrected scope wording, source mappings, and illustrative failure semantics before saving.

## Sources and Boundaries

Primary evidence is the [SOW](../customer-docs/Objective/FINAL%20SOW-Agile-CA-FTB-Data-Estate-Modernization%20%281%29.pdf), sections 1.1-1.4, 2.2-2.6, 4.3, 5.3-5.5. Trace to the [objective feature](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature).

The views describe responsibilities and logical flow, not actual network placement or current implementation. Region, endpoint topology, table/schema names, refresh cadence, thresholds, failure disposition, and physical entity cardinalities are unselected. The services are SOW-named, not newly recommended technologies.

## Static Component and Responsibility View

```mermaid
flowchart LR
  subgraph CUSTOMER["FTB-supplied prerequisites"]
    LZ["Landing zone, subscriptions, networking and security baseline"]
    IDP["Entra ID identity integration"]
    CONN["Approved source connectivity"]
    SRC["Approved SQL Server sources: up to 3"]
  end
  subgraph MVP["Prioritized delivered MVP assets"]
    ING["Data ingestion: Data Factory / Databricks"]
    STORE["Azure Data Lake Storage"]
    PROC["Databricks Bronze, Silver and Gold processing"]
    GOV["RBAC, Unity Catalog, metadata, lineage and catalog"]
    SEM["Curated analytical and semantic models"]
    BI["Power BI: up to 3 dashboards"]
    OPS["Monitoring, logs, alerts, dashboards and runbooks"]
    CD["Source control, CI/CD and Terraform"]
  end
  SRC --> CONN --> ING
  ING --> STORE
  STORE --> PROC --> SEM --> BI
  IDP -.-> GOV
  GOV -. "governs delivered assets" .-> PROC
  GOV -.-> SEM
  LZ -. "prerequisite for delivery" .-> ING
  CD -. "automates agreed deployments" .-> PROC
  OPS -. "observes MVP workloads" .-> ING
  OPS -.-> PROC
```

Ingestion includes up to thirty prioritized entities. Governance, automation and monitoring are limited to delivered assets. General cleansing, unspecified migration, enterprise governance transformation and formal training are not absorbed into these boxes. No deployed ML or automatic fraud adjudication is committed by these views. The diagram does not select the precise orchestration/service boundary.

## Static Logical Data-Asset View

```mermaid
flowchart LR
  A["Approved source systems: up to 3"] --> B["Prioritized source entities: up to 30"]
  B --> C["Bronze logical assets"]
  C --> D["Silver logical assets"]
  D --> E["Gold logical assets"]
  E --> F["Analytical and semantic models"]
  F --> G["Dashboards: up to 3"]
  H["Metadata, catalog and lineage"] -. "describes" .-> C
  H -.-> D
  H -.-> E
  H -.-> F
```

Arrows show conceptual dependencies, not one-to-one mappings or physical schema. Fraud-analysis data products are prioritized analytical uses of these assets, not an invented fraud model.

## Dynamic Ingestion and Validation Sequence

```mermaid
sequenceDiagram
  participant TEAM as Delivery team
  participant GOV as Agreed access and scope controls
  participant ING as Ingestion workload
  participant SQL as Approved SQL Server source
  participant BR as Bronze logical assets
  participant VAL as Agreed validation and monitoring
  TEAM->>GOV: Verify approved source, entity and access
  alt Source or entity is not approved
    GOV-->>TEAM: Resolve scope before onboarding
  else Access is not authorized
    GOV-->>TEAM: Deny protected access under agreed policy
  else Approved and authorized
    ING->>SQL: Read agreed entity data
    alt Read fails
      SQL-->>ING: Failure
      ING->>VAL: Expose failure through agreed telemetry
      VAL-->>TEAM: Agreed operational notification
    else Read succeeds
      SQL-->>ING: Data
      ING->>BR: Land data and capture metadata
      BR->>VAL: Evaluate agreed validation rules
      alt Validation fails
        VAL-->>TEAM: Surface failure; disposition requires agreement
      else Validation passes
        VAL-->>TEAM: Input ready for agreed Silver and Gold processing
      end
    end
  end
```

This is an illustrative acceptance flow, not a selected runtime policy engine or notification design. Failures must be observable; exact retry, quarantine, cleansing, notification-routing and continuation policies require agreement. Excluded cleansing is not authorized by validation failure.

## Dynamic Delivery and Readiness Activity

```mermaid
flowchart TD
  S0["Sprint 0: scope, backlog, SLO/SLI, ready/done, test and readiness baseline"]
  PRE{"Required customer prerequisites ready for the affected work?"}
  BLOCK["Record dependency and resolve with accountable owner"]
  PO["Prioritize within contracted capacity"]
  BUILD["Implement prioritized increment"]
  TEST["Feature-team functional tests and Microsoft system tests"]
  UAT["FTB UAT and prioritized feedback"]
  CHG{"Changed services or capacity/duration needed?"}
  AMEND["Use written change process; signed amendment before changed services"]
  DEF{"Blocking P1 or pre-production P2 remains?"}
  FIX["Resolve prioritized defects"]
  READY["Assess agreed readiness and workspace approvals"]
  END{"SOW completion condition reached?"}
  COMPLETE["Record completion basis; do not imply all desired work delivered"]
  NEXT["Review sprint results and remaining capacity"]
  S0 --> PRE
  PRE -- "No" --> BLOCK --> PRE
  PRE -- "Yes" --> PO --> BUILD --> TEST --> UAT --> CHG
  CHG -- "Yes" --> AMEND --> PO
  CHG -- "No" --> DEF
  DEF -- "Yes" --> FIX --> TEST
  DEF -- "No" --> READY --> END
  END -- "Yes" --> COMPLETE
  END -- "No" --> NEXT --> PO
```

This is a conceptual delivery loop, not an instruction to continue work after capacity/term exhaustion or termination; those completion conditions apply throughout delivery. A rejected change leaves only original authorized services. Actual production use still requires explicit approvals.

Environment prerequisites: development at start, test by end of Sprint 1, production by end of Sprint 3. These are availability dates, not release dates. The high-level timeline is estimated at twenty-four weeks. General two-to-four-week sprint wording conflicts with the specific delivery-sprint limit of two weeks and requires confirmation.

## Scenario Traceability

All scenario titles refer to the [SOW feature](../../specs/features/Objective-FTB-Data-Estate-Modernization.feature).

| Scenario | Views | Source |
| --- | --- | --- |
| Ingest only approved prioritized SQL Server entities | Component, logical data, sequence | SOW 1.3 |
| Transform prioritized data through medallion layers | Component, logical data, sequence | SOW 1.3 |
| Authorize access to delivered governed assets | Component, sequence | SOW 1.3, 5.5 |
| Reject unauthorized access to governed assets | Sequence | SOW 1.3 access-control implication; agreed policy required |
| Consume agreed analytical models through capped dashboards | Component, logical data | SOW 1.3 |
| Observe failures in delivered pipelines | Component, sequence | SOW 1.3 |
| Prioritize the backlog within contracted capacity | Activity | SOW 1.2-1.3, 2.2 |
| Establish a test and readiness baseline in Sprint 0 | Activity | SOW 2.2 |
| Assign functional system and user acceptance testing | Activity | SOW 2.3 |
| Block production for unresolved P2 defects | Activity | SOW 2.3, printed page 11 |
| Require agreed written changes before changed services | Activity | SOW 4.3 |
| Check customer environment prerequisites | Component, activity | SOW 5.3 |
| Keep source data and analytics schema details unresolved | Logical data | SOW 1.3, 5.4; source gaps |

Accessibility and fairness acceptance details require confirmation. Workspace quality expectations are not represented as verbatim SOW clauses. Threat modeling, alternative architecture evaluation and independent architecture/security reviews remain outstanding before any gate claim.
