#!/bin/sh
# next-step.sh <1|2|3> <pane>: type item N of the last "next:" list into the pane, without Enter.
# "next-step.sh --pick <N>" only parses stdin (used by the tests).
pick() {
  awk -v n="$1" '
    /^[[:space:]]*next:[[:space:]]*$/ { found = ""; list = 1; item = 0; next }
    !list { next }
    /^[[:space:]]*[1-3][.)] / {
      sub(/^[[:space:]]*/, ""); item = substr($0, 1, 1)
      if (item == n) { found = $0; sub(/^..[[:space:]]*/, "", found) }
      next
    }
    /^[[:space:]]*$/ { if (item) list = 0; next }
    # an indented line right under an item is its wrapped tail
    item && /^[[:space:]]+[^[:space:]]/ { if (item == n) { sub(/^[[:space:]]+/, ""); sub(/[[:space:]]+$/, ""); sub(/[[:space:]]+$/, "", found); found = found " " $0 }; next }
    { list = 0 }
    END { print found }
  ' | tr -d '\000-\037\177' | sed 's/[[:space:];]*$//'  # no control keys; tmux treats a trailing ";" as a separator
}

if [ "$1" = --pick ]; then pick "$2"; exit; fi

# shortcut: reads the last 300 screen lines, so an older list is reused if the latest answer has none.
text=$(tmux capture-pane -p -J -S -300 -t "$2" | pick "$1")
if [ -z "$text" ]; then
  tmux display-message "next-steps: no suggestion $1 on screen"
  exit 0
fi
tmux send-keys -t "$2" -l -- "$text"
