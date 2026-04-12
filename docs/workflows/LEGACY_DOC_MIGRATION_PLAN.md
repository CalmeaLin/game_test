# Legacy Document Migration Plan

## Goal

Move from root-level monolithic docs to layered docs in `docs/` without losing historical context.

## Current Legacy Files

- `PROJECT_ARCHITECTURE.md`
- `FOLDER_FEATURES.md`
- `FUNCTION_REFERENCE.md`

## Migration Strategy

1. Keep legacy files as snapshots (read-only reference)
2. Write all new updates in `docs/` structure
3. Split `FUNCTION_REFERENCE.md` into subsystem files under `docs/reference/functions/`
4. Move file-level notes into `docs/reference/files/`
5. Keep `docs/index/SYMBOL_INDEX.md` as mandatory lookup source

## Suggested Split Order

1. Battle and turn flow
2. Card and effect flow
3. Enemy AI and intents
4. Relic and status interactions
5. Run/map/shop/event systems

## Completion Criteria

- New changes no longer require editing root legacy files
- Function reference coverage exists in modular function files
- Symbol index includes all active subsystem entrypoints
