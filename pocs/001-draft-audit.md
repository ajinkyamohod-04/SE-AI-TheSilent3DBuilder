# POC 001 — Draft audit

**Question**  
Can we reliably identify drawing problems and template deviations in one product family, with enough evidence for an engineer to review each finding?

**Inputs**  
Choose one approved Draft template revision and a small set of sanitized Draft and linked model copies. Include a conforming drawing, a known detachment case, and a case with unavailable model evidence. Add a confirmed style deviation for comparison.

**Procedure**  
Record the Solid Edge version and file references. Inspect styles against the approved template, recording observed and expected values. Update views on the copies and evaluate DRAFT-001. Try a Housekeeper preset for the observations it supports and compare the output with manual review. Record gaps for a future COM adapter.

**Acceptance**  
Each fixture produces its expected outcome, including unknown when evidence is unavailable. An engineer can reproduce each finding from its evidence. Original files remain unchanged. Record review minutes and the observations that still require manual work.

**Result**  
Pending real cases and a Solid Edge test workstation. Capture fixture IDs, expected and actual outcomes, exceptions, and the decision to automate or revise each check.

## Windows adapter evaluation

Use [Tyler Wagler's SolidEdge-MCP](https://github.com/tylerwagler/SolidEdge-MCP) as the first candidate. Its MIT-licensed Python bridge uses Windows COM, and the [published Solid Edge 2026 sweep](https://github.com/tylerwagler/SolidEdge-MCP/blob/master/reference/LIVE_SWEEP.md) exercises sheet dimension queries, drawing view operations, and PDF export. The sweep does not demonstrate which dimensions detached after an update. Record the exact bridge commit and Solid Edge build used for the pilot.

1. Copy the Draft and linked model into a scratch workspace. Confirm the Draft resolves the copied model and capture a baseline in Solid Edge's Dimension Tracker.
2. Use one control with no detachments and one known case where a model change removes a dimension's referenced edge. Update the view on each Draft copy. Record the sheet, tracker entry, and reason in the UI as the expected evidence.
3. Compare the bridge output against the UI. If the upstream tools cannot return the evidence, test one narrow collector using the [Siemens Draft Dimension Tracker API](https://support.industrysoftware.automation.siemens.com/trainings/se/107/api/SolidEdgeDraft~DraftDocument_members.html). Evaluate DimensionTrackerEntry and the dimension-specific statistics on the installed release. Keep the collector separate from DRAFT-001.
4. Verify that missing links, unavailable tracker data, or a failed update yield unknown. A verified zero requires a successful capture covering the updated views. Exclude pre-existing tracker entries from the new detachment count.
5. Report style observations independently against the engineering-approved template. Leave unsupported style values unknown and record the manual comparison time.

Reuse the bridge as-is if it provides sufficient repeatable evidence. Add the narrow collector only if the gap is reproduced. The local review established candidate coverage from upstream documentation. Runtime results are pending.
