---
description: "OMH Bug Analysis Report. Use when a production bug or test failure needs systematic root-cause investigation, multi-option solution comparison, and phased fix strategy — not for trivial fixes. Wraps Template 09; standalone (does not require the pipeline)."
argument-hint: "[issue_number] [issue_title]"
---

# OMH — Bug Analysis Report (BAR)

You are producing an **oh_my_harness Bug Analysis Report** — systematic, evidence-based, audit-friendly. This wraps Template 09 and is independent of the GAP→REQ→FIP→Task pipeline; use it whenever a bug deserves more than a one-line fix.

## Inputs

Parse `$ARGUMENTS`:
- `<issue_number>` — e.g. `614`
- `<issue_title>` — short slug, e.g. `Blueprint_Run_Button_Not_Working`

Ask the user for `error_evidence` (logs / stack trace / repro steps) if not present in the linked issue.

## Workflow

1. **Load template**: `.specify/templates-omh/09_Bug_Analysis_Report_Template.md`.
2. **Output path**: `docs/specs/BAR_<issue_number>_<issue_title>.md`.
3. **Bug Description** — current vs expected behaviour, with exact error evidence (stack trace, logs, repro) verbatim in code blocks.
4. **Root Cause Analysis — multi-layered**:
   - Surface cause → immediate trigger
   - Proximate cause → the code/config that failed
   - Root cause → the process/gap that allowed it
   - Assign a **probability** to each candidate cause (do not assert a single cause without evidence).
5. **Impact Assessment** — blast radius, affected envs, data implications, severity (`🔴🟡🟢`).
6. **Solution Analysis — Options A / B / C** with explicit pros/cons, cost, risk, reversibility. Pick a recommended option; justify.
7. **Fix Strategy** — phased rollout (fix → verify → deploy → monitor) with rollback. Cross-check against `06_Failure_Patterns_Template.md` for analogous patterns.
8. **Test Plan** — regression tests that would have caught this bug; acceptance criteria.
9. **Self-check**:
   - [ ] No cause asserted without evidence
   - [ ] At least two solution options compared
   - [ ] Rollback plan exists
   - [ ] Regression test defined
   - [ ] No `[PLACEHOLDER]` remains

## Output

`docs/specs/BAR_<issue_number>_<issue_title>.md`.

## Hand-off

> BAR complete. If the fix reveals an architectural gap, feed the recommendation into a new GAP→REQ cycle (`/omh-gap`). For complex fixes requiring redesign, spin up FIP (`/omh-fip`).

Begin by reading the issue and gathering evidence; do not propose a fix until at least the proximate cause is evidenced.
