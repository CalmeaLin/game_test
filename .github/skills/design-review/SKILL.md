---
name: design-review
description: "Use when reviewing feature designs for clarity, completeness, and implementation readiness before handoff to developers."
---

# Design Review Checklist Skill

Systematically validate feature designs before implementation. Use this workflow to catch ambiguities, missing edge cases, and integration gaps early.

## When to Use This Skill

- ✅ Reviewing a feature design from the Feature Design agent
- ✅ Validating designs created by human architects
- ✅ Pre-implementation quality gate to prevent rework
- ✅ Cross-team design validation

**Invoke as:** `/design-review [paste design]` or ask Feature Design agent to invoke this skill during design finalization

---

## Standard Review Checklist

### 1. **Requirements Clarity**

- [ ] Feature goals are specific and measurable
- [ ] Success criteria are testable (not subjective)
- [ ] Scope is explicitly bounded (what's IN, what's OUT)
- [ ] User/player perspective is clear (who benefits, how)
- [ ] Any vague terms are defined (e.g., "fast" has a number)

**If missing:** Request clarification before accepting design

---

### 2. **Technical Specification**

- [ ] All files to be created/modified are explicitly listed
- [ ] Code locations are exact (class name, method name, line number if possible)
- [ ] Data structures include all required fields and types
- [ ] APIs/method signatures are fully specified with parameter types
- [ ] Dependencies on other systems are documented
- [ ] Configuration/defaults are specified clearly

**If missing:** Flag as "implementation ambiguity" — designer must resolve

---

### 3. **Integration & Dependencies**

- [ ] How this feature hooks into existing systems (signals, callbacks, etc.)
- [ ] Systems that might be affected by this change are identified
- [ ] Backward compatibility concerns are addressed or acknowledged
- [ ] External dependencies (libraries, APIs, art assets) are listed
- [ ] Resource costs (memory, performance) are considered

**If missing:** This is a showstopper — designer must analyze existing architecture

---

### 4. **Edge Cases & Error Handling**

- [ ] Invalid inputs and how they're validated (or rejected)
- [ ] Boundary conditions are tested (empty lists, max values, zero/null)
- [ ] Error messages are specified (what user sees, what log contains)
- [ ] Recovery behavior is defined (retry, fallback, fail gracefully)
- [ ] Thread safety / race conditions considered (if applicable)

**If missing:** Design is incomplete — developer will guess and likely guess wrong

---

### 5. **Testing Strategy**

- [ ] Unit test coverage is outlined (which functions/methods are tested)
- [ ] Integration test scenarios are described
- [ ] Manual test checklist includes happy path + edge cases
- [ ] Performance/stress test cases identified (if relevant)
- [ ] How to verify the feature works end-to-end

**If missing:** Implementation risk is high — testing will be incomplete

---

### 6. **Implementation Risks & Gotchas**

- [ ] At least one "gotcha" is identified and explained
- [ ] Common mistakes or misconceptions are called out
- [ ] Performance implications are discussed
- [ ] Known limitations or future work is documented
- [ ] Suggested implementation order (if multi-step)

**If missing:** Developer will learn these via painful debugging

---

### 7. **Domain Alignment** *(Deck Builder Specific)*

- [ ] Feature aligns with documented system architecture (see `docs/index/PROJECT_MAP.md`)
- [ ] Naming conventions match existing code (e.g., `snake_case` for scripts)
- [ ] Paired resource pattern is used (`.gd` + `.tres`) if applicable
- [ ] One responsibility per file principle is honored
- [ ] Event-driven communication uses the signal bus (not tight coupling)

**If missing:** Code will feel out of place and hard to maintain

---

## Review Output Template

Use this structure when reporting review findings:

```markdown
# Design Review: [Feature Name]

## Status: ⚠️ [READY / NEEDS WORK / BLOCKED]

### Strengths
- Clear specification of X
- Good integration planning for Y
- Strong testing strategy

### Required Fixes (Blockers)
- **Missing edge case:** What happens when [scenario]?
- **Ambiguous:** [Section] doesn't specify [detail]
- **Integration gap:** How does this interact with [existing system]?

### Nice-to-Have Improvements
- Consider [optimization/clarification]
- Document risk around [concern]

### Questions for Designer
1. Does [assumption] hold in the current codebase?
2. Should [alternative approach] be considered?

### Final Notes
- Ready for implementation once [blocker] is resolved
- Estimated implementation complexity: [Low / Medium / High] based on [reason]
```

---

## Quick Review (5 min)

For simple features or re-reviews:

1. ✅ Requirements: Clear and bounded?
2. ✅ Code changes: Exact files and locations specified?
3. ✅ Edge cases: At least one gotcha identified?
4. ✅ No showstoppers?

**If all yes:** Approve. **If any no:** Request full review.

---

## Detailed Review (15-30 min)

Use the full checklist above. Grade each section:

- ✅ **Complete** — All items checked
- ⚠️ **Partial** — Some items missing, but workable
- ❌ **Missing** — Critical gaps, needs redesign

---

## Godot Deck Builder Domain Checklist

Add these domain-specific checks when reviewing:

### Card System Features
- [ ] Specifies if card is reusable or exhausted
- [ ] Damage/block values and how they scale
- [ ] Targeting logic (self, single enemy, all enemies)
- [ ] Related upgrades/evolutions documented
- [ ] Interaction with existing card rarities

### Battle System Features
- [ ] Turn order impact is specified (does this break normal flow?)
- [ ] Phase timing is clear (when does this execute?)
- [ ] How it interacts with block, armor, shields
- [ ] Edge case: What if player/enemy dies mid-action?

### Enemy Features
- [ ] Intent is clearly communicated (what is enemy trying to do?)
- [ ] AI decision logic is deterministic (or seeded randomness specified)
- [ ] Animations/VFX are matched with logic
- [ ] Difficulty scaling is considered

### Relic System Features
- [ ] Event hooks are specified (which signals trigger this?)
- [ ] Multiple instances of same relic (stackable or singleton?)
- [ ] Interaction with discard/exhaust mechanics
- [ ] Synergies with other relics documented

### Status/Modifier Features
- [ ] How duration is tracked (turns, actions, permanent?)
- [ ] Stacking behavior (does it stack with itself, similar statuses?)
- [ ] Visual indicator on character (how player knows it's active)
- [ ] Interaction with card play/block calculations

---

## Review Feedback Examples

### ❌ Weak Feedback
> "This doesn't feel right. It needs more work."

### ✅ Strong Feedback
> "**Missing edge case:** The design says 'prevent next attack,' but doesn't specify what happens if card is played after battle ends. This will crash the feature in the treasure room flow. Needs: either (a) disallow playing in non-combat, or (b) define graceful no-op behavior."

---

## When to Stop and Escalate

**STOP the review if:**
- Design contradicts existing documentation (escalate to Feature Maintainer + architect)
- Feature requires breaking existing APIs (architectural decision needed)
- Test strategy is impossible (indicates design flaw)
- Multiple "expert guesses required" (design is premature)

**Action:** Ask designer for clarification or loop in architect for decision.
