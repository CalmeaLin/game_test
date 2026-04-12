---
name: deck-builder-enemy-system
description: "Use when designing, reviewing, or implementing enemies, enemy AI, enemy intents, or enemy behaviors."
applyTo: "enemies/**,**/*enemy*.gd,**/*enemy*.tres,**/*ai*.gd"
---

# Enemy System Design Guide

Applies to enemies, enemy AI, intents, and enemy-specific mechanics.

## System Overview

- **Enemy Base**: `scenes/battle/enemy.gd` — Health, intents, AI orchestration
- **Enemy Types**: `enemies/` folder — Specific enemy implementations
- **AI Behavior**: Each enemy implements `get_intent()` for decision making
- **Intents**: Visual communication of enemy actions (attack, block, special)
- **Reference**: Read [docs/systems/BATTLE_SYSTEM.md](docs/systems/BATTLE_SYSTEM.md) for context

## Key Design Principles

### 1. **Intent Is King**
- Enemy decisions are **visible 1 turn in advance** (telegraphed)
- Intent types: Attack, Block, Status, Special, Pass
- Intent amount: Damage/block value shown to player
- Uncertainty is forbidden (no "might do X or Y" — must be deterministic)

### 2. **AI Is Deterministic**
- `get_intent()` returns the same decision given same state
- Randomness is allowed but must be **seeded** (use battle.rng)
- Scaling: Easy enemies use simpler tactics, hard enemies use complex combos
- No AI learning/adaptation within a battle

### 3. **One Enemy Type = One File**
- Script: `enemies/bat.gd`
- Resource: `enemies/bat.tres` (optional, for stats only)
- Name pattern: Singular, descriptive (bat, crab, toxic_ghost)
- Extends `scenes/battle/enemy.gd`

### 4. **Stats Are Configuration**
- Base HP, attack power, block amount: Set in script or .tres file
- Scaling with difficulty: Handled by hunt/map system, not enemy
- Do not hardcode values — use constants at top of file
- Example: `const BASE_DAMAGE = 8` (not `do_damage(8)`)

### 5. **Special Abilities Are Rare**
- Most enemies: Rotate between Attack, Block, Pass
- Special abilities: Only for "boss" tier enemies
- Abilities should be understandable by player at a glance
- Avoid complex multi-step logic

## When Designing an Enemy

**Include in your design:**

1. **Enemy Identity**
   - Name and archetype (bruiser, rogue, caster, etc.)
   - Difficulty tier (common, elite, boss)
   - Expected encounter context (dungeon, elite room, hunt)

2. **Stats**
   - Base health
   - Base damage (per attack)
   - Base block amount (if blocked type)
   - Any special stat (poison generation, armor, etc.)

3. **Behavior Pattern**
   - Decision tree: "If X, do Y; else do Z"
   - Intent distribution: When do they attack vs block vs other?
   - Threat level: How dangerous is this enemy 1v1?
   - Example: "10% chance attack every turn, 20% chance block, 70% chance pass"

4. **Attack Telegraphing**
   - `get_intent()` must return clear Intent with amount
   - Intent visual: Icon + number (matches UI expectations)
   - Player should see "Enemy Attack 12" and prepare block

5. **Edge Cases**
   - What if enemy health is low (execute maneuver)?
   - What if many relics are active (simplify decisions)?
   - What if already blocked next turn (adjust intent)?
   - Interaction with player statuses (fear, stun, etc.)?

6. **File Structure**
   - Script: `enemies/[name].gd`
   - Optional resource: `enemies/[name].tres`
   - Naming: `toxic_ghost.gd`, not `ToxicGhost.gd`

## Common Patterns

### Simple Enemy (Attack/Block Rotation)
```gdscript
# enemies/bat.gd
extends Enemy

const BASE_DAMAGE = 5
const BASE_HP = 20

func _ready() -> void:
    max_health = BASE_HP
    health = max_health

func get_intent() -> Intent:
    # Simple pattern: 2 attacks, 1 block
    var attack_count = battle.turn_count % 3
    
    if attack_count < 2:
        return Intent.create_attack(BASE_DAMAGE)
    else:
        return Intent.create_block(4)
```

### Complex Enemy (Decision-Based AI)
```gdscript
# enemies/boss.gd
extends Enemy

func get_intent() -> Intent:
    # Adapt to battle state
    if health < max_health * 0.3:
        # Low health: Execute finishing move
        return Intent.create_special("deathblow", 25)
    elif player.has_status("vulnerable"):
        # Exploit weakness
        return Intent.create_attack(BASE_DAMAGE * 1.5)
    else:
        # Default: Prepare attack
        return Intent.create_attack(BASE_DAMAGE)
```

### Enemy with Special Ability
```gdscript
# enemies/toxic_ghost.gd
extends Enemy

const POISON_DAMAGE = 2

func get_intent() -> Intent:
    if battle.turn_count % 4 == 0:
        # Every 4 turns: poison instead of attack
        return Intent.create_special("poison", POISON_DAMAGE)
    else:
        return Intent.create_attack(BASE_DAMAGE)
```

## Integration Checklist

- [ ] Enemy extends `scenes/battle/enemy.gd`
- [ ] `get_intent()` returns a valid Intent
- [ ] All stats are constants, not magic numbers
- [ ] Intent telegraphing is clear to player
- [ ] Decision logic is deterministic (or seeded RNG)
- [ ] Edge cases documented (low health, scaled difficulty, special interactions)
- [ ] Attack/block amounts are reasonable for game balance
- [ ] No hard references to player/battle state (use battle singleton)
- [ ] Tests cover multiple turns of behavior
- [ ] Scaling with difficulty tier is considered

## Balance Considerations

- **Easy**: Single, predictable attack/block pattern
- **Normal**: Mix of attack, block, pass with some variation
- **Hard**: Adaptive decisions based on player state
- **Boss**: Special mechanics, telegraphing of major moves

Check existing enemies in `enemies/` folder for reference implementations.

## Files to Read First

- [scenes/battle/enemy.gd](scenes/battle/enemy.gd) — Enemy base class
- [docs/systems/BATTLE_SYSTEM.md](docs/systems/BATTLE_SYSTEM.md) — Enemy intent system
- [enemies/](enemies/) — Example enemy implementations
- Look for: intent patterns, stat ranges, complexity levels
