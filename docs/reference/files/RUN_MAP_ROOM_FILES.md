# Run, Map, and Room Flow File Reference

- Group ID: FILESET.RUN_MAP_ROOM
- LastVerified: 2026-04-10

## Scope

Files governing run lifecycle, map progression, and room scene transitions.

## Key Files

### scenes/run/run.gd
### scenes/run/pause_menu.gd
- Responsibilities:
  - New/continue run bootstrap
  - Save/load persistence handoff
  - Cross-room scene transitions

### scenes/map/map.gd
### scenes/map/map_generator.gd
### scenes/map/map_room.gd
### scenes/map/map_line.gd
- Responsibilities:
  - Procedural map generation
  - Unlock rules for progression
  - Room and connection visuals

### scenes/shop/*
### scenes/campfire/*
### scenes/treasure/*
### scenes/event_rooms/*
### scenes/battle_reward/*
- Responsibilities:
  - Room-specific gameplay interactions and rewards

### custom_resources/save_game.gd
### custom_resources/run_stats.gd
### custom_resources/run_startup.gd
### custom_resources/room.gd
- Responsibilities:
  - Serializable run and progression state

## Entry Points

- `Run._ready()`
- `Run._load_run()`
- `Map.generate_new_map()`

## Related Function Reference

- `../functions/RUN_MAP_AND_GLOBAL.md`
