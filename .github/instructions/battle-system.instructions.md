---
name: deck-builder-battle-system
description: "Use when designing, reviewing, or implementing battle flow, turn structure, phase management, or combat mechanics."
applyTo: "**/*battle*.gd,scenes/battle/**,docs/systems/BATTLE_SYSTEM.md"
---

# Battle System Design Guide

Applies to battle flow, turn structure, phase management, and combat mechanics.

## System Overview

- **Battle Controller**: `scenes/battle/battle.gd` orchestrates overall flow
- **Player/Enemy**: `scenes/battle/player.gd` and `scenes/battle/enemy.gd` manage health, stats, effects
- **Turn System**: `scenes/battle/turn_handler.gd` manages turn order and phase transitions
- **Reference**: Read [docs/systems/BATTLE_SYSTEM.md](docs/systems/BATTLE_SYSTEM.md) before designing

## Key Design Principles

### 1. **Battle Phases Are Explicit**
- **Action Phase**: Player chooses card to play
- **Execute Phase**: Card effects resolve in order
- **Enemy Phase**: Enemy AI makes decision and acts
- **End-of-Turn Phase**: Cleanup (reduce duration statuses, resolve end-of-turn effects)
- Each phase has entry/exit signals that systems hook into

### 2. **Turn Order Is Sacred**
- One turn = Player action + Enemy action + Cleanup
- No parallel actions (sequential, not concurrent)
- Interrupts are resolved in defined order
- Turn counter increments only at end-of-turn

### 3. **Health/Block System Is Strict**
- **Block**: Temporary damage reduction, cleared each turn
- **Health**: Permanent damage, must escape battle if 0
- **Armor**: Persistent damage reduction (relics, statuses)
- Calculation: `incoming_damage - block - armor` = actual health loss
- Features must respect this calculation order

### 4. **Events Drive State Transitions**
- Battle emits signals at key points: `turn_started`, `action_played`, `enemy_acted`, `turn_ended`
- Systems listen to signals, don't call each other directly
- New features hook into battle events, not modify battle.gd directly

### 5. **Feature Isolation**
- New battle mechanics should not require modifying `battle.gd`
- Create new signal handlers in separate files if possible
- Add hooks to existing signals rather than new logic branches

## When Designing Battle Mechanics

**Include in your design:**

1. **Phase Integration**
   - Which phase(s) does this affect?
   - Does it interrupt the normal phase flow or operate within it?
   - Does it require new signals or hook into existing ones?

2. **Turn Timing**
   - When exactly does this trigger (start of turn, during action, end of turn)?
   - Order relative to other effects (before block calculation, after)?
   - Does it count toward turn limit?

3. **Player/Enemy Impact**
   - Does it affect both, or just one?
   - Are the implementations different?
   - Any asymmetries the player needs to understand?

4. **Signal Choreography**
   ```
   Sample flow for "on enemy attack" mechanic:
   1. battle.enemy_action_started
   2. enemy.attempt_attack()
   3. battle.enemy_attack_executed
   4. [Your feature triggers here]
   5. battle.player_takes_damage
   6. player.damage_taken_signal
   ```

5. **Edge Cases**
   - What if player dies mid-attack execution?
   - What if enemy dies while preparing action?
   - What if a mechanic removes the thing it's supposed to affect?
   - Infinite loops (status triggers status, etc.)?

6. **State Mutations**
   - Which systems does this read from (health, block, statuses)?
   - Which does it mutate (add/remove status, change turn order)?
   - Ordering: mutations that happen first might affect later calculations

## Common Patterns

### Listen to Battle Signal
```gdscript
# Feature that triggers on player taking damage
func _on_player_damage_taken(amount: int) -> void:
    if some_condition:
        apply_counter_effect()

# In _ready():
battle.player_damage_taken.connect(_on_player_damage_taken)
```

### Modifier to Damage Calculation
```gdscript
# Relic that modifies incoming damage
func calculate_incoming_damage(base_damage: int) -> int:
    if has_specific_status:
        return base_damage * 1.5  # 50% more damage taken
    return base_damage
```

### New Phase Action
```gdscript
# Feature that adds an action in end-of-turn phase
func _on_turn_ending() -> void:
    # Do cleanup specific to this feature
    resolve_delayed_effects()

# In _ready():
battle.turn_ending.connect(_on_turn_ending)
```

## Integration Checklist

- [ ] Feature hooks into existing battle signals (doesn't modify battle.gd)
- [ ] Phase timing is clear and documented
- [ ] Damage calculation order is respected (block → armor → health)
- [ ] Turn counter interactions are specified
- [ ] Edge cases identified (death during action, state removal)
- [ ] Signal dependencies mapped (what signals trigger this feature?)
- [ ] Both player and enemy behavior documented (if applicable)
- [ ] Tests cover normal flow, edge cases, signal order
- [ ] No race conditions (e.g., multiple features modifying HP simultaneously)
- [ ] Feature doesn't break existing battle flow

## Files to Read First

- [scenes/battle/battle.gd](scenes/battle/battle.gd) — Battle controller
- [docs/systems/BATTLE_SYSTEM.md](docs/systems/BATTLE_SYSTEM.md) — Full battle architecture
- [scenes/battle/turn_handler.gd](scenes/battle/turn_handler.gd) — Turn/phase management
- Search for: `battle.turn_started.connect` — See how existing features hook in
