# Card System

- ID: SYS.CARD
- Owner: Gameplay
- LastVerified: 2026-04-09

## Purpose

Defines card data, targeting rules, play flow, and UI state machine interactions.

## Key Files

- `custom_resources/card.gd`
- `custom_resources/card_pile.gd`
- `scenes/card_ui/card_ui.gd`
- `scenes/card_ui/card_state_machine.gd`
- `characters/warrior/cards/`
- `effects/`

## Entry Points

- `CardUI.play()`
- `Card.play(targets, char_stats, modifiers)`
- `Card.apply_effects(...)` (per card subclass)

## Data Flow

1. CardUI resolves selected targets
2. Card deducts mana and emits played event
3. Card applies effects
4. Effects mutate target stats/statuses
5. Played card moves to discard or exhaust path

## Dependencies

- Depends on: SYS.EFFECT, SYS.MODIFIER, SYS.EVENTS
- Used by: SYS.BATTLE, SYS.SHOP

## Extension Points

- New card behavior in `characters/<character>/cards/*.gd`
- New effect primitives in `effects/*.gd`
- New tooltip math in `Card.get_updated_tooltip(...)` overrides
