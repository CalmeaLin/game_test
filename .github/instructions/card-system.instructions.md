---
name: deck-builder-card-system
description: "Use when designing, reviewing, or implementing features related to cards, card effects, card data, targeting, or card play mechanics."
applyTo: "**/*card*.gd,**/*card*.tres,characters/**,common_cards/**"
---

# Card System Design Guide

Applies to all card-related features, card effects, and card mechanics in the Deck Builder.

## System Overview

- **Card Data**: Defined in `custom_resources/card.gd` (base class) and `.tres` files
- **Card Play**: Managed by `scenes/battle/card_pile.gd` and targeting system
- **Card Effects**: Individual effect executors in `effects/` folder
- **Characters**: Character-specific cards in `characters/` folders
- **Reference**: Read [docs/systems/CARD_SYSTEM.md](docs/systems/CARD_SYSTEM.md) before designing

## Key Design Principles

### 1. **One Card = One File Pair**
- Script file: `characters/warrior/cards/warrior_slash.gd`
- Resource file: `characters/warrior/cards/warrior_slash.tres`
- Base class: Extends `custom_resources/card.gd`
- Keep logic minimal — delegate to effects system

### 2. **Card Properties Are Immutable (At Design Time)**
- Card cost, name, description: Set in `.tres` file, not modified at runtime
- Upgrade variants: Separate card files or rarity tier system
- Dynamic values (damage, block): Calculated via `calculate_stat()` with modifiers
- Config: Use `card.tres` inspect properties, not hardcoded values

### 3. **Card Effects Are Composable**
- Card play delegates to effects system: `for effect in card.effects: effect.execute()`
- One effect type per file: `damage_effect.gd`, `draw_effect.gd`, `status_effect.gd`
- Effects are stateless executors (no complex logic)
- Complex sequences: Orchestrate in card script, not in effects

### 4. **Targeting Is Declarative**
- Card specifies target type: `self`, `single_enemy`, `all_enemies`, `player`
- Targeting UI is driven by card.target_type
- Custom targeting: Create new target_type constant, implement in targeting system
- No position-based targeting (this is card-centric, not board-based)

### 5. **Card State Is Transient**
- In-hand state: Managed by card_pile.gd
- Played state: Card is discarded/exhausted after execution
- Upgrade state: Tracked in character or relic system, not on card object
- Mutations (corruption, upgrade): Create new card resource, don't modify original

## When Designing a New Card Feature

**Include in your design:**

1. **Card Identity**
   - Which character(s)?
   - Rarity tier (Common, Uncommon, Rare)?
   - Cost in energy/action points?

2. **Mechanics**
   - Primary effect (damage/block/draw/status)?
   - Secondary effects (triggering conditions, scaling)?
   - Upgrade path (how does it evolve)?

3. **Data Structure**
   ```
   Resource: warrior_slash_v2.tres
   - name: "Slash"
   - cost: 1
   - description: "Deal 6 damage. Generates 2 block."
   - effects: [DamageEffect, BlockEffect]
   - damage_base: 6
   - block_base: 2
   - rarity: Rarity.UNCOMMON
   ```

4. **Scaling/Modifiers**
   - How does card damage/block scale with character stats?
   - Does it interact with relics (multipliers, bonuses)?
   - Is there a cap or diminishing return?

5. **Edge Cases**
   - What if player dies after playing this card?
   - What if targeted enemy dies mid-effect execution?
   - Does card work in non-combat scenarios (shop, events)?
   - Interaction with discard/exhaust mechanics

6. **File Locations**
   - Script: `characters/[CHARACTER]/cards/[card_name].gd`
   - Resource: `characters/[CHARACTER]/cards/[card_name].tres`
   - Naming: `{character}_{card_effect}.gd` (e.g., `warrior_slash.gd`)

## Common Patterns

### Basic Card (Just Effects)
```gdscript
# warrior_slash.gd
extends Card

func _ready() -> void:
    cost = 1
    effects = [DamageEffect.new(6), BlockEffect.new(2)]
```

### Card with Conditional Scaling
```gdscript
# assassin_poison.gd
extends Card

func calculate_stat(stat_name: String) -> int:
    var base = super.calculate_stat(stat_name)
    # Scale poison damage with character agility
    if stat_name == "damage":
        return base + character.agility
    return base
```

### Card with Relic Synergy
```gdscript
# relic_synergy_card.gd
extends Card

func execute() -> void:
    # Check if player has specific relic
    if player.has_relic("relic_name"):
        # Bonus behavior triggered by relic
        pass
```

## Integration Checklist

- [ ] Card extends `custom_resources/card.gd`
- [ ] Card file pair exists (script + .tres resource)
- [ ] Cost and description are accurate in .tres file
- [ ] Effects are composed (not hard-coded in card)
- [ ] Targeting type explicitly set (self/single/all/player)
- [ ] Edge cases documented (death, target loss, non-combat)
- [ ] Naming follows `{character}_{effect_type}.gd` pattern
- [ ] Tests cover base damage/block + scaled values
- [ ] Relic interactions are documented (if any)
- [ ] Upgrade path is clear (or explicitly "no upgrades")

## Files to Read First

- [custom_resources/card.gd](custom_resources/card.gd) — Card base class
- [docs/systems/CARD_SYSTEM.md](docs/systems/CARD_SYSTEM.md) — Full card architecture
- [characters/warrior/cards/](characters/warrior/cards/) — Example card implementations
