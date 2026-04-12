# Card UI and Piles Function Reference

- Subsystem: Card/UI
- LastVerified: 2026-04-09
- Source Snapshot: `FUNCTION_REFERENCE.md`

## IDs in This Document

- FUNC.CARD.IS_SINGLE_TARGETED
- FUNC.CARD.GET_TARGETS
- FUNC.CARD.PLAY
- FUNC.CARD.APPLY_EFFECTS
- FUNC.CARD.GET_DEFAULT_TOOLTIP
- FUNC.CARD.GET_UPDATED_TOOLTIP
- FUNC.CARD_UI.ANIMATE_TO_POSITION
- FUNC.CARD_UI.PLAY
- FUNC.CARD_UI.GET_ACTIVE_ENEMY_MODIFIERS
- FUNC.CARD_UI.IS_HOVERED
- FUNC.CARD_UI.REQUEST_TOOLTIP
- FUNC.CARD_UI.SET_CARD
- FUNC.CARD_UI.SET_PLAYABLE
- FUNC.CARD_UI.SET_CHAR_STATS
- FUNC.CARD_UI.ON_AREA_ENTERED
- FUNC.CARD_UI.ON_AREA_EXITED
- FUNC.CARD_UI.ON_DRAG_OR_AIM_STARTED
- FUNC.CARD_UI.ON_DRAG_OR_AIM_ENDED
- FUNC.CARD_UI.ON_CHAR_STATS_CHANGED
- FUNC.CARD_SM.INIT
- FUNC.CARD_SM.ON_INPUT
- FUNC.CARD_SM.ON_GUI_INPUT
- FUNC.CARD_SM.ON_MOUSE_ENTERED
- FUNC.CARD_SM.ON_MOUSE_EXITED
- FUNC.CARD_SM.ON_TRANSITION_REQUESTED
- FUNC.CARD_PILE.EMPTY
- FUNC.CARD_PILE.DRAW_CARD
- FUNC.CARD_PILE.ADD_CARD
- FUNC.CARD_PILE.SHUFFLE
- FUNC.CARD_PILE.CLEAR
- FUNC.CARD_PILE.DUPLICATE_CARDS
- FUNC.CARD_PILE.CUSTOM_DUPLICATE
- FUNC.CARD_PILE.TO_STRING

## custom_resources/card.gd

### FUNC.CARD.IS_SINGLE_TARGETED
- Signature: `is_single_targeted() -> bool`
- Purpose: Check if card requires single-target selection.

### FUNC.CARD.GET_TARGETS
- Signature: `_get_targets(targets: Array[Node]) -> Array[Node]`
- Purpose: Resolve abstract target modes to concrete nodes.

### FUNC.CARD.PLAY
- Signature: `play(targets: Array[Node], char_stats: CharacterStats, modifiers: ModifierHandler) -> void`
- Purpose: Emit play event, spend mana, resolve targets, apply effects.

### FUNC.CARD.APPLY_EFFECTS
- Signature: `apply_effects(_targets: Array[Node], _modifiers: ModifierHandler) -> void`
- Purpose: Card-specific effect hook (override in subclasses).

### FUNC.CARD.GET_DEFAULT_TOOLTIP
- Signature: `get_default_tooltip() -> String`
- Purpose: Return baseline tooltip text.

### FUNC.CARD.GET_UPDATED_TOOLTIP
- Signature: `get_updated_tooltip(_player_modifiers: ModifierHandler, _enemy_modifiers: ModifierHandler) -> String`
- Purpose: Return context-aware tooltip text.

## scenes/card_ui/card_ui.gd

### FUNC.CARD_UI.ANIMATE_TO_POSITION
- Signature: `animate_to_position(new_position: Vector2, duration: float) -> void`
- Purpose: Tween card node to target position.

### FUNC.CARD_UI.PLAY
- Signature: `play() -> void`
- Purpose: Execute underlying card and remove this card UI.

### FUNC.CARD_UI.GET_ACTIVE_ENEMY_MODIFIERS
- Signature: `get_active_enemy_modifiers() -> ModifierHandler`
- Purpose: Resolve single-target enemy modifier source for tooltip math.

### FUNC.CARD_UI.IS_HOVERED
- Signature: `is_hovered() -> bool`
- Purpose: Test local mouse-over state.

### FUNC.CARD_UI.REQUEST_TOOLTIP
- Signature: `request_tooltip() -> void`
- Purpose: Emit tooltip request with computed tooltip text.

### FUNC.CARD_UI.SET_CARD
- Signature: `_set_card(value: Card) -> void`
- Purpose: Assign card and refresh visuals.

### FUNC.CARD_UI.SET_PLAYABLE
- Signature: `_set_playable(value: bool) -> void`
- Purpose: Apply visual playability state.

### FUNC.CARD_UI.SET_CHAR_STATS
- Signature: `_set_char_stats(value: CharacterStats) -> void`
- Purpose: Track stat changes to recalc playability.

### FUNC.CARD_UI.ON_AREA_ENTERED
- Signature: `_on_drop_point_detector_area_entered(area: Area2D) -> void`
- Purpose: Add overlapping target area.

### FUNC.CARD_UI.ON_AREA_EXITED
- Signature: `_on_drop_point_detector_area_exited(area: Area2D) -> void`
- Purpose: Remove overlapping target area.

### FUNC.CARD_UI.ON_DRAG_OR_AIM_STARTED
- Signature: `_on_card_drag_or_aiming_started(used_card: CardUI) -> void`
- Purpose: Disable non-active cards during interaction.

### FUNC.CARD_UI.ON_DRAG_OR_AIM_ENDED
- Signature: `_on_card_drag_or_aim_ended(_card: CardUI) -> void`
- Purpose: Re-enable card and recompute playability.

### FUNC.CARD_UI.ON_CHAR_STATS_CHANGED
- Signature: `_on_char_stats_changed() -> void`
- Purpose: Recompute whether card is playable.

## scenes/card_ui/card_state_machine.gd

### FUNC.CARD_SM.INIT
- Signature: `init(card: CardUI) -> void`
- Purpose: Build state map and initialize starting state.

### FUNC.CARD_SM.ON_INPUT
- Signature: `on_input(event: InputEvent) -> void`
- Purpose: Forward input events to current state.

### FUNC.CARD_SM.ON_GUI_INPUT
- Signature: `on_gui_input(event: InputEvent) -> void`
- Purpose: Forward GUI input events to current state.

### FUNC.CARD_SM.ON_MOUSE_ENTERED
- Signature: `on_mouse_entered() -> void`
- Purpose: Forward mouse-enter events.

### FUNC.CARD_SM.ON_MOUSE_EXITED
- Signature: `on_mouse_exited() -> void`
- Purpose: Forward mouse-exit events.

### FUNC.CARD_SM.ON_TRANSITION_REQUESTED
- Signature: `_on_transition_requested(from: CardState, to: CardState.State) -> void`
- Purpose: Validate and apply state transitions.

## custom_resources/card_pile.gd

### FUNC.CARD_PILE.EMPTY
- Signature: `empty() -> bool`
- Purpose: Return whether pile contains zero cards.

### FUNC.CARD_PILE.DRAW_CARD
- Signature: `draw_card() -> Card`
- Purpose: Pop first card and emit pile size changed.

### FUNC.CARD_PILE.ADD_CARD
- Signature: `add_card(card: Card) -> void`
- Purpose: Append card and emit pile size changed.

### FUNC.CARD_PILE.SHUFFLE
- Signature: `shuffle() -> void`
- Purpose: Shuffle cards using seeded RNG service.

### FUNC.CARD_PILE.CLEAR
- Signature: `clear() -> void`
- Purpose: Empty pile and emit size changed.

### FUNC.CARD_PILE.DUPLICATE_CARDS
- Signature: `duplicate_cards() -> Array[Card]`
- Purpose: Duplicate card resources safely.

### FUNC.CARD_PILE.CUSTOM_DUPLICATE
- Signature: `custom_duplicate() -> CardPile`
- Purpose: Deep duplicate pile to avoid shared references.

### FUNC.CARD_PILE.TO_STRING
- Signature: `_to_string() -> String`
- Purpose: Debug format pile order with card IDs.
