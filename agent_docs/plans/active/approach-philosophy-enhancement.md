# Plan: Approach & Philosophy Enhancement

**Status**: Complete
**Started**: 2026-01-18
**Completed**: 2026-01-18
**Effort Level**: THOROUGH

## Goal
Add structured questioning, confidence signaling, and adversarial review to make the system self-correcting and user-aligned.

---

## Progress Tracker

| Phase | Description | Status | Files Modified |
|-------|-------------|--------|----------------|
| 1 | Confidence Signaling System | Complete | `conventions.md`, `isc-tracker/SKILL.md` |
| 2 | Strategic Questioning Framework | Complete | New: `intent-discovery/SKILL.md`, `CLAUDE.md` |
| 3 | Red Team Agent | Complete | New: `agents/red-team.md` |
| 4 | Research Termination Criteria | Complete | `research-tracker/SKILL.md` |
| 5 | Quality Evaluation | Complete | `verify/SKILL.md` |
| 6 | Feedback Loop / Retrospective | Complete | `memory/SKILL.md` |

---

## Summary of Changes

### Phase 1: Confidence Signaling
- Added Confidence Scale to `agent_docs/conventions.md` (Certain/Confident/Uncertain/Speculative)
- Updated `isc-tracker/SKILL.md` to include confidence per requirement
- Added confidence output format template

### Phase 2: Strategic Questioning
- Created `.claude/skills/intent-discovery/SKILL.md` with:
  - Three-layer intent model (Said → Meant → Need)
  - Strategic Keypoints (when to ask)
  - Question Types (Goal, Constraint, Context, Priority, Challenge)
- Updated `CLAUDE.md` with Strategic Keypoints section

### Phase 3: Red Team Agent
- Created `.claude/agents/red-team.md` with:
  - Mission: Find flaws in plans and implementations
  - 5-section checklist (Assumptions, Edge Cases, Alternatives, User Alignment, Failure Modes)
  - Severity classification (Critical, Important, Minor)
  - Integration points in workflow

### Phase 4: Research Termination
- Updated `research-tracker/SKILL.md` with:
  - Stop criteria (Convergence, Saturation, Clarity, Sufficiency)
  - Flag criteria (Conflict, Sparse, High Stakes, Novel Domain)
  - Unknown criteria (No Sources, Too Novel, Requires Primary Research)

### Phase 5: Quality Dimensions
- Updated `verify/SKILL.md` with:
  - 5 quality dimensions (Correctness, Completeness, Consistency, Clarity, Economy)
  - Quality assessment output format
  - Quality criteria definitions

### Phase 6: Retrospective
- Updated `memory/SKILL.md` with:
  - Session retrospective template
  - What Worked / Friction / Patterns / Feedback sections
  - Link to knowledge-synthesis for new skills

---

## Files Changed

### New Files
- `.claude/skills/intent-discovery/SKILL.md`
- `.claude/agents/red-team.md`

### Updated Files
- `agent_docs/conventions.md` — Added Confidence Scale
- `.claude/skills/isc-tracker/SKILL.md` — Added confidence per requirement
- `.claude/skills/research-tracker/SKILL.md` — Added termination criteria
- `.claude/skills/verify/SKILL.md` — Added quality dimensions
- `.claude/skills/memory/SKILL.md` — Added retrospective
- `CLAUDE.md` — Added Strategic Keypoints, Confidence, updated tables

---

## Visible Benefits

1. **Users see confidence levels** — know when to trust vs. question
2. **Proactive questions** — feels guided, not interrogated
3. **Red Team catches flaws** — fewer surprises, higher quality
4. **Research has bounds** — no infinite loops, clear "I don't know"
5. **Quality is explicit** — "good enough" is defined
6. **System learns** — patterns become skills through retrospectives

---

*Plan completed. System now has structured approach layer.*
