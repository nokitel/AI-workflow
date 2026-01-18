# System Gaps Analysis — Approach & Philosophy

> This document analyzes what's missing from the AI workflow system from an *approach* perspective, not just workflow mechanics.

**Status**: Draft for user review and modification
**Date**: 2026-01-18

---

## Current Key Concepts

### 1. Requirement Attribution (ISC)
**What we have**: Track whether requirements are Inferred, Stated, or Clarified
**Gap**: This tracks *source* but not *confidence* or *completeness*

### 2. Decision Checkpoints
**What we have**: Pause and ask user when multiple options exist
**Gap**:We need to balance Reactive (when we hit a fork) and proactive (seeking hidden requirements)

### 3. Skeptical Principles
**What we have**: "Be Skeptical, Be Interactive, Be Thorough"
**Gap**: Philosophy without protocol — *how* do we challenge systematically?

### 4. Effort Classification
**What we have**: TRIVIAL → DETERMINED scale
**Gap**: Scales *effort* but not *certainty* or *research depth*

---

## What's Missing

### 1. User Intent Discovery
*"How do we identify what the user actually wants?"*

We don't have a structured approach for:
- Distinguishing what user *said* vs. what they *meant* vs. what they actually *need*
- Uncovering unstated goals and constraints
- Understanding the *why* behind requests

**Missing skill**: Something like `intent-discovery` or expanding ISC into a deeper process.

---

### 2. Strategic Questioning
*"How do we get the right set of questions?"*

We ask clarifying questions ad-hoc, but lack:
- Question prioritization (which questions unlock the most understanding?)
- Question types (open vs. closed, probing vs. confirming)
- Knowing when to stop asking

**Possible framework**:
```
1. Goal questions: "What does success look like?"
2. Constraint questions: "What must we avoid?"
3. Context questions: "What have you tried besides what I found in our codebase/trials/memory?"
4. Priority questions: "If we can only do one thing, what matters most?"
```

---

### 3. Challenge Protocol
*"How do we challenge the user?"*

We say "be skeptical" but don't define:
- When to push back vs. accept
- How to challenge respectfully
- What signals indicate a bad assumption

**Possible rules**:
- Challenge when requirements conflict
- Challenge when scope seems disproportionate to value
- Challenge when "best practice" contradicts user request
- Always explain *why* you're challenging

---

### 4. Confidence Signaling
*"How do we tell the user this is vague vs. we're sure?"*

We don't have a system for expressing:
- How confident we are in our understanding
- How confident we are in our solution
- What would increase our confidence

**Possible scale**:
| Level | Meaning | Action |
|-------|---------|--------|
| **Certain** | Verified, no ambiguity | Proceed |
| **Confident** | High likelihood, minor gaps | Proceed with note |
| **Uncertain** | Multiple interpretations possible | Clarify before proceeding |
| **Speculative** | Guessing, insufficient data | Stop and research |

---

### 5. Research Termination Criteria
*"How do we know when to stop researching?"*

We research sources but don't define:
- What "good enough" looks like
- When to declare "this needs deeper research"
- Diminishing returns threshold

**Possible criteria**:
- Stop when 3+ divergent/oposite/"unique from what we already know/have" mentalitie's sources agree
- Stop when core patterns are clear
- Flag as "needs more research" when sources conflict or are sparse
- Declare unknown when no credible sources found

---

### 6. Quality Evaluation of AI Work
*"How do we evaluate the AI's work?"*

The `verify` skill checks requirements, but doesn't evaluate:
- Was the approach good, or just functional?
- Did we over-engineer or under-engineer?
- Did we follow established patterns?
- Is this maintainable/extensible?

**Possible dimensions**:
- **Correctness**: Does it work?
- **Completeness**: Does it cover all requirements?
- **Consistency**: Does it follow established patterns?
- **Clarity**: Is it understandable?
- **Economy**: Did we avoid over-engineering?

---

### 7. System Self-Improvement Metrics
*"How do we know the system is getting better?"*

We say "self-improving" but don't measure:
- Are tasks completing faster?
- Are clarifications decreasing over time?
- Are patterns being reused?
- Is user satisfaction improving?

**Missing**: A feedback loop that captures:
- What worked well
- What caused friction
- What patterns emerged
- What should become a skill/command

---

## Summary Table

| Area | Current State | Gap |
|------|---------------|-----|
| **User Intent** | ISC tracks sources | Doesn't probe for hidden intent |
| **Questioning** | Ad-hoc clarification | No strategic question framework |
| **Challenging** | "Be skeptical" philosophy | No protocol for when/how to push back |
| **Confidence** | Implicit | No explicit signaling system |
| **Research Depth** | Open-ended | No termination criteria |
| **Quality Eval** | Requirement verification | No approach/quality assessment |
| **Self-Improvement** | Anecdotal | No metrics or feedback loop |

---

## User Notes & Modifications

> **Add your thoughts, corrections, and additional context below:**

I've updated the points above, and your questions are valid, and I think they require the user to clarify their desire/intent as much as possible with questions and clarifications coming from you, at strategic keypoints that you determine, and have some form of confidence and evaluation metrics, or even Red Team agents that tries to catch our own flaws in thinking.

---

## Proposed Priority

1. **Confidence Signaling** — Low effort, high impact
2. **Strategic Questioning Framework** — Foundational for intent discovery
3. **Challenge Protocol** — Makes "be skeptical" actionable

---

*Edit this document, then tell Claude to read it back for continuation.*
