# Run, Map, and Global Services Function Reference

- Subsystem: Run/Map/Global
- LastVerified: 2026-04-09
- Source Snapshot: `FUNCTION_REFERENCE.md`

## IDs in This Document

- FUNC.RUN.READY
- FUNC.RUN.START_RUN
- FUNC.RUN.SAVE_RUN
- FUNC.RUN.LOAD_RUN
- FUNC.RUN.CHANGE_VIEW
- FUNC.RUN.SHOW_MAP
- FUNC.MAP_GENERATOR.GENERATE_MAP
- FUNC.MAP.GENERATE_NEW_MAP
- FUNC.MAP.LOAD_MAP
- FUNC.MAP.CREATE_MAP
- FUNC.MAP.UNLOCK_FLOOR
- FUNC.MAP.UNLOCK_NEXT_ROOMS
- FUNC.RNG.INITIALIZE
- FUNC.RNG.SET_FROM_SAVE_DATA
- FUNC.RNG.ARRAY_PICK_RANDOM
- FUNC.RNG.ARRAY_SHUFFLE

## scenes/run/run.gd

### FUNC.RUN.READY
- Signature: `_ready() -> void`
- Purpose: Bootstrap run lifecycle from startup mode.

### FUNC.RUN.START_RUN
- Signature: `_start_run() -> void`
- Purpose: Initialize new run state, map, and first save.

### FUNC.RUN.SAVE_RUN
- Signature: `_save_run(was_on_map: bool) -> void`
- Purpose: Persist deterministic run state and progression data.

### FUNC.RUN.LOAD_RUN
- Signature: `_load_run() -> void`
- Purpose: Restore save state and continue from last room/map state.

### FUNC.RUN.CHANGE_VIEW
- Signature: `_change_view(scene: PackedScene) -> Node`
- Purpose: Swap current encounter view scene.

### FUNC.RUN.SHOW_MAP
- Signature: `_show_map() -> void`
- Purpose: Return to map and unlock progression.

## scenes/map/map_generator.gd

### FUNC.MAP_GENERATOR.GENERATE_MAP
- Signature: `generate_map() -> Array[Array]`
- Purpose: Produce floor graph layout and room connectivity.

## scenes/map/map.gd

### FUNC.MAP.GENERATE_NEW_MAP
- Signature: `generate_new_map() -> void`
- Purpose: Create and spawn a fresh map for a new run.

### FUNC.MAP.LOAD_MAP
- Signature: `load_map(map: Array[Array], floors_completed: int, last_room_climbed: Room) -> void`
- Purpose: Rebuild map and unlock state from save data.

### FUNC.MAP.CREATE_MAP
- Signature: `create_map() -> void`
- Purpose: Instantiate room and connection visuals.

### FUNC.MAP.UNLOCK_FLOOR
- Signature: `unlock_floor(which_floor: int) -> void`
- Purpose: Mark a floor's rooms as available.

### FUNC.MAP.UNLOCK_NEXT_ROOMS
- Signature: `unlock_next_rooms() -> void`
- Purpose: Unlock rooms connected to last selected room.

## global/rng.gd

### FUNC.RNG.INITIALIZE
- Signature: `initialize() -> void`
- Purpose: Create and randomize RNG instance.

### FUNC.RNG.SET_FROM_SAVE_DATA
- Signature: `set_from_save_data(which_seed: int, state: int) -> void`
- Purpose: Restore deterministic RNG state.

### FUNC.RNG.ARRAY_PICK_RANDOM
- Signature: `array_pick_random(array: Array) -> Variant`
- Purpose: Return random element or null for empty arrays.

### FUNC.RNG.ARRAY_SHUFFLE
- Signature: `array_shuffle(array: Array) -> void`
- Purpose: Deterministically shuffle with Fisher-Yates style loop.

## global/events.gd

Note: This file defines signals and no executable function entries in current reference snapshot.
