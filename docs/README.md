# Documentation Architecture

This folder uses a layered structure so docs stay readable for humans and retrievable for AI agents as the project grows.

## Layers

1. `index/` - Fast navigation and machine-friendly lookup
2. `systems/` - Domain overviews (battle, cards, enemies, map, run, etc.)
3. `reference/files/` - File-level responsibilities and API surface
4. `reference/functions/` - Atomic function entries by subsystem
5. `decisions/` - Problem/solution records (ADR style)
6. `workflows/` - How docs are updated and maintained
7. `templates/` - Reusable templates for consistent structure

## Start Here

- Project map: `index/PROJECT_MAP.md`
- Symbol index: `index/SYMBOL_INDEX.md`
- Maintenance process: `workflows/DOC_MAINTENANCE_WORKFLOW.md`
- Decision log index: `decisions/DECISION_LOG_INDEX.md`

## Migration Note

Legacy docs in repository root:
- `PROJECT_ARCHITECTURE.md`
- `FOLDER_FEATURES.md`
- `FUNCTION_REFERENCE.md`

Keep them as snapshots while content is progressively moved into this layered structure.

## Migration Status

As of 2026-04-10, modular docs under `docs/` are the canonical source.
Legacy root-level inventory/reference docs may be removed once team confirms no external links depend on them.
