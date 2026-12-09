---
layout: default
title: Methodology
---

<p class="eyebrow">METHOD & REPRODUCIBILITY</p>
# How this reference package is assembled

HartfordGIS is a downstream public-source compilation. It does not replace the authoritative systems operated by the City of Hartford, CTDOT, FHWA, CT Transit, or Connecticut GIS/environmental programs.

## Assembly model

1. **Discover** — identify public GIS services, data portals, standard drawings, and maintained agency records.
2. **Extract** — export source features with documented endpoint, publisher, retrieval time, and spatial reference.
3. **Safeguard** — exclude apparent credential, token, access, and IP-address fields from the public package.
4. **Profile** — record feature counts, geometry type, field dictionaries, and attribute completeness.
5. **Derive carefully** — create companion products only where the transformation can be described and source identity preserved.
6. **Publish** — preserve a versioned release, checksum, governance guide, and machine-readable agent contract.

## Primary and supplemental layers

Hartford municipal layers retain City provenance. External records are maintained separately rather than silently merged. Greater Hartford and Central Connecticut layers use explicit study-area catalogs and do not redefine official metropolitan boundaries.

## Derivatives

The pavement-marking placement table is a convenience derivative. It preserves the source feature identifier and explains that complete GeoJSON geometry remains authoritative for line placement. CTDOT/FHWA standard dimensions are tagged as design references, never as observed City measurements.

## Refresh protocol

A refresh must preserve existing provenance, record new retrieval times, compare schema/count/geometry changes, and release a visible change note. Source substitutions require explicit documentation.
