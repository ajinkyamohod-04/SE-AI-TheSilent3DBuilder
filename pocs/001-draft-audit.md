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

## Housekeeper batch checks and style trial

Use [Solid Edge Housekeeper](https://github.com/rmcanany/SolidEdgeHousekeeper) as an external Windows utility. Keep the installed release and local presets outside this repository. Record the Housekeeper release, Solid Edge build, preset settings, input IDs, and report locations in the case. Close the pilot's MCP-controlled CAD session before starting Housekeeper. Use only unmanaged scratch copies with links resolved to copied models.

1. **Establish a baseline.** Run a checks-only Housekeeper preset on the Draft copies. Select the detached-dimension and missing-link checks if available in the installed release. Run it first in the GUI and compare the findings with the known-good and known-bad fixtures. Use a separate model preset later for failed features and missing assembly links.
2. **Try CLI repeatability.** Save the checked preset locally as `PilotDraftChecks`. Create a text file with an explicit list of full paths to the scratch Drafts. Run the experimental CLI as shown below. Capture its output and any referenced logs. Confirm every expected input was processed. Empty output, an unreadable log, or an unverified batch leaves the corresponding findings unknown.
3. **Cross-check the Draft rule.** Treat batch detachment findings as leads. Use the Dimension Tracker before and after the view update on the same fixture to establish which detachments are new. A batch log alone cannot establish DRAFT-001 unless it gives the required dimension-level evidence and verified coverage.
4. **Preview a style correction.** On a separate copy with a known style deviation, record the expected and observed value before running `Update Drawing Styles from Template`. Select only the intended style option and the approved template revision. Reopen the copy and check the changed style, model links, and affected views before presenting the result for review. Housekeeper documents support for dimension, drawing-view, line, table, and text styles. Fill, hatch, and SmartFrame styles need separate checks.
5. **Decide whether to automate.** Verify that the clean and defective fixtures give expected results across repeated runs. Record coverage and time saved. Build a log adapter only after the log format and per-file outcomes are verified on the selected release.

```powershell
& $HousekeeperCli -P 'PilotDraftChecks' -L $ScratchDraftList
```

Both variables are absolute local paths to the CLI executable and input list. See the [upstream command-line documentation](https://github.com/rmcanany/SolidEdgeHousekeeper#command-line) for the installed release.

**Status**  
Integration documented. Preset names are pilot choices and the Windows run is pending.
