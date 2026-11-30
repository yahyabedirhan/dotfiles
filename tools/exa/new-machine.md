# Exa on a new harness or machine

The route each harness takes to Exa, how each signs in, and the server name each gives Exa.

## Per harness

One install where possible: Exa's Claude Code plugin, `exa@claude-plugins-official`.

| Harness | Route | Sign-in |
|---|---|---|
| Claude Code | the plugin | once: `/mcp`, select `exa`, press `i` ([exa-mcp]) |
| Cursor CLI | imports the same plugin as `plugin-exa-exa` | once per project folder; on a headless machine, finish the OAuth callback with `curl` |
| Codex CLI and desktop | installs the same portable bundle through its own marketplace | once per machine: `codex mcp login exa` |
| Pi | built-in MCP server `exa` at `https://mcp.exa.ai/mcp?login` | once: `pi mcp login exa` |
| opencode | the route [exa-mcp] > 'OpenCode' documents | as that route says |

## Server names

The pre-tool hook sees `mcp__<server>__<tool>`.
The server name depends on the harness:

| Harness | Server name | A search call as the hook sees it |
|---|---|---|
| Claude Code | `plugin_exa_exa` | `mcp__plugin_exa_exa__web_search_exa` |
| Cursor | `plugin-exa-exa` | `mcp__plugin-exa-exa__web_search_exa` |
| Codex | `exa` | `mcp__exa__web_search_exa` |
| Pi | `exa` | `mcp__exa__web_search_exa` |

Claude Code and Cursor share one install, Exa's Claude Code plugin: plugin `exa`, server `exa`.
Claude Code joins the parts with `_`, and Cursor joins them with `-`.
Codex and Pi name the server `exa`.
A permission row that should hold in every harness matches `^(plugin[-_]exa[-_]exa|exa)$`.

## Sources

- [exa-mcp]: Exa docs, Exa MCP: installs per client, and the keyless, OAuth and API-key modes.

[exa-mcp]: https://exa.ai/docs/reference/exa-mcp
