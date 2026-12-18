# TW Research Request

**Generated:** 2026-12-18T16:33:19.233Z
**Customer:** California Franchise Tax Board (FTB)
**Industry:** Government
**Scope:** Global
**Skill:** tw-research

## Instructions

Use the `tw-research` skill to run pre-engagement customer research before objective discovery starts.

Produce source-backed findings for:

- Company profile and customer snapshot.
- Industry and market context.
- Strategic pressures, recent compelling events, and executive priorities.
- Relevant AI use-case themes or analogous implementations when evidence is available.
- Evidence gaps marked with `[GAP]` rather than guesses.

Save resulting research findings in this folder:

- `02. Research/California-Franchise-Tax-Board-FTB/`

Update grounding information for Ring 0 intake here:

- `docs/customer-docs/Research-docs/tw-research-grounding.md`

When research is complete, update the grounding file and continue with the next queued initialization step: run deep interview if a deep-interview request exists, otherwise immediately run objective discovery using `.github/prompts/objective-discovery.prompt.md`.

## Expected Artifacts

- `02. Research/California-Franchise-Tax-Board-FTB/company-profile.md`
- `02. Research/California-Franchise-Tax-Board-FTB/attendee-profiles.md` when attendees are known
- `02. Research/California-Franchise-Tax-Board-FTB/UC-{ID}-research.md` for discovered or provided use cases
- `docs/customer-docs/Research-docs/tw-research-grounding.md` updated with links and a compact summary of research findings
