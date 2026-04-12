# Symbol Index

Purpose: machine-friendly lookup table to avoid scanning large prose docs.

## Format

- `ID`: Stable identifier (do not rename lightly)
- `Kind`: system | file | class | function | signal
- `Location`: relative path
- `Tags`: searchable keywords
- `DependsOn`: optional list of related IDs
- `LastVerified`: YYYY-MM-DD

## Seed Entries

| ID | Kind | Location | Tags | DependsOn | LastVerified |
|---|---|---|---|---|---|
| SYS.BATTLE | system | scenes/battle/ | combat, turn-order, encounter | SYS.CARD,SYS.ENEMY,SYS.RELIC,SYS.STATUS | 2026-04-09 |
| SYS.CARD | system | custom_resources/card.gd | card, mana, targeting, effect | SYS.EFFECT,SYS.MODIFIER | 2026-04-09 |
| SYS.ENEMY | system | scenes/enemy/ | ai, intent, enemy-turn | SYS.STATUS,SYS.EVENTS | 2026-04-09 |
| SYS.RELIC | system | scenes/relic_handler/,relics/ | relic, passive, trigger | SYS.EVENTS,SYS.STATUS | 2026-04-09 |
| SYS.STATUS | system | scenes/status_handler/,statuses/ | buff, debuff, stack | SYS.MODIFIER | 2026-04-09 |
| SYS.RUN | system | scenes/run/,scenes/map/ | run, progression, save | SYS.BATTLE,SYS.SHOP,SYS.EVENT | 2026-04-09 |
| FILE.BATTLE.GD | file | scenes/battle/battle.gd | battle, orchestration | SYS.BATTLE | 2026-04-09 |

## Modular Reference Documents

| ID | Kind | Location | Tags | DependsOn | LastVerified |
|---|---|---|---|---|---|
| FILE.DOCS.FUNC.BATTLE_TURN_FLOW | file | docs/reference/functions/BATTLE_TURN_FLOW.md | functions, battle, turn-order | SYS.BATTLE,SYS.RELIC,SYS.STATUS | 2026-04-09 |
| FILE.DOCS.FUNC.ENEMY_AI_FLOW | file | docs/reference/functions/ENEMY_AI_FLOW.md | functions, enemy, ai, intent | SYS.ENEMY,SYS.STATUS,SYS.EVENTS | 2026-04-09 |
| FILE.DOCS.FUNC.CARD_UI_PILES | file | docs/reference/functions/CARD_UI_AND_PILES.md | functions, cards, ui, state-machine, deck | SYS.CARD,SYS.EFFECT,SYS.MODIFIER | 2026-04-09 |
| FILE.DOCS.FUNC.MOD_STATUS_RELIC | file | docs/reference/functions/MODIFIER_STATUS_RELIC.md | functions, modifier, status, relic | SYS.MODIFIER,SYS.STATUS,SYS.RELIC | 2026-04-09 |
| FILE.DOCS.FUNC.EFFECTS_STATS | file | docs/reference/functions/EFFECTS_AND_STATS.md | functions, effects, stats | SYS.EFFECT,SYS.CARD,SYS.STATUS | 2026-04-09 |
| FILE.DOCS.FUNC.RUN_MAP_GLOBAL | file | docs/reference/functions/RUN_MAP_AND_GLOBAL.md | functions, run, map, save, rng | SYS.RUN,SYS.BATTLE,SYS.EVENTS | 2026-04-09 |

## Modular File Groups

| ID | Kind | Location | Tags | DependsOn | LastVerified |
|---|---|---|---|---|---|
| FILE.DOCS.FILESET.BATTLE_FLOW | file | docs/reference/files/BATTLE_AND_FLOW_FILES.md | files, battle, turn-order | SYS.BATTLE,SYS.ENEMY,SYS.RELIC | 2026-04-10 |
| FILE.DOCS.FILESET.CARD_EFFECT | file | docs/reference/files/CARD_AND_EFFECT_FILES.md | files, cards, ui, effects | SYS.CARD,SYS.EFFECT,SYS.MODIFIER | 2026-04-10 |
| FILE.DOCS.FILESET.ENEMY_CONTENT | file | docs/reference/files/ENEMY_CONTENT_FILES.md | files, enemies, ai, actions | SYS.ENEMY,SYS.STATUS | 2026-04-10 |
| FILE.DOCS.FILESET.STATUS_RELIC_MOD | file | docs/reference/files/STATUS_RELIC_MODIFIER_FILES.md | files, statuses, relics, modifiers | SYS.STATUS,SYS.RELIC,SYS.MODIFIER | 2026-04-10 |
| FILE.DOCS.FILESET.RUN_MAP_ROOM | file | docs/reference/files/RUN_MAP_ROOM_FILES.md | files, run, map, rooms, save | SYS.RUN,SYS.BATTLE | 2026-04-10 |
| FILE.DOCS.FILESET.DATA_GLOBAL | file | docs/reference/files/DATA_AND_GLOBAL_FILES.md | files, resources, globals, services | SYS.CARD,SYS.EVENTS,SYS.RUN | 2026-04-10 |

## Stable Function IDs (Entrypoint Set)

| ID | Kind | Location | Tags | DependsOn | LastVerified |
|---|---|---|---|---|---|
| FUNC.BATTLE.START_BATTLE | function | scenes/battle/battle.gd:start_battle | battle-start, setup | FILE.BATTLE.GD,SYS.BATTLE | 2026-04-09 |
| FUNC.PLAYER_HANDLER.START_TURN | function | scenes/player/player_handler.gd:start_turn | player-turn, mana-reset | SYS.BATTLE,SYS.RELIC,SYS.STATUS | 2026-04-09 |
| FUNC.ENEMY_HANDLER.START_TURN | function | scenes/enemy/enemy_handler.gd:start_turn | enemy-turn, queue | SYS.ENEMY,SYS.STATUS | 2026-04-09 |
| FUNC.CARD.PLAY | function | custom_resources/card.gd:play | card-play, mana, targeting | SYS.CARD,SYS.EFFECT,SYS.EVENTS | 2026-04-09 |
| FUNC.CARD_UI.PLAY | function | scenes/card_ui/card_ui.gd:play | ui-play, drag-drop | SYS.CARD,SYS.BATTLE | 2026-04-09 |
| FUNC.MODIFIER_HANDLER.GET_MODIFIED_VALUE | function | scenes/modifier_handler/modifier_handler.gd:get_modified_value | math, modifier, damage | SYS.MODIFIER,SYS.STATUS | 2026-04-09 |
| FUNC.STATUS_HANDLER.ADD_STATUS | function | scenes/status_handler/status_handler.gd:add_status | buff, debuff, stacking | SYS.STATUS,SYS.MODIFIER | 2026-04-09 |
| FUNC.RELIC_HANDLER.ACTIVATE_BY_TYPE | function | scenes/relic_handler/relic_handler.gd:activate_relics_by_type | relic-trigger, phase | SYS.RELIC,SYS.EVENTS | 2026-04-09 |
| FUNC.RUN.SAVE_RUN | function | scenes/run/run.gd:_save_run | save, persistence | SYS.RUN,SYS.EVENTS | 2026-04-09 |
| FUNC.MAP_GENERATOR.GENERATE_MAP | function | scenes/map/map_generator.gd:generate_map | procgen, progression | SYS.RUN | 2026-04-09 |
| FUNC.RNG.ARRAY_SHUFFLE | function | global/rng.gd:array_shuffle | rng, deterministic | SYS.RUN,SYS.CARD | 2026-04-09 |

## Maintenance Rule

When adding new features, add at least:
1. One system or file entry
2. One function entry for the main entrypoint
