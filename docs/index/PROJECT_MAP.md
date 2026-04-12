# Project Map

Purpose: one-page navigation hub for both humans and agents.

## System Catalog

- Battle System
  - Primary code: `scenes/battle/`, `scenes/player/`, `scenes/enemy/`
  - Depends on: cards, effects, statuses, relics, modifiers, events

- Card System
  - Primary code: `custom_resources/card.gd`, `scenes/card_ui/`, `characters/*/cards/`, `common_cards/`
  - Depends on: effects, modifiers, events

- Enemy System
  - Primary code: `scenes/enemy/`, `enemies/`, `custom_resources/enemy_stats.gd`
  - Depends on: statuses, intents, events

- Relic System
  - Primary code: `relics/`, `scenes/relic_handler/`, `custom_resources/relic.gd`
  - Depends on: events, status/modifier systems

- Status and Modifier System
  - Primary code: `statuses/`, `scenes/status_handler/`, `scenes/modifier_handler/`, `custom_resources/status.gd`

- Run and Map System
  - Primary code: `scenes/run/`, `scenes/map/`, `custom_resources/save_game.gd`, `custom_resources/run_stats.gd`
  - Depends on: battle, shop, event rooms, campfire, treasure

## Directory Ownership (Feature First)

- `scenes/`: Runtime scene controllers and UI flows
- `custom_resources/`: Serializable data models and base abstractions
- `characters/`: Character-specific content
- `enemies/`: Enemy-specific behavior and AI actions
- `effects/`: Atomic effect executors
- `statuses/`: Buff/debuff behavior implementations
- `relics/`: Relic behavior implementations
- `global/`: Autoload services and event bus

## Deep Links

- System docs: `../systems/`
- File reference: `../reference/files/`
- Function reference: `../reference/functions/`
- Decisions: `../decisions/`
