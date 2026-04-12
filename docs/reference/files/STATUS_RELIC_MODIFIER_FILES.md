# Status, Relic, and Modifier File Reference

- Group ID: FILESET.STATUS_RELIC_MOD
- LastVerified: 2026-04-10

## Scope

Files implementing runtime stat mutation systems: statuses, relics, and modifiers.

## Key Files

### scenes/status_handler/status_handler.gd
### scenes/status_handler/status_ui.gd
- Responsibilities:
  - Apply statuses by phase
  - Handle stacking/duration and status UI reflection

### statuses/*.gd
- Responsibilities:
  - Status-specific behavior logic (e.g. Muscle, Exposed, True Strength)

### scenes/relic_handler/relic_handler.gd
### scenes/relic_handler/relic_ui.gd
### scenes/relic_handler/relics_control.gd
### scenes/relic_handler/relic_tooltip.gd
- Responsibilities:
  - Relic ownership, activation scheduling, and display interactions

### relics/*.gd
- Responsibilities:
  - Relic-specific activation behavior and event-based wiring

### scenes/modifier_handler/modifier_handler.gd
### scenes/modifier_handler/modifier.gd
### scenes/modifier_handler/modifier_value.gd
- Responsibilities:
  - Numerical adjustment pipeline for damage, block, mana cost, etc.

### custom_resources/status.gd
### custom_resources/relic.gd
- Responsibilities:
  - Base schema and extension hooks for statuses and relics

## Related Function Reference

- `../functions/MODIFIER_STATUS_RELIC.md`
