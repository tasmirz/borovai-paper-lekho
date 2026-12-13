# How to Write a Paper 101

A reusable conference-paper skill for Antigravity, ChatGPT, and Claude Code. It takes a venue template, research intent, and evidence through literature review, drafting, figures, independent review, and revision from a Turnitin-checked PDF supplied by the author.

## Install

- **Antigravity** — Open this checkout or copy `.agents/skills/paper-writing-101` into the same path in your manuscript repo. Run `/paper-writing-101`. [Antigravity agent skills](https://antigravity.google/docs/skills/)
- **ChatGPT** — Run the command below from this checkout. In an eligible workspace, open **Plugins → Skills → Add → Upload from your computer** and select the generated package. Upload your manuscript materials and ask to use the skill by name. [Skills in ChatGPT](https://help.openai.com/en/articles/20001066-skills-in-chatgpt)
- **Claude Code** — Copy the skill folder into `.claude/skills/` inside your manuscript repo, or link it into `~/.claude/skills/` to use it across repos. Open the manuscript repo and run `/paper-writing-101`. [Claude Code skills](https://code.claude.com/docs/en/skills)

```sh
git archive --format=zip --output=paper-writing-101.zip HEAD:.agents/skills paper-writing-101
```

## Start a paper

> Use paper-writing-101 for this conference paper. The venue template and instructions are attached. My research intent is [question and intended contribution]. The available evidence is [data, methods, results, and limitations]. Keep the paper to-do list up to date.

Keep `PAPER-TODO.md` with your working materials and provide it when resuming in a new chat. If your host lacks subagents, use a separate fresh chat to obtain the independent review. When the draft has passed review, supply the Turnitin-checked PDF with its report or highlighted passages.

The skill uses [grill-me](https://github.com/mattpocock/skills), [Stop Slop](https://github.com/hardikpandya/stop-slop), and [figures4papers](https://github.com/ChenLiu-1996/figures4papers). It uses the installed skills when available and includes instructions for hosts where they are unavailable.
