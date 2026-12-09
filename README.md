# Hartford Road Infrastructure Dataset

A public-source infrastructure reference for Hartford, Connecticut, with documented Greater Hartford and Central Connecticut supplements. Built for government analysts, planners, researchers, civic technologists, visualization teams, and AI agents that require traceable spatial context.

> **Status:** Public reference snapshot — not an agency system of record, engineering survey, construction plan set, or real-time operational feed.

## Download the complete release

The full package is distributed as a versioned GitHub Release because several spatial layers exceed GitHub's 100 MB repository-file limit.

| Release | Download | SHA-256 |
| --- | --- | --- |
| v2026.12.08 | [hartford-road-infrastructure-2026-12-08.zip](https://github.com/theworker02/HartfordGIS/releases/download/v2026.12.08/hartford-road-infrastructure-2026-12-08.zip) | `15136080059D67C4B9D1FE219F811D703F00B40DA733EBE6880A81B4E43B1E7B` |

Verify the download before use:

```powershell
Get-FileHash .\hartford-road-infrastructure-2026-12-08.zip -Algorithm SHA256
```

## What is included

- Hartford roads, sidewalks, curbs, ramps, driveways, parking, trails, rail, bridges, water, parks, landmarks, and civic/public-safety facilities
- Traffic and mobility context: signals, counts, signs, bicycle facilities, bus routes/stops/shelters, traffic-calming and permit snapshots
- Condition and lifecycle context: CTDOT AADT/count locations and projects, FHWA NBI bridges, and City permit layers
- Regional reference: Greater Hartford core and an 18-municipality Central Connecticut CTDOT road/culvert supplement
- 3D placement support: published pavement-marking geometry, derived placement anchors, CTDOT/FHWA design-reference standards, and a dedicated handoff
- Governance: source catalogs, field dictionaries, quality profiles, license/attribution notes, and an AI-agent data contract

## Quick start

1. Download and verify the release asset.
2. Read `outputs/hartford-road-infrastructure/README.md`.
3. Use GeoJSON for spatial analysis or rendering; CSV files are companion tables.
4. Read `DATA_GOVERNANCE_AND_INTEROPERABILITY.md` before sharing or operational use.
5. For autonomous systems, enforce `AI_AGENT_DATA_CONTRACT.json`.

## Responsible use

The package is suitable for analysis, planning support, visualization, research, and original-world game or simulation reference. It is **not** sufficient on its own for surveying, permitting, construction staking, utility locating, dispatch, signal control, real-time routing, enforcement, or legal/right-of-way decisions.

Every output should preserve publisher, source endpoint, retrieval time, and any filter or transformation applied. Verify current licensing and current agency data before redistribution or commercial use.

## Documentation

- [Project website](https://theworker02.github.io/HartfordGIS/)
- [Using the data](https://theworker02.github.io/HartfordGIS/using-the-data/)
- [AI-agent guide](https://theworker02.github.io/HartfordGIS/ai-agents/)
- [Governance and provenance](https://theworker02.github.io/HartfordGIS/governance/)
- [Release notes](https://github.com/theworker02/HartfordGIS/releases/tag/v2026.12.08)

## Sources

Source endpoints and publishers are recorded inside each released catalog. Major contributors include the City of Hartford, Connecticut Department of Transportation, FHWA, CT Transit, and Connecticut GIS/Environmental agencies. This repository is a downstream public-source compilation, not an official publication of those agencies.