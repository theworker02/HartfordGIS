---
layout: default
title: Quality & limitations
---

<p class="eyebrow">QUALITY & RESPONSIBLE USE</p>
# What the data can and cannot establish

## Quality controls in the package

- Dataset catalogs and field dictionaries retain publisher, endpoint, retrieval time, and schema context.
- Spatial exports are provided in EPSG:4326 GeoJSON with CSV companions.
- Sensitive-looking operational access fields are excluded from public exports.
- Regional supplements have count and geometry validation records.
- Derived pavement-placement data is labeled as derived and points back to source geometry.

## Limitations that matter

| Topic | Boundary |
| --- | --- |
| Currentness | This is a snapshot; source systems can change without notice. |
| Positional accuracy | No survey-grade accuracy is implied unless the publisher explicitly states it. |
| Completeness | Public release coverage may omit private, internal, historical, or non-digitized records. |
| Operations | Do not infer live signal status, traffic access, maintenance priority, or dispatch condition. |
| Legal authority | Spatial proximity does not establish ownership, right-of-way, jurisdiction, or maintenance responsibility. |
| Engineering | Use current approved plans, survey, and professional review for construction or safety-critical decisions. |

## Quality-aware use

State the source layer, snapshot timing, spatial filter, and uncertainty in every derived result. Treat empty values as unknown. Preserve feature IDs. Never convert a standard drawing or generalized reference into a claim about an as-built local feature.
