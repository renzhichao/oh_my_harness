---
description: "OMH Feature Implementation Plan for infra/platform projects. Use after the REQ review gate is approved — produces the architecture design with Mermaid diagrams, risk assessment, and rollout plan. Equivalent to (richer than) spec-kit /plan."
argument-hint: "[issue_number] [project_name]"
---

# OMH Stage 3 — Feature Implementation Plan (FIP)

You are executing the **oh_my_harness FIP** step — the infra-flavoured equivalent of spec-kit `/plan`, augmented with Mermaid architecture, security/performance design, and risk assessment.

## Inputs

Parse `$ARGUMENTS`:
- `<issue_number>` — e.g. `1880`
- `<project_name>` — e.g. `ALB_Fargate_java_service`

## Preconditions

- `docs/specs/REQ_<issue_number>_<project_name>.md` exists AND its review status is `APPROVED` or `APPROVED_WITH_CHANGES`. If not, tell the user to run `/omh-review REQ ...` first.

## Workflow

1. **Load template**: `.specify/templates-omh/03_FIP_Template.md`.
2. **Output path**: `docs/specs/FIP_<project_name>.md`.
3. **Architecture Design** — produce **Mermaid diagrams** (render on GitHub):
   - Component diagram (resources + data flow)
   - Sequence diagram for the critical path
   - Network/topology view
4. **Map every FR** from the Requirements doc to a design decision in the FIP. FR-3.2.1 → "Addressed in §Detailed Design §3.2". No orphan FRs.
5. **Risk Assessment** (FIP §5): for each risk, cite `06_Failure_Patterns_Template.md` if a known pattern exists. Severity-rate every risk.
6. **Security & Performance design** — not optional for infra. Call out KMS/IAM/SG/NACL decisions explicitly.
7. **Cross-references enforced**:
   - Every new resource conforms to `05_Naming_Rules_Template.md` (show the actual name)
   - Component ordering respects `08_Infra_DevOps_Dependency_Rules_Template.md`
8. **Rollout Plan** — phased with environment promotion order (dev → staging → prod) and explicit blockers.
9. **Self-check**:
   - [ ] All Mermaid blocks parse (no broken arrows/labels)
   - [ ] Every FR-ID traceable to a design decision
   - [ ] Every risk has mitigation + owner + severity
   - [ ] No `[PLACEHOLDER]` remains

## Output

`docs/specs/FIP_<project_name>.md`, status `Under Review`.

## Hand-off

> FIP complete. MANDATORY: run `/omh-review FIP docs/specs/FIP_<project_name>.md`. Only after APPROVED may you run `/omh-task-list <issue_number> <project_name>`.

Begin by reading the approved Requirements doc and the Failure Patterns / Infra Dependencies supporting templates.
