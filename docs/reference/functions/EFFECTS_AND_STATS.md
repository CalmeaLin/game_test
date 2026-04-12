# Effects and Stats Function Reference

- Subsystem: Effects/Stats
- LastVerified: 2026-04-09
- Source Snapshot: `FUNCTION_REFERENCE.md`

## IDs in This Document

- FUNC.EFFECT.EXECUTE
- FUNC.DAMAGE_EFFECT.EXECUTE
- FUNC.BLOCK_EFFECT.EXECUTE
- FUNC.CARD_DRAW_EFFECT.EXECUTE
- FUNC.EXHAUST_RANDOM_EFFECT.EXECUTE
- FUNC.STATUS_EFFECT.EXECUTE
- FUNC.STATS.SET_HEALTH
- FUNC.STATS.SET_MAX_HEALTH
- FUNC.STATS.SET_BLOCK
- FUNC.STATS.TAKE_DAMAGE
- FUNC.STATS.HEAL
- FUNC.STATS.CREATE_INSTANCE
- FUNC.CHAR_STATS.SET_MANA
- FUNC.CHAR_STATS.RESET_MANA
- FUNC.CHAR_STATS.TAKE_DAMAGE
- FUNC.CHAR_STATS.CAN_PLAY_CARD
- FUNC.CHAR_STATS.CREATE_INSTANCE

## custom_resources/effect.gd

### FUNC.EFFECT.EXECUTE
- Signature: `execute(_targets: Array[Node]) -> void`
- Purpose: Base effect hook.

## effects/damage_effect.gd

### FUNC.DAMAGE_EFFECT.EXECUTE
- Signature: `execute(targets: Array[Node]) -> void`
- Purpose: Deal amount to enemy/player targets via `take_damage`.

## effects/block_effect.gd

### FUNC.BLOCK_EFFECT.EXECUTE
- Signature: `execute(targets: Array[Node]) -> void`
- Purpose: Increase target block values.

## effects/card_draw_effect.gd

### FUNC.CARD_DRAW_EFFECT.EXECUTE
- Signature: `execute(targets: Array[Node]) -> void`
- Purpose: Trigger card draws for player side.

## effects/exhaust_random_effect.gd

### FUNC.EXHAUST_RANDOM_EFFECT.EXECUTE
- Signature: `execute(_targets: Array[Node]) -> void`
- Purpose: Remove a random card from deck permanently.

## effects/status_effect.gd

### FUNC.STATUS_EFFECT.EXECUTE
- Signature: `execute(targets: Array[Node]) -> void`
- Purpose: Apply status resources to all targets.

## custom_resources/stats.gd

### FUNC.STATS.SET_HEALTH
- Signature: `set_health(value: int) -> void`
- Purpose: Clamp health and emit stats changed.

### FUNC.STATS.SET_MAX_HEALTH
- Signature: `set_max_health(value: int) -> void`
- Purpose: Adjust max health and reconcile current health.

### FUNC.STATS.SET_BLOCK
- Signature: `set_block(value: int) -> void`
- Purpose: Clamp block and emit stats changed.

### FUNC.STATS.TAKE_DAMAGE
- Signature: `take_damage(damage: int) -> void`
- Purpose: Resolve block absorption and reduce health.

### FUNC.STATS.HEAL
- Signature: `heal(amount: int) -> void`
- Purpose: Restore health up to max.

### FUNC.STATS.CREATE_INSTANCE
- Signature: `create_instance() -> Resource`
- Purpose: Duplicate base stats into runtime instance.

## custom_resources/character_stats.gd

### FUNC.CHAR_STATS.SET_MANA
- Signature: `set_mana(value: int) -> void`
- Purpose: Update mana and emit stats changed.

### FUNC.CHAR_STATS.RESET_MANA
- Signature: `reset_mana() -> void`
- Purpose: Reset mana to max.

### FUNC.CHAR_STATS.TAKE_DAMAGE
- Signature: `take_damage(damage: int) -> void`
- Purpose: Extend base damage handling and emit player hit event.

### FUNC.CHAR_STATS.CAN_PLAY_CARD
- Signature: `can_play_card(card: Card) -> bool`
- Purpose: Validate mana affordability.

### FUNC.CHAR_STATS.CREATE_INSTANCE
- Signature: `create_instance() -> Resource`
- Purpose: Build runtime character state (health, mana, deck/discard/draw).
