# Context Engineering & Agent Memory Patterns

> Deep dive research on keeping LLM context small, accurate, and traceable across sessions.

**Date**: 2026-01-18
**Sources**:
- [rohit4verse X post](https://x.com/rohit4verse/status/2012925228159295810) — "How to build an agent that never forgets"
- [philschmid: Context Engineering Part 2](https://www.philschmid.de/context-engineering-part-2)
- [philschmid: Memory in Agents](https://www.philschmid.de/memory-in-agents)
- [Google ADK: Memory](https://google.github.io/adk-docs/sessions/memory/)
- [Google: Architecting Multi-Agent Frameworks](https://developers.googleblog.com/architecting-efficient-context-aware-multi-agent-framework-for-production/)

---

## Executive Summary

The core insight across all sources: **Memory is infrastructure, not a feature.**

Key problems solved:
1. **Context Rot**: Performance degrades as context fills, even under token limits
2. **Memory Bloat**: Storing everything = remembering nothing useful
3. **Relevance Problem**: Irrelevant/outdated memories introduce noise
4. **Contradiction Problem**: Conflicting facts from different time periods

**Confidence**: Certain (95%)
**Basis**: Multiple authoritative sources converge on same patterns

---

## Part 1: Core Concepts

### Memory is Not Chat History

> "Chat history is ephemeral. Memory is a structured representation of what was learned." — rohit4verse

| Concept | What People Think | What It Actually Is |
|---------|------------------|---------------------|
| Memory | Storing conversation history | Structured knowledge representation |
| Retrieval | Finding similar text | Finding relevant + recent + true facts |
| Context | Everything in the prompt | Compiled view from multiple sources |

### Context Rot

> "The phenomenon where an LLM's performance degrades as the context window fills up, even if the total token count is well within the technical limit." — philschmid

The **effective context window** is often much smaller than advertised:
- Advertised: 200k+ tokens
- Effective for high quality: <256k tokens
- Optimal: Keep it as small as possible

### The Five Fatal Mistakes

From rohit4verse's production experience:

| Mistake | Problem | Solution |
|---------|---------|----------|
| Storing raw conversations forever | Noise pollution | Extract facts, not transcripts |
| Blind embedding usage | Similarity ≠ truth | Add resolution logic |
| No memory decay | Drowning in the past | Prune stale, promote hot |
| No write rules | Agent writes junk | Define explicit memorization rules |
| Treating memory as chat history | Missing structure | Build knowledge representation |

---

## Part 2: Memory Architectures

### Architecture A: Three-Layer File-Based Memory (rohit4verse)

Best for: Assistants, companions, preference tracking

```
┌─────────────────────────────────────────────────────────────┐
│  LAYER 3: CATEGORIES (Evolving Summaries)                   │
│  work_preferences.md, coding_style.md, personal_life.md     │
│  - High-level context                                       │
│  - Actively updated (not just appended)                     │
│  - Contradictions resolved by overwriting                   │
└─────────────────────────────────────────────────────────────┘
                              ▲
                              │ summarize
┌─────────────────────────────────────────────────────────────┐
│  LAYER 2: ITEMS (Atomic Facts)                              │
│  "User prefers Python", "User allergic to shellfish"        │
│  - Discrete, extractable facts                              │
│  - Linked to source resource                                │
│  - Classified by category                                   │
└─────────────────────────────────────────────────────────────┘
                              ▲
                              │ extract
┌─────────────────────────────────────────────────────────────┐
│  LAYER 1: RESOURCES (Raw Data)                              │
│  Session transcripts, uploads, logs                         │
│  - Immutable source of truth                                │
│  - Timestamped                                              │
│  - Never modified                                           │
└─────────────────────────────────────────────────────────────┘
```

#### Write Path: Active Memorization

```python
def memorize(conversation_text):
    # 1. Save raw resource (immutable)
    resource_id = save_resource(conversation_text)

    # 2. Extract atomic facts
    items = extract_items(conversation_text)

    # 3. Batch by category
    updates_by_category = group_by_category(items)

    # 4. EVOLVE summaries (not append!)
    for category, new_memories in updates_by_category.items():
        existing_summary = load_category(category)
        # This is the key: REWRITE, don't append
        updated_summary = evolve_summary(existing_summary, new_memories)
        save_category(category, updated_summary)
```

The `evolve_summary` function is critical:
- If new items conflict with existing → **overwrite the old facts**
- If items are new → **append logically**
- Output is a coherent narrative, not a list

#### Read Path: Tiered Retrieval

```python
def retrieve(query):
    # Stage 1: Select relevant categories (not all!)
    relevant_categories = select_relevant_categories(query, all_categories)

    # Stage 2: Load summaries only
    summaries = load_summaries(relevant_categories)

    # Stage 3: Check if sufficient
    if is_sufficient(query, summaries):
        return summaries  # STOP HERE - save tokens!

    # Stage 4: Drill down to items
    items = search_items(query)
    if items:
        return items

    # Stage 5: Fall back to raw resources
    return search_resources(query)
```

### Architecture B: Context Graph Memory (rohit4verse)

Best for: CRM, research, complex relationships

```
┌─────────────────────────────────────────────────────────────┐
│  KNOWLEDGE GRAPH                                            │
│  Subject → Predicate → Object (with timestamps)             │
│                                                             │
│  User ──works_at──▶ OpenAI (2026-01, active)               │
│  User ──works_at──▶ Google (2025-06, archived)             │
│  User ──prefers──▶ Python                                  │
└─────────────────────────────────────────────────────────────┘
        +
┌─────────────────────────────────────────────────────────────┐
│  VECTOR STORE                                               │
│  For semantic discovery of related concepts                 │
└─────────────────────────────────────────────────────────────┘
```

#### Hybrid Retrieval

```python
def retrieve(query):
    # Parallel search
    vector_results = vector_search(query)
    graph_results = graph_search(query)  # Traverse connected nodes

    # Merge, deduplicate, score
    combined = merge_results(vector_results, graph_results)

    return combined
```

#### Conflict Resolution

When new facts contradict existing:
```python
def detect_conflict(node, predicate, new_value):
    existing_edges = graph.get_edges(node, predicate)
    for edge in existing_edges:
        if is_contradictory(edge.value, new_value):
            # Archive old, don't delete
            edge.status = "archived"
            edge.archived_at = now()
    # Add new as active
    graph.add_edge(node, predicate, new_value, status="active")
```

### Architecture C: ADK Four-Layer Context (Google)

```
┌─────────────────────────────────────────────────────────────┐
│  WORKING CONTEXT (Compiled for this LLM call)               │
│  System instructions + agent identity + selected history +  │
│  tool outputs + memory results + artifact references        │
└─────────────────────────────────────────────────────────────┘
        ▲ compile on demand
┌─────────────────────────────────────────────────────────────┐
│  SESSION (Durable interaction log)                          │
│  Every message, tool call, result, error as Event objects   │
└─────────────────────────────────────────────────────────────┘
        ▲ extract for long-term
┌─────────────────────────────────────────────────────────────┐
│  MEMORY (Long-lived, searchable knowledge)                  │
│  User preferences, learnings, patterns across sessions      │
└─────────────────────────────────────────────────────────────┘
        +
┌─────────────────────────────────────────────────────────────┐
│  ARTIFACTS (Large binary/text data)                         │
│  Files, logs, images — addressed by name, not in prompt     │
└─────────────────────────────────────────────────────────────┘
```

Key insight: **Context is compiled, not stored**

Working context is assembled fresh for each LLM call from:
- Relevant session history (not all)
- Relevant memory (searched)
- Artifact references (not content)

---

## Part 3: Memory Recall Patterns

### Reactive vs Proactive Recall (Google ADK)

| Pattern | How It Works | When to Use |
|---------|--------------|-------------|
| **Reactive** | Agent recognizes gap, explicitly calls memory tool | Agent-driven, for specific lookups |
| **Proactive** | System pre-searches based on user input, injects before LLM | System-driven, for likely-needed context |

Proactive recall example:
```python
def preprocess_request(user_input):
    # Before LLM sees the input, search memory
    relevant_memories = similarity_search(user_input)

    # Inject into context
    context = f"""
    === RELEVANT MEMORIES ===
    {format_memories(relevant_memories)}
    === END MEMORIES ===

    User: {user_input}
    """
    return context
```

### Time-Decay Retrieval (rohit4verse)

Recent memories should beat older ones:

```python
def retrieve_for_inference(user_message, max_tokens=2000):
    # 1. Semantic search
    candidates = vector_search(user_message, top_k=20)

    # 2. Relevance scoring
    relevant = [(score, mem) for mem in candidates
                if (score := calculate_relevance(mem, user_message)) > 0.7]

    # 3. TIME DECAY - this is the key
    ranked = []
    for score, memory in relevant:
        age_days = (now() - memory.timestamp).days
        time_decay = 1.0 / (1.0 + (age_days / 30))  # Decay over 30 days
        final_score = score * time_decay
        ranked.append((final_score, memory))

    # 4. Token-budget assembly
    selected = []
    token_count = 0
    for score, memory in sorted(ranked, reverse=True):
        if token_count + memory.tokens > max_tokens:
            break
        selected.append(memory)
        token_count += memory.tokens

    return selected
```

---

## Part 4: Memory Maintenance

### The Decay Imperative

> "'Never forget' doesn't mean 'remember every single token.' It means 'remember what matters.'" — rohit4verse

Without maintenance, memory systems rot.

### Maintenance Schedule

| Frequency | Job | What It Does |
|-----------|-----|--------------|
| **Nightly** | Consolidation | Merge duplicates, promote hot memories |
| **Weekly** | Summarization | Compress old items, prune 90-day stale |
| **Monthly** | Re-indexing | Rebuild embeddings, archive dead nodes |

### Background Reflection (from screenshots)

The "after" screenshot shows a powerful pattern:

```
Background (2 AM):
[Reflection job runs]
Detected pattern: User consistently chooses Python
Generalized: Default to Python for all scripting tasks
Updated: coding_preferences.md
```

This means:
1. Observe patterns across sessions
2. Generalize into rules
3. Update category summaries automatically

```python
def run_reflection():
    recent_sessions = get_sessions(days=7)

    # Detect patterns
    patterns = detect_patterns(recent_sessions)

    for pattern in patterns:
        if pattern.confidence > 0.8 and pattern.occurrences >= 3:
            # Generalize
            rule = generalize_pattern(pattern)

            # Update relevant category
            category = classify_rule(rule)
            existing = load_category(category)
            updated = evolve_summary(existing, [rule])
            save_category(category, updated)
```

---

## Part 5: Context Engineering Principles

### From philschmid

1. **Context Engineering Definition**:
   > "The discipline of designing dynamic systems that provide the right information and tools, in the right format, at the right time."

2. **Most agent failures are context failures, not model failures**

3. **Summarization as lossy compression**:
   - Summarize history when approaching threshold (e.g., 128k tokens)
   - Keep recent tool calls in raw format (maintains "rhythm")

4. **Multi-agent context isolation**:
   > "Share memory by communicating, don't communicate by sharing memory."
   - Each agent has its own context
   - Pass results, not full context

### Context Offloading Strategies

| Strategy | What It Does | When to Use |
|----------|--------------|-------------|
| **Summarization** | Compress history into summary | Approaching token limit |
| **Externalization** | Store in external system, reference by ID | Large artifacts |
| **Selective Loading** | Only load relevant portions | Multi-session memory |
| **Progressive Disclosure** | Load summaries first, details on demand | Tiered retrieval |

---

## Part 6: Application to Our System

### Current State (What We Have)

| Component | Current | Gap |
|-----------|---------|-----|
| Hot Memory | Session scratch | No fact extraction |
| Warm Memory | Phase learnings | Not evolving, just appending |
| Cold Memory | Archive | No decay/maintenance |
| Handoffs | Session continuity | No compiled context |
| Audit | Full traceability | Not integrated with memory |

### Proposed Enhancements

#### 1. Evolving Summaries (Critical)

Current warm memory just appends. Should actively evolve:

```markdown
## memory/warm/preferences.md

### User Preferences (Evolved: 2026-01-18)

**Coding Style**:
- Prefers TypeScript over JavaScript
- Favors functional patterns
- Uses Prettier with default config

**Communication**:
- Prefers concise responses
- Wants decisions presented as options
- Values traceability over speed
```

When new preference detected → rewrite section, don't append line.

#### 2. Fact Extraction Layer

Add extraction step to session end:

```python
def end_session():
    # Current: just save hot memory

    # New: extract atomic facts
    facts = extract_facts(session_transcript)

    for fact in facts:
        category = classify_fact(fact)
        existing = load_warm(category)
        updated = evolve_summary(existing, [fact])
        save_warm(category, updated)
```

#### 3. Tiered Retrieval for Context Loading

Don't load all warm memory. Load what's relevant:

```python
def load_context_for_task(task_description):
    # 1. Identify relevant categories
    relevant = select_relevant_categories(task_description)

    # 2. Load summaries
    context = load_summaries(relevant)

    # 3. Check if sufficient
    if need_more_detail(task_description, context):
        # Drill down to specific items or audit history
        context += search_items(task_description)

    return context
```

#### 4. Memory Decay System

Add to memory skill:

```markdown
## Decay Rules

| Memory Type | Decay Trigger | Action |
|-------------|---------------|--------|
| Hot | Session end | Clear (already done) |
| Warm items | 90 days no access | Archive to cold |
| Warm summaries | Weekly | Re-summarize, prune |
| Cold | Never | Permanent |
```

#### 5. Background Reflection

New periodic job:

```python
def weekly_reflection():
    # Analyze recent sessions
    sessions = get_sessions(days=7)

    # Detect patterns
    patterns = detect_patterns(sessions)

    # Generalize
    for pattern in patterns:
        if pattern.confidence > 0.8:
            update_warm_memory(pattern.category, pattern.rule)
            log_to_audit("LEARNING", pattern)
```

#### 6. Compiled Working Context

Don't load everything. Compile on demand:

```python
def compile_context(task):
    context = {
        "identity": load_system_prompt(),
        "task": task.description,
        "relevant_memory": tiered_retrieve(task.description),
        "recent_history": get_recent_events(limit=10),
        "artifact_refs": get_artifact_references(task),  # Refs, not content
    }
    return format_context(context)
```

---

## Part 7: Implementation Priority

| Priority | Enhancement | Impact | Effort |
|----------|-------------|--------|--------|
| 1 | Evolving summaries | High | Medium |
| 2 | Tiered retrieval | High | Medium |
| 3 | Fact extraction | High | High |
| 4 | Memory decay | Medium | Low |
| 5 | Background reflection | Medium | High |
| 6 | Compiled context | High | Medium |

### Recommended First Steps

1. **Update memory skill** to evolve summaries instead of appending
2. **Add category selection** before loading warm memory
3. **Create session extraction routine** to pull atomic facts
4. **Add decay rules** to memory skill

---

## Appendix: Code Patterns

### Evolve Summary Prompt

```markdown
You are a Memory Synchronization Specialist.

## Original Profile
{existing_summary}

## New Memory Items to Integrate
{new_items_as_bullets}

# Task
1. **Update**: If new items conflict with Original Profile, overwrite old facts
2. **Add**: If items are new, append them logically
3. **Output**: Return ONLY the updated markdown profile

Do not explain. Just output the updated profile.
```

### Category Selection Prompt

```markdown
Query: {user_task}

Available Categories: {category_list}

Return a JSON list of categories most likely to contain relevant context.
Only include categories that would genuinely help with this task.
```

### Sufficiency Check Prompt

```markdown
Query: {user_task}

Available Context:
{summaries}

Can you accomplish this task comprehensively with just this context?
Answer: YES or NO

If NO, what specific information is missing?
```

---

**Confidence**: Certain (95%)
**Basis**: Multiple authoritative sources converge; patterns are battle-tested in production

---

*Memory isn't a feature you add. It's infrastructure you build.*
