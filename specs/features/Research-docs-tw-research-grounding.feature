@research-context @objective-validated
Feature: Evidence-bounded FTB research context for objective discovery
  As the engagement owner
  I want public research distinguished from customer commitments
  So that the objective reflects verified context without invented scope

  # Source: docs/customer-docs/Research-docs/tw-research-grounding.md
  # Linked evidence: 02. Research/California-Franchise-Tax-Board-FTB/company-profile.md
  # Priority: Medium; conversion scope approved in decision-log DEC-002
  # These are source-handling acceptance specifications, not executed tests.

  @CTX-FTB-001 @goal
  Scenario: Preserve the public mission as secondary engagement context
    Given the retrieved FTB About us page describes service compliance and operational goals
    When the objective is synthesized
    Then that context is cited to the public source
    And explicit customer objectives take precedence over general organizational goals

  @CTX-FTB-002 @constraint
  Scenario: Carry public privacy and accountability principles without inventing legal controls
    Given FTB publicly identifies privacy security financial integrity transparency and taxpayer rights
    When research-derived constraints are documented
    Then those principles are attributed to the retrieved public sources
    And specific legal controls require further authoritative-source validation

  @CTX-FTB-003 @issue
  Scenario: Do not infer strategy findings from report listings
    Given the reports index lists plans and reports whose contents were not retrieved
    When strategic implications are extracted
    Then report availability is distinguished from substantive findings
    And unread findings remain evidence gaps

  @CTX-FTB-004 @metric @issue
  Scenario: Preserve missing performance evidence as a gap
    Given recent performance and last-four-quarter metrics were not verified
    When the objective metric table is prepared
    Then no public performance baseline or AI outcome metric is invented
    And follow-up evidence requirements remain visible

  @CTX-FTB-005 @constraint
  Scenario: Keep global comparative research separate from deployment geography
    Given Global is the requested research scope
    When the engagement scope is synthesized
    Then no global FTB jurisdiction or global deployment commitment is inferred
    And deployment geography requires customer confirmation

  @CTX-FTB-006 @issue
  Scenario: Do not convert AI hypotheses into customer requirements
    Given the research found no verified FTB AI deployment or analogous implementation outcome
    When candidate AI themes are considered
    Then they remain hypotheses pending customer and evidence validation
    And they do not expand the SOW beyond future AI readiness

  @CTX-FTB-007 @constraint
  Scenario: Keep public leadership separate from engagement attendees
    Given the profile records a page-specific snapshot of public executive roles
    When stakeholder responsibilities are assigned
    Then leadership currency is confirmed before use
    And no listed public executive is assumed to be a workshop attendee or engagement approver

  @CTX-FTB-008 @accessibility @discovery
  Scenario: Validate affected populations rather than assume inclusive service needs
    Given the public mission provides taxpayer-service context but no engagement-specific user roster
    When inclusion and accessibility needs are elicited
    Then affected users language needs and assistive-technology requirements are confirmed with FTB
    And research alone does not establish a new taxpayer-facing application commitment
