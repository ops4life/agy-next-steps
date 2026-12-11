# agy-next-steps

An [Antigravity CLI](https://antigravity.google/docs/cli/headless/) (`agy`) plugin: answers end with up to three likely next prompts.

Website: <https://ops4life.github.io/agy-next-steps/>

```
next:
1. run the tests you just wrote
2. commit and push
3. do the same for the settings page
```

Reply `1`, `2` or `3` to run one. Type the number and press Enter.

Inspired by the Claude Code [`next-steps`](https://github.com/anthropics/claude-plugins-community/tree/main/next-steps) mod. This is a community project, not affiliated with Google or Anthropic.

## Install

```sh
git clone https://github.com/ops4life/agy-next-steps
agy plugin install ./agy-next-steps
```

## Limits

- The list comes from a rule, so the model may skip it.
- No buttons, ghost text or editable draft: `agy` plugins cannot draw in the interface or write into the prompt box.
- A reply of `1`, `2` or `3` runs at once.

## Test

```sh
agy plugin validate .
```

## Uninstall

`agy plugin uninstall next-steps`
