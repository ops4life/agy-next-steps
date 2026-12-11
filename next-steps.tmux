#!/bin/sh
# Alt+1/2/3 draft a suggestion in panes running agy; other programs receive the key unchanged.
dir=$(cd "$(dirname "$0")" && pwd)
for n in 1 2 3; do
  tmux bind-key -n "M-$n" if-shell -F '#{==:#{pane_current_command},agy}' \
    "run-shell \"sh '$dir/tmux/next-step.sh' $n '#{pane_id}'\"" "send-keys M-$n"
done
