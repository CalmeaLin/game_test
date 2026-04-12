# Enemy AI Flow Function Reference

- Subsystem: Enemy
- LastVerified: 2026-04-09
- Source Snapshot: `FUNCTION_REFERENCE.md`

## IDs in This Document

- FUNC.ENEMY_HANDLER.SETUP_ENEMIES
- FUNC.ENEMY_HANDLER.RESET_ACTIONS
- FUNC.ENEMY_HANDLER.START_TURN
- FUNC.ENEMY_HANDLER.START_NEXT_TURN
- FUNC.ENEMY_HANDLER.ON_STATUSES_APPLIED
- FUNC.ENEMY_HANDLER.ON_ENEMY_DIED
- FUNC.ENEMY_HANDLER.ON_ACTION_COMPLETED
- FUNC.ENEMY.SET_ENEMY_STATS
- FUNC.ENEMY.SETUP_AI
- FUNC.ENEMY.UPDATE_STATS
- FUNC.ENEMY.UPDATE_ACTION
- FUNC.ENEMY.UPDATE_ENEMY
- FUNC.ENEMY.UPDATE_INTENT
- FUNC.ENEMY.DO_TURN
- FUNC.ENEMY.TAKE_DAMAGE
- FUNC.ENEMY.SET_CURRENT_ACTION
- FUNC.ENEMY_ACTION_PICKER.GET_ACTION
- FUNC.ENEMY_ACTION_PICKER.GET_FIRST_CONDITIONAL
- FUNC.ENEMY_ACTION_PICKER.GET_CHANCE_BASED
- FUNC.ENEMY_ACTION_PICKER.SETUP_CHANCES

## scenes/enemy/enemy_handler.gd

### FUNC.ENEMY_HANDLER.SETUP_ENEMIES
- Signature: `setup_enemies(battle_stats: BattleStats) -> void`
- Purpose: Spawn and initialize encounter enemies from battle data.

### FUNC.ENEMY_HANDLER.RESET_ACTIONS
- Signature: `reset_enemy_actions() -> void`
- Purpose: Reset all enemy actions and refresh intents.

### FUNC.ENEMY_HANDLER.START_TURN
- Signature: `start_turn() -> void`
- Purpose: Initialize enemy queue and begin sequential enemy turns.

### FUNC.ENEMY_HANDLER.START_NEXT_TURN
- Signature: `_start_next_enemy_turn() -> void`
- Purpose: Advance queue or emit enemy turn end.

### FUNC.ENEMY_HANDLER.ON_STATUSES_APPLIED
- Signature: `_on_enemy_statuses_applied(type: Status.Type, enemy: Enemy) -> void`
- Purpose: Route START_OF_TURN to `do_turn` and END_OF_TURN to queue advance.

### FUNC.ENEMY_HANDLER.ON_ENEMY_DIED
- Signature: `_on_enemy_died(enemy: Enemy) -> void`
- Purpose: Remove enemy from queue and continue sequence if needed.

### FUNC.ENEMY_HANDLER.ON_ACTION_COMPLETED
- Signature: `_on_enemy_action_completed(enemy: Enemy) -> void`
- Purpose: Trigger END_OF_TURN statuses for acting enemy.

## scenes/enemy/enemy.gd

### FUNC.ENEMY.SET_ENEMY_STATS
- Signature: `set_enemy_stats(value: EnemyStats) -> void`
- Purpose: Instantiate stats, connect updates, and initialize enemy visuals/AI.

### FUNC.ENEMY.SETUP_AI
- Signature: `setup_ai() -> void`
- Purpose: Instantiate action picker scene from stats AI.

### FUNC.ENEMY.UPDATE_STATS
- Signature: `update_stats() -> void`
- Purpose: Push latest stats into enemy UI.

### FUNC.ENEMY.UPDATE_ACTION
- Signature: `update_action() -> void`
- Purpose: Select/override current action based on conditional and chance rules.

### FUNC.ENEMY.UPDATE_ENEMY
- Signature: `update_enemy() -> void`
- Purpose: Apply art, setup AI, and refresh stats.

### FUNC.ENEMY.UPDATE_INTENT
- Signature: `update_intent() -> void`
- Purpose: Refresh intent UI based on current action.

### FUNC.ENEMY.DO_TURN
- Signature: `do_turn() -> void`
- Purpose: Reset block and perform selected action.

### FUNC.ENEMY.TAKE_DAMAGE
- Signature: `take_damage(damage: int, which_modifier: Modifier.Type) -> void`
- Purpose: Apply modifier-aware damage and feedback animation.

### FUNC.ENEMY.SET_CURRENT_ACTION
- Signature: `set_current_action(value: EnemyAction) -> void`
- Purpose: Setter that updates intent whenever action changes.

## scenes/enemy/enemy_action_picker.gd

### FUNC.ENEMY_ACTION_PICKER.GET_ACTION
- Signature: `get_action() -> EnemyAction`
- Purpose: Resolve action selection with conditional priority then weighted choice.

### FUNC.ENEMY_ACTION_PICKER.GET_FIRST_CONDITIONAL
- Signature: `get_first_conditional_action() -> EnemyAction`
- Purpose: Return first performable conditional action.

### FUNC.ENEMY_ACTION_PICKER.GET_CHANCE_BASED
- Signature: `get_chance_based_action() -> EnemyAction`
- Purpose: Weighted random action selection.

### FUNC.ENEMY_ACTION_PICKER.SETUP_CHANCES
- Signature: `setup_chances() -> void`
- Purpose: Build cumulative probability weights.
