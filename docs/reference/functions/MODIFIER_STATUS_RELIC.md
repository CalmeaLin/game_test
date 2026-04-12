# Modifier, Status, and Relic Function Reference

- Subsystem: Modifiers/Statuses/Relics
- LastVerified: 2026-04-09
- Source Snapshot: `FUNCTION_REFERENCE.md`

## IDs in This Document

- FUNC.MODIFIER_HANDLER.HAS_MODIFIER
- FUNC.MODIFIER_HANDLER.GET_MODIFIER
- FUNC.MODIFIER_HANDLER.GET_MODIFIED_VALUE
- FUNC.STATUS_HANDLER.APPLY_BY_TYPE
- FUNC.STATUS_HANDLER.ADD_STATUS
- FUNC.STATUS_HANDLER.HAS_STATUS
- FUNC.STATUS_HANDLER.GET_STATUS
- FUNC.STATUS_HANDLER.GET_ALL
- FUNC.STATUS_HANDLER.ON_STATUS_APPLIED
- FUNC.STATUS.INITIALIZE_STATUS
- FUNC.STATUS.APPLY_STATUS
- FUNC.STATUS.GET_TOOLTIP
- FUNC.STATUS.SET_DURATION
- FUNC.STATUS.SET_STACKS
- FUNC.MUSCLE.GET_TOOLTIP
- FUNC.MUSCLE.INITIALIZE_STATUS
- FUNC.MUSCLE.ON_STATUS_CHANGED
- FUNC.RELIC_HANDLER.ACTIVATE_BY_TYPE
- FUNC.RELIC_HANDLER.ADD_RELICS
- FUNC.RELIC_HANDLER.ADD_RELIC
- FUNC.RELIC_HANDLER.HAS_RELIC
- FUNC.RELIC_HANDLER.GET_ALL_RELICS
- FUNC.RELIC_HANDLER.GET_ALL_UI
- FUNC.RELIC_HANDLER.ON_CHILD_EXITING_TREE
- FUNC.RELIC.INITIALIZE_RELIC
- FUNC.RELIC.ACTIVATE_RELIC
- FUNC.RELIC.DEACTIVATE_RELIC
- FUNC.RELIC.GET_TOOLTIP
- FUNC.RELIC.CAN_APPEAR_AS_REWARD
- FUNC.HEALING_POTION.ACTIVATE_RELIC

## scenes/modifier_handler/modifier_handler.gd

### FUNC.MODIFIER_HANDLER.HAS_MODIFIER
- Signature: `has_modifier(type: Modifier.Type) -> bool`
- Purpose: Check presence of a modifier type.

### FUNC.MODIFIER_HANDLER.GET_MODIFIER
- Signature: `get_modifier(type: Modifier.Type) -> Modifier`
- Purpose: Return matching modifier instance or null.

### FUNC.MODIFIER_HANDLER.GET_MODIFIED_VALUE
- Signature: `get_modified_value(base: int, type: Modifier.Type) -> int`
- Purpose: Apply modifier math to base value.

## scenes/status_handler/status_handler.gd

### FUNC.STATUS_HANDLER.APPLY_BY_TYPE
- Signature: `apply_statuses_by_type(type: Status.Type) -> void`
- Purpose: Apply status queue for specific phase.

### FUNC.STATUS_HANDLER.ADD_STATUS
- Signature: `add_status(status: Status) -> void`
- Purpose: Add, stack, or extend status.

### FUNC.STATUS_HANDLER.HAS_STATUS
- Signature: `_has_status(id: String) -> bool`
- Purpose: Check existing status ID.

### FUNC.STATUS_HANDLER.GET_STATUS
- Signature: `_get_status(id: String) -> Status`
- Purpose: Return status by ID.

### FUNC.STATUS_HANDLER.GET_ALL
- Signature: `_get_all_statuses() -> Array[Status]`
- Purpose: Return active statuses.

### FUNC.STATUS_HANDLER.ON_STATUS_APPLIED
- Signature: `_on_status_applied(status: Status) -> void`
- Purpose: Decrease duration after status application.

## custom_resources/status.gd

### FUNC.STATUS.INITIALIZE_STATUS
- Signature: `initialize_status(_target: Node) -> void`
- Purpose: Status setup hook.

### FUNC.STATUS.APPLY_STATUS
- Signature: `apply_status(_target: Node) -> void`
- Purpose: Status execution hook and signal emit.

### FUNC.STATUS.GET_TOOLTIP
- Signature: `get_tooltip() -> String`
- Purpose: Return display tooltip.

### FUNC.STATUS.SET_DURATION
- Signature: `set_duration(new_duration: int) -> void`
- Purpose: Update duration and emit status changed.

### FUNC.STATUS.SET_STACKS
- Signature: `set_stacks(new_stacks: int) -> void`
- Purpose: Update stacks and emit status changed.

## statuses/muscle.gd

### FUNC.MUSCLE.GET_TOOLTIP
- Signature: `get_tooltip() -> String`
- Purpose: Format tooltip with current stacks.

### FUNC.MUSCLE.INITIALIZE_STATUS
- Signature: `initialize_status(target: Node) -> void`
- Purpose: Connect status change handling and sync initial modifier.

### FUNC.MUSCLE.ON_STATUS_CHANGED
- Signature: `_on_status_changed(target: Node) -> void`
- Purpose: Maintain muscle modifier value in modifier handler.

## scenes/relic_handler/relic_handler.gd

### FUNC.RELIC_HANDLER.ACTIVATE_BY_TYPE
- Signature: `activate_relics_by_type(type: Relic.Type) -> void`
- Purpose: Apply relic queue for selected activation phase.

### FUNC.RELIC_HANDLER.ADD_RELICS
- Signature: `add_relics(relics_array: Array[Relic]) -> void`
- Purpose: Batch add relics.

### FUNC.RELIC_HANDLER.ADD_RELIC
- Signature: `add_relic(relic: Relic) -> void`
- Purpose: Add unique relic and initialize UI.

### FUNC.RELIC_HANDLER.HAS_RELIC
- Signature: `has_relic(id: String) -> bool`
- Purpose: Check ownership by relic ID.

### FUNC.RELIC_HANDLER.GET_ALL_RELICS
- Signature: `get_all_relics() -> Array[Relic]`
- Purpose: Export all relic resources for save/state.

### FUNC.RELIC_HANDLER.GET_ALL_UI
- Signature: `_get_all_relic_ui_nodes() -> Array[RelicUI]`
- Purpose: Gather all relic UI instances.

### FUNC.RELIC_HANDLER.ON_CHILD_EXITING_TREE
- Signature: `_on_relics_child_exiting_tree(relic_ui: RelicUI) -> void`
- Purpose: Deactivate event-based relic wiring during removal.

## custom_resources/relic.gd

### FUNC.RELIC.INITIALIZE_RELIC
- Signature: `initialize_relic(_owner: RelicUI) -> void`
- Purpose: Relic initialization hook.

### FUNC.RELIC.ACTIVATE_RELIC
- Signature: `activate_relic(_owner: RelicUI) -> void`
- Purpose: Relic activation hook.

### FUNC.RELIC.DEACTIVATE_RELIC
- Signature: `deactivate_relic(_owner: RelicUI) -> void`
- Purpose: Relic cleanup hook.

### FUNC.RELIC.GET_TOOLTIP
- Signature: `get_tooltip() -> String`
- Purpose: Return relic tooltip text.

### FUNC.RELIC.CAN_APPEAR_AS_REWARD
- Signature: `can_appear_as_reward(character: CharacterStats) -> bool`
- Purpose: Eligibility filter for reward/shop pools.

## relics/healing_potion.gd

### FUNC.HEALING_POTION.ACTIVATE_RELIC
- Signature: `activate_relic(owner: RelicUI) -> void`
- Purpose: Heal player and trigger relic flash.
