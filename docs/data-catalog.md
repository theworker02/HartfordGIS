---
layout: default
title: Data catalog
---

<p class="eyebrow">DATA DISCOVERY</p>
# Choose the smallest reliable layer

Catalog files inside the release carry the complete source endpoint, publisher, retrieval date, geometry type, and feature count. This page is a decision guide—not a substitute for those catalogs.

| Question | Start with | Scope |
| --- | --- | --- |
| Street alignment or addressing context | `road_centerlines` | Hartford |
| Walkability or public-realm geometry | sidewalks, curbs, ramps, curb cuts, paths | Hartford |
| Mobility facilities | bike routes, transit routes/stops, traffic calming | Hartford |
| Marking or 3D placement reference | pavement markings, marking points, placement companion | Hartford |
| Bridge condition/context | FHWA NBI bridges plus planimetric bridge geometry | Hartford / regional |
| State-road context | CTDOT state routes and local roads | Central Connecticut |
| Counts and traffic context | CTDOT AADT segments and count locations | Hartford / Greater Hartford |
| Civic, parks, water, structures | buildings, landmarks, facilities, recreation, hydrography | Hartford |

## Repository entry points

- [Municipal catalog](https://github.com/theworker02/HartfordGIS/blob/main/data/catalog/dataset_catalog.csv)
- [Central Connecticut catalog](https://github.com/theworker02/HartfordGIS/blob/main/data/catalog/central_connecticut_game_reference_catalog.csv)
- [Representative road geometry sample](https://github.com/theworker02/HartfordGIS/blob/main/data/samples/road_centerlines_sample.geojson)
- [AI-agent contract](https://github.com/theworker02/HartfordGIS/blob/main/data/contracts/AI_AGENT_DATA_CONTRACT.json)

## Selection rule

Prefer current responsible-agency data over downstream or derived layers. Use the smallest spatial scope and most direct source that answers the request. Always state what was selected and why.
