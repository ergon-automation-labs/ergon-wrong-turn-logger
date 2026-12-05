#!/usr/bin/env bash
# The three commands the demo GIF records, against a throwaway database.
# Your own ~/.ergon/wrong-turns.db is never touched.
#
#   brew install asciinema agg
#   asciinema rec demo.cast -c ./demo/demo.sh
#   agg --font-size 20 --speed 1.2 demo.cast assets/demo.gif
set -eu

export HOME="$(mktemp -d)"
trap 'rm -rf "$HOME"' EXIT
BIN="$(cd "$(dirname "$0")/.." && pwd)/bin/ergon-wrong-turn"

say() { printf '\n\033[1m$ %s\033[0m\n' "$*"; sleep 0.7; }

printf '\033[1m# ergon-wrong-turn — log the wrong turns you and your AI take\033[0m\n'
sleep 0.9

say 'ergon-wrong-turn log --type technical ...'
"$BIN" log --type technical \
  --description "Assumed every user had a timezone set" \
  --should-have-done "Read user.timezone, fall back to the system default" \
  --impact "Five accounts got notifications at 3am" \
  --tags "timezones,notifications" --project "notify"
sleep 0.9

say 'ergon-wrong-turn log --type process ...'
"$BIN" log --type process \
  --description "Shipped the migration on a Friday afternoon" \
  --should-have-done "Ship Tuesday, and only with a rollback rehearsed" \
  --impact "Rolled back from a phone at 7pm" \
  --tags "deploys" --project "trading"
sleep 0.9

say 'ergon-wrong-turn list'
"$BIN" list
sleep 1.2

say 'ergon-wrong-turn stats'
"$BIN" stats
sleep 1.2
