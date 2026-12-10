# Fastfold plugins

The Fastfold plugin for Cursor, Claude, and ChatGPT or Codex. One folder, three manifests,
the same skill, and the MCP server at `https://mcp.fastfold.ai`.

```
plugins/fastfold/
  plugin.json                 ChatGPT and Codex
  .cursor-plugin/plugin.json  Cursor
  .claude-plugin/plugin.json  Claude
  mcp.json                    Cursor, ChatGPT, and Codex
  .mcp.json                   Claude
  skills/fastfold/SKILL.md
```

How to test it locally and where each directory submission starts: [PUBLISHING.md](PUBLISHING.md).

The model-by-model skills with their own scripts stay in
[fastfold-ai/skills](https://github.com/fastfold-ai/skills). This plugin is the way in for
an agent that can call MCP tools.
