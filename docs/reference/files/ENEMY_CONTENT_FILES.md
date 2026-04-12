# Enemy Content File Reference

- Group ID: FILESET.ENEMY_CONTENT
- LastVerified: 2026-04-10

## Scope

Enemy data/content files and AI action implementations by enemy type.

## Key Files

### enemies/bat/*
- Includes:
  - `bat_stats.tres`
  - `bat_attack_action.gd`
  - `bat_block_action.gd`
- Responsibilities:
  - Basic enemy behavior and action sequencing

### enemies/crab/*
- Includes:
  - `crab_stats.tres`
  - `crab_attack_action.gd`
  - `crab_block_action.gd`
  - `crab_mega_block_action.gd`
- Responsibilities:
  - Conditional defensive behavior and higher survivability pattern

### enemies/toxic_ghost/*
- Includes:
  - `toxic_ghost_stats.tres`
  - `toxic_ghost_attack_action.gd`
  - `toxic_ghost_block_action.gd`
  - `toxic_ghost_muscle_action.gd`
  - `toxic_ghost_muscle_buff_action.gd`
- Responsibilities:
  - Status-centric AI behavior and scaling buffs

### scenes/enemy/enemy_action.gd
### scenes/enemy/enemy_action_picker.gd
- Responsibilities:
  - Base action model and action selection algorithm

## Content Notes

- Enemy behavior is split into:
  - Data (`*_stats.tres`)
  - Action scripts (`*_action.gd`)
  - Runtime orchestration (`scenes/enemy/*.gd`)

## Related Function Reference

- `../functions/ENEMY_AI_FLOW.md`
