# FR-ID ↔ spec-kit Feature Mapping Convention

> The single source of truth for keeping oh_my_harness `FR-X.Y.Z` IDs aligned with spec-kit's auto-numbered features, so traceability is bidirectional across both tools.

## Why this matters

- **spec-kit** (`/speckit-spec`) auto-numbers features `1, 2, 3, …` in `spec.md`.
- **oh_my_harness** (`/omh-requirements`) uses hierarchical `FR-X.Y.Z` IDs (functional / infra / integration requirements).
- Without a convention, the same requirement has two unrelated IDs and audit traceability breaks.

## Convention

**The FR major number `<X>` MUST equal the spec-kit feature number.**

```
spec-kit feature #3  ⟷  FR-3.Y.Z
```

- `X` = spec-kit feature number (the requirement area)
- `Y` = sub-area within that feature (infra / security / data / api / …)
- `Z` = sequential within the sub-area

This makes `FR-3.2.1` unambiguously trace back to spec-kit feature `3`, sub-area `2`, item `1`.

## Worked example (ALB + Fargate, Issue #1880)

Assume `/speckit-spec` produced these features in `spec.md`:

| spec-kit feature | Title |
|---|---|
| 1 | VPC and networking foundation |
| 2 | ALB and target groups |
| 3 | Fargate service for Java container |
| 4 | CI/CD pipeline |

The OMH Requirements doc then numbers:

```
FR-1.1.1  VPC with /16 across 3 AZs                       (infra)
FR-1.2.1  NAT gateways for outbound egress                (infra)
FR-2.1.1  ALB listener on 443 with TLS                    (infra/security)
FR-2.1.2  Target group health check on /actuator/health   (infra)
FR-3.1.1  Fargate task with 1 vCPU / 2 GB                 (infra)
FR-3.2.1  ECR image tag pinned by digest                  (security)
FR-4.1.1  Pipeline: build → scan → push → deploy          (deployment)
```

Each FR row in `REQ_1880_alb_fargate_java_service.md` carries an extra column `spec-kit feature` for the cross-link:

```markdown
| FR ID      | Statement                       | Acceptance            | Sev | spec-kit feature |
|------------|---------------------------------|-----------------------|-----|------------------|
| FR-3.1.1   | Fargate task 1 vCPU / 2 GB      | CPU<80% at 100 RPS    | 🟡  | 3                |
```

## GAP → FR → spec-kit traceability chain

```
GAP-1880-3 (no container orchestration)
   └─► FR-3.1.1, FR-3.1.2          (in REQ doc)
          └─► spec-kit feature #3   (in spec.md)
                 └─► §3.1 of FIP    (architecture decision)
                        └─► Task T-3.1 in Task List
```

Every artifact in the chain must resolve to the previous one by ID. The cross-context review gate (`/omh-review`) verifies these links and fails the review on any orphan ID.

## Edge cases

- **spec-kit not used**: `<X>` falls back to the GAP group number from `GAP-<issue>-<X>`. The chain still holds.
- **One spec-kit feature splits into multiple FR areas**: keep `<X>` constant, vary `<Y>`. Feature 3 → FR-3.1.*, FR-3.2.*, FR-3.3.*.
- **FR with no spec-kit feature** (pure infra ops, e.g. naming rollout): assign `<X>` = `0` (e.g. `FR-0.1.1`) and note "no spec-kit feature" in the traceability column.

## Verification

Run this check before the review gate:

```bash
# Every FR major number must correspond to either a spec-kit feature or a GAP group.
grep -oE 'FR-[0-9]+\.' docs/specs/REQ_*.md | sort -u
```

Each `FR-<X>.` must have a matching feature in `spec.md` or a `GAP-*-<X>` in `GAP_*.md`.
