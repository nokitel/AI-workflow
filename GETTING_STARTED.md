# Getting Started Guide

> How to use the AI Workflow System with Claude Code

## Prerequisites

1. **Claude Code installed** — [Install instructions](https://docs.anthropic.com/en/docs/claude-code)
2. **This system set up** in your project directory
3. **Claude Max or API access** for best results with agents

## First Time Setup

### 1. Navigate to your project
```bash
cd /path/to/ai-workflow-system
```

### 2. Start Claude Code
```bash
claude
```

### 3. Claude will automatically read CLAUDE.md
You should see Claude acknowledge the system. If not, say:
```
Read CLAUDE.md and tell me what system we're working with.
```

## Basic Usage

### Research a Single Source

**You say:**
```
Research this repo and tell me what patterns we should adopt:
https://github.com/anthropics/skills
```

**Claude will:**
1. Log it in `research/sources.md`
2. Explore the repo structure
3. Extract key patterns
4. Compare to our existing system
5. Recommend improvements
6. Ask if you want to implement them

### Research Multiple Sources

**You say:**
```
Research these sources and improve our system:
- https://github.com/user/repo1
- https://github.com/user/repo2  
- https://x.com/user/status/123456789
- https://example.com/article-about-ai-agents
```

**Claude will:**
1. Present a research plan
2. Ask for approval
3. Research each source (can be parallel)
4. Synthesize findings
5. Propose improvements
6. Implement approved changes

### Process the Research Queue

**You say:**
```
What's in our research queue? Process the high-priority items.
```

**Claude will:**
1. Read `research/queue.md`
2. Show you what's pending
3. Research prioritized items
4. Report findings

### Check System Status

**You say:**
```
Give me a status report on our system.
```

**Claude will:**
- Summarize explored sources
- List pending research
- Note recent improvements
- Suggest next actions

## Advanced Usage

### Focus Research on Specific Topics

**You say:**
```
Research these repos but focus specifically on:
- How they handle multi-agent coordination
- Their approach to context management
- Any hook/event systems they use

Sources:
- https://github.com/repo1
- https://github.com/repo2
```

### Request Deep Dive vs Quick Scan

**Quick scan (5-10 min per source):**
```
Quick scan these repos for relevant patterns:
[URLs]
```

**Deep dive (30+ min per source):**
```
Do a deep dive on this repo, I want to understand everything:
https://github.com/important/repo
```

### Improve Specific Parts of the System

**You say:**
```
Based on our research findings in research/findings/ai-workflow-patterns.md,
improve our planner skill to include the delegation patterns we found.
```

### Create New Skills from Research

**You say:**
```
We keep seeing hook systems in our research. Create a new skill for
implementing hooks in our system based on what we've learned.
```

## Workflow Examples

### Example 1: Weekly Research Session

```
1. You: "Process everything in research/queue.md"
   Claude: [Presents plan] → You: "Proceed"
   
2. Claude: [Researches each source]
   Claude: [Presents consolidated findings]
   
3. You: "Implement the high-priority improvements"
   Claude: [Shows proposed changes] → You: "Looks good"
   
4. Claude: [Implements changes]
   Claude: [Reports what was updated]
   
5. You: "What should we research next?"
   Claude: [Suggests sources based on gaps found]
```

### Example 2: Targeted Improvement

```
1. You: "I found this great thread on X about agent memory:
        https://x.com/user/status/123456
        Research it and improve our system."

2. Claude: [Researches the thread and linked resources]
   Claude: [Proposes adding memory patterns to our system]
   
3. You: "Yes, create a new memory-management skill"
   
4. Claude: [Creates .claude/skills/memory-management/SKILL.md]
   Claude: [Updates documentation]
```

### Example 3: Comparing Approaches

```
1. You: "Research these 3 different agent frameworks and tell me
        which patterns we should adopt:
        - https://github.com/framework1
        - https://github.com/framework2
        - https://github.com/framework3"

2. Claude: [Researches all three]
   Claude: [Presents comparison table]
   Claude: [Recommends specific patterns from each]
   
3. You: "Adopt the orchestration from framework2 and the 
        memory approach from framework3"
        
4. Claude: [Implements both]
```

## Tips for Best Results

### 1. Be Specific About Focus
❌ "Research this repo"
✅ "Research this repo, focusing on their skill format and routing logic"

### 2. Batch Related Sources
❌ Research unrelated sources together
✅ Group sources by topic for better synthesis

### 3. Review Before Implementing
Always review proposed changes before approving implementation.

### 4. Check Research Status Regularly
```
What have we researched? What's the status of our knowledge base?
```

### 5. Add Good Sources to Queue
When you find something interesting but don't have time:
```
Add https://example.com/article to research queue with note:
"Looks relevant for agent memory patterns"
```

## Troubleshooting

### Claude doesn't seem to know about the system
```
Read CLAUDE.md and tell me about this AI workflow system.
```

### Research seems shallow
```
Do a deeper exploration of [source]. I want comprehensive findings.
```

### Too many decision points
```
For this session, proceed with your best judgment on minor decisions.
Only ask me about major architectural choices.
```

### Want to see what changed
```
Show me all files that were modified in this session.
```

## File Locations Reference

| What | Where |
|------|-------|
| Main config | `CLAUDE.md` |
| Skills | `.claude/skills/{name}/SKILL.md` |
| Agents | `.claude/agents/{name}.md` |
| Commands | `.claude/commands/{name}.md` |
| Explored sources | `research/sources.md` |
| Research queue | `research/queue.md` |
| Synthesized findings | `research/findings/` |
| Architecture docs | `agent_docs/` |

---

**Next**: Try researching one of the sources in `research/queue.md` to see the system in action!