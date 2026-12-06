# POC 002 — Sheet-metal flat pattern and drawing outputs

## Objective

Check whether a native Solid Edge sheet-metal part produces a traceable set of flat-pattern DXF, linked Draft, and PDF outputs. Review the outputs against a manually verified reference before considering batch automation.

[Avensys SolidEdgeTools](https://github.com/Avensys-srl/SolidEdgeTools) is the workflow reference. Its documented sheet-metal pipeline exports DXF, generates Draft views, and publishes PDF or DWG. Its project targets Solid Edge V20, x86, and .NET Framework 4.6. Reuse of source code and compatibility with the target Solid Edge release are unverified. Use the installed Solid Edge commands to establish the baseline and evaluate Housekeeper or the existing MCP bridge for repeatable steps.

## Fixtures

- Start with a scratch copy of a native .psm bracket with one flange, one round hole, and a verified flat pattern. Record the Solid Edge build, source revision, thickness, approved bend settings, expected flat extents, and Draft template revision.
- Create a second copy with a missing flat pattern. Expect an explicit exception and no DXF delivered under the expected output name. Use a separate output folder for each run so a prior export cannot pass the check.

## Procedure and acceptance

1. Export the verified flat pattern to DXF and generate a linked Draft using the approved template. Publish the Draft to PDF. Record input and output identities and any tool errors. Reopen each output.
2. Verify DXF units and dimensions against the reference, including overall extents and hole diameter and position. Check that the cut contour closes and bend lines follow the convention approved for the shop. Record the measured values and evidence.
3. Verify the Draft references the scratch model, uses the flat view and correct template, and shows required annotations. Check the PDF page size and that the view and title block are legible and unclipped.
4. Repeat with the negative fixture. Record a failed export explicitly and keep any unevaluated output checks unknown. If a tool deliberately creates a flat pattern, run that as a separate operation and verify the new pattern before exporting.
5. Record pass, fail, unknown, or not applicable per check. Run this as a proposed test with engineering review before defining production rules.

Status: Pilot specified. Compatibility and output validation are pending a live Solid Edge run.

## Follow-on fixture — nonuniform hole pattern

[Piotr Andrzejewski's PartHelper](https://github.com/piotr-andrzejewski/Solid-Edge/blob/main/PartHelper.cs) illustrates creating holes at explicit coordinates in a Solid Edge PartDocument. Use that pattern as a test idea for a native .psm fixture after the single-hole case passes. Create three nonuniformly spaced holes on the bracket's flat face using the installed sheet-metal tools. Record their centers and diameters from the flat reference and verify all three in the exported DXF, along with the linked Draft annotations. Applicability of the PartDocument macro to .psm and permission to reuse its source are unverified.
