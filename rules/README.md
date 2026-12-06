# Rule engine specification

The first version is a manual evaluation workflow with versioned rule records. A future runner can consume the same records using observations collected by a Solid Edge adapter.

## Rule record

Each rule needs a stable ID and revision, title, status (proposed, approved, or retired), scope, owner, source, required observations, deterministic condition, severity, recommendation, and acceptance examples. Record exceptions with scope, rationale, reviewer, and expiry or review date.

## Evaluation

1. Select the rule revision and determine applicability from its file type, family, and template scope.
2. Return `not applicable` for out-of-scope cases. Return `unknown` if applicability or required observations cannot be established.
3. Evaluate the condition using the captured evidence. Return `pass` or `fail`. Record applicable approved exceptions alongside the finding.
4. Report rule ID and revision, input identity, outcome, observed and expected values, evidence reference, and suggested action. Preserve the observed failure when an exception is accepted.
5. Keep findings from proposed rules advisory. Log reviewer decisions and use recurring findings to propose revisions or candidate checks.

AI can help extract observations from supplied evidence, map cases to candidate rules, and draft options. The rule's recorded condition determines the outcome. Engineers approve rule changes and corrections to CAD files.
