---
description: "OMH Requirements spec for infra/platform projects. Use after /omh-gap (or /speckit-spec) to convert gaps into measurable FR-X.X.X / NFR / infra / integration requirements with acceptance criteria. Feeds the cross-context review gate and /omh-fip."
argument-hint: "[issue_number] [project_name]"
---

# OMH Stage 2 — Requirements

You are executing the **oh_my_harness Requirements** step, specialising spec-kit's spec.md for infrastructure / platform engineering.

## Inputs

Parse `$ARGUMENTS`:
- `<issue_number>` — e.g. `1880`
- `<project_name>` — e.g. `ALB_Fargate_java_service`

## Preconditions

- `docs/specs/GAP_<project_name>.md` exists. If not, tell the user to run `/omh-gap` first.
- (Spec-kit interop) If `spec.md` exists from `/speckit-spec`, read its feature list — those feature numbers seed the FR major IDs (see `.specify/templates-omh/../../../integrations/spec-kit/mapping/fr-id-mapping.md` or the README's mapping section).

## Workflow

1. **Load template**: `.specify/templates-omh/02_Requirements_Template.md`.
2. **Output path**: `docs/specs/REQ_<issue_number>_<project_name>.md`.
3. **Derive requirements from gaps**: for each `GAP-<issue>-N` in the GAP doc, create one or more functional requirements. Number them `FR-<X>.<Y>.<Z>`:
   - `<X>` aligns with the spec-kit feature number (or the gap group) for bidirectional traceability
   - `<Y>` sub-area, `<Z>` sequential
4. **Cover all requirement categories** the template asks for: Functional, Non-Functional (SLA/cost/comp), Infrastructure, Integration, Deployment, Testing, Acceptance Criteria.
5. **Every FR has**: a one-line statement + measurable acceptance criteria with checkboxes + a severity.
6. **Apply cross-references**:
   - Infra requirements → cite `08_Infra_DevOps_Dependency_Rules_Template.md` for promotion order
   - Resource references → conform to `05_Naming_Rules_Template.md`
7. **Self-check**:
   - [ ] Every GAP ID from stage 1 maps to ≥1 FR (no orphan gaps)
   - [ ] Every FR has acceptance criteria (no "system should be fast" without a number)
   - [ ] No `[PLACEHOLDER]` remains

## Output

`docs/specs/REQ_<issue_number>_<project_name>.md`, status `Under Review`.

## Hand-off

> Requirements written. MANDATORY next step: run `/omh-review REQ docs/specs/REQ_<issue_number>_<project_name>.md` for the cross-context review gate (technical / security / operational / business). Do not proceed to FIP until status is `APPROVED` or `APPROVED_WITH_CHANGES`.

Begin by reading the GAP doc and template, then derive requirements interactively.
