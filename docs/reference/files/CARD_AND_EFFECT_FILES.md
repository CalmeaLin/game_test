# Card and Effect File Reference

- Group ID: FILESET.CARD_EFFECT
- LastVerified: 2026-04-10

## Scope

Files that define card data, card interaction UI, and atomic gameplay effects.

## Key Files

### custom_resources/card.gd
- Responsibilities:
  - Core card schema and targeting model
  - Mana spend and effect dispatch

### custom_resources/card_pile.gd
- Responsibilities:
  - Draw/discard/deck container behavior
  - Shuffle and duplication semantics

### scenes/card_ui/card_ui.gd
- Responsibilities:
  - Card drag/drop and target acquisition
  - Tooltip emission and playability visuals

### scenes/card_ui/card_state_machine.gd
- Responsibilities:
  - Input routing across card interaction states
  - Transition safety between card states

### scenes/card_ui/card_states/*.gd
- Responsibilities:
  - Individual card interaction behaviors (base, clicked, dragging, aiming, released)

### effects/damage_effect.gd
### effects/block_effect.gd
### effects/card_draw_effect.gd
### effects/exhaust_random_effect.gd
### effects/status_effect.gd
- Shared responsibilities:
  - Atomic effect execution against runtime targets

### characters/warrior/cards/*.gd
- Responsibilities:
  - Card-specific behavior implementation via `apply_effects(...)`

## Entry Points

- `Card.play(...)`
- `CardUI.play()`
- `Effect.execute(...)`

## Related Function Reference

- `../functions/CARD_UI_AND_PILES.md`
- `../functions/EFFECTS_AND_STATS.md`
