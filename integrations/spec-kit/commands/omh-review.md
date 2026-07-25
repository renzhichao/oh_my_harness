---
description: "OMH cross-context review gate. Use after /omh-requirements or /omh-fip to run the mandatory technical/security/operational/business review before advancing the pipeline. This is the quality gate spec-kit does not natively enforce."
argument-hint: "[document_type] [document_path]"
---

# OMH Review Gate — Cross-Context Review

You are conducting the **oh_my_harness cross-context review** — the mandatory gate between Requirements → FIP and between FIP → Task List. This gate is **om_my_harness-specific**: spec-kit has no equivalent, and it is what makes the output defensible in audit/compliance contexts (financial industry provenance).

## Inputs

Parse `$ARGUMENTS`:
- `<document_type>` — `REQ` or `FIP`
- `<document_path>` — path to the spec doc, e.g. `docs/specs/REQ_1880_alb_fargate.md`

## Review Framework — apply all four contexts

### 1. Technical Review
- Architecture is sound and feasible
- Technology choices are justified (not "latest")
- NFRs (SLA, throughput, RPO/RTO) are realistic and backed by numbers
- Performance budget exists

### 2. Security Review
- Security designed in, not bolted on
- Encryption (at-rest / in-transit), authn/authz, secrets handling specified
- Compliance requirements identified (PCI-DSS / 等 保 / GDPR as applicable)
- Threat model references `06_Failure_Patterns_Template.md` where relevant

### 3. Operational Review
- Deployability across dev/staging/prod per `08_Infra_DevOps_Dependency_Rules_Template.md`
- Monitoring, alerting, observability defined
- Rollback / drift-back procedure exists
- Runbook references

### 4. Business Review
- Aligns with the GAP Analysis investment justification
- Cost ceiling stated; timeline acceptable
- Risk register severity-rated (`🔴🟡🟢`)

## Process

1. Read the target document fully.
2. Apply each context's checklist; record findings with severity.
3. Verify cross-document traceability: every FR still maps to a GAP; every design decision maps to an FR.
4. Produce the review report (see Output).
5. Update the document's `Status` field based on the recommendation.

## Output

Write `docs/specs/REVIEW_<document_type>_<issue_or_project>.md`:

```markdown
# Review Report: <document_type> — <document_path>
- Overall: [APPROVED | APPROVED_WITH_CHANGES | NEEDS_REVISION | REJECTED]
- Date / Reviewers: ...
## Findings by Context
### Technical — [finding] — [severity] — [action]
### Security — ...
### Operational — ...
### Business — ...
## Action Items — [owner] — [due]
## Recommendation — [one-paragraph justification]
```

Update the reviewed document's `Status` to match the recommendation.

## Hand-off

- `APPROVED` → next stage (`/omh-fip` after REQ; `/omh-task-list` after FIP).
- `APPROVED_WITH_CHANGES` → next stage allowed, action items tracked.
- `NEEDS_REVISION` / `REJECTED` → revise then re-run `/omh-review`.

Begin by reading the document, then evaluate each context in order. Do not rubber-stamp: if a context has no evidence, mark it `NEEDS_REVISION`.
