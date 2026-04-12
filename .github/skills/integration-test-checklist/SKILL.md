---
name: integration-test-checklist
description: "Use when validating that a feature works correctly with other systems before merge or deployment."
---

# Integration Test Checklist Skill

Validate that a new feature integrates correctly with the rest of the codebase and doesn't break existing functionality. Use this workflow before final feature acceptance.

## When to Use This Skill

- ✅ After implementing a feature (Feature Maintainer output)
- ✅ Before merging code to main
- ✅ Validating that a new card/relic/enemy doesn't break existing systems
- ✅ Regression testing after major changes
- ✅ Multi-system features (card + relic interaction, battle + run flow)

**Invoke as:** `/integration-test [feature description]` or after feature implementation

---

## Phase 1: Smoke Test (5 min)

Before running deep tests, verify the feature can exist without crashing:

- [ ] Project builds/compiles without errors
- [ ] No missing dependencies or import errors
- [ ] Feature-related scenes/scripts load without exceptions
- [ ] No console warnings related to the feature
- [ ] Feature appears in UI or is accessible as intended

**If any fail:** Stop here, report blocker to Feature Maintainer

---

## Phase 2: Feature Functionality (10-15 min)

Test the feature's core behavior in isolation:

- [ ] Test happy path (normal usage scenario)
- [ ] Test sad path (error/edge case scenario)
- [ ] Test all stated requirements from feature spec
- [ ] Test with min/max values (empty, full, boundaries)
- [ ] Test async operations if applicable (no race conditions)

**Acceptance:** Feature behaves as designed spec

---

## Phase 3: System Integration (15-30 min)

Test interaction with related systems. Check documented dependencies from design spec:

### If Feature Involves Combat
- [ ] Works in normal turn order (doesn't break phases)
- [ ] Plays in player turn, executes in enemy turn (both sides)
- [ ] Interacts correctly with block/armor/damage calculations
- [ ] Statuses/modifiers don't double-apply or infinite loop
- [ ] Works when played on last card in hand
- [ ] Works when player/enemy dies mid-execution
- [ ] Victory/defeat conditions still trigger correctly

### If Feature Involves Cards
- [ ] Card appears in hand during battle
- [ ] Card can be played (not stuck disabled)
- [ ] Discard/exhaust mechanics work as expected
- [ ] Card upgrades/variants display correctly
- [ ] Tooltips and descriptions update with modifiers
- [ ] Does not appear in invalid contexts (non-combat, shop, etc.)

### If Feature Involves Relics
- [ ] Relics stack correctly if multiple instances acquired
- [ ] Relic activates in all battles (not just first)
- [ ] Relic cleanup happens when battle ends (signals disconnect)
- [ ] Relic description is visible and understandable
- [ ] Synergies/conflicts with other relics work as intended
- [ ] Selling/removing relic doesn't crash

### If Feature Involves Enemies
- [ ] Enemy appears in battles (not null/missing)
- [ ] Intent is clearly telegraphed (not blank)
- [ ] Attack/block values are reasonable (not one-shotting)
- [ ] AI decision logic is deterministic (same state = same intent)
- [ ] Defeat detection works (enemy dies, leaves battle)
- [ ] Victory condition triggered when all enemies defeat

### If Feature Involves Status Effects
- [ ] Status applies successfully to character
- [ ] Duration tracking decrements correctly
- [ ] Stacking rules work (if stackable, does stack; if not, overwrites)
- [ ] Status cleanup happens when duration expires
- [ ] Status icon displays in UI
- [ ] Interaction with damage/healing calculations is correct
- [ ] Statuses don't prevent game from ending

### If Feature Involves Run Progression
- [ ] Feature persists across battles in run (not lost on transition)
- [ ] Feature resets on new run (not carrying over between runs)
- [ ] Run can complete to victory with feature active
- [ ] Defeat detection works with feature active
- [ ] Save/load mechanics preserve feature state (if applicable)

---

## Phase 4: Performance & Stability (10 min)

Ensure feature doesn't degrade game performance:

- [ ] No frame drops when feature activates
- [ ] No memory leaks (profiler shows stable memory over 10 battles)
- [ ] Feature doesn't spam signals or events
- [ ] Multiple feature activations don't compound delay
- [ ] Game runs at target framerate with feature active (30+ fps)

**If performance concern:** Report metric (frame time, memory delta) to Feature Maintainer

---

## Phase 5: Data & State (5-10 min)

Verify feature respects game state correctly:

- [ ] Feature doesn't assume character always exists
- [ ] Feature doesn't assume battle always running (checks context)
- [ ] Feature doesn't mutate shared state without intention
- [ ] Signal disconnections happen (no dangling listeners)
- [ ] Data persists correctly if needed (card positions, relic counts, etc.)
- [ ] No hardcoded values that assume specific game state

---

## Phase 6: Cross-Feature Interactions (15-30 min)

Test feature combinations that are likely in real gameplay:

### Typical Combinations
- **Card + Relic**: Does relic synergy work as intended?
- **Card + Status**: Does status affect card behavior correctly?
- **Relic + Status**: Do they interact without conflict?
- **Enemy + Card**: Can player respond to enemy intent with this card?
- **Multiple Instances**: Does feature work when duplicated (same card played twice, 2 relics, 3 statuses)?

### Stress Test Combinations
- **10+ Relics Active**: Does system slow down? Statuses conflict?
- **Full Hand + Feature**: Does feature work with max hand size?
- **Deck Exhaustion**: Does feature fail gracefully if deck runs out?
- **Multi-Status Stack**: Do 5 different statuses interact correctly?

---

## Phase 7: Rollback & Recovery (5 min)

Ensure feature can be removed without breaking game:

- [ ] Feature cleanly removes from scene (no orphaned nodes)
- [ ] Signals are fully disconnected (no stray callbacks)
- [ ] Game state is valid after feature removal
- [ ] No permanent corruption if feature is disabled mid-battle

---

## Integration Test Report Template

Use this format when documenting test results:

```markdown
# Integration Test Report: [Feature Name]

## Test Date & Environment
- Date: YYYY-MM-DD
- Godot Version: [version]
- Test Machine: [spec notes]

## Phase Summary

| Phase | Status | Notes |
|-------|--------|-------|
| 1. Smoke Test | ✅ PASS | Builds, no errors |
| 2. Functionality | ✅ PASS | All requirements met |
| 3. System Integration | ⚠️ PARTIAL | See issues below |
| 4. Performance | ✅ PASS | 60fps maintained |
| 5. Data/State | ✅ PASS | No state corruption |
| 6. Cross-Feature | ⚠️ NEEDS WORK | See interactions below |
| 7. Rollback | ✅ PASS | Cleanly removes |

## Critical Issues (Blockers)
- **Issue:** [What broke]
- **Reproduction:** Steps to reproduce
- **Impact:** What breaks in gameplay
- **Approved Fix:** Temporary workaround or redesign needed

## Minor Issues (Nice-to-Have Fixes)
- **Issue:** [Minor problem]
- **Workaround:** [Temporary solution]
- **Priority:** Low / Medium / High (for next iteration)

## Performance Baseline
- Frame time (avg): [ms]
- Memory delta (10 battles): [MB]
- Longest frame: [ms] when [scenario]

## Cross-Feature Notes
- Works well with: [feature list]
- Minor conflict with: [feature + description]
- Synergizes unexpectedly with: [feature + positive interaction]

## Approval
- [ ] Ready for merge (all critical issues resolved)
- [ ] Approved with known issues (documented, non-blocking)
- [ ] Blocked (critical issue, needs redesign)

Tested by: [Your name]
```

---

## Quick Integration Pass (Minimum Viable)

For simple features or repeated testing:

1. ✅ **Smoke Test**: Builds, no errors?
2. ✅ **Functionality**: Works as designed?
3. ✅ **Core Integration**: Works with primary system (battle, deck, etc.)?
4. ✅ **No Blockers**: No crashes, state corruption, or performance issues?

**If all yes:** Approved. **If any no:** Run full checklist.

---

## Godot Deck Builder Integration Patterns

### Card-Related Features
- Test with all character types (Warrior, Assassin, Wizard cards)
- Test card in starting deck + drafted later
- Test card with modifiers active (strength, frailty, etc.)
- Test card with empty hand, full hand, mid-combat

### Relic-Related Features
- Test relic in first battle of run
- Test relic with other relics (common combinations)
- Test relic when acquired mid-run (if applicable)
- Test relic with character-specific interactions

### Enemy-Related Features
- Test enemy in different enemy combinations (1v1, 3-enemy room)
- Test enemy on min/max runs (easy vs hard scaling)
- Test enemy AI doesn't break character assumptions
- Test enemy death and removal from battle correctly

### Battle-Related Features
- Test across all 3 characters
- Test with different enemy types
- Test in victory and defeat scenarios
- Test in multi-turn battles (not just first turn)

### Run Progression Features
- Test persistence across battles (if feature carries over the run)
- Test reset on new run (if feature shouldn't persist)
- Test in multiple consecutive runs

---

## Common Integration Gotchas

### Signals & Memory Leaks
**Gotcha:** Signal connected in `_ready()` but never disconnected → memory leak  
**Fix:** Disconnect in `_exit_tree()` or when feature scope ends

### Shared State Mutation
**Gotcha:** Feature modifies global/shared state without considering other systems  
**Fix:** Document state assumptions in design, check for side effects

### Physics/Animation Timing
**Gotcha:** Feature doesn't account for animation time → next action starts while animation plays  
**Fix:** Use tweens/yield to wait for animation/physics before next action

### Order of Operations
**Gotcha:** Feature modifies damage before armor applied, or vice versa  
**Fix:** Respect documented calculation order (see Battle System instructions)

### Null References
**Gotcha:** Feature assumes character/player/enemy always exists → crashes in edge cases  
**Fix:** Add null checks and graceful fallbacks

---

## When to Escalate

**STOP testing if:**
- Feature breaks core game state (can't progress, all battles fail)
- Multiple unrelated systems crash (suggests deeper architectural issue)
- Performance degrades >20% (indicates optimization needed before merge)
- Test execution itself is inconsistent (race condition or timing issue)

**Action:** Report detailed findings to Feature Maintainer + architect for redesign guidance.
