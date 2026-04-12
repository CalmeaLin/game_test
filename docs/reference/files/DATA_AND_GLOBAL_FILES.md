# Data Models and Global Services File Reference

- Group ID: FILESET.DATA_GLOBAL
- LastVerified: 2026-04-10

## Scope

Project-wide data schemas and autoload services used by multiple systems.

## Key Files

### custom_resources/stats.gd
### custom_resources/character_stats.gd
### custom_resources/enemy_stats.gd
### custom_resources/card.gd
### custom_resources/effect.gd
### custom_resources/relic.gd
### custom_resources/status.gd
### custom_resources/intent.gd
### custom_resources/battle_stats.gd
### custom_resources/battle_stats_pool.gd
### custom_resources/event_room_pool.gd
- Responsibilities:
  - Canonical data structures for gameplay systems and runtime state

### global/events.gd
- Responsibilities:
  - Signal bus for decoupled inter-system communication

### global/rng.gd
- Responsibilities:
  - Deterministic randomness with save-state restore support

### global/sound_player.gd
### global/shaker.gd
- Responsibilities:
  - Shared audiovisual runtime utilities

## Design Notes

- Resource files are editor-friendly and serializable
- Autoloads provide cross-scene services without hard references

## Related Function Reference

- `../functions/EFFECTS_AND_STATS.md`
- `../functions/RUN_MAP_AND_GLOBAL.md`
