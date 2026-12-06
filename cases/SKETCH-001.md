# Case SKETCH-001 — Driving dimensions and dependent geometry

- **Product family and environment** — Synthetic training plate. Solid Edge .par and linked .dft. Build and approved Draft template revision are pending.
- **Current workflow** — Manual sketch and linked-view check. Record setup, execution, and review time on the first run.
- **Expected output and owner** — Rebuild each width, retain fixed hole placement from the left-bottom datum, and update the linked Draft. The engineering reviewer is pending.
- **Evidence** — Worked geometric references below. Capture the actual width, hole dimensions, solver status, linked-view state, and Dimension Tracker before and after each Draft update.
- **Applicable rules** — [DRAFT-001](../rules/DRAFT-001.md) for new detached dimensions. Sketch and geometry comparisons are proposed acceptance checks.
- **Smallest useful proof of concept** — Use one native plate and Draft copy. Change one driving variable. The [Draft audit](../pocs/001-draft-audit.md) documents the VarHandler sweep option.

## Test matrix

Use millimetres. Plate height is 60, thickness is 2, and the diameter-6 hole stays centered at (20, 25) from the fixed datum. The rounded-corner exercise runs in a separate copy. Its coordinates refer to the sketch datum.

| ID | Input or change | Expected result | Actual status |
| --- | --- | --- | --- |
| SK-01 | Width 80, 100, and 120 | Rebuild at all three widths. Hole stays fixed. Volumes round to 9,543.451, 11,943.451, and 14,343.451 mm³. Linked Draft width matches each model. | Unknown |
| SK-02 | Add R5 at upper-right corner and repeat the width sweep | At each width W, tangent points are (W−5, 60) and (W, 55). Radius stays 5 mm and both joins remain tangent. | Unknown |
| SK-03 | Offset Ø30 circle by 5 outward, then repeat inward from original | Concentric Ø40 and Ø20 results respectively. Record which side of the source curve was selected. | Unknown |
| SK-04 | Update views for SK-01 after each width edit | Successful update and dimension-level evidence of zero new detachments. | Unknown |
| SK-05 | Remove the model link on a separate Draft copy | DRAFT-001 returns unknown because the update cannot be verified. | Unknown |

## Review

Before execution, record the installed CAD build, template revision, and comparison tolerances. Record actual values with units and evidence references. Mark a check pass or fail only when the observation supports it. Missing observations remain unknown. Keep the existing edge-removal detachment fixture in the Draft audit as the positive control for DRAFT-001.

Reviewer, date, decision, and next action are pending native execution.
