# Battle and Turn Flow File Reference

- Group ID: FILESET.BATTLE_FLOW
- LastVerified: 2026-04-10

## Scope

Files that orchestrate battle lifecycle and player/enemy turn transitions.

## Key Files

### scenes/battle/battle.gd
- Responsibilities:
  - Battle setup and orchestration
  - Wiring turn-order signals and death/victory flow
  - Start/end of combat relic triggers
- Collaborates with:
  - `scenes/player/player_handler.gd`
  - `scenes/enemy/enemy_handler.gd`
  - `scenes/relic_handler/relic_handler.gd`

### scenes/player/player.gd
- Responsibilities:
  - Player node visuals and damage application
  - Status owner and modifier owner for player entity

### scenes/player/player_handler.gd
- Responsibilities:
  - Player turn execution chain
  - Draw/discard lifecycle and deck reshuffling
  - Relic and status phase coordination

### scenes/enemy/enemy.gd
- Responsibilities:
  - Enemy instance control (stats, intent, action execution)
  - Damage handling and visual feedback

### scenes/enemy/enemy_handler.gd
- Responsibilities:
  - Multi-enemy queue and sequential enemy turns
  - Enemy spawn/setup from battle stats

## Entry Points

- `Battle.start_battle()`
- `PlayerHandler.start_turn()`
- `EnemyHandler.start_turn()`

## Related Function Reference

- `../functions/BATTLE_TURN_FLOW.md`
- `../functions/ENEMY_AI_FLOW.md`
