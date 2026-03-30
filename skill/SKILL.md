---
name: long-running-memory
description: Enable long-running agent memory system with session persistence across multiple coding sessions
---

# Long-Running Agent Memory System

## Overview

This skill enables a **persistent memory system** for long-running coding tasks that span multiple sessions. It solves the core problem: AI agents lose context between sessions.

**Key Features:**
- Session progress tracking across multiple conversations
- Feature completion status management
- Git-integrated version control
- Incremental development methodology
- Clean state guarantees

**Dual Implementation:**
- Go (default) - High performance, single binary
- Python - Easy to modify and learn

## When to Use

Use this skill when:
- Working on projects that take multiple sessions to complete
- Need to maintain context across days/weeks
- Building complex features incrementally
- Want structured progress tracking
- Working with other agents or humans on the same project

**Always use for:**
- Multi-day projects
- Complex feature development
- Team collaboration with AI agents
- Projects requiring detailed progress logs

## Quick Start

### Initialize System (First Time Only)

```bash
# Install the skill system
cd your_project

# Initialize long-running memory
/setup-long-running-memory
```

This creates:
- `claude-progress.txt` - Session progress log
- `feature_list.json` - Feature tracking
- `init.sh` - Project startup script
- `.git/` - Version control (if not exists)

### Start Each Coding Session

At the **beginning of every coding session**, execute:

```bash
/start-session
```

This will:
1. Read `claude-progress.txt` to understand recent work
2. Load `feature_list.json` to see pending features
3. Check git log for recent commits
4. Display next feature to work on
5. Remind you of the core rules

### End Each Coding Session

At the **end of every coding session**, execute:

```bash
/end-session "Brief summary of what was completed"
```

This will:
1. Update `claude-progress.txt` with session summary
2. Check for uncommitted changes
3. Remind you to mark completed features
4. Ensure clean state for next session

## Core Workflow

### Session Start Checklist

```
✅ Run /start-session
✅ Read progress from last session
✅ Review git log to understand recent changes
✅ Check which feature to work on next
✅ Run basic tests to ensure app is not broken
✅ Select ONE feature to implement
```

### During Development

**Core Rules:**
1. **One feature at a time** - Never work on multiple features simultaneously
2. **Test end-to-end** - Don't just rely on unit tests
3. **Git commit after each feature** - With descriptive messages
4. **Keep clean state** - Code must be working before session ends

**Feature Development Flow:**
```
Select feature → Implement → Test E2E → Git commit → Mark complete → Update progress
```

### Session End Checklist

```
✅ All changes committed to git
✅ Tests passing
✅ Progress file updated
✅ Completed features marked as passes: true
✅ Code in clean state (no errors, working)
✅ Next session can start immediately
```

## Feature Management

### Feature List Format

`feature_list.json` contains all project features:

```json
[
  {
    "id": "F001",
    "category": "authentication",
    "priority": 1,
    "description": "User login with JWT",
    "steps": [
      "Create login form",
      "Add password validation",
      "Generate JWT token",
      "Handle login errors"
    ],
    "passes": false,
    "notes": "",
    "created_at": "2026-03-30T10:00:00"
  }
]
```

### Mark Feature Complete

```bash
/mark-feature-complete F001 "Login working, all tests pass"
```

**IMPORTANT:** Only mark as complete after:
- ✅ Feature fully implemented
- ✅ End-to-end tested (not just unit tests)
- ✅ All tests passing
- ✅ Code committed to git
- ✅ No errors or warnings

### View Next Feature

```bash
/next-feature
```

Shows the highest priority incomplete feature.

## Progress Tracking

### Progress File Format

`claude-progress.txt` tracks session history:

```
=== Session 5: 2026-03-30 15:30 ===
Completed:
- Implemented user login (F005)
- Added JWT authentication
- Wrote 12 tests, all passing
- Tested end-to-end in browser

Status: Login feature working correctly
Code in clean state, ready for next feature

Next Steps:
- Implement password reset (F006)
- Add email verification

---
```

### Add Progress Entry

```bash
/add-progress "Completed API endpoint for user profile"
```

## Git Integration

### Commit Message Format

Always use descriptive commits:

```bash
git commit -m "feat: implement user login with JWT

- Added POST /api/login endpoint
- Implemented password verification
- Generate JWT tokens with 24h expiration
- Added rate limiting (5 attempts per minute)

Tested end-to-end: Login flow working correctly
All 12 tests passing

Closes: F005"
```

### Before Committing

1. Review changes: `git diff`
2. Stage specific files: `git add <files>`
3. Write descriptive message
4. Ensure tests pass
5. Verify no debugging code left

## Common Commands

| Command | Purpose |
|---------|---------|
| `/start-session` | Begin new coding session |
| `/end-session "summary"` | End session with summary |
| `/next-feature` | Show next feature to work on |
| `/mark-feature-complete F001` | Mark feature done |
| `/view-progress` | Show recent session history |
| `/feature-summary` | Show completion statistics |

## Core Principles

### 1. Incremental Progress

**Good:**
```
Session 1: Implement login form
Session 2: Add password validation
Session 3: Integrate JWT tokens
```

**Bad:**
```
Session 1: Try to build entire auth system at once
```

### 2. End-to-End Testing

**Good:**
```bash
# Start browser
# Navigate to login page
# Enter credentials
# Click submit
# Verify redirect to dashboard
# Check JWT token stored
# Test invalid credentials
```

**Bad:**
```bash
# Just run: pytest test_login.py
# Mark as complete without browser testing
```

### 3. Clean State

**Clean State Means:**
- ✅ No compile errors
- ✅ All tests passing
- ✅ No TODOs in code
- ✅ Git working tree clean
- ✅ Application runs successfully
- ✅ Next developer can start immediately

**Not Clean State:**
- ❌ Half-implemented features
- ❌ Commented-out code
- ❌ Failing tests
- ❌ Uncommitted changes
- ❌ Application crashes

## Language Selection

### Using Go (Default)

High performance, single binary:

```yaml
# config.yaml
language: go
```

### Using Python

Easy to modify:

```yaml
# config.yaml
language: python
```

**Both implementations have identical commands and functionality.**

## Session Template

### Start of Session

```
I'm starting a new coding session on [project name].

/start-session

[System shows recent progress and next feature]

I'll work on F00X: [feature description]

Following the core rules:
- One feature at a time
- End-to-end testing
- Git commit after completion
- Keep clean state
```

### During Session

```
Implementing F00X...

[Do the work]

Testing end-to-end:
- [Test step 1] ✓
- [Test step 2] ✓
- [Test step 3] ✓

All tests pass. Committing...

git commit -m "feat: [description]"

/mark-feature-complete F00X "Feature working correctly"
```

### End of Session

```
Completing session...

/end-session "Completed F00X - [feature name]"

[System confirms clean state]

Session complete. Next session will continue with F00Y.
```

## Troubleshooting

### Session Start Shows Broken Code

```bash
# View recent commits
git log --oneline -10

# Rollback to last working state
git reset --hard <commit-hash>

# Document the rollback
/add-progress "Rolled back to <hash> due to broken state"
```

### Feature Too Large for One Session

**Don't force completion!** Instead:

```bash
/add-progress "Partially completed F00X:
- Steps 1-3 done: [details]
- Steps 4-5 remaining: [details]
- Code committed but feature not functional yet"

# Do NOT mark feature as complete
# Continue in next session
```

### Progress File Too Large

```bash
# Archive old sessions (keep recent 20)
/archive-progress 20
```

## Best Practices

### 1. Feature Granularity

**Good Feature:**
```json
{
  "id": "F005",
  "description": "User can login with email/password",
  "steps": [
    "Create login form UI",
    "Add input validation",
    "Implement auth API call",
    "Handle success/error states",
    "Add loading indicator"
  ]
}
```

**Too Large:**
```json
{
  "id": "F001",
  "description": "Implement entire authentication system",
  "steps": ["Build auth"]
}
```

**Too Small:**
```json
{
  "id": "F010",
  "description": "Add a semicolon",
  "steps": ["Add semicolon"]
}
```

### 2. Session Duration

**Ideal:** 30 minutes - 2 hours per feature
- Long enough to complete something meaningful
- Short enough to maintain clean state

**If session running long:**
- Commit current work
- Update progress with partial status
- End session
- Continue in next session

### 3. Testing Strategy

Always test as a real user would:

```bash
# Bad: Only unit tests
pytest tests/

# Good: End-to-end flow
1. Start application
2. Open browser
3. Navigate to feature
4. Use feature as real user
5. Verify results
6. Test error cases
7. Check logs for errors
```

## Integration with Other Skills

### With TDD Skill

```
1. /start-session
2. Use TDD skill for feature implementation
3. End-to-end test after TDD cycle
4. /mark-feature-complete
5. /end-session
```

### With Git Skills

```
1. /start-session
2. Create feature branch (optional)
3. Implement feature
4. Commit with descriptive message
5. /mark-feature-complete
6. /end-session
```

## Advanced Usage

### Multi-Agent Collaboration

When multiple agents work on same project:

```
Agent 1 Session:
1. /start-session
2. Work on F001
3. /end-session "Completed F001"

Agent 2 Session (next day):
1. /start-session  # Sees Agent 1's work
2. Work on F002
3. /end-session "Completed F002"
```

### Project Handoff

When handing off to human or another agent:

```bash
# Generate comprehensive status
/feature-summary
/view-progress

# The new person runs:
/start-session

# They see everything needed to continue
```

## Common Mistakes to Avoid

| Mistake | Why Bad | Solution |
|---------|---------|----------|
| Working on multiple features | Leads to half-done work | Stick to one feature |
| Skipping end-to-end tests | Features may not actually work | Always test E2E |
| Not committing regularly | Lost work, unclear history | Commit after each feature |
| Marking incomplete features as done | False progress, forgotten work | Only mark when fully tested |
| Leaving broken code | Next session starts broken | Always maintain clean state |
| Skipping /start-session | Miss context, repeat work | Always start with /start-session |
| Forgetting /end-session | Progress not recorded | Always end with /end-session |

## Summary

Long-running memory system enables:
- ✅ **Persistent context** across sessions
- ✅ **Structured progress tracking**
- ✅ **Incremental development**
- ✅ **Clean state guarantee**
- ✅ **Git integration**

**Core workflow:**
```
/start-session → Work on ONE feature → Test E2E → Git commit →
/mark-feature-complete → /end-session
```

**Golden Rules:**
1. One feature at a time
2. End-to-end testing is mandatory
3. Always maintain clean state
4. Git commit after each feature
5. Update progress before ending session

**Use this skill whenever coding tasks span multiple sessions!**
