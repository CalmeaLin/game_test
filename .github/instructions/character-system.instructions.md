---
name: deck-builder-character-system
description: "Use when designing, reviewing, or implementing characters, character abilities, character stats, starting decks, or adding new character classes."
applyTo: "characters/**,**/*character*.gd,**/*character*.tres,scenes/ui/character_selector.gd"
---

# Character System Design Guide

Applies to character design, character resources, starting decks, and character progression.

## System Overview

- **Character Resource**: `CharacterStats` resource (.tres file) defines starting deck, draftable cards, base stats
- **Character Data**: Stored in `characters/` folder (one folder per character type)
- **Starting Decks**: `{character}_starting_deck.tres` — Cards player begins with
- **Draftable Pool**: `{character}_draftable_cards.tres` — Cards available during runs
- **Character Selection**: `scenes/ui/character_selector.gd` loads all characters at startup
- **Reference**: Check existing characters (Warrior, Assassin, Wizard) for patterns

## Key Design Principles

### 1. **One Character = One Folder + Base Resource**
- Folder: `characters/warrior/`
- Base resource: `characters/warrior.tres`
- Starting deck: `characters/warrior/warrior_starting_deck.tres`
- Draftable pool: `characters/warrior/warrior_draftable_cards.tres`
- Optional cards: `characters/warrior/cards/` — Character-specific card implementations
- Naming: Singular, lowercase (warrior, not Warrior; assassin, not Assassin)

### 2. **Character Stats Define Playstyle**
- **Health**: Durability (higher = tankier, last longer)
- **Max Mana/Energy**: Action economy (higher = more card plays per turn)
- **Cards Per Turn**: Hand size (higher = more options, more RNG)
- **Starting Relic** (optional): Free passive bonus (e.g., Warrior's Healing Potion)
- Balance: Stat tradeoffs create distinct playstyles, not power tiers

### 3. **Starting Deck Is Carefully Balanced**
- Defines character identity and early gameflow
- Usually 10 cards (e.g., Warrior: 10 cards total)
- Mix of attack, defense, utility (e.g., 3 attack, 3 defense, 4 utility)
- No powerful cards (those are drafted later)
- Establishes the "baseline" from which runs diverge

### 4. **Draftable Pool Determines Character Depth**
- Should include starting deck cards + additional options
- Card rarity/power varies (common → rare progression)
- Pool size typically 15-30 unique cards (with quantities)
- Player discovers character synergies through drafted cards
- Pool can include character-specific AND shared cards

### 5. **No Permanent Progression**
- Each run is independent (character resets to base stats)
- Progression happens **within a run** (draft new cards, find relics)
- No skill trees, leveling, or cross-run upgrades
- Character choice affects run difficulty, not unlocks power

### 6. **Three Starting Characters Are Balanced, Not Alternatives**
- Each character should be viable (no "best" character)
- Different, not stronger/weaker
- Encourage replayability (different playstyles)

## Character Stats Framework

Reference values from existing characters:

| Stat | Warrior | Assassin | Wizard | Notes |
|------|---------|----------|--------|-------|
| Starting Health | 35 | 24 | 27 | Durability slider |
| Max Mana | 3 | 3 | 4 | Action economy |
| Cards/Turn | 4 | 5 | 3 | Options vs consistency |
| Starting Relic | Healing Potion | None | None | Character flavor |

**Stat Distribution Philosophy:**
- High health → fewer card plays (slower, tankier strategy)
- Low health → more card plays (faster, aggressive strategy)
- High mana → more flexibility (play multiple cards)
- More cards drawn → higher RNG variance, more options

## When Designing a New Character

**Include in your design:**

1. **Character Identity**
   - Name (singular): "Knight", "Mage", "Rogue"
   - Archetype (damage-dealer, tank, hybrid, control, etc.)
   - Flavor (thematic concept, visual style)
   - Why this character is distinct from existing ones

2. **Starting Stats**
   - Health (18-40 range, relative to others)
   - Max mana (3-5 range, relative to others)
   - Cards per turn (3-6 range, relative to others)
   - Tradeoff rationale: "High health, fewer draws = defensive playstyle"

3. **Starting Deck (8-12 cards)**
   - Composition breakdown (e.g., 3 attack, 3 defense, 2 utility, 1 draw)
   - Which cards are included and quantities
   - Why these cards establish character identity
   - Example flow: "Warrior starts with simple slash/block cards"

4. **Draftable Pool (15-30 unique cards)**
   - Total size and card distribution
   - Unique cards (character-specific) vs shared (communal pool)
   - Power progression (common → uncommon → rare)
   - Synergy opportunities (cards that work together)

5. **Starting Relic** (optional)
   - Benefits character identity (Warrior's healing, etc.)
   - Moderate power (not game-breaking)
   - Doesn't duplicate draftable relic pool

6. **Character-Specific Cards** (optional)
   - How many unique cards?
   - File structure: `characters/{character}/cards/{character}_{card_name}.gd`
   - Integration with shared card pool
   - Example: "Wizard has 5 unique spell cards, others are shared"

7. **Balance Against Other Characters**
   - Win rate should be similar to Warrior/Assassin/Wizard
   - Avg run length should be comparable
   - Difficulty scaling should feel fair
   - No stat combo that's obviously superior

## Starting Deck Design Pattern

**Warrior Starting Deck (Example):**
```
Total: 10 cards

Cards (with quantities):
- warrior_axe_attack (3×) — 6 damage, cost 1
- warrior_slash (2×) — cost 1 (attack)
- warrior_block (3×) — cost 1 (defense)
- warrior_true_strength (1×) — cost 2 (utility/combo starter)
- warrior_big_slam (1×) — cost 2 (powerful attack)

Reasoning:
- 5 attack cards (50%) = aggressive identity
- 3 defense cards (30%) = moderate defense option
- 2 utility cards (20%) = deck evolution hooks
- Costs mix of 1 and 2 = manageable mana
```

## Draftable Pool Design Pattern

**Warrior Draftable Pool (Example):**
```
Total: ~19 unique cards (some with multiple copies)

Categories:
- 3 starting deck cards (draftable again)
- 6 basic attack variants (common)
- 4 defensive cards (common/uncommon)
- 3 utility/combo enablers (uncommon/rare)
- 3 advanced strategies (rare)

Philosophy:
- Early picks: safe, predictable cards
- Mid-picks: situational synergies
- Late picks: game-changing mechanics
```

## Integration Checklist

- [ ] Character folder exists (`characters/{name}/`)
- [ ] Base character resource created (`{name}.tres`)
- [ ] Starting deck defined (`{name}_starting_deck.tres`)
- [ ] Draftable pool defined (`{name}_draftable_cards.tres`)
- [ ] Health, mana, cards/turn stats are balanced vs other characters
- [ ] Starting relic (if any) is documented
- [ ] Character-specific cards (if any) follow naming pattern
- [ ] All card references in starting/draftable decks are valid
- [ ] Character is registered in character selector
- [ ] Character can be selected, starts a run, completes battles
- [ ] Tests cover: stat distribution, deck draw, relic application
- [ ] Win rate is comparable to existing characters (with sufficient sample size)

## Balance Tips

### If Character Feels Too Strong
- Reduce starting health by 2-3
- Reduce cards per turn by 1
- Remove powerful starting relic
- Reduce draftable pool power

### If Character Feels Too Weak
- Increase starting health by 2-3
- Increase cards per turn by 1
- Add weak starting relic
- Add powerful cards to draftable pool

### If Character Playstyle Isn't Distinct
- Adjust stat tradeoffs more (e.g., very high cards, very low health)
- Add character-specific cards that enable unique strategies
- Add starting relic that changes gameplay (not just bonus damage)

## Adding a New Character (Step-by-Step)

1. **Create folder structure:**
   ```
   characters/
   └── my_character/
       ├── my_character.tres
       ├── my_character_starting_deck.tres
       ├── my_character_draftable_cards.tres
       └── cards/
           ├── my_character_power_move.gd
           └── my_character_power_move.tres
   ```

2. **Define character stats in my_character.tres:**
   - character_name
   - description
   - portrait (optional)
   - starting_deck (reference)
   - draftable_cards (reference)
   - max_health (e.g., 30)
   - max_mana (e.g., 3)
   - cards_per_turn (e.g., 4)
   - starting_relic (optional)

3. **Create starting deck (my_character_starting_deck.tres):**
   - Add 8-12 cards with quantities
   - Mix attack, defense, utility
   - Reference existing shared cards + any new ones

4. **Create draftable pool (my_character_draftable_cards.tres):**
   - Add 15-30 unique cards
   - Include starting deck cards (some duplicates OK)
   - Mix power levels (common → rare)

5. **Optional: Add character-specific cards:**
   - Create in `characters/{name}/cards/`
   - Implement gameplay logic
   - Add to starting + draftable decks

6. **Register character:**
   - Add to character selector
   - Verify appears in UI
   - Test can start run

7. **Test & Balance:**
   - Play 5-10 runs with character
   - Check win rate vs others
   - Adjust stats/pool if imbalanced
   - Verify distinct playstyle

## Common Patterns

### Stat Tradeoff: Tankiness vs Flexibility
```
Character A: 40 HP, 4 mana, 3 cards/turn
→ Defensive, fewer options, longer runs

Character B: 25 HP, 3 mana, 5 cards/turn
→ Aggressive, many options, varied gameplay
```

### Shared Card Pool with Character Twist
```
All characters share 80% of card pool
Wizard has 5 unique "spell" cards
Warrior has 5 unique "melee" cards
Assassin has 5 unique "stealth" cards
```

### Starting Relic for Character Flavor
```
Warrior: Healing Potion → sustain
Mage: Mana Battery → resource generation
Knight: Shield → protection
```

## Files to Read First

- [CharacterStats](custom_resources/CharacterStats.gd) or extended class — Character data model
- [characters/warrior/](characters/warrior/) — Full example character
- [characters/warrior/warrior_starting_deck.tres](characters/warrior/warrior_starting_deck.tres) — Deck structure
- [scenes/ui/character_selector.gd](scenes/ui/character_selector.gd) — How characters are selected
- Look for: stat values, starting deck composition, pool size
