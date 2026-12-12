# Krack High Efficiency H-Series family study

This is a draft configuration reference for the conventional H-Series. The [machine-readable family tables](family-tables.json) contain 16 cabinet envelope records and detailed mounting spans for the two Medium Outdoor pilot members. These values describe representative submittals. An orderable configuration requires a complete model code and matching engineering data.

## First Family of Parts members

Dimensions are in inches. Mounting spans do not establish the hole-center offsets from the chosen model datum. Verify those offsets from the matching DWG before generating production geometry.

| Member ID | Envelope L × W × H | Mounting spans L × W | Mounting holes | Drawing |
| --- | --- | --- | --- | --- |
| medium-outdoor-standard | 52.0 × 35.0 × 42.0 | 45.8 × 28.2 | 4 × Ø0.500 | PD-000000014 E |
| medium-outdoor-heavy_duty | 50.1 × 35.0 × 49.7 | 40.9 × 31.5 | 4 × Ø0.562 | PD-000000018 E |

[Standard submittal](https://www.krack.com/ns/CAD-Drawings/H-Series/High_Efficiency/PD000000014E.pdf) · [Heavy-Duty submittal](https://www.krack.com/ns/CAD-Drawings/H-Series/High_Efficiency/PD000000018E.pdf)

## Assembly BOM

The [BOM data](bom-template.json) is a reference assembly breakdown. Quantity one means one modeled assembly or component for the stated pilot assumption. It does not establish a factory item number or purchasing quantity. A null means the selected unit or an approved drawing must supply the value.

| ID | Item | Pilot quantity | Selection or evidence |
| --- | --- | ---: | --- |
| 10 | Base assembly | 1 | Select Standard or Heavy-Duty from the cabinet member |
| 20 | Outdoor housing assembly | 1 | Includes the documented hinged front-top, fixed rear-top, and right-end panels. Record part numbers and panel quantities once approved |
| 30 | Condenser assembly | 1 | From the verified catalog row. Treat fans as part of the assembly until the BOM structure is confirmed |
| 40 | Compressor | 1 | Obtain the exact model and mounting geometry from the selected unit |
| 50 | Receiver | 1 for a receiver-equipped pilot | Resolve the option against the selected base and condenser code |
| 60 | Accumulator | Unknown | Shown in the representative drawings. Confirm applicability and item identity |
| 70 | Suction filter | Unknown | Shown in the Standard reference. Verify against the selected unit |
| 80 | Oil separator | Unknown | Shown in the Heavy-Duty reference. Verify against the selected unit |
| 90 | Control panel assembly | 1 | Confirm electrical option and supplier assembly |
| 100 | Suction and liquid connection interfaces | Two interface records | Store port locations and sizes when verified. Exclude these records from physical BOM totals |
| 110 | Internal tubing, fittings, and hardware | Unknown | Requires approved routing, exact interfaces, and assembly details |

## Rules for future implementation

1. Select one cabinet record by size, environment, and base. Keep its drawing revision with the result.
2. Resolve the actual compressor, condenser, receiver, and electrical options from the exact catalog model. A cabinet record alone cannot establish component compatibility. [Model key and ordering tables](https://www.krack.com/ns/Catalog/PL_Krack_Price_List_M001010_EN.pdf#page=64)
3. Use the Medium code-B receiver rows as a narrow reference check. The Standard submittal family uses the vertical receiver option set C, D, E. The Heavy-Duty family uses the horizontal set D, E, F, G. These rows are conditional catalog data and do not select a receiver for either layout fixture by themselves. [Receiver tables](https://www.krack.com/ns/Technical-Documents/HE_HSCU.pdf#page=80)
4. Generate the assembly and drawing from the same member record. Report unknown when datum offsets, actual port coordinates, or required part details are missing. A missing value cannot become a zero.
5. Verify the Standard and Heavy-Duty envelopes and mounting patterns independently. The negative case retains Standard mounting after switching to Heavy-Duty and must fail the mounting comparison.

The family tables are ready as reference inputs. No Solid Edge family, native model, or production BOM has been generated.
