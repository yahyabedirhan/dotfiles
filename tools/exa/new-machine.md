# Exa on a new harness or machine

The route each harness takes to Exa, how each signs in, and the server name each gives Exa.

## Per harness

One install where possible: Exa's Claude Code plugin, `exa@claude-plugins-official`, with the harnesses that get it.

| Harness | Route | Sign-in |
|---|---|---|
| Claude Code | the plugin | once: `/mcp`, select `exa`, press `i` ([exa-mcp]) |
| Grok Build CLI | its own MCP server `exa` at `https://mcp.exa.ai/mcp?login`, in `~/.grok/config.toml` > `[mcp_servers.exa]` | Gap: the sign-in step is not checked yet; `grok mcp doctor exa` shows the server's state |
| Grok Build desktop app | its own MCP server `exa` at `https://mcp.exa.ai/mcp?login`, in `~/.cursor/mcp.json` | once, from the app's MCP settings |
| Codex CLI and desktop | installs the same portable bundle through its own marketplace | once per machine: `codex mcp login exa` |
| Pi | built-in MCP server `exa` at `https://mcp.exa.ai/mcp?login` | once: `pi mcp login exa` |
| opencode | not set up yet | the route [exa-mcp] > 'OpenCode' documents |

## Server names

The hook sees `mcp__<server>__<tool>`.
The server name depends on the harness:

| Harness | Server name | A search call as the hook sees it |
|---|---|---|
| Claude Code | `plugin_exa_exa` | `mcp__plugin_exa_exa__web_search_exa` |
| Grok Build CLI | `exa` | `mcp__exa__web_search_exa`, from Grok's `exa__web_search_exa` |
| Grok Build desktop app | `exa` | `mcp__exa__web_search_exa` |
| Codex | `exa` | `mcp__exa__web_search_exa` |
| Pi | `exa` | `mcp__exa__web_search_exa` |

Claude Code and Codex install Exa's Claude Code plugin: plugin `exa`, server `exa`.
Grok Build gets its own MCP server, also named `exa`.
Each harness names the server its own way:

- **Claude Code:** joins the parts with `_`.
- **Codex, Grok Build and Pi:** name the server `exa`.

A permission row that matches `^(plugin[-_]exa[-_]exa|exa)$` matches each spelling.

## Sources

- [exa-mcp]: Exa docs, Exa MCP: installs per client, keyless, OAuth and API-key modes.

[exa-mcp]: https://exa.ai/docs/reference/exa-mcp
