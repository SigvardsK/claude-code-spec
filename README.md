# /spec -- Specification Discovery for Claude Code

A structured specification skill that turns vague requirements into clear, buildable scope before you write a single line of code.

**The problem:** You start building, hit edge cases you didn't think of, realize scope was wrong, and rework everything. This happens on every non-trivial feature.

**The fix:** Run `/spec` first. In 5-10 minutes of guided conversation, you get a scope summary with key requirements, edge cases addressed, and binary acceptance criteria. Then you build the right thing the first time.

## How It Works

`/spec` runs an Interview Method discovery process through 5 dimensions:

1. **Scope & Boundaries** -- what's in, what's out, what's the smallest useful version
2. **Users & Context** -- who uses this, what triggers it, existing patterns to follow
3. **Edge Cases & Failure Modes** -- what goes wrong, what inputs are invalid
4. **Verification** -- how do we know it works, what does "done" look like (binary pass/fail)
5. **Dependencies** -- what does this depend on, what depends on this

It asks 2-3 questions at a time (conversation, not interrogation), then synthesizes a structured spec you can use as an implementation contract.

## Quick Start

### Option 1: Install Script

```bash
git clone https://github.com/SigvardsK/claude-code-spec.git
cd claude-code-spec
./install.sh
```

### Option 2: Manual Copy

```bash
# Copy the skill to your Claude Code skills directory
mkdir -p ~/.claude/skills/spec
cp .claude/skills/spec/SKILL.md ~/.claude/skills/spec/SKILL.md
```

### Option 3: Claude Code Plugin

```bash
# Add as a plugin marketplace source
/plugin marketplace add SigvardsK/claude-code-spec
/plugin install spec
```

## Usage

In any Claude Code session:

```
/spec
```

Then describe what you want to build. The skill guides you through structured discovery and produces a specification document.

### Example Output

```markdown
## Specification: User Authentication Refactor

**Job To Be Done:** Replace session-based auth with JWT tokens
**Scope:** API routes only; frontend token handling out of scope

### Key Requirements
- JWT issued on login with 15-min expiry + refresh token
- All /api/* routes require valid token
- Graceful 401 with clear error messages

### Edge Cases Addressed
- Expired token during long request: return 401, client refreshes
- Concurrent refresh requests: only first succeeds, others get new token from cache

### Out of Scope (Deferred)
- Frontend token storage strategy: separate PR after API is stable
```

## What This Is Part Of

This is one skill from the **Solo Founder Agent Architecture** -- a complete Claude Code operating system with decision frameworks, inbox triage, reasoning tools, safety hooks, and multi-agent patterns.

If `/spec` is useful to you, the full system includes:
- `/triage` -- unified inbox processor for multi-project founders
- `/how-we-think-deep` -- structured reasoning frameworks (OODA, First Principles, Counterfactual)
- Decision Triage -- automatic classification of every choice point by reversibility and blast radius
- Safety hooks -- post-edit linting, critical file monitoring
- Learning Records system -- capture and compound insights across sessions

More at [Solo Founder Starter Kit](https://github.com/SigvardsK) | Built by [@SigvardsK](https://github.com/SigvardsK)

## License

MIT
