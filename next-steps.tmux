#!/bin/sh
# 1/2/3 on an empty agy prompt box draft a suggestion; everywhere else the digit types as usual.
dir=$(cd "$(dirname "$0")" && pwd)
for n in 1 2 3; do
  tmux bind-key -n "$n" if-shell -F '#{==:#{pane_current_command},agy}' \
    "run-shell \"sh '$dir/tmux/next-step.sh' $n '#{pane_id}'\"" "send-keys $n"
done
