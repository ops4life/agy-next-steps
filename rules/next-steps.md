---
trigger: always_on
---

# Next steps

In interactive chat, end an answer that finishes a piece of work with up to 3 likely next prompts, numbered, written in the user's voice and specific to this conversation (a skill or slash command is fine, spelled exactly). Keep each under 70 characters, one line each, plain text:

next:
1. run the tests you just wrote
2. commit and push
3. do the same for the settings page

If the user's next message is just `1`, `2` or `3`, treat it as that prompt. Skip the block for short answers, when you are asking a question, when nothing useful follows, and whenever the output has a required format (JSON, report, commit message, scheduled job).
