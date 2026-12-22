# Enriq.ai plugin

The [Enriq.ai](https://enriq.ai) plugin for Claude, ChatGPT and Codex: the connector to Enriq.ai and the `ask-enriq` skill, which shows the AI how to work with it.

| Folder | What it holds |
|---|---|
| `claude/` | The Claude plugin: manifest, icon, listing text, server address and the skill |
| `chatgpt/` | What only ChatGPT and Codex need: their manifest and logo |

The skill and the server address are written once, in `claude/`. ChatGPT's package takes them from there.

## Ship a new version

1. Raise `version` in `claude/.claude-plugin/plugin.json` and in `chatgpt/.codex-plugin/plugin.json`.
2. Push to `main`. Claude's directory follows the `claude/` folder.
3. Run `./build-chatgpt.sh`, then upload `enriq-chatgpt.zip` in OpenAI's plugin portal.

Keep `claude/` free of any image other than its icon, and of any text that names an image file: Claude's directory refuses them.
