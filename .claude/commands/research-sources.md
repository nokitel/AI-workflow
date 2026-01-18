---
name: research-sources
description: Process multiple sources (GitHub repos, articles, X posts) in batch. Use when given a list of URLs to research.
---

# Research Sources Command

Process multiple sources and produce consolidated findings.

## Usage

```
/research-sources [URLs or source list]
```

Or simply provide sources like:
```
Research these sources:
- https://github.com/user/repo1
- https://github.com/user/repo2
- https://x.com/user/status/123
- https://example.com/article
```

## Process

### 1. Parse Input
Extract all URLs/sources from the user's message.

### 2. Categorize Sources
Group by type:
- GitHub repositories
- X/Twitter posts
- Articles/blog posts
- Documentation
- Other

### 3. Check for Duplicates
Cross-reference with `research/sources.md`:
- Skip already-completed sources (unless user requests re-review)
- Note partial sources that need completion
- Identify truly new sources

### 4. Research Plan
Present a plan to user:
```markdown
## Research Plan

**New Sources** (will explore):
1. [URL] — [brief description/guess of content]
2. [URL] — [brief description]

**Already Explored** (skipping):
- [URL] — Status: ✅ Complete

**Partial** (will complete):
- [URL] — Status: ⏸️ Partial

Estimated time: [X minutes]
Proceed? [Y/n]
```

### 5. Execute Research
For each source:
1. Update status in `sources.md` to 🔍 Exploring
2. Explore using researcher agent approach
3. Extract findings
4. Update status to ✅ Complete or ⏸️ Partial

### 6. Consolidate Findings
Produce a single report that:
- Summarizes each source briefly
- Highlights cross-cutting patterns
- Identifies contradictions between sources
- Prioritizes recommendations

### 7. Update System
- Add/update entries in `research/sources.md`
- Create/update topic files in `research/findings/`
- Add follow-up items to `research/queue.md`
- Propose skill updates if patterns warrant

## Output: Consolidated Research Report

```markdown
# Batch Research Report
**Date**: YYYY-MM-DD
**Sources Processed**: X

## Executive Summary
[3-5 sentences on key takeaways across all sources]

## Source Summaries

### 1. [Source Title](URL)
- **Relevance**: High/Medium/Low
- **Key Insight**: [One sentence]
- **Novel Contribution**: [What's new]

### 2. [Source Title](URL)
...

## Cross-Cutting Patterns

### Pattern: [Name]
- Seen in: [Source 1], [Source 3]
- Description: ...
- Recommendation: ...

### Pattern: [Name]
...

## Contradictions & Debates
- [Topic]: [Source A] says X, [Source B] says Y
  - My take: ...

## Priority Recommendations

### 🔴 High Priority (Implement Soon)
1. **[Action]**
   - Source: [Reference]
   - Effort: Low/Medium/High
   - Impact: [Why it matters]

### 🟡 Medium Priority (This Month)
1. **[Action]**
   ...

### 🟢 Low Priority (Backlog)
1. **[Action]**
   ...

## System Updates Made
- ✅ Added X sources to `sources.md`
- ✅ Created `research/findings/[topic].md`
- ✅ Added Y items to `queue.md`

## Next Steps
- [ ] Review recommendations with user
- [ ] Implement high-priority items
- [ ] Queue follow-up research
```

## Tips for Best Results

1. **Group related sources**: Research similar topics together for better synthesis
2. **Include context**: Tell me why you're interested in these sources
3. **Specify focus**: "Focus on agent orchestration patterns" helps prioritize
4. **Set depth**: "Quick scan" vs "deep dive" affects thoroughness