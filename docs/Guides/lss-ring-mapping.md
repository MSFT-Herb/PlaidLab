# LSS Components → Ring Mapping

> Maps every Lean Six Sigma governance component to the ring lifecycle (Ring 0–5), showing which DMAIC gates, agents, skills, and evidence items are active at each stage.

---

## Ring 0 — Intake

| LSS Component | Source File | Ring 0 Activity | Evidence Produced |
|---------------|-----------|-----------------|-------------------|
| **Gate A — Define** | `dmaic-gates.md` | Map to Ring 0 requirements capture | Project Charter, SIPOC, VOC/CTQ tree |
| **Agent Functional Pattern Classification** | `lss-governance.md` | Classify each agent into WAF patterns (Summarization, Recommendation, etc.) at intake | Pattern assignment in agent charter |
| **Risk Tier Recommendation** | `risk-tier-classification.md` | Initial risk tier recommendation during intake | Risk tier proposal (advisory — formal approval at Gate C) |
| **COPQ Business Case** | `lss-governance.md` | Estimate Cost of Poor Quality in Define-phase business case | COPQ categories (internal/external failure, appraisal, prevention) |
| **RACI Matrix** | `dmaic-gates.md` | Assign mandatory governance roles during intake | RACI for 6 mandatory roles |
| **Belt Assignment** | `lss-governance.md` | Match project complexity to belt level | Yellow/Green/Black Belt assignment |
| **Agent Charter** | `dmaic-gates.md` | Define explicit AI role (advisor / actor / executor) | Agent charter document |
| **Least-Privilege Tool Permissions** | `lss-governance.md` | Declare tool access in agent charter | Tool permission matrix per tier |
| **Confidence Score Requirements** | `lss-governance.md` | Define confidence output format in charter | Confidence scoring specification |
| **Stakeholder Analysis** | `dmaic-gates.md` | Identify governance stakeholders | Stakeholder influence/interest map |
| **Value Stream Map** | `dmaic-gates.md` | Visualize current-state process flow | VSM identifying waste |

**Ring 0 → Ring 1 Gate LSS criteria:**
- Project Charter with SMART goal and COPQ estimate complete
- SIPOC boundaries documented
- VOC → CTQ tree mapped to measurable specs
- Agent charter with AI role, functional pattern, and risk tier recommendation
- RACI matrix for all 6 mandatory governance roles
- Belt-level assignment documented

---

## Ring 1 — Plan / WBS / Estimate

| LSS Component | Source File | Ring 1 Activity | Evidence Produced |
|---------------|-----------|-----------------|-------------------|
| **Gate B — Measure** | `dmaic-gates.md` | Establish baselines and measurement plan during planning | Baseline metrics, data collection plan |
| **Gage R&R (MSA)** | `measurement-spc.md` | Validate measurement system reliability | Gage R&R results (<10% acceptable) |
| **Data Collection Plan** | `dmaic-gates.md` | Define what/where/when/how to measure | Sampling strategy, operational definitions |
| **Process Capability Baseline** | `measurement-spc.md` | Establish Cpk/Ppk baseline (pre-AI or prior state) | Cpk/Ppk values with confidence intervals |
| **SLO/SLI Definition** | `measurement-spc.md` | Map LSS metrics to SLI/SLO terms for cross-team alignment | SLI→SLO mapping table |
| **Four Golden Signals Setup** | `measurement-spc.md` | Plan telemetry for latency, traffic, errors, saturation | Golden Signals instrumentation plan |
| **MTTR/MTBF Targets** | `measurement-spc.md` | Set recovery time targets per tier | MTTR/MTBF/MTTD targets |
| **RTO/RPO Targets** | `kill-switch-degradation.md` | Define recovery objectives per tier | RTO/RPO table |
| **Improvement Project Flow Metrics** | `measurement-spc.md` | Set WIP limits and cycle/lead time targets | WIP limit by belt level |
| **Statistical Confidence Plan** | `measurement-spc.md` | Define sample sizes and confidence levels per tier | Statistical confidence requirements |
| **WAF Maturity Assessment** | `lss-governance.md` | Assess current maturity level (Foundation → Sustain) | WAF maturity level baseline |

**Ring 1 → Ring 2 Gate LSS criteria:**
- Measurement plan approved with Gage R&R validation
- Baseline performance established (Cpk/Ppk)
- SLO/SLI mapping and MTTR/MTBF targets documented
- RTO/RPO targets defined per risk tier
- Statistical confidence levels agreed per tier
- WIP limits set for improvement project execution

---

## Ring 2 — Development / Build

| LSS Component | Source File | Ring 2 Activity | Evidence Produced |
|---------------|-----------|-----------------|-------------------|
| **Gate C — Analyze** | `dmaic-gates.md` | Root-cause analysis and risk assessment during development | FMEA, Fishbone, hypothesis testing |
| **FMEA** | `dmaic-gates.md` | Failure Mode & Effects Analysis (S×O×D→RPN) | RPN-ranked risk register |
| **Root-Cause Analysis** | `dmaic-gates.md` | Fishbone / 5 Whys for identified issues | Root-cause documentation |
| **Hypothesis Testing** | `measurement-spc.md` | Validate root causes statistically (t-test, chi-square, ANOVA) | p-values and confidence intervals |
| **Risk Tier Assignment** | `risk-tier-classification.md` | Formal risk tier classification with rationale | Approved risk tier (Safety Authority sign-off) |
| **Threat Model** | `dmaic-gates.md` | STRIDE analysis, trust boundaries | Threat model document |
| **Gate D — Improve** | `dmaic-gates.md` | Solution selection, pilot testing, progressive rollout planning | Pugh Matrix, DOE, pilot results |
| **Pugh Matrix / DOE** | `dmaic-gates.md` | Evaluate alternatives and optimize factors | Solution selection evidence |
| **Progressive Exposure Plan** | `dmaic-gates.md` | Define 4-tier staged rollout with bake times | Deployment tier plan (Canary → GA) |
| **Idempotency Verification** | `kill-switch-degradation.md` | Verify all tool operations are safely repeatable | Idempotency test results (Tier ≥ 2) |
| **Kill-Switch Implementation** | `kill-switch-degradation.md` | Build halt, isolation, and forensic log capabilities | Kill-switch code + degradation paths |
| **Poka-Yoke Implementation** | `kill-switch-degradation.md` | Build prevention/detection/containment mechanisms | Error-proofing mechanisms |
| **Guardrails Implementation** | `lss-governance.md` | Enforce design-time and runtime guardrails | Guardrail configurations |
| **Change Governance (ongoing)** | `change-governance.md` | Classify all changes (A–D) as they occur | Change Classification Log |
| **Rollback Procedures** | `dmaic-gates.md` | Build and test rollback capability | Tested rollback evidence |
| **Composite SLO Calculation** | `measurement-spc.md` | Calculate end-to-end pipeline reliability for agent chains | Composite SLO values |

**Ring 2 → Ring 3 Gate LSS criteria:**
- FMEA complete with RPN rankings
- Risk tier formally assigned by Safety & Risk Authority
- Hypothesis testing validates root causes
- Solution selected via Pugh Matrix/DOE
- Progressive exposure plan documented
- Kill-switch and degradation paths implemented
- Poka-Yoke mechanisms built
- Idempotency verified (Tier ≥ 2)
- Rollback tested
- All changes classified and logged

---

## Ring 3 — IV&V

| LSS Component | Source File | Ring 3 Activity | Evidence Produced |
|---------------|-----------|-----------------|-------------------|
| **Independent Validation Agent** | `tier4/ivv-validation.md` | Mandatory IV&V for Tier 3–4 agents | IV&V evaluation report |
| **Safety Case Assembly** | `tier4/safety-case-assembler.md` | Assemble claims–arguments–evidence (Tier 4) | Structured safety case + residual risk statement |
| **Cross-Agent Incident Analysis** | `tier4/cross-agent-incident.md` | Correlate incidents across agents; distinguish systemic vs isolated | Incident correlation report |
| **Kill-Switch Certification** | `kill-switch-degradation.md` | Verify kill-switch effectiveness independently | Kill-switch test certification |
| **SPC Validation** | `measurement-spc.md` | Validate SPC control charts are detecting violations correctly | SPC calibration evidence |
| **Gage R&R Re-validation** | `measurement-spc.md` | Re-validate measurement system hasn't drifted | Updated Gage R&R results |
| **Pilot Testing Validation** | `dmaic-gates.md` | Verify pilot results independently | Independent pilot assessment |
| **FMEA Re-score** | `dmaic-gates.md` | Re-score RPN after improvements to verify reduction | Updated FMEA with post-improvement RPNs |
| **Incident Response Drill** | `kill-switch-degradation.md` | Test incident response plan (Sev 0–3 scenarios) | Drill results and MTTR measurement |
| **Idempotency Audit** | `kill-switch-degradation.md` | Independent verification of tool idempotency (Tier 3–4) | Idempotency audit report |
| **Confidence Score Calibration** | `lss-governance.md` | Verify confidence scores are well-calibrated | Calibration analysis |
| **OSS/Dependency Review** | *(cross-cutting)* | License and vulnerability audit of LSS tooling dependencies | OSS review pass/fail |

**Ring 3 → Ring 4 Gate LSS criteria:**
- IV&V rating GREEN or YELLOW (no Sev 1/2)
- Safety case complete (Tier 4)
- Kill-switch independently certified
- FMEA re-scored showing RPN reduction
- SPC and Gage R&R re-validated
- Incident response drill completed with MTTR within targets
- Confidence calibration verified
- All cross-agent incidents analyzed

---

## Ring 4 — Release Management

| LSS Component | Source File | Ring 4 Activity | Evidence Produced |
|---------------|-----------|-----------------|-------------------|
| **Gate E — Control** | `dmaic-gates.md` | Establish ongoing control and approve autonomy level | Control Plan, SOPs, SPC charts |
| **Control Plan** | `dmaic-gates.md` | Living document: process step, spec, measurement, sample, control method, reaction plan, owner | Control Plan per template |
| **SPC Control Charts** | `measurement-spc.md` | Demonstrate statistical stability (Tier 3–4) | X-bar, P-chart showing stable process |
| **SOPs** | `dmaic-gates.md` | Standardize operational procedures | Standard Operating Procedures |
| **Health Model** | `lss-session.prompt.md` | Finalize hierarchical health model (6 SLIs → aggregate Green/Yellow/Red) | Health model configuration |
| **Agent Registry Update** | `tier4/agent-registry-portfolio.md` | Register agent with certified tier, control plan, and monitoring | Registry entry |
| **Portfolio Risk Assessment** | `tier4/agent-registry-portfolio.md` | Aggregate portfolio risk; flag tier concentration | Portfolio risk report |
| **Change Governance Finalization** | `change-governance.md` | Finalize change classification log; confirm Class C/D approvals | Change log complete |
| **Documentation Sync** | *(cross-cutting)* | Sync all LSS artifacts (FMEA, Control Plan, SOPs, safety case) to release package | Release artifact inventory |
| **FinOps Cost Report** | *(cross-cutting)* | Cost-per-ring report including COPQ tracking | FinOps summary |
| **WAF Maturity Re-assessment** | `lss-governance.md` | Re-assess maturity level after implementation | Updated WAF maturity level |
| **Cpk/Ppk Final Verification** | `measurement-spc.md` | Verify sustained process capability meets tier targets | Cpk/Ppk ≥ tier target |

**Ring 4 → Ring 5 Gate LSS criteria:**
- Control Plan active with all columns populated
- SPC charts demonstrating stability
- SOPs documented
- Health model operational (all 6 SLIs reporting)
- Agent registered in portfolio with certified tier
- All documentation synced to release package
- Cpk/Ppk ≥ tier target verified
- Autonomy level approved by Sponsor + Operations Owner

---

## Ring 5 — Staged for Production

| LSS Component | Source File | Ring 5 Activity | Evidence Produced |
|---------------|-----------|-----------------|-------------------|
| **Progressive Exposure Execution** | `dmaic-gates.md` | Execute 4-tier rollout: Canary → Early Adopters → Expanded → GA | Deployment tier evidence with bake-time logs |
| **Health Model Monitoring** | `lss-session.prompt.md` | Verify Green health status through each bake period | Health model dashboard |
| **SPC Live Monitoring** | `measurement-spc.md` | Activate continuous SPC monitoring in production | Live control chart status |
| **Four Golden Signals Live** | `measurement-spc.md` | Verify latency, traffic, errors, saturation in production | Four Golden Signals dashboard |
| **MTTR/MTBF Tracking** | `measurement-spc.md` | Begin monthly MTTR/MTBF/MTTD computation | First MTTR/MTBF baseline |
| **Kill-Switch Production Test** | `kill-switch-degradation.md` | Final kill-switch activation test in staging | Production-ready kill-switch certification |
| **Incident Response Readiness** | `kill-switch-degradation.md` | Verify incident plan (Sev 0–3), communication paths, postmortem process | Incident response readiness checklist |
| **RTO/RPO Validation** | `kill-switch-degradation.md` | Drill recovery within documented RTO/RPO targets | Recovery drill results |
| **Autonomy Go-Live** | `lss-governance.md` | Human authority approves production autonomy at certified tier | Go/No-Go attestation |
| **Rollback Plan** | `dmaic-gates.md` | Document production rollback procedure | Tested rollback plan |
| **Decommissioning Plan** | `kill-switch-degradation.md` | Document future decommissioning path (pre-production) | Decommissioning plan template |
| **Governance Retrospective** | `lss-governance.md` | Full DMAIC retrospective: lessons learned, COPQ actual vs estimated | Retrospective document |

**Ring 5 → Production Gate LSS criteria:**
- Progressive exposure complete (all 4 tiers green)
- Health model Green through all bake periods
- SPC and Four Golden Signals operational
- Kill-switch tested in staging
- Incident response plan validated via drill
- RTO/RPO compliance demonstrated
- Autonomy approved by Executive Sponsor
- Rollback plan documented and tested
- Full DMAIC retrospective complete

---

## Cross-Ring (Continuous / Any Ring)

| LSS Component | Source File | When Active | Purpose |
|---------------|-----------|-------------|---------|
| **Governance Orchestrator** | `tier4/governance-orchestrator.md` | All rings | Enforces DMAIC gate order; routes evidence |
| **Risk & Tier Classification Agent** | `tier4/risk-tier-classifier.md` | Any ring (re-assessment) | Recommends/re-evaluates risk tier |
| **Measurement & SPC Agent** | `tier4/measurement-spc.md` | Ring 1+ (post-baseline) | Computes metrics, SPC signals, control evidence |
| **Change Classification Agent** | `tier4/change-classifier.md` | Ring 2+ (during changes) | Classifies changes A–D; determines re-cert scope |
| **Kill-Switch & Degradation Agent** | `tier4/kill-switch-degradation.md` | Ring 2+ (post-implementation) | Manages degradation modes; prepares kill packets |
| **Agent Registry & Portfolio Agent** | `tier4/agent-registry-portfolio.md` | Ring 4+ (post-certification) | Maintains registry; monitors portfolio risk |
| **Change Governance** | `change-governance.md` | Any ring | Class A–D classification; Class D resets to Tier 1 |
| **Human Decision Gates** | `lss-session.prompt.md` | All gate transitions | Risk tier, gate progression, autonomy, kill-switch, Class C/D |
| **Belt Competency** | `lss-governance.md` | All rings | Ensures belt-appropriate project assignment |
| **Y = f(x) Principle** | `lss-governance.md` | All analysis | Focus on controlling inputs, not inspecting outputs |
| **Cycle Time / Lead Time / WIP** | `measurement-spc.md` | Ring 1+ | Track improvement project flow |
| **COPQ Tracking** | `lss-governance.md` | Ring 0 (estimate) → Ring 5 (actual) | Business case justification |

---

## Summary Matrix

| Ring | DMAIC Phase | Primary LSS Gates | Key Agents | Critical Evidence |
|------|------------|-------------------|-----------|-------------------|
| **0** | **Define** | Gate A | Risk Tier Classifier (advisory) | Project Charter, SIPOC, VOC/CTQ, Agent Charter |
| **1** | **Measure** | Gate B | Measurement & SPC Agent | Baseline, Gage R&R, SLO/SLI map, MTTR targets |
| **2** | **Analyze + Improve** | Gates C + D | Risk Tier Classifier, Change Classifier, Kill-Switch Agent | FMEA, hypothesis testing, progressive exposure plan, kill-switch |
| **3** | **Improve (validation)** | Gate D verification | IV&V Agent, Safety Case Assembler, Cross-Agent Incident | IV&V report, safety case, FMEA re-score, drill results |
| **4** | **Control** | Gate E | Agent Registry & Portfolio, Measurement & SPC | Control Plan, SPC charts, SOPs, health model, Cpk/Ppk |
| **5** | **Control (production)** | Gate E enforcement | All 9 agents active | Progressive exposure, live SPC, incident readiness, go-live |

The DMAIC lifecycle maps to the ring progression: **Define→Ring 0, Measure→Ring 1, Analyze/Improve→Ring 2–3, Control→Ring 4–5**. All 17 WAF gap items are covered within the appropriate rings.

---

## v7 Integration Notes

| v7 Feature | LSS Application |
|-----------|-----------------|
| **Agent Teams** | Governance Orchestrator as team lead; LSS agents (SPC, Risk, Kill-Switch, IV&V) as teammates |
| **Context Compaction** | Required for DMAIC-long sessions; preserve gate status, risk tiers, SPC baselines on compaction |
| **Effort Governance** | GOA and reviewers default to `high` effort; mechanical classification tasks use `medium` |
| **Guardian Agent** | Monitors DMAIC evidence freshness, SPC control chart staleness, and kill-switch readiness |
| **Governance Hooks** | DMAIC gate evidence checks automated via `TaskCompleted` hooks |
