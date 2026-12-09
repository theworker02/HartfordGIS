---
layout: default
title: AI-agent guide
---

# AI-agent guide

## Required behavior

An AI agent must read `AI_AGENT_DATA_CONTRACT.json` before responding to requests that use the release. The contract requires the agent to:

- use GeoJSON for spatial operations;
- return the dataset ID, publisher, source endpoint, retrieval time, filters, and limitations;
- preserve source identifiers;
- keep standards-derived defaults separate from observed/published attributes;
- treat empty source values as unknown, not zero or false; and
- escalate when currentness, legal status, safety, or engineering precision matters.

## Recommended retrieval sequence

1. Identify the requested geography and purpose.
2. Select the smallest authoritative layer from a relevant catalog.
3. Apply a documented spatial or attribute filter.
4. Avoid treating proximity as an identity, ownership, legal, or maintenance join.
5. Return a concise result plus provenance and limitations.

## Explicitly unsupported uses

Do not use this release alone for traffic-signal control, dispatch, utility location, construction staking, permitting, enforcement, real-time routing, or safety-critical decisions. Do not infer sensitive operational information from asset locations or public inventories.

## 3D and simulation workflows

The package supports reference-driven work, not exact replication. Use published geometry for placement; label any standard-based dimension as a design reference; and avoid portraying private property or public infrastructure as an exact operational simulation.
