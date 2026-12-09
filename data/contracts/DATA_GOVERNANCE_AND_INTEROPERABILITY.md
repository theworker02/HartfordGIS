# Data governance and interoperability guide

## Purpose and status

This package is a public-source infrastructure reference snapshot for planning, analysis, visualization, emergency-preparedness research, and original-world simulation. It is **not** an official record of legal right-of-way, construction plans, utility locations, maintenance status, traffic control, or emergency operations. It does not replace agency review, field verification, engineering survey, or a jurisdiction's authoritative enterprise GIS.

## Scope

| Product area | Geographic scope | Primary authority | Package index |
| --- | --- | --- | --- |
| Hartford municipal layers | City of Hartford | City of Hartford GIS / Public Works | `dataset_catalog.csv` and `manifest.json` |
| Hartford condition and lifecycle context | Hartford boundary | CTDOT, FHWA, City of Hartford | `external_dataset_catalog.csv` and `condition_and_lifecycle_coverage.md` |
| Greater Hartford core | Hartford, East Hartford, West Hartford, Wethersfield, Windsor, Bloomfield | Connecticut, CTDOT, FHWA | `greater_hartford_core_catalog.csv` |
| Central Connecticut reference | Documented 18-municipality study area | Connecticut GIS Office and CTDOT | `central_connecticut_game_reference_catalog.csv` |

The Central Connecticut study area is analytical only; it is not an official metropolitan-boundary definition.

## Data authority and precedence

Use the publisher and source endpoint in the relevant catalog as the provenance record. When layers conflict, apply this order unless the responsible agency instructs otherwise:

1. a current agency-provided engineering, operations, or survey record;
2. the responsible jurisdiction's current GIS layer;
3. the state or federal source retained in this package; then
4. derived fields and visualization aids in this package.

Do not treat a spatial overlap as a legal, maintenance, ownership, or asset-identity join. Use documented IDs or an approved spatial/attribute reconciliation process.

## Spatial and temporal conventions

- Exported GeoJSON uses WGS 84 / EPSG:4326.
- CSV files are tabular companions. They do not preserve complete line or polygon geometry; use the corresponding GeoJSON for spatial work.
- The source retrieval date is stored in each catalog and in `manifest.json`. Feature dates may be blank, source-authored, or from a different operational lifecycle.
- Coordinates support reference and analysis. Where the publisher has not supplied a positional-accuracy statement, no survey-grade accuracy is implied.
- Empty values mean “not supplied by the publisher,” not zero, false, absent, or compliant.

## Data quality controls applied

The build process creates field dictionaries, catalogs, GeoJSON/CSV companions, and profile files. It excludes fields matching IP-address, credential, password, secret, token, and similar patterns from the public export. Geometry and record-count checks have been performed for the regional supplements and pavement-placement derivative. These controls do not certify source completeness or currentness.

## Use controls

| Use | Status | Required handling |
| --- | --- | --- |
| Planning, research, visualization, original-world game reference | Supported | Preserve source attribution, scope, and limitations. |
| AI retrieval, summarization, spatial analysis | Supported | Use the machine contract and return provenance with results. |
| Engineering, permitting, construction staking, utility locate | Not authorized by this package alone | Obtain current agency records and professional verification. |
| Real-time routing, signal control, dispatch, enforcement | Not supported | Do not infer live operations from snapshot data. |
| Redistribution or commercial reuse | Verify first | Confirm current publisher terms for each source layer. |

## Refresh and change management

1. Refresh from the documented source script or endpoint.
2. Preserve prior snapshot files and record the retrieval time.
3. Compare feature counts, field dictionaries, schema changes, and geometry validity before release.
4. Update catalogs, the AI contract, and data-quality documentation together.
5. Publish a change note that distinguishes source updates from derived-data changes.

No silent source substitution is permitted. A refreshed layer must retain its publisher, endpoint, retrieval time, and transformation description.

## Incident and correction protocol

If a material issue is found, mark the affected derivative or layer as superseded, describe the impact and correction, regenerate it from the cited source, and retain the original provenance. Contact the responsible publisher for authoritative corrections; this package is a downstream snapshot, not the source system of record.

