# Battle Turn Flow Function Reference

- Subsystem: Battle
- LastVerified: 2026-04-09
- Source Snapshot: `FUNCTION_REFERENCE.md`

## IDs in This Document

- FUNC.BATTLE.READY
- FUNC.BATTLE.START_BATTLE
- FUNC.BATTLE.ON_ENEMY_TURN_ENDED
- FUNC.BATTLE.ON_ENEMIES_CHILD_ORDER_CHANGED
- FUNC.BATTLE.ON_PLAYER_DIED
- FUNC.BATTLE.ON_RELICS_ACTIVATED
- FUNC.PLAYER_HANDLER.START_BATTLE
- FUNC.PLAYER_HANDLER.START_TURN
- FUNC.PLAYER_HANDLER.END_TURN
- FUNC.PLAYER_HANDLER.DRAW_CARD
- FUNC.PLAYER_HANDLER.DRAW_CARDS
- FUNC.PLAYER_HANDLER.DISCARD_CARDS
- FUNC.PLAYER_HANDLER.RESHUFFLE_FROM_DISCARD
- FUNC.PLAYER_HANDLER.ON_CARD_PLAYED
- FUNC.PLAYER_HANDLER.ON_STATUSES_APPLIED
- FUNC.PLAYER_HANDLER.ON_RELICS_ACTIVATED

## scenes/battle/battle.gd

### FUNC.BATTLE.READY
- Signature: `_ready() -> void`
- Purpose: Connect battle turn and death signal handlers.

### FUNC.BATTLE.START_BATTLE
- Signature: `start_battle() -> void`
- Purpose: Initialize battle state, setup enemies, activate start-of-combat relics.
- Side Effects: Unpauses tree, plays music, wires handlers.

### FUNC.BATTLE.ON_ENEMY_TURN_ENDED
- Signature: `_on_enemy_turn_ended() -> void`
- Purpose: Transition from enemy phase to player phase.

### FUNC.BATTLE.ON_ENEMIES_CHILD_ORDER_CHANGED
- Signature: `_on_enemies_child_order_changed() -> void`
- Purpose: Detect zero enemies and trigger end-of-combat relic pipeline.

### FUNC.BATTLE.ON_PLAYER_DIED
- Signature: `_on_player_died() -> void`
- Purpose: Handle loss condition and clear save data.

### FUNC.BATTLE.ON_RELICS_ACTIVATED
- Signature: `_on_relics_activated(type: Relic.Type) -> void`
- Purpose: Continue turn/battle flow after relic batches complete.

## scenes/player/player_handler.gd

### FUNC.PLAYER_HANDLER.START_BATTLE
- Signature: `start_battle(char_stats: CharacterStats) -> void`
- Purpose: Prepare deck state and start first player turn.

### FUNC.PLAYER_HANDLER.START_TURN
- Signature: `start_turn() -> void`
- Purpose: Reset block/mana and trigger START_OF_TURN relic chain.

### FUNC.PLAYER_HANDLER.END_TURN
- Signature: `end_turn() -> void`
- Purpose: Disable hand and trigger END_OF_TURN relic chain.

### FUNC.PLAYER_HANDLER.DRAW_CARD
- Signature: `draw_card() -> void`
- Purpose: Draw one card, reshuffling when draw pile is empty.

### FUNC.PLAYER_HANDLER.DRAW_CARDS
- Signature: `draw_cards(amount: int, is_start_of_turn_draw: bool = false) -> void`
- Purpose: Tweened multi-draw pipeline and optional hand-drawn signal.

### FUNC.PLAYER_HANDLER.DISCARD_CARDS
- Signature: `discard_cards() -> void`
- Purpose: Move entire hand into discard with timed callbacks.

### FUNC.PLAYER_HANDLER.RESHUFFLE_FROM_DISCARD
- Signature: `reshuffle_deck_from_discard() -> void`
- Purpose: Rebuild draw pile from discard and shuffle.

### FUNC.PLAYER_HANDLER.ON_CARD_PLAYED
- Signature: `_on_card_played(card: Card) -> void`
- Purpose: Route played non-exhaust/non-power cards into discard.

### FUNC.PLAYER_HANDLER.ON_STATUSES_APPLIED
- Signature: `_on_statuses_applied(type: Status.Type) -> void`
- Purpose: Trigger draw/discard actions for start/end turn status phases.

### FUNC.PLAYER_HANDLER.ON_RELICS_ACTIVATED
- Signature: `_on_relics_activated(type: Relic.Type) -> void`
- Purpose: Trigger corresponding status phase after relic phase completes.
