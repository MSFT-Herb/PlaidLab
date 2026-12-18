# Ring-0: Intake

> Ingest and synthesize grounding resources (legacy code, objectives, research, transcripts, UX, architecture docs), capture requirements as .feature files, produce architecture inputs, validate stakeholders, define scope boundaries, and produce a Ring-0 gate checklist.

## Entry Criteria

- [ ] Workspace initialized
- [ ] Grounding resources imported (if available — see `docs/customer-docs/grounding-manifest.md`)

## Activities

| Activity | Owner | Status |
|----------|-------|--------|
| Ingest grounding resources from `docs/customer-docs/` | Ring Owner | |
| Synthesize legacy code into technical context summary | Ring Owner | |
| Extract requirements from objectives/SOWs → `.feature` files | Ring Owner | |
| Synthesize research docs into reference summary | Ring Owner | |
| Process transcripts into stakeholder needs | Ring Owner | |
| Review UX/Figma artefacts for UI requirements | Ring Owner | |
| Review architecture docs for system constraints | Ring Owner | |
| Define scope boundaries and capture in decision log | Ring Owner | |
| Offer brainstorm option to user (MANDATORY) | Ring Owner | |
| Produce architecture diagrams from inputs | Architect | |
| **Dispatch Senior Cloud Architect to produce formal target architecture models (C4, Data Flow, Deployment, Domain, Integration, Security, Observability) after ADR/brainstorm acceptance — MANDATORY** | PM / Ring Owner | |
| Update findings document with Ring-0 outputs | Ring Owner | |

## Grounding Resources

If `docs/customer-docs/grounding-manifest.md` exists, the following directories contain raw inputs to synthesize:

| Directory | Content | Synthesize Into |
|-----------|---------|----------------|
| `docs/customer-docs/Legacy-Code/` | Discovery pack (docs, manifests, infrastructure, contracts) and `SOURCE.md`; full code in `<name>/source/`, local only | Technical context, migration notes |
| `docs/customer-docs/Objective/` | Business objectives, SOWs | Requirements (`.feature` files) |
| `docs/customer-docs/Research-docs/` | Research, specs, analysis | Reference summary, constraints |
| `docs/customer-docs/transcripts/` | Meeting notes, interviews | Stakeholder needs, priorities |
| `docs/customer-docs/UX-Figma/` | Wireframes, mockups | UI requirements, acceptance criteria |
| `docs/customer-docs/Architecture-docs/` | System designs, diagrams | Architecture inputs, constraints |

> **Purpose:** "Make sense of this mess of inputs from all over the place, so I have something structured to run through Ring 1 and later."

## Exit Criteria (Gate Checklist)

- [ ] Grounding resources synthesized (if manifest exists)
- [ ] Requirements captured in `specs/features/*.feature`
- [ ] Architecture models produced per architect spec (minimum: C4 Context, Container, Component; Data Flow; Deployment; Domain Model; Integration; Security) in `docs/Architecture/`
- [ ] Senior Cloud Architect dispatched after ADR/brainstorm acceptance
- [ ] Brainstorm offer documented in ring-status.md
- [ ] Findings document updated with Ring-0 outputs
- [ ] Lessons-learned report complete; all Sev 1/2 remediation items logged as Work Items, assigned, and remediated; Sev 3/4 logged and tracked (per `lessons-learned.md`)
- [ ] Ring status tracker updated
- [ ] Gate review approved

## Gate Decision

**Status:** Pending
**Reviewer:**
**Date:**
