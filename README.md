<p align="center">
  <img src="docs/assets/hartfordgis-mark.svg" width="46" height="46" alt="HartfordGIS original road-grid and river compass mark">
</p>

# Hartford Road Infrastructure Dataset

A public-source infrastructure reference for Hartford, Connecticut, with documented Greater Hartford and Central Connecticut supplements. Built for government analysts, planners, researchers, civic technologists, visualization teams, and AI agents that need traceable spatial context.

> **Status:** Public reference snapshot — not an agency system of record, engineering survey, construction plan set, or real-time operational feed.

> **Source attribution, not affiliation:** HartfordGIS independently compiles public records from the City of Hartford and other agencies. It is not affiliated with, endorsed by, or an official product of the City of Hartford. The HartfordGIS mark is original and is not the City seal.

## Download the complete release

The full dataset is distributed as a versioned GitHub Release because several spatial layers exceed GitHub's 100 MB repository-file limit. The release contains the complete exported data package, source catalogs, field dictionaries, profile reports, governance documentation, and reproducible build scripts.

| Release | Download | SHA-256 |
| --- | --- | --- |
| v2026.12.08 | [hartford-road-infrastructure-2026-12-08.zip](https://github.com/theworker02/HartfordGIS/releases/download/v2026.12.08/hartford-road-infrastructure-2026-12-08.zip) | `15136080059D67C4B9D1FE219F811D703F00B40DA733EBE6880A81B4E43B1E7B` |

Verify the artifact before extracting or loading it:

```powershell
Get-FileHash .\hartford-road-infrastructure-2026-12-08.zip -Algorithm SHA256
```

## Who this is for

| Audience | Appropriate use |
| --- | --- |
| Government and civic teams | Data discovery, planning support, asset-inventory reference, and internal analysis |
| Researchers and journalists | Public-infrastructure context and reproducible spatial analysis |
| Developers and AI agents | Provenance-aware retrieval, GIS ingestion, and grounded spatial reasoning |
| Designers and visualization teams | Reference-driven environments, original-world storytelling, and non-operational 3D scene work |

## Data coverage

The package combines several public-source reference domains.

| Domain | Examples |
| --- | --- |
| Roads and public realm | Road centerlines, curbs, sidewalks, curb cuts, driveways, parking, paths, trails, and rail |
| Accessibility and mobility | Accessible ramps, bicycle routes, bicycle racks, bus routes/stops/shelters, and traffic-calming layers |
| Traffic and safety context | Signals, traffic counts, signs, pavement markings, pavement-marking points, and permit snapshots |
| Civic and physical context | Buildings, landmarks, schools, parks, recreation, public-safety facilities, water bodies, and streams |
| Structures and lifecycle | Planimetric bridges, footbridges, CTDOT AADT/count locations, capital projects, culverts, and FHWA NBI bridges |
| Regional reference | Greater Hartford core plus an 18-municipality Central Connecticut CTDOT road/culvert supplement |
| 3D and AI readiness | Pavement-marking geometry, placement anchors, design-reference sources, source catalogs, and an AI-agent contract |

## Repository layout

```text
HartfordGIS/
├── data/
│   ├── catalog/          Dataset inventories and source endpoints
│   ├── contracts/        Governance and AI-agent rules
│   └── samples/          Small schema/geometry samples for direct browsing
├── docs/                 GitHub Pages documentation site and original HartfordGIS mark
├── scripts/              Reproducible PowerShell extraction and derivation scripts
└── README.md             Project overview and download instructions
```

The full release preserves the richer `outputs/hartford-road-infrastructure/` package layout, including every available GeoJSON/CSV companion, source-field dictionary, and methodology file.

## Quick start

1. Download and verify the release asset.
2. Extract it without changing its directory structure.
3. Read `outputs/hartford-road-infrastructure/README.md`.
4. Inspect the appropriate catalog before selecting a layer:
   - `dataset_catalog.csv` for Hartford municipal layers;
   - `external_dataset_catalog.csv` for Hartford boundary-filtered external context;
   - `greater_hartford_core_catalog.csv` for immediate regional context; or
   - `central_connecticut_game_reference_catalog.csv` for the 18-town study area.
5. Load GeoJSON for spatial analysis or rendering. CSV is a tabular companion and does not preserve complete line or polygon geometry.
6. Keep original IDs, publisher, source endpoint, retrieval date, filter, and transformation details with any derivative output.

## GIS and data conventions

- **Coordinate reference system:** exported GeoJSON uses WGS 84 / EPSG:4326.
- **Spatial calculations:** reproject to a suitable projected CRS before measuring length, area, buffering, or generating meshes.
- **Geometry:** use the GeoJSON counterpart as the geometry authority; use CSV for attributes and inspection.
- **Empty values:** mean the publisher did not supply a value. They do not imply zero, false, absence, or compliance.
- **Joins:** a spatial overlap is analytical only. It does not establish legal, maintenance, ownership, or asset-identity relationships without a documented key or approved reconciliation process.

## 3D and pavement-marking workflows

The release includes City-published marking lines and point locations plus a derived placement table. Use the complete `pavement_markings.geojson` and `pavement_marking_points.geojson` for placement. The companion `pavement_marking_placement.csv` provides anchors, endpoints, summary bearings, source elevation, labels, and per-row placement instructions.

CTDOT and FHWA standards are included as **design-reference overlays** only. They must not be presented as observed Hartford feature measurements. The City’s source does not document a universal feature-level marking width, dash cadence, or the exact convention for its GIS `Angle` field.

## AI-agent use

Autonomous or assisted systems must apply `AI_AGENT_DATA_CONTRACT.json`. At minimum, an agent must:

1. select the smallest authoritative layer that answers the question;
2. perform spatial work with the GeoJSON source;
3. retain source IDs and label all derived identifiers as derived;
4. report dataset ID, publisher, source endpoint, retrieval time, query/filter, and limitations;
5. keep published observations separate from standards-derived defaults; and
6. escalate to the responsible agency where currentness, legal status, safety, or engineering precision is material.

Do not use the package alone for signal control, dispatch, enforcement, utility locating, construction staking, permitting, real-time routing, or safety-critical decisions.

## Governance, quality, and refresh

The package documents source authority, known limitations, field-level redaction, and refresh expectations.

- [Project website](https://theworker02.github.io/HartfordGIS/)
- [Using the data](https://theworker02.github.io/HartfordGIS/using-the-data/)
- [AI-agent guide](https://theworker02.github.io/HartfordGIS/ai-agents/)
- [Governance and provenance](https://theworker02.github.io/HartfordGIS/governance/)
- [Full governance guide in this repository](data/contracts/DATA_GOVERNANCE_AND_INTEROPERABILITY.md)
- [AI-agent contract in this repository](data/contracts/AI_AGENT_DATA_CONTRACT.json)
- [Release notes](https://github.com/theworker02/HartfordGIS/releases/tag/v2026.12.08)

To refresh a snapshot, use the included PowerShell builders, then compare feature counts, field dictionaries, schema changes, geometry validity, and provenance before publishing a superseding release. Never silently substitute a source.

## Licensing and attribution

This is a curated compilation of public-source records, not a single uniformly licensed work. Each dataset preserves its publisher and source endpoint in the relevant catalog. Major source organizations include the City of Hartford, Connecticut Department of Transportation, FHWA, CT Transit, and Connecticut GIS/environmental programs.

Verify current upstream terms before redistribution or commercial use. This repository does not claim agency endorsement, certification, or authority.

## Limitations

- Snapshot contents can become outdated as publishers update their systems.
- Completeness and positional accuracy are limited by each publisher's public release and are not independently certified here.
- Some data domains—such as detailed pavement condition, real-time operations, work orders, and full lane topology—are not publicly available as complete authoritative layers.
- Public infrastructure locations should be used responsibly and must not be used to infer access, control, or maintenance priority.

## Contributing and corrections

Open an issue for a repository packaging, documentation, or derivation problem. For a source-record correction, contact the responsible public agency; this project is a downstream snapshot and cannot replace the publisher's system of record.
