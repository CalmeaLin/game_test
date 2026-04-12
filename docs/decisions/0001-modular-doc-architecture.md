# ADR 0001: Modular Documentation Architecture for Scalability

- Status: Accepted
- Date: 2026-04-09
- Owners: Project maintainers

## Context (Problem Considered)

A single growing document eventually hurts:
- Human readability
- Agent retrieval precision
- Update reliability (high chance of stale or duplicated info)

As the project grows, one large file forces both humans and AI agents to scan irrelevant content, reducing speed and increasing mistakes.

## Decision (How We Resolve It)

Adopt a layered, modular documentation architecture optimized for retrieval:
- `docs/index/` for fast navigation and machine index
- `docs/systems/` for subsystem overviews
- `docs/reference/files/` for file-level responsibilities
- `docs/reference/functions/` for atomic function entries
- `docs/decisions/` for architectural problem/solution records
- `docs/workflows/` for maintenance process and guardrails

## Consequences

Positive:
- Faster understanding and better AI context selection
- Lower documentation drift via change-driven updates
- Easier onboarding and feature discovery

Trade-offs:
- Slightly higher overhead to maintain indexes
- Need discipline around templates and naming

## Rules Introduced

1. Use stable IDs in symbol index for systems/files/functions
2. Keep line budgets per document; split when exceeded
3. Prefer linking over duplicating content
4. Add new ADR for material policy/architecture changes

## Rollout Plan

1. Keep legacy root docs as snapshots
2. Move new updates into `docs/` layered structure
3. Gradually split legacy function reference into subsystem files
4. Update agent workflow to generate modular docs going forward
