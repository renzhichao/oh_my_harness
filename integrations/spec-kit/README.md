# oh_my_harness × spec-kit Integration Pack (Plan A)

> A **content pack** that extends GitHub [spec-kit](https://github.com/github/spec-kit) with infrastructure / platform engineering rigour — without modifying spec-kit itself.

**Plan A** of the integration strategy: the lightest-weight binding. spec-kit stays the team's standard L2 workflow engine; oh_my_harness ships as an L1 domain content pack (templates + slash commands) that slots alongside it.

---

## 1. What this pack is — and isn't

| | Is | Isn't |
|---|---|---|
| **Layer** | L1 content (templates + commands) | A runtime, scheduler, or spec-kit fork |
| **Modifies spec-kit?** | No | Does not patch spec-kit source |
| **Domain** | Infra / platform (AWS, Terraform, ALB/Fargate, RDS) | General product / web app features |
| **Replaces spec-kit commands?** | No — coexists | `/speckit-*` keep working; `/omh-*` add infra stages |
| **License** | Proprietary (this pack) consuming MIT (spec-kit) | Not re-distributable |

spec-kit produces generic `spec.md / plan.md / tasks.md`. oh_my_harness produces infra-specialised `GAP / REQ / FIP / TASK_LIST / AUTO_TASK_CONFIG / BAR` documents with cross-references (Naming Rules, Failure Patterns, Infra Dependencies) that spec-kit does not natively carry.

---

## 2. Pipeline at a glance

```
spec-kit                          oh_my_harness (this pack)
─────────                         ──────────────────────────
/speckit-spec  ─┐                 /omh-gap  ───────────► docs/specs/GAP_*.md
                │  (interop)              │
                ▼                         ▼
spec.md  ────────────────────►   /omh-requirements ──► docs/specs/REQ_*.md
                                          │
                                          ▼
                                 /omh-review (gate) ──► docs/specs/REVIEW_*.md
                                          │
/speckit-plan  ─┐                         ▼
                │  (interop)      /omh-fip ───────────► docs/specs/FIP_*.md
                ▼                         │
plan.md ────────────────────────► /omh-review (gate)
                                          │
                                          ▼
                                 /omh-task-list ─────► docs/specs/TASK_LIST_*.md
                                          │
/speckit-tasks ─┐                         ▼
                │  (source of truth) /omh-auto-task-config ──► AUTO_TASK_CONFIG_*.yaml
                ▼
tasks.md ─────────────────────── (fed by OMH Task List)

Cross-cutting, applied at every stage:
   05 Naming Rules · 06 Failure Patterns · 08 Infra Dependencies
Bug sidetrack (independent of pipeline):
   /omh-bug ─────────────────────► docs/specs/BAR_*.md
```

The mandatory **review gates** (`/omh-review`) between REQ→FIP and FIP→Task are the OMH-specific quality layer that spec-kit does not enforce — and what makes the output defensible in audit / compliance contexts.

---

## 3. Install

```bash
# From the oh_my_harness repo, into your spec-kit project at <target>
./integrations/spec-kit/install.sh /path/to/your/project

# Or, if you are already inside the target project
/path/to/oh_my_harness/integrations/spec-kit/install.sh .
```

This drops:
- `.claude/commands/omh-*.md` — 7 slash commands
- `.specify/templates-omh/01..09_*.md` — the 9 templates (+ `cn/` subset if present)

spec-kit's own commands (`.claude/commands/speckit-*.md`) are untouched.

**Prerequisite**: spec-kit already initialised (`specify init --integration claude` or similar). If you have not run spec-kit yet, that's fine — the OMH pipeline works standalone too; spec-kit simply becomes optional interop.

---

## 4. Command reference

| Command | Stage | Template | Produces |
|---|---|---|---|
| `/omh-gap <issue> <project>` | 1 | 01 | `GAP_<project>.md` |
| `/omh-requirements <issue> <project>` | 2 | 02 | `REQ_<issue>_<project>.md` |
| `/omh-review <REQ\|FIP> <path>` | gate | — | `REVIEW_*.md` |
| `/omh-fip <issue> <project>` | 3 | 03 | `FIP_<project>.md` |
| `/omh-task-list <issue> <project>` | 4 | 04 | `TASK_LIST_<issue>_<project>.md` |
| `/omh-auto-task-config <issue> <project>` | 5 | 07 | `AUTO_TASK_CONFIG_<issue>_<project>.yaml` |
| `/omh-bug <issue> <title>` | side | 09 | `BAR_<issue>_<title>.md` |

Supporting templates 05 / 06 / 08 are **referenced** by the stage commands; they have no dedicated slash command because they are cross-cutting constraints, not workflow stages.

---

## 5. spec-kit interop: the FR-ID mapping

When spec-kit's `/speckit-spec` runs first, it produces auto-numbered features (`1, 2, 3, …`). oh_my_harness uses hierarchical `FR-X.Y.Z`. **The major number `X` equals the spec-kit feature number**, so the two ID spaces are bidirectionally traceable.

```
spec-kit feature #3  ⟷  FR-3.Y.Z
```

Full convention + worked ALB/Fargate example: [`mapping/fr-id-mapping.md`](mapping/fr-id-mapping.md).

---

## 6. How the four-document pipeline maps to spec-kit

| oh_my_harness stage | spec-kit equivalent | Relationship |
|---|---|---|
| 01 GAP Analysis | (none) | **OMH adds** current-state baseline; spec-kit starts at the spec |
| 02 Requirements | `spec.md` (`/speckit-spec`) | OMH is a superset (FR/NFR/infra/integration/deployment/testing categories) |
| 03 FIP | `plan.md` (`/speckit-plan`) | OMH is a superset (Mermaid, security/perf design, risk register, rollout) |
| 04 Task List | `tasks.md` (`/speckit-tasks`) | OMH is stricter (granularity thresholds: 500 LOC / 4h / HIGH) |
| 07 AUTO_TASK_CONFIG | (deferred to external runtime) | **OMH adds** the execution contract schema |
| 09 Bug Analysis Report | (none) | **OMH adds** systematic root-cause + multi-option fix |
| Cross-context review gate | (none) | **OMH adds** the audit-defensible quality gate |

Items marked **OMH adds** are the differentiators — the reason to layer this pack on top of spec-kit rather than use spec-kit alone for infra work.

> **One-page overview**: [`plan-a-overview.html`](plan-a-overview.html) — open in a browser or print to PDF as a handout.

---

## 7. Coexistence rules

1. **Do not rename or delete `speckit-*.md`**. OMH commands sit beside them.
2. **One source of truth per artifact type**. If both `/speckit-plan` and `/omh-fip` produce design docs for the same issue, treat `FIP_*.md` as the canonical design (it is the superset) and have `plan.md` reference it.
3. **Task List feeds spec-kit tasks**. Run `/omh-task-list` first; its output can seed `/speckit-tasks` so the spec-kit task ledger stays consistent with the granularity-enforced OMH list.
4. **Review gates are mandatory in regulated contexts**. For infra changes touching prod, do not skip `/omh-review` even if spec-kit's flow would advance directly.

---

## 8. What Plan B will add (forward reference)

This pack (Plan A) is intentionally passive: templates + commands, no validation logic. **Plan B** will add an active `.specify/extensions/omh-infra/` extension that:

- Auto-validates cross-references (GAP → FR → FIP → Task — no orphans)
- Generates the FR-ID mapping from `spec.md` automatically
- Emits `AUTO_TASK_CONFIG` YAML deterministically from the Task List
- Enforces the granularity thresholds and gate-pass status as CI checks

Plan A is the content layer; Plan B is the enforcement layer. They compose.

---

## 9. License

This pack is **Proprietary — personal non-commercial learning use only**. Copyright (c) 2026 Ren Zhichao. It consumes spec-kit (MIT) but does not modify or re-license it.
