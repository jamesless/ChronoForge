# Long-Running Memory Skill - Quick Reference

## Installation

The system is already installed at:
`C:\Users\SXF-Admin\GolandProjects\test\claude_long\`

## Command Aliases

These commands are available when using the skill:

### Session Management

| Alias | Full Command | Description |
|-------|--------------|-------------|
| `/start-session` | `claude-long session start` | Begin new coding session |
| `/end-session "msg"` | `claude-long session end "msg"` | End session with summary |
| `/setup-long-running-memory` | `claude-long session init` | Initialize project (first time) |

### Feature Management

| Alias | Full Command | Description |
|-------|--------------|-------------|
| `/next-feature` | `claude-long feature next` | Show next pending feature |
| `/mark-feature-complete F001` | `claude-long feature complete F001` | Mark feature done |
| `/feature-summary` | `claude-long feature summary` | Show completion stats |
| `/list-features` | `claude-long feature list` | List all features |

### Progress Management

| Alias | Full Command | Description |
|-------|--------------|-------------|
| `/view-progress` | `claude-long progress recent 5` | Show recent sessions |
| `/add-progress "msg"` | `claude-long progress add "msg"` | Add progress entry |
| `/archive-progress 20` | `claude-long progress archive 20` | Archive old sessions |

## Quick Start

### 1. Initialize (First Time Only)

```bash
# In your project directory
cd your_project

# Run this command
C:/Users/SXF-Admin/GolandProjects/test/claude_long/claude-long.bat session init
```

### 2. Start Session (Every Time)

```bash
C:/Users/SXF-Admin/GolandProjects/test/claude_long/claude-long.bat session start
```

### 3. Work on Feature

1. Select one feature from the list
2. Implement it completely
3. Test end-to-end (not just unit tests)
4. Commit to git

### 4. Mark Complete

```bash
C:/Users/SXF-Admin/GolandProjects/test/claude_long/claude-long.bat feature complete F001
```

### 5. End Session

```bash
C:/Users/SXF-Admin/GolandProjects/test/claude_long/claude-long.bat session end "Completed feature F001"
```

## Configuration

Edit `claude_long/config.yaml`:

```yaml
# Choose implementation
language: go      # High performance (default)
# language: python  # Easy to modify
```

## File Locations

- **System**: `C:\Users\SXF-Admin\GolandProjects\test\claude_long\`
- **Skill**: `C:\Users\SXF-Admin\.claude\skills\long-running-memory\`
- **Docs**: See claude_long/FINAL_DELIVERY.md for complete guide

## Core Rules

1. ⚠️ **One feature at a time** - Never multitask
2. ⚠️ **End-to-end test** - Like a real user
3. ⚠️ **Clean state always** - Code must work before ending
4. ⚠️ **Git commit each feature** - With descriptive messages
5. ⚠️ **Start/End every session** - Track progress consistently

## Feature Format

```json
{
  "id": "F001",
  "category": "feature",
  "priority": 1,
  "description": "User can login with email",
  "steps": [
    "Create login form",
    "Add validation",
    "Call auth API",
    "Handle errors"
  ],
  "passes": false,
  "notes": ""
}
```

## Session Template

### Start
```
Starting session on [project].
Running: /start-session

[System shows progress and next feature]

Working on: F00X - [description]
```

### Work
```
Implementing F00X...
Testing end-to-end... ✓
Committing to git... ✓
Marking complete: /mark-feature-complete F00X
```

### End
```
Ending session: /end-session "Completed F00X"
```

## Troubleshooting

### System Not Found
Add to PATH or use full path:
```bash
C:/Users/SXF-Admin/GolandProjects/test/claude_long/claude-long.bat
```

### Code Broken at Start
```bash
git log --oneline -10
git reset --hard <last-good-commit>
```

### Feature Too Large
Don't mark as complete. Update progress:
```bash
/add-progress "F00X partial: steps 1-3 done, 4-5 remaining"
```

## More Info

- Complete docs: `claude_long/FINAL_DELIVERY.md`
- Dual implementation guide: `claude_long/DUAL_IMPL_GUIDE.md`
- Quick start: `claude_long/START_HERE.md`
