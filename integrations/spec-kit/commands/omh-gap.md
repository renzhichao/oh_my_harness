---
description: "OMH GAP Analysis for infra/platform projects. Use when starting a new infrastructure service, migration, or capability uplift — produces the baseline & gap document that feeds Requirements. Extends spec-kit /specify with current-state rigour."
argument-hint: "[issue_number] [project_name]"
---

# OMH Stage 1 — Baseline & GAP Analysis

You are executing the **oh_my_harness GAP Analysis** step. This is the **L1 content** layer that runs **before** spec-kit `/plan`, specialising the generic spec-kit flow for infrastructure / platform engineering (AWS, Terraform, ALB/Fargate, RDS, etc.).

## Inputs

Parse `$ARGUMENTS`:
- `<issue_number>` — GitHub/Jira issue (e.g. `1880`)
- `<project_name>` — short slug (e.g. `ALB_Fargate_java_service`)

If either is missing, ask the user before proceeding.

## Workflow

1. **Load the template**: read `.specify/templates-omh/01_GAP_Analysis_Template.md`.
2. **Initialise the output file** at `docs/specs/GAP_<project_name>.md` by copying the template.
3. **Substitute header fields**: `Issue`, `Branch` (`feature/<issue>-<slug>`), `Created` (today's date), `Document ID`.
4. **Fill every section**, following each `<!-- INSTRUCTION: -->` comment. Remove the comment once its guidance is applied.
5. **Quantify the baseline**: every capability area gets a percentage and an emoji (`🟢 80-100%` / `🟡 20-79%` / `🔴 0-19%` / `✅ exists`). No qualitative-only statements.
6. **Number every gap** with the form `GAP-<issue>-<seq>` (e.g. `GAP-1880-1`). These IDs become the inputs to `/omh-requirements`.
7. **Apply cross-references**:
   - Resource references → must conform to `.specify/templates-omh/05_Naming_Rules_Template.md`
   - Risk section → cite relevant patterns from `06_Failure_Patterns_Template.md`
8. **Self-check** before handing back:
   - [ ] No `[PLACEHOLDER]` markers remain
   - [ ] Every gap has a severity (`🔴🟡🟢`) and an owner
   - [ ] Strategic recommendation picks exactly one approach (not "TBD")

## Output

A completed `docs/specs/GAP_<project_name>.md` with status `Baseline Assessment & Gap Analysis`.

## Hand-off

Tell the user:
> GAP Analysis complete with N gaps identified. Next: run `/omh-requirements <issue_number> <project_name>` to convert gaps into measurable FR/NFR requirements. In a spec-kit project, you may alternatively run `/speckit-spec` for generic elicitation, then return here for the infra-specific baseline.

Begin by reading the template and the linked issue context, then drive the analysis interactively with the user.
