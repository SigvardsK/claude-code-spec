---
name: spec
description: Structured specification discovery using the Interview Method. Produces task lists with binary acceptance criteria. Lighter than /how-we-decide, heavier than ad-hoc conversation. Invoke with /spec.
user_invocable: true
---

# Spec -- Specification Discovery via Interview Method

Invoke with `/spec` to run structured specification discovery before
implementation begins.

**When to use:**
- Before starting any non-trivial feature or task
- When acceptance criteria are vague or missing
- When you suspect hidden edge cases or blind spots
- As a lighter alternative to `/how-we-decide` (which is for Type-I decisions)

**When NOT to use:**
- Trivial fixes (typos, single-line changes)
- Tasks where acceptance criteria are already binary and clear
- Type-I decisions requiring full EVRICE scoring -- use `/how-we-decide` instead

---

## Step 1 -- Understand the Intent

Ask the user what they want to build or change. If they've already described
it, summarize your understanding back to them in 2-3 sentences and confirm.

**Key question:** "What's the Job To Be Done? What should be true after
this work is complete that isn't true now?"

---

## Step 2 -- Structured Discovery

Run through these discovery dimensions. Ask 2-3 questions at a time
(not all at once -- this is a conversation, not a form).

### Discovery Dimensions

**Scope & Boundaries:**
- What's IN scope? What's explicitly OUT of scope?
- What's the smallest version of this that would be useful?
- Are there related changes we should defer to a follow-up?

**Users & Context:**
- Who uses this? (Human user, another agent, API consumer, etc.)
- What triggers this workflow? What comes before and after?
- Are there existing patterns in the codebase we should follow?

**Edge Cases & Failure Modes:**
- What could go wrong? What happens when it does?
- What inputs are valid? What should be rejected?
- Are there concurrency, ordering, or timing concerns?

**Verification:**
- How will we know this works? (Tests, visual check, API response, etc.)
- What does "done" look like in binary terms -- pass or fail?
- Can an agent verify this without human intervention?

**Dependencies:**
- What does this depend on? (APIs, data, other features, other projects)
- What depends on this? Who needs to know when it's done?
- Are there cross-project implications?

Adapt questions to the specific task. Skip dimensions that don't apply.
Don't interrogate -- 3-4 rounds of questions max.

---

## Step 3 -- Synthesize Scope Summary

Based on discovery, produce a structured scope summary:

```markdown
## Specification: [Feature/Task Name]

**Job To Be Done:** [1-2 sentence summary]
**Scope:** [What's in / what's out]

### Key Requirements
- [Requirement 1]
- [Requirement 2]
- [Requirement 3]

### Edge Cases Addressed
- [Edge case 1]: [How it's handled]
- [Edge case 2]: [How it's handled]

### Out of Scope (Deferred)
- [Item 1]: [Why deferred]
```

Present the scope summary to the user for review. Ask:
1. Does this capture everything?
2. Anything missing from the edge cases?

Once confirmed, use this as the implementation guide.

---

## Output Location

Save the specification to the project directory as either:
- `spec-[feature-name].md` in the project root (for standalone specs)
- Inline in a plan file if one is active

The spec is the contract. Implementation should not deviate without
re-running discovery.
