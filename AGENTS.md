# Working instructions

This repository develops the Solid Edge standards and automation workflow through reviewed cases and proofs of concept.

When given a case, record the evidence, relevant CAD version and file types, the expected result, and unresolved questions. Compare with existing rules and propose the smallest useful experiment. Use the formats in `cases/TEMPLATE.md` and `rules/README.md`.

Treat company standards, templates, and design requirements as inputs from the engineering owner. Record inferred patterns as proposed rules. A rule becomes approved only when a reviewer, supporting evidence, and test cases are recorded.

Discuss results as pass, fail, unknown, or not applicable. Keep evidence and suggestions distinct in each finding. Use sanitized examples and keep company files and proprietary reference material out of Git. Run experiments that update CAD files on copies.

Favor vendor documentation and empirical results from the target Solid Edge version when specifying a future adapter. Keep API-specific details out of the rule definitions.
