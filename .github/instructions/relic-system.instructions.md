---
name: deck-builder-relic-system
description: "Use when designing, reviewing, or implementing relics, passive effects, relic synergies, or persistent modifiers."
applyTo: "relics/**,**/*relic*.gd,**/*relic*.tres,custom_resources/relic.gd"
---

# Relic System Design Guide

Applies to relics, passive effects, relic synergies, and persistent modifiers throughout a run.

## System Overview

- **Relic Base**: `custom_resources/relic.gd` — Base class for all relics
- **Relic Implementations**: `relics/` folder — Specific relic behaviors
- **Relic Holder**: Managed by player/character per run
- **Signal Integration**: Relics hook into global events to listen for triggers
- **Reference**: Check [extra_content_readme.md](extra_content_readme.md) for step-by-step relic tutorials

## Key Design Principles

### 1. **Relics Are Persistent Modifiers**
- Picked up once per run, carried to end
- Effect applies to **every battle in that run**
- Multiple instances possible (same relic can stack)
- Sold back for gold if needed (usually half value)

### 2. **Event-Driven Hooks**
- Relics listen to signals: `on_card_play`, `on_damage_taken`, `on_end_turn`, etc.
- No direct modification of card/enemy/battle — purely reactive
- Stateless (relic logic doesn't maintain complex state between battles)
- Callback pattern: Relic registers listener on `_ready()`, cleans up on battle end

### 3. **One Relic = One File Pair**
- Script: `relics/relic_name.gd`
- Resource: `relics/relic_name.tres`
- Name pattern: `relic_` prefix (relic_ring_of_power.gd)
- The .tres file holds art/description/flavor

### 4. **Rarity & Power Scaling**
- Common: +5% bonus or small flat bonus
- Uncommon: +10% bonus or moderate synergy
- Rare: +20% bonus or powerful synergy with costs
- Legendary: Game-changing mechanics or restrictions

### 5. **Clarity Over Power**
- Effect must be understandable in one sentence (in its description)
- Complexity is okay, but hidden complexity isn't
- Document all interactions (card draw, status application, etc.)
- Avoid "magic value" effects

## When Designing a Relic

**Include in your design:**

1. **Relic Identity**
   - Name (singular, evocative): "Ring of Power", "Hollow Crown"
   - Rarity tier (Common, Uncommon, Rare, Legendary)
   - Flavor (what does this represent thematically?)

2. **Effect Trigger**
   - What event triggers this relic? (card play, damage, turn end, card draw, etc.)
   - Is it on-demand or automatic?
   - Single trigger or always listening?

3. **Effect Behavior**
   - What does it do when triggered? (bonus damage, card draw, status application, etc.)
   - Numeric values: base effect and scaling (if any)
   - Conditions: "only when X", "if Y is true", etc.

4. **Multiple Instances**
   - Can player have 2+ of this relic?
   - If yes, does effect stack (2x bonus) or trigger independently?
   - Cap any stacking if it breaks game balance

5. **Synergies & Conflicts**
   - Which other relics/cards does this combo with?
   - Any relics it conflicts with or makes redundant?
   - Character-specific interactions?

6. **Edge Cases**
   - What if relic is acquired mid-run (sometimes applicable)?
   - What if the trigger never happens (dead relic in shop)?
   - Interaction with discard/exhaust (card cycle mechanics)?
   - Battle end cleanup (signal unregistration, state reset)?

7. **File Structure**
   - Script: `relics/relic_ring_of_power.gd`
   - Resource: `relics/relic_ring_of_power.tres`
   - No character folder (relics are global, available to all characters)

## Common Patterns

### Simple Bonus (Flat Modifier)
```gdscript
# relics/relic_wisdom_stone.gd
extends Relic

const CARD_DRAW_BONUS = 1

func _ready() -> void:
    description = "Draw 1 additional card each turn."
    
    # Hook into end-turn event
    battle_events.turn_ended.connect(_on_turn_ended)

func _on_turn_ended() -> void:
    player.draw_cards(CARD_DRAW_BONUS)

func _exit_tree() -> void:
    # Clean up signal when battle ends
    if battle_events:
        battle_events.turn_ended.disconnect(_on_turn_ended)
```

### Damage Scaling
```gdscript
# relics/relic_sharpened_blade.gd
extends Relic

const DAMAGE_MULTIPLIER = 1.1  # 10% more damage

func _ready() -> void:
    description = "Cards deal 10% more damage."
    battle_events.action_played.connect(_on_action_played)

func _on_action_played(card: Card) -> void:
    # Modify damage of card this turn
    var old_damage = card.damage
    card.damage = int(old_damage * DAMAGE_MULTIPLIER)
```

### Conditional Trigger
```gdscript
# relics/relic_counter_attack.gd
extends Relic

const COUNTER_DAMAGE = 5

func _ready() -> void:
    description = "Whenever you take damage, deal 5 damage back."
    battle_events.player_damaged.connect(_on_player_damaged)

func _on_player_damaged(amount: int) -> void:
    if amount > 0:
        # Counter attack
        battle.deal_damage_to_enemy(COUNTER_DAMAGE)
```

## Integration Checklist

- [ ] Relic extends `custom_resources/relic.gd`
- [ ] Relic file pair exists (script + .tres resource)
- [ ] Description is clear and one sentence (if possible)
- [ ] Event hooks are explicit (what signal triggers this?)
- [ ] Signal cleanup happens when battle ends (`_exit_tree` or explicit disconnect)
- [ ] Multiple instances behavior is documented
- [ ] All numeric values are constants (not magic numbers)
- [ ] Synergies and conflicts are noted
- [ ] Edge cases identified (dead relics, stacking, cleanup)
- [ ] Naming follows `relic_` prefix pattern
- [ ] Tests cover: normal activation, multiple instances, edge cases
- [ ] Balance considered relative to other relics

## Balance Framework

| Rarity | Power Level | Examples |
|--------|------------|----------|
| Common | +5% bonus | Extra 1 card draw per turn |
| Uncommon | +10% bonus, situational | 15% damage boost vs specific enemy type |
| Rare | +20% bonus or synergy | Card draw + damage scaling combo |
| Legendary | Game-changing or loss condition | Execute ability at low health (risky) |

Check existing relics in `relics/` folder for balance reference.

## Files to Read First

- [custom_resources/relic.gd](custom_resources/relic.gd) — Relic base class
- [relics/](relics/) — Example relic implementations
- [extra_content_readme.md](extra_content_readme.md) — Step-by-step tutorial for adding relics
- Look for: signal hookup patterns, cleanup, multiinstance handling
