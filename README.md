# agy-next-steps

An [Antigravity CLI](https://antigravity.google/docs/cli/headless/) (`agy`) plugin: answers end with up to three likely next prompts.

```
next:
1. run the tests you just wrote
2. commit and push
3. do the same for the settings page
```

Reply `1`, `2` or `3` to run one. With the tmux helper, press `1`, `2` or `3` on an empty prompt box to put it there as a draft you can edit.

Inspired by the Claude Code [`next-steps`](https://github.com/anthropics/claude-plugins-community/tree/main/next-steps) mod. This is a community project, not affiliated with Google or Anthropic.

## Install

```sh
git clone https://github.com/ops4life/agy-next-steps
agy plugin install ./agy-next-steps
```

### tmux helper (optional)

`agy plugin install` copies only the rule, so keep the clone and add this to `~/.tmux.conf`:

```
run-shell /path/to/agy-next-steps/next-steps.tmux
```

Then `tmux source-file ~/.tmux.conf` and start `agy` inside tmux.

## Limits

- The list comes from a rule, so the model may skip it.
- No buttons, ghost text or dismiss: `agy` plugins cannot draw in the interface.
- The helper reads the screen. It uses only the list from the latest answer.
- While a list is showing, `1`, `2` or `3` as the first character of a message drafts the suggestion. Type a space first to start with that digit.
- Suggestions are model output. Read a draft before you press Enter.

## Test

```sh
sh tests/test.sh
agy plugin validate .
```

## Uninstall

`agy plugin uninstall next-steps`, and remove the `run-shell` line.
