# Ring-2: Dev / Managed Dev

> Implement features using TDD, conduct code reviews, track progress against the WBS, and provide human reviewers development token cost and operating token cost estimates at every Ring 2 review.

## Entry Criteria

- [ ] Previous ring gate passed
- [ ] Required artifacts are current

## Activities

| Activity | Owner | Status |
|----------|-------|--------|
|          |       |        |

## Token Review Requirements

Every Ring 2 review presented to a human reviewer MUST include:

| Review | Development Token Cost | Operating Token Cost | Human Disposition |
|--------|------------------------|----------------------|-------------------|
| Code / implementation review | — | — | — |
| Security review | — | — | — |
| Architecture drift review | — | — | — |
| Test / quality review | — | — | — |

Update `docs/Planning/token-review-baseline.md` with estimate, actual, and variance data before the Ring 2 gate review.

## Final Ring-2 Exit Action

After every other Ring-2 criterion and actor approval is satisfied, invoke **Plaid CL: Analyze Recent Sessions** using `plaid-cl_analyzeSessions`. Use the default 7-day window or the full active Ring-2 window when longer. Record the successful result through the broker as a Ring-2 `WORK` entry with `**action:** plaid-cl_analyzeSessions`, `**status:** completed`, and `**days:** <window>`.

This must be the final Ring-2 action. If any non-`GATE` work, review, or remediation is recorded afterward, rerun the analysis. Ring-2 remains ACTIVE when the tool is unavailable or the analysis fails.

## Exit Criteria (Gate Checklist)

- [ ] All activities completed
- [ ] Artifacts updated
- [ ] Lessons-learned report complete (per `lessons-learned.md`)
- [ ] Token review validation complete or explicitly dispositioned
- [ ] Plaid CL Analyze Recent Sessions completed and journaled as the final Ring-2 action
- [ ] Gate review approved

## Gate Decision

**Status:** Pending
**Reviewer:**
**Date:**
