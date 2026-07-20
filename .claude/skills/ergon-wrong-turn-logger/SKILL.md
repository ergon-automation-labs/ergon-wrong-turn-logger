# ergon-wrong-turn-logger Skill

Log and search wrong turns — the breadcrumbs left by past explorers navigating code and process.

## Usage

### Log a Wrong Turn

```
/wrong-turn log
```

Prompts for:
- **Type**: technical, process, pattern, or other
- **Description**: What went wrong?
- **Should have done**: What should have been done instead?
- **Impact** (optional): Why does this matter?
- **Tags** (optional): Labels for searching
- **Project** (optional): Which project this applies to

Or with arguments:
```
/wrong-turn log --type technical --description "Off-by-one in pagination" --should-have-done "Test all edge cases"
```

### View Recent Wrong Turns

```
/wrong-turn list
```

Shows the last 10 wrong turns.

Filter by type:
```
/wrong-turn list --type technical
```

### Statistics

```
/wrong-turn stats
```

Shows:
- Total wrong turns logged
- Breakdown by type
- Most recent entries

### Search

```
/wrong-turn search "term"
```

Searches descriptions and lessons for matches.

### Export

```
/wrong-turn export
```

Exports all wrong turns to CSV.

---

## Installation

1. Install the CLI tool:
   ```bash
   cd ~/code/ergon-wrong-turn-logger
   ./install.sh
   ```

2. Verify:
   ```bash
   ergon-wrong-turn stats
   ```

3. Then use `/wrong-turn` commands in Claude Code.

---

## The Idea

Every wrong turn you log is a mark in the cave for the next explorer. Years later, when someone (maybe you) hits the same problem, your breadcrumb is there: _Here be dragons. This way worked._

---

## Database

Stored at `~/.ergon/wrong-turns.db` (SQLite).

Can be backed up, shared, or analyzed independently.

---

## See Also

- `ergon-wrong-turn --help` — Full CLI reference
- Repository: https://github.com/ergon-automation-labs/ergon-wrong-turn-logger
- Services: https://ergon-automation-labs.com
