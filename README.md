# Solid Edge standards and automation

The goal is to turn real Solid Edge drawing and model cases into reviewed standards, actionable recommendations, and small proofs of concept. The repository is the working record for what we learn as we use it.

## Working loop

1. Capture a case using [the intake template](cases/TEMPLATE.md). Include the current workflow, expected result, and a sanitized example or approved reference.
2. Compare the case with existing rules. Record what the evidence supports and which decisions need an engineering owner.
3. Use [the rule engine specification](rules/README.md) to produce findings and suggest changes. Record recurring patterns as proposed rules.
4. Test the smallest useful change on copies. Log the expected result, observed result, and manual effort.
5. Review the evidence. Approve, revise, or retire the rule and link the decision to the case.

## First proof of concept

Audit existing Solid Edge Drafts for detached dimensions after a view update and report drawing-style deviations against an approved reference. See [Draft audit](pocs/001-draft-audit.md).

## How this grows

| Stage | What to add | Evidence for moving forward |
|---|---|---|
| Intake | Case records, proposed rules, and manual reports | Reviewers can trace findings to evidence and explain exceptions |
| Repeatable checks | A Windows/Solid Edge adapter and deterministic rules for supported observations | Repeated runs agree with reviewed results and explicitly report missing evidence |
| Suggested fixes | Preview proposed changes on copies and compare outputs | The owner accepts the before-and-after results and measures cleanup effort |
| Product families | Shared rules plus family-specific profiles and approved templates | Boundary cases pass and existing families retain their expected results |
| Batch operation | Versioned inputs, repeatable jobs, and reports linked to rule and adapter versions | A failed job can be retried and operators can trace every result |

Track cases reviewed, recurring findings, review time, cleanup time, and false findings. Use the actual case history to decide which checks or fixes are worth implementing.
