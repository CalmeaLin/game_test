---
name: deck-builder-status-system
description: "Use when designing, reviewing, or implementing statuses, buffs, debuffs, modifiers, or status effects in combat."
applyTo: "statuses/**,**/*status*.gd,**/*status*.tres,custom_resources/status.gd"
---

# Status System Design Guide

Applies to statuses, buffs, debuffs, and temporary combat modifiers.

## System Overview

- **Status Base**: `custom_resources/status.gd` — Base class for all statuses
- **Status Implementations**: `statuses/` folder — Specific status behaviors
- **Status Container**: Applied to characters, tracked per turn
- **Effect Application**: Triggered by cards, enemies, or effects system
- **Reference**: Check existing statuses in `statuses/` for patterns

## Key Design Principles

### 1. **Statuses Are Temporary**
- **Duration-based**: Tracks turns remaining (3 turns of armor, etc.)
- **Permanent-during-run**: Some statuses never expire (until run ends)
- **One-time effects**: Trigger once, then remove
- Duration is managed by battle system, not status itself

### 2. **Stacking Behavior Is Explicit**
- **Stacking**: Multiple instances of same status (e.g., 3× Poison)
- **Overwrite**: New application replaces old (e.g., Curse, Stun)
- **Cap**: Some statuses max out (armor caps at 50, etc.)
- Design **must** specify which behavior

### 3. **One Status = One File**
- Script: `statuses/poison.gd`
- Resource: `statuses/poison.tres` (optional, for art/description)
- Name pattern: Singular, descriptive (poison, armor, strength)
- Extends `custom_resources/status.gd`

### 4. **Statuses Modify Calculations, Don't Direct Change**
- Status provides modifier (armor adds to damage reduction)
- Status doesn't directly call `take_damage()`
- During action phase: Calculate damage → apply armor → subtract block → apply shield
- Status is a **contributor to calculation**, not an **action executor**

### 5. **Visual & Mechanical Clarity**
- Each status has a clear icon/indicator in UI
- Player immediately understands "what this does"
- Duration is shown (3 turns remaining, permanent, etc.)
- Stacking count is visible if stackable

## When Designing a Status

**Include in your design:**

1. **Status Identity**
   - Name (singular, clear): "Poison", "Armor", "Frailty"
   - Type (buff, debuff, neutral): For UI/player understanding
   - Visual indicator: Icon style, color (red=debuff, blue=buff)

2. **Effect Trigger**
   - Is it automatic (applies to character, triggers per action)?
   - Is it conditional ("only when attacked")?
   - Does it trigger once or repeatedly?
   - Is it controlled by player or enemy?

3. **Mechanics**
   - What does it do? (reduce damage, increase damage taken, etc.)
   - Numeric value: Base and scaling (if applies with modifiers)
   - How it interacts with other systems (damage calc, card play, etc.)

4. **Duration Tracking**
   - How long does it last? (number of turns, permanent, one-time)
   - Counted per-turn or per-action?
   - Example: "Strength (4 turns)" → turn 1, 2, 3, 4, then expires

5. **Stacking Behavior**
   - Can player have 2+ of this status?
   - If yes: Does it add (3 Poison = 3× damage)? Or cap (max 5)?
   - If no: Does new application replace duration or do nothing?

6. **Mechanical Edge Cases**
   - What if character dies while status is active?
   - What if status effect triggers another status (infinite loop)?
   - What if status duration expires during action execution?
   - Interaction with temporary effects (one-time stun vs ongoing poison)?

7. **File Structure**
   - Script: `statuses/poison.gd`
   - Resource: `statuses/poison.tres`
   - No character folder (statuses are global)

## Common Patterns

### Simple DoT (Damage Over Time)
```gdscript
# statuses/poison.gd
extends Status

const DAMAGE_PER_TURN = 2

func _ready() -> void:
    name = "Poison"
    max_duration = 3
    stackable = true  # Multiple poisons can stack
    
    battle_events.turn_ended.connect(_on_turn_ended)

func _on_turn_ended() -> void:
    # Apply poison damage
    owner.take_damage(DAMAGE_PER_TURN)
    
    # Decrease remaining turns
    duration -= 1
    if duration <= 0:
        queue_free()

func _exit_tree() -> void:
    if battle_events:
        battle_events.turn_ended.disconnect(_on_turn_ended)
```

### Armor/Shield (Damage Reduction)
```gdscript
# statuses/armor.gd
extends Status

const ARMOR_VALUE = 10

func _ready() -> void:
    name = "Armor"
    max_duration = 2
    stackable = true  # Multiple armor layers

func apply_damage_reduction(damage: int) -> int:
    # Armor reduces incoming damage
    return max(0, damage - ARMOR_VALUE)

# Hook this into damage calculation (in battle.gd):
# incoming_damage = armor_status.apply_damage_reduction(incoming_damage)
```

### Buff (Damage Boost)
```gdscript
# statuses/strength.gd
extends Status

const DAMAGE_MULTIPLIER = 1.5

func _ready() -> void:
    name = "Strength"
    max_duration = 1  # One turn only
    stackable = false  # Last strength overwrites

func modify_card_damage(base_damage: int) -> int:
    return int(base_damage * DAMAGE_MULTIPLIER)
```

### Debuff (Vulnerability)
```gdscript
# statuses/vulnerable.gd
extends Status

const DAMAGE_MULTIPLIER = 1.2

func _ready() -> void:
    name = "Vulnerable"
    max_duration = 2
    stackable = true  # Each vulnerability layer increases damage taken

func apply_damage_multiplier() -> float:
    # Each stack increases multiplier
    return 1.0 + (stack_count * 0.1)  # 10% per stack
```

## Integration Checklist

- [ ] Status extends `custom_resources/status.gd`
- [ ] Status file pair exists (script + .tres resource, if needed)
- [ ] Name, description, and icon are clear and consistent
- [ ] Duration is explicit (number of turns or permanent)
- [ ] Stacking behavior is documented and enforced
- [ ] All numeric values are constants (not magic numbers)
- [ ] Edge cases identified (death, status-applying-status, cleanup)
- [ ] Signal cleanup happens (`_exit_tree` or disconnect)
- [ ] Mechanical triggers are clear ("end of turn", "card play", etc.)
- [ ] Tests cover: normal application, stacking, duration expiry, edge cases
- [ ] Interaction with damage calculation clearly defined
- [ ] Balance considered relative to other statuses

## Application Rules

- **Damage Reduction**: Applied before health subtraction
- **Damage Boost**: Applied after card draw, during action execution
- **One-Time**: Trigger, then remove automatically
- **Permanent**: Only removed by explicit expiry or special effect

## Files to Read First

- [custom_resources/status.gd](custom_resources/status.gd) — Status base class
- [statuses/](statuses/) — Example status implementations
- [docs/systems/BATTLE_SYSTEM.md](docs/systems/BATTLE_SYSTEM.md) — How statuses fit in battle
- Look for: duration handling, stacking patterns, signal cleanup
