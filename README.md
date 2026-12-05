# ergon-wrong-turn-logger

A small CLI that records the wrong turns you and your AI take — the bad assumption, the edge case nobody tested — so the next person sees the mark instead of finding the dragon.

187 lines of bash over SQLite. Nothing to install but `sqlite3`. [`install.sh`](./install.sh) puts it in `~/.local/bin`.

![Logging two wrong turns, listing them, and printing the stats](assets/demo.gif)

*`make demo` runs exactly this, against a throwaway database. The recording is [`demo/demo.sh`](./demo/demo.sh), re-rendered from [`demo.cast`](./demo.cast).*

## The Cave Metaphor

You are an explorer entering a vast cave system. The rocks are code. The passages are processes. Some explorers have been here before.

As you navigate, you find markings on the walls:
- **"Here be dragons"** — warnings from those who stumbled into traps
- **"Wrong way, leads to collapse"** — a path that looked right but wasn't
- **"Safe passage, trust the left wall"** — guidance from someone who found the way through

These markings are not documentation. They are breadcrumbs. They are the accumulated wisdom of every explorer who came before you, written in the language of near-misses, mistakes, and hard-won lessons.

**ergon-wrong-turn-logger** is how you leave those marks.

---

## What It Does

Every time you (or an AI working with you) take a wrong turn—a bad assumption, a missed edge case, a design that looked good but broke in production—you log it.

```bash
ergon-wrong-turn log \
  --type technical \
  --description "Assumed all users have timezone set, broke on UTC-default accounts" \
  --should-have-done "Query user.timezone with fallback to system default" \
  --impact "5 customers got wrong-time notifications before fix"
```

Later, when someone (maybe you, maybe a teammate, maybe an AI) approaches that same cave passage, they see your mark: _Here be dragons. This way worked._

The tool:
- **Logs** wrong turns to a searchable database
- **Shows** patterns (which areas trap explorers most often?)
- **Warns** future work (have we seen this problem before?)
- **Guides** decisions (here's what worked last time)

---

## Installation

### Quick Start

```bash
git clone https://github.com/ergon-automation-labs/ergon-wrong-turn-logger.git
cd ergon-wrong-turn-logger
./install.sh
```

To watch it work first, `make demo` runs the commands below against a throwaway database — it's the script the demo recording uses. It installs nothing and never touches `~/.ergon`.

This installs the `ergon-wrong-turn` command to `~/.local/bin/` and sets up the database at `~/.ergon/wrong-turns.db`.

### Manual Setup

```bash
# Copy the CLI tool
cp bin/ergon-wrong-turn ~/.local/bin/
chmod +x ~/.local/bin/ergon-wrong-turn

# Create database directory
mkdir -p ~/.ergon

# Initialize database
ergon-wrong-turn init
```

---

## Usage

### Log a Wrong Turn

```bash
ergon-wrong-turn log \
  --type technical \
  --description "Off-by-one error in pagination logic" \
  --should-have-done "Tested with empty, single-item, and multi-page datasets" \
  --impact "Page 2 returned duplicate items from page 1"
```

Or interactive:
```bash
ergon-wrong-turn log
# Prompts for type, description, etc.
```

### View Recent Wrong Turns

```bash
ergon-wrong-turn list
```

Shows last 10 wrong turns with timestamps and summaries.

### Filter by Type

```bash
ergon-wrong-turn list --type technical
ergon-wrong-turn list --type process
```

### Summary Statistics

```bash
ergon-wrong-turn stats
```

Output:
```
Total wrong turns logged: 47

By type:
  technical:  28 (60%)
  process:    15 (32%)
  pattern:     4  (8%)

Most recent:
  2026-07-20 16:35:02 - technical - Off-by-one in pagination
```

### Search

```bash
ergon-wrong-turn search "pagination"
```

---

## The Narrative

### For Individuals

You're building something. You hit a wall. You try X, it doesn't work. You try Y, that works better. You move on.

With ergon-wrong-turn, you mark: "X doesn't work because... Y works because..."

Six months later, you approach a similar problem. You search: _have we seen this before?_ And there's your mark. Your past self is talking to your future self.

### For Teams

Every person on the team is making discoveries, hitting walls, learning what works. Without a shared log, that knowledge dies the moment they move to the next project.

With ergon-wrong-turn, the team's collected wisdom is searchable. _"Have we tried this pattern before? What happened?"_

Onboarding new team members becomes faster: _"Here's what this codebase has taught us."_

### For AI-Heavy Workflows

If you're working with AI (Claude, other LLMs), mistakes happen. The AI suggests something that seems right but has subtle issues. You catch it. You correct it.

With ergon-wrong-turn, you log: _"Claude suggested X, but that breaks because... The right approach is Y."_

Next time you (or someone else) encounters a similar problem, the system can learn from the breadcrumb.

---

## Database Schema

```
wrong_turns (SQLite):
  - id (integer, primary key)
  - timestamp (datetime)
  - type (text: technical, process, pattern, etc.)
  - description (text)
  - should_have_done (text)
  - impact (text, optional)
  - tags (text, comma-separated, optional)
  - project (text, optional)
```

---

## The Question

Every time you log a wrong turn, you're answering a question for the next explorer:

> _What did you learn in these caves?_

And leaving a mark for them to find.

What will you leave for the next explorer?

---

## Contributing

This tool is designed to be simple, portable, and shareable. If you improve it, share the improvement.

If you discover a pattern in your wrong turns that the tool should highlight, open an issue.

If you find a passage that needs better marking, mark it.

---

## For teams

Wrong turns are how a team's knowledge dies without anyone noticing. If you want this as part of a wider practice — agent-operable infrastructure, from the logs up — write to [hello@ergon-automation-labs.com](mailto:hello@ergon-automation-labs.com).

---

## License

MIT — marked freely, for all who explore. See [LICENSE](./LICENSE).
