# Publishing Fastfold

The plugin lives in `plugins/fastfold`. Nothing here has been submitted. Each directory
asks for an account you control, and each review is started by hand after the local test.

## Assets to upload

`plugins/fastfold/assets/logo.png` is a 1024×1024 square of the mark. `logo.svg` is the
same mark with a unitless square size, which is what the icon checks accept. Both are
already referenced by the manifests. Do not add a screenshot to the zip.

OpenAI only accepts screenshots when the MCP server returns a custom UI. This plugin
does not, so a screenshot in `plugin.json` fails the upload. Claude's connector carousel
is the same idea: 3 to 5 images, at least 1000 pixels wide, cropped to the app response.
Skip those until a structure viewer ships inside the chat.

The GitHub page uses the logo. Two pictures are worth adding there later, cropped so
they do not show a personal sidebar or account name: the connector dialog with the
Fastfold URL filled in, and one finished structure with its scores.

## Test on this machine first

**Cursor.** The plugin is linked at `~/.cursor/plugins/local/fastfold`. Reload the window
(Developer: Reload Window). It shows up under Customize, Plugins. Sign in to the Fastfold
MCP server when Cursor says it needs login. Ask the agent to list the Fastfold apps.

**Codex.** From this repository:

```bash
codex plugin marketplace add .
```

Restart Codex. The marketplace file is `.agents/plugins/marketplace.json`. Install Fastfold
from the local source and sign in when it asks. In the ChatGPT desktop app, open this
repository or refresh plugins and install Fastfold from the local source.

**Claude.** Zip the plugin folder and upload it. Do not submit it to the directory yet.

```bash
scripts/package.sh
```

In claude.ai: Customize, Plugins, Add, Upload plugin, and choose `dist/fastfold-0.1.0.zip`.
Connect the Fastfold connector and sign in. The same zip is what OpenAI's upload page takes.

`claude plugin validate ./plugins/fastfold` checks the Claude manifest when the Claude Code
CLI is installed.

## Cursor Marketplace

1. The repository has to be public.
2. Open https://cursor.com/marketplace/publish and submit `https://github.com/fastfold-ai/plugins`.
3. Cursor reviews the source before it is listed. Updates are reviewed too. They do not pull
   from the repository on their own.

Publisher contact from their template, if the form is not enough: kniparko@anysphere.com.
Security reports go to security-reports@cursor.com, not to that address.

## Claude directory

1. Connect the GitHub account that can push to `fastfold-ai/plugins` on claude.ai.
2. Open https://claude.ai/directory/manage and choose Submit new, then Plugin bundle.
3. Repository `fastfold-ai/plugins`, plugin path `plugins/fastfold`.
4. Validate, answer the data-handling questions, and submit.

The plugin reads the signed-in user's runs and sequences and sends them to the Fastfold API.
It does not keep a copy beyond the run. It is not for people under 18.

Submit the MCP server on its own as well, from the same portal, as an MCP connector:
`https://mcp.fastfold.ai`. Claude's docs ask for the connector and the plugin as two submissions.

A plugin uploaded with Add, Upload plugin is the local test. It is not the directory listing.

## ChatGPT and Codex directory

1. In the OpenAI platform, pick the organization and complete identity verification
   (individual or business). Organization owners can submit. Others need Apps Management Write.
2. Open https://developers.openai.com/plugins and the Plugins page, then Upload plugin.
3. Upload `dist/fastfold-0.1.0.zip` from `scripts/package.sh`.
4. Wait for the metadata and MCP scans. Fix findings and upload again.
5. Add reviewer credentials for a Fastfold account the reviewer can sign in with, five cases
   that should work, three that should fail, a short screen recording, and release notes.
   Then submit. You choose when it goes live after approval.

The review requirements are at https://developers.openai.com/plugins/deploy/submission and
https://developers.openai.com/plugins/deploy/app-review.

Public plugins cannot ship a fixed API key. This one uses OAuth, which is what they accept.

## Structure viewer in ChatGPT

ChatGPT can show a tool result as an iframe through the MCP Apps standard
(https://developers.openai.com/plugins/build/chatgpt-ui). The tools have to keep working
with no UI, because Codex and Claude Code do not render it.

Do not bundle Mol* into the first submission. The viewer Fastfold already serves at the
`dashboard_url` of a run is the 3D view, and the skill tells the agent to hand that link
over. A later `show_structure` tool can return an MCP Apps resource that embeds the same
viewer. Mol* itself is large to inline, and the iframe may not be allowed to pull it from
a third-party CDN. The practical build is a page on `fastfold.ai` made to be framed, or a
small viewer bundled into the tool resource, attached only to that one tool so the other
tools stay text.
