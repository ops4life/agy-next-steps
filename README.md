# agy-next-steps

An [Antigravity CLI](https://antigravity.google/docs/cli/headless/) (`agy`) plugin: answers end with up to three likely next prompts.

```
next:
1. run the tests you just wrote
2. commit and push
3. do the same for the settings page
```

Reply `1`, `2` or `3` to run one. With the tmux helper, press `Alt+1/2/3` to put it in the prompt box as a draft you can edit.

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
- The helper reads the screen. If the latest answer has no list, an older one still on screen is used.
- `Alt+1/2/3` act only where the pane's command is `agy`; elsewhere the key passes through.
- Suggestions are model output. Read a draft before you press Enter.

## Test

```sh
sh tests/test.sh
agy plugin validate .
```

## Uninstall

`agy plugin uninstall next-steps`, and remove the `run-shell` line.
