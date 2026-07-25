---
description: "OMH AUTO_TASK_CONFIG generator. Use after /omh-task-list to emit the YAML automation contract (validation gates, parallel/sub-agent execution, env promotion) that drives the Task List. This is the execution-contract layer spec-kit defers to external runtimes."
argument-hint: "[issue_number] [project_name]"
---

# OMH Stage 5 — AUTO_TASK_CONFIG Generation

You are generating the **oh_my_harness AUTO_TASK_CONFIG** — the YAML contract that turns the Task List into an executable plan for a Claude Code Agent Tool / Sub-Agent runtime.

## Inputs

Parse `$ARGUMENTS`:
- `<issue_number>` — e.g. `1880`
- `<project_name>` — e.g. `ALB_Fargate_java_service`

## Preconditions

- `docs/specs/TASK_LIST_<issue_number>_<project_name>.md` exists.

## Workflow

1. **Load template**: `.specify/templates-omh/07_Auto_Task_Config_Template.md`.
2. **Output path**: `docs/specs/AUTO_TASK_CONFIG_<issue_number>_<project_name>.yaml`.
3. **Emit one config block per task** from the Task List, preserving IDs, dependencies, and acceptance criteria.
4. **Configure validation gates** between phases and **before any prod-environment task** — gate checks map 1:1 to the cross-context review dimensions (technical / security / operational / business).
5. **Sub-Agent / parallel execution v2**:
   - Tasks with no mutual dependency → marked parallel-executable
   - Each task runs in an isolated Sub-Agent context per the template's v2 architecture
6. **Environment promotion order** must match `08_Infra_DevOps_Dependency_Rules_Template.md`. Emit explicit blockers.
7. **Self-check**:
   - [ ] YAML parses (`python -c "import yaml,sys; yaml.safe_load(open(sys.argv[1]))" <path>`)
   - [ ] Every Task List task appears in the config exactly once
   - [ ] Every gate references a concrete check (not "review")
   - [ ] Dependency graph in YAML is acyclic

## Output

`docs/specs/AUTO_TASK_CONFIG_<issue_number>_<project_name>.yaml`.

## Scope boundary

This command emits the **configuration schema and execution contract**. It does **not** provide the runtime. The user must supply a scheduler, Sub-Agent runtime, state store, and Git integration (see CLAUDE.md "Scope Boundaries").

## Hand-off

> AUTO_TASK_CONFIG emitted. Execution is now driven by your runtime (Claude Code Agent Tool, custom orchestrator, or Sub-Agent system). Status updates must be written back to the Task List per the Status Update Protocol.

Begin by reading the Task List and the template's field reference, then emit the YAML deterministically.
