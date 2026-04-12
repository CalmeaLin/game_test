# Battle System

- ID: SYS.BATTLE
- Owner: Gameplay
- LastVerified: 2026-04-09

## Purpose

Coordinates combat lifecycle and turn transitions between player and enemies.

## Key Files

- `scenes/battle/battle.gd`
- `scenes/player/player_handler.gd`
- `scenes/enemy/enemy_handler.gd`
- `scenes/enemy/enemy.gd`

## Entry Points

- `Battle.start_battle()`
- `EnemyHandler.start_turn()`
- `PlayerHandler.start_turn()`

## Event Flow

1. Battle starts and activates start-of-combat relics
2. Player start-of-turn chain resolves (relics -> statuses -> draw)
3. Player ends turn, hand discarded
4. Enemy turn chain resolves sequentially
5. On enemy turn end, player turn starts again
6. On all enemies defeated, end-of-combat relics activate then victory

## Dependencies

- Depends on: SYS.CARD, SYS.ENEMY, SYS.RELIC, SYS.STATUS, SYS.MODIFIER, SYS.EVENTS
- Used by: SYS.RUN

## Extension Points

- Add new battle-level rules in `scenes/battle/battle.gd`
- Add new turn-phase behavior via relic/status handlers
- Add enemy behavior in action picker/actions
