---
description: "OMH Task List with granularity enforcement for infra/platform projects. Use after /omh-fip review is approved — decomposes the FIP into phased tasks with LOC/effort/complexity thresholds and dependency graph. Equivalent to (stricter than) spec-kit /tasks."
argument-hint: "[issue_number] [project_name]"
---

# OMH Stage 4 — Task List (Granularity-Enforced)

You are executing the **oh_my_harness Task List** step — the infra-flavoured, granularity-enforced equivalent of spec-kit `/tasks`.

## Inputs

Parse `$ARGUMENTS`:
- `<issue_number>` — e.g. `1880`
- `<project_name>` — e.g. `ALB_Fargate_java_service`

## Preconditions

- `docs/specs/FIP_<project_name>.md` exists AND review status is `APPROVED`/`APPROVED_WITH_CHANGES`. If not, stop and tell the user.

## Workflow

1. **Load template**: `.specify/templates-omh/04_Task_List_Template.md`.
2. **Output path**: `docs/specs/TASK_LIST_<issue_number>_<project_name>.md`.
3. **Decompose the FIP implementation plan into phased tasks.** Each task MUST include: Status, Priority, Estimated Time, Estimated LOC, Complexity, Description, Acceptance Criteria, Related Files, Commit Message, Dependencies.
4. **Enforce granularity thresholds — this is the OMH differentiator**:
   - LOC > 500 → MUST decompose
   - Effort > 4 person-hours → MUST decompose
   - Complexity = HIGH → MUST decompose unless explicitly justified
   Any task breaching a threshold without a documented justification is invalid; split it before continuing.
5. **Phase by environment promotion** per `08_Infra_DevOps_Dependency_Rules_Template.md` — never schedule a prod task before its dev/staging dependency is complete.
6. **Dependency graph** — no cycles; mark the critical path.
7. **Naming hygiene** — any task creating a resource cites the name from `05_Naming_Rules_Template.md`.
8. **Self-check**:
   - [ ] No task exceeds thresholds (or has documented justification)
   - [ ] Every phase has acceptance criteria
   - [ ] Dependencies form a DAG (no cycles)
   - [ ] No `[PLACEHOLDER]` remains

## Output

`docs/specs/TASK_LIST_<issue_number>_<project_name>.md`.

## Hand-off

> Task List ready. Next: run `/omh-auto-task-config <issue_number> <project_name>` to generate the automation YAML that drives execution. In a spec-kit project, this Task List can also feed `/speckit-tasks` as the source of truth.

Begin by reading the approved FIP and decomposing top-down by component, then by environment.
