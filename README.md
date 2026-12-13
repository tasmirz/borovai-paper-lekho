# How to Write a Paper 101

A reusable conference-paper skill for Codex, Claude Code, Antigravity, OpenCode, and ChatGPT. It takes a venue template, research intent, and evidence through literature review, drafting, figures, independent review, and revision from a Turnitin-checked PDF supplied by the author.

## Install

Clone the repository and run the Bash installer. Replace `all` with `codex`, `claude`, `antigravity`, or `opencode` to select a single host.

```sh
git clone https://github.com/tasmirz/borovai-paper-lekho.git
cd borovai-paper-lekho
./install.sh all
```

For an installation shared through a manuscript repo, run `./install.sh --project /path/to/manuscript all`. Each install copies the skill and its references. Use `--dry-run` to preview paths. To upgrade, pull the latest changes and rerun with `--update`. The installer prints the backup path when it replaces a different copy.

| Host | User skills directory | Project skills directory | Invoke in a fresh session |
| --- | --- | --- | --- |
| [Codex](https://learn.chatgpt.com/docs/build-skills) | `~/.agents/skills` | `.agents/skills` | `$paper-writing-101` |
| [Claude Code](https://code.claude.com/docs/en/skills) | `~/.claude/skills` | `.claude/skills` | `/paper-writing-101` |
| [Antigravity](https://antigravity.google/docs/skills/) | `~/.gemini/config/skills` | `.agents/skills` | `/paper-writing-101` |
| [OpenCode](https://opencode.ai/docs/skills/) | `~/.config/opencode/skills` | `.opencode/skills` | Ask to use the `paper-writing-101` skill |

### ChatGPT

Run the following command from the checkout to create the upload package. In an eligible workspace, open **Plugins → Skills → Add → Upload from your computer** and select the ZIP. Upload your manuscript materials and ask to use the skill by name. [Skills in ChatGPT](https://help.openai.com/en/articles/20001066-skills-in-chatgpt)

```sh
git archive --format=zip --output=paper-writing-101.zip HEAD:.agents/skills paper-writing-101
```

## Start a paper

> Use paper-writing-101 for this conference paper. The venue template and instructions are attached. My research intent is [question and intended contribution]. The available evidence is [data, methods, results, and limitations]. Keep the paper to-do list up to date.

Keep `PAPER-TODO.md` with your working materials and provide it when resuming in a new chat. If your host lacks subagents, use a separate fresh chat to obtain the independent review. When the draft has passed review, supply the Turnitin-checked PDF with its report or highlighted passages.

The skill uses [grill-me](https://github.com/mattpocock/skills), [Stop Slop](https://github.com/hardikpandya/stop-slop), and [figures4papers](https://github.com/ChenLiu-1996/figures4papers). It uses the installed skills when available and includes instructions for hosts where they are unavailable.
