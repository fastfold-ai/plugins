# Fastfold plugin

One plugin for Cursor, Claude, and ChatGPT or Codex. It teaches the agent how to run
Fastfold models and connects the MCP server at `https://mcp.fastfold.ai`. The person
approves once in the browser. Runs spend credits from the workspace they choose.

The same folder is valid for each host:

| Host | What it reads |
| --- | --- |
| Cursor | `.cursor-plugin/plugin.json`, `skills/`, `mcp.json` |
| Claude | `.claude-plugin/plugin.json`, `skills/`, `.mcp.json` |
| ChatGPT and Codex | `plugin.json`, `skills/`, `mcp.json` |

Sign-in is OAuth with dynamic client registration. There is no API key in this package.

Install and local testing are in the repository [PUBLISHING.md](../../PUBLISHING.md).
