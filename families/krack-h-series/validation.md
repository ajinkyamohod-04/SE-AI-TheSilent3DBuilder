# H-Series pilot validation

Run on scratch files. The approved family record supplies expected values. Tools supply observations. Record each check with the member ID, drawing revision, CAD or tool version, observed value, expected value, outcome, and evidence location.

| Layer | Tool and check | Pilot status |
| --- | --- | --- |
| Exchange geometry | FreeCAD STEP readback checks valid solids, envelope dimensions and, where specified, mounting hole count, spans and diameters. Run the existing generator with `--verify-only` to check a folder of STEP files independently of generation. | Implemented |
| Native model and assembly | [SolidEdge-MCP](https://github.com/tylerwagler/SolidEdge-MCP) is the Windows adapter candidate for geometry and variable readback. Inspect the saved part or assembly after rebuild and compare its observed dimensions and mounting pattern to the selected family member. | Windows test pending |
| Native Draft and model audit | Use a checks-only [Housekeeper](https://github.com/rmcanany/SolidEdgeHousekeeper) preset for failed features, missing links and detached dimensions. Use Dimension Tracker evidence for [DRAFT-001](../../rules/DRAFT-001.md). | Windows test pending |
| STEP format and metadata | [NIST STEP File Analyzer](https://github.com/usnistgov/SFA) is an optional second check for STEP syntax, validation properties and PMI when present. | Candidate |
| DXF structure | [ezdxf](https://github.com/mozman/ezdxf) is a candidate for DXF structure and entity checks. Use a separate check for DWG in Solid Edge and reopen the PDF for a page and clipping review. | Candidate |

For the first negative control, keep the Heavy-Duty cabinet envelope and replace its mounting pattern with the Standard pattern. The STEP validator must reject it against the original family table. Use the same control later on the native Solid Edge master. Genuine hole datum offsets and product-specific clearances remain unknown until verified against approved data.
