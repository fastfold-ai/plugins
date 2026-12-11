<p align="center">
  <img src="plugins/fastfold/assets/logo.svg" width="88" alt="Fastfold">
</p>

<h1 align="center">Fastfold</h1>

<p align="center">
  Run structure prediction, binder design, molecular dynamics, and ADMET<br>
  from Cursor, Claude, and Codex. One plugin, one sign-in.
</p>

<p align="center">
  <a href="https://cursor.com/install-mcp?name=fastfold&config=eyJ1cmwiOiJodHRwczovL21jcC5mYXN0Zm9sZC5haSJ9">Add to Cursor</a>
  ·
  <a href="https://claude.ai/customize/connectors?modal=add-custom-connector&connectorName=Fastfold&connectorUrl=https%3A%2F%2Fmcp.fastfold.ai">Add to Claude</a>
  ·
  <a href="https://fastfold.ai/mcp">MCP</a>
</p>

The server is `https://mcp.fastfold.ai`. You approve once in the browser. The agent starts the run and brings back the scores, the files, and a link to the 3D view.

The plugin is in [`plugins/fastfold`](plugins/fastfold). How to test it on this machine, and where each directory upload starts, is in [PUBLISHING.md](PUBLISHING.md).

| Host | Install |
| --- | --- |
| Cursor | [Add to Cursor](https://cursor.com/install-mcp?name=fastfold&config=eyJ1cmwiOiJodHRwczovL21jcC5mYXN0Zm9sZC5haSJ9), or the Marketplace form with this repository |
| Claude | [Add the connector](https://claude.ai/customize/connectors?modal=add-custom-connector&connectorName=Fastfold&connectorUrl=https%3A%2F%2Fmcp.fastfold.ai). The directory listing is a separate upload of this plugin |
| Codex | Upload `dist/fastfold-0.1.0.zip`. There is no one-click install link |

The model-by-model skills with their own scripts stay in [fastfold-ai/skills](https://github.com/fastfold-ai/skills).
