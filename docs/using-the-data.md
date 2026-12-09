---
layout: default
title: Using the data
---

# Using the data

## Download and integrity check

Download the current ZIP from the [GitHub Releases page](https://github.com/theworker02/HartfordGIS/releases/latest). Before extracting or loading it, verify the SHA-256 checksum published in the release notes.

```powershell
Get-FileHash .\hartford-road-infrastructure-2026-12-08.zip -Algorithm SHA256
```

## Recommended workflow

1. Extract the archive without altering its directory structure.
2. Read `outputs/hartford-road-infrastructure/README.md`.
3. Inspect the relevant catalog: municipal, external, Greater Hartford, or Central Connecticut.
4. Load the corresponding GeoJSON into a GIS, database, game engine pipeline, or spatial-analysis tool.
5. Use the companion CSV for tabular inspection only.
6. Preserve original IDs and record your filters, joins, and derivations.

## File conventions

| File type | Intended use |
| --- | --- |
| `.geojson` | Authoritative exported geometry for spatial analysis and rendering |
| `.csv` | Companion attribute table; not a replacement for line/polygon geometry |
| `*_fields.csv` | Field dictionary for source attributes |
| `*_catalog.csv/json` | Dataset-level scope, publisher, endpoint, and retrieval metadata |
| `.md` | Governance, methodology, limitations, and workflow notes |
| `AI_AGENT_DATA_CONTRACT.json` | Required behavioral rules for autonomous or assisted use |

## GIS and 3D use

All exported GeoJSON uses WGS 84 / EPSG:4326. Reproject to an appropriate projected coordinate reference system before distance, area, buffering, or mesh-generation work. For pavement markings, use complete GeoJSON paths; endpoint/bearing values in the placement CSV are summaries.

## Before publishing derived work

Confirm current upstream terms; preserve attribution and provenance; distinguish source observations from derived assumptions; and do not claim survey-grade, real-time, legal, or operational accuracy.
