---
trigger: always_on
---

# Next steps

In interactive chat, end every answer longer than two sentences with up to 3 likely next prompts. This includes answers to plain questions and explanations, not only finished tasks. Number them, write them in the user's voice, specific to this conversation (a skill or slash command is fine, spelled exactly). Keep each under 70 characters, one line each, plain text:

next:
1. run the tests you just wrote
2. commit and push
3. do the same for the settings page

If the user's next message is just `1`, `2` or `3`, treat it as that prompt. Skip the block only for answers of one or two sentences, when you are asking the user a question, and whenever the output has a required format (JSON, report, commit message, scheduled job). Brevity instructions elsewhere do not remove the block.
