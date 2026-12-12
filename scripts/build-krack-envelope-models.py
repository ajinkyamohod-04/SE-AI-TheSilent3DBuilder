"""Build reference envelopes using a Python runtime that provides FreeCAD and Part."""

import argparse
import json
import math
from pathlib import Path

import FreeCAD as App
import Part

MM_PER_INCH = 25.4
BASE_HEIGHT_IN = 2.0
BODY_INSET_IN = 1.0
DIMENSION_TOLERANCE_MM = 1e-5


def assert_envelope(shape, expected):
    if not shape.isValid() or len(shape.Solids) != 2:
        raise ValueError("Expected a valid base and cabinet envelope.")
    box = shape.BoundBox
    actual = [box.XLength, box.YLength, box.ZLength]
    if not all(
        math.isclose(value, target, abs_tol=DIMENSION_TOLERANCE_MM)
        for value, target in zip(actual, expected)
    ):
        raise ValueError(f"Envelope mismatch: {actual} != {expected}")
    return actual


def build_member(member, output):
    length, width, height = (
        member["overall"][key] * MM_PER_INCH for key in ("length", "width", "height")
    )
    base_height = BASE_HEIGHT_IN * MM_PER_INCH
    inset = BODY_INSET_IN * MM_PER_INCH
    base = Part.makeBox(length, width, base_height)
    pattern = member["mounting"]
    if pattern:
        span_x = pattern["span_length"] * MM_PER_INCH
        span_y = pattern["span_width"] * MM_PER_INCH
        radius = pattern["hole_diameter"] * MM_PER_INCH / 2
        if pattern["hole_count"] != 4:
            raise ValueError("Expected a four-hole rectangular pattern.")
        for dx in (-span_x / 2, span_x / 2):
            for dy in (-span_y / 2, span_y / 2):
                origin = App.Vector(length / 2 + dx, width / 2 + dy, -1)
                base = base.cut(Part.makeCylinder(radius, base_height + 2, origin))

    body = Part.makeBox(
        length - 2 * inset, width - 2 * inset, height - base_height,
        App.Vector(inset, inset, base_height),
    )
    envelope = Part.makeCompound([base, body])
    expected = [length, width, height]
    assert_envelope(envelope, expected)

    name = member["id"]
    step_path = output / f"{name}.step"
    envelope.exportStep(str(step_path))
    return verify_member(member, step_path)


def verify_member(member, step_path):
    expected = [member["overall"][key] * MM_PER_INCH for key in ("length", "width", "height")]
    name = member["id"]
    pattern = member["mounting"]
    imported = Part.read(str(step_path))
    actual = assert_envelope(imported, expected)
    cylinders = [
        face.Surface for face in imported.Faces
        if isinstance(face.Surface, Part.Cylinder)
    ]
    expected_count = pattern["hole_count"] if pattern else 0
    if len(cylinders) != expected_count:
        raise ValueError(f"{name}: expected {expected_count} hole surfaces")
    if pattern:
        span_x = pattern["span_length"] * MM_PER_INCH
        span_y = pattern["span_width"] * MM_PER_INCH
        radius = pattern["hole_diameter"] * MM_PER_INCH / 2
        x = sorted({round(surface.Center.x, 6) for surface in cylinders})
        y = sorted({round(surface.Center.y, 6) for surface in cylinders})
        if not (
            len(x) == len(y) == 2
            and math.isclose(x[1] - x[0], span_x, abs_tol=DIMENSION_TOLERANCE_MM)
            and math.isclose(y[1] - y[0], span_y, abs_tol=DIMENSION_TOLERANCE_MM)
            and all(math.isclose(surface.Radius, radius, abs_tol=DIMENSION_TOLERANCE_MM)
                    for surface in cylinders)
        ):
            raise ValueError(f"{name}: the exported mounting pattern differs from its source")

    return actual, expected_count


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("family", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--verify-only", action="store_true", help="Check existing STEP files without writing to them.")
    args = parser.parse_args()
    output = args.output
    data = json.loads(args.family.read_text())
    if data["units"] != "in":
        raise ValueError("Expected published dimensions in inches.")
    if not args.verify_only:
        output.mkdir()
    report = [
        "# Krack Medium H-Series envelope verification",
        "",
        "Results from reopening the generated STEP solids in FreeCAD.",
        "The base height and cabinet inset are illustrative. Outdoor mounting holes",
        "are centered around the envelope midpoint for this study. Their actual datum",
        "offsets remain unverified. Indoor mounting is omitted because detailed",
        "mounting records are missing from the current family data.",
        "",
        "| Model | Reopened envelope L × W × H (mm) | Mounting check |",
        "| --- | --- | --- |",
    ]
    for member in data["cabinet_members"]:
        if member["size"] != "medium":
            continue
        if args.verify_only:
            actual, count = verify_member(member, output / f"{member['id']}.step")
        else:
            actual, count = build_member(member, output)
        dimensions = " × ".join(f"{value:.2f}" for value in actual)
        mounting = f"{count} holes, spans and diameters verified" if count else "Unknown, not modeled"
        report.append(f"| {member['id']} | {dimensions} | {mounting} |")
    if args.verify_only:
        print("\n".join(report))
    else:
        (output / "verification.md").write_text("\n".join(report) + "\n")


if __name__ == "__main__":
    main()
