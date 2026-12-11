#!/bin/sh
# next-step.sh <1|2|3> <pane>: if the prompt box is empty, type item N of the latest "next:" list into it,
# without Enter. Otherwise type the digit itself.
# "--pick <N>" and "--empty" only read stdin (used by the tests).
pick() {
  awk -v n="$1" '
    /^[[:space:]]*next:[[:space:]]*$/ { found = ""; list = 1; item = 0; next }
    # a sent message ("> text") makes the list above it stale
    /^> [^[:space:]]/ { found = ""; list = 0; next }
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

# the input box is a bare ">" between two rules; menus and half-typed drafts do not match
empty_box() {
  awk '
    /^─/ { if (box == 2) ok = 1; box = 1; next }
    box == 1 && /^>[[:space:]]*$/ { box = 2; next }
    { box = 0 }
    END { exit !ok }
  '
}

if [ "$1" = --pick ]; then pick "$2"; exit; fi
if [ "$1" = --empty ]; then empty_box; exit; fi

text=
if tmux capture-pane -p -t "$2" | empty_box; then
  # shortcut: reads the last 300 screen lines; a longer answer than that hides its own list.
  text=$(tmux capture-pane -p -J -S -300 -t "$2" | pick "$1")
fi
tmux send-keys -t "$2" -l -- "${text:-$1}"
