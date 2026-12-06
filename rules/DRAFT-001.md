# DRAFT-001 — Detached dimensions after drawing-view update

- Revision 1, proposed
- Scope: native Solid Edge Draft files with linked model views
- Owner: to be assigned by engineering
- Source: pilot hypothesis informed by the Siemens Draft annotation tracker API
- Severity: review required

Run the view update on a copy. Record new dimension detachments using a verified dimension-level observation. Aggregate counts that include other annotation types are insufficient to identify detached dimensions on their own.

A verified zero returns pass. One or more verified detachments returns fail. Missing model links or an unavailable observation returns unknown. A Draft without linked model views is not applicable if that can be established.

For a failure, identify the affected sheet, view, and dimensions where available. Suggest checking the model references and reattaching dimensions in the Draft copy. Capture existing detached dimensions separately so this rule does not imply that a passing drawing is ready for release.
