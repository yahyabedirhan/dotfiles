# Exa on a new harness or machine

What every harness and machine does to use Exa, the route each harness takes, and which Exa tools may run.

## Requirements

1. **Sign in with OAuth** ([exa-mcp] > 'Authentication').
2. **Do not run keyless.** Keyless use stops after a call or two.
3. **Do not use an API key.**
4. **Allow search and fetch, and block the agent feature,** as [Allowed tools](#allowed-tools) lists.

The Exa dashboard, `dashboard.exa.ai`, shows the usage and the remaining credits.

## Per harness

One install where possible: Exa's Claude Code plugin, `exa@claude-plugins-official`.

| Harness | Route | Sign-in |
|---|---|---|
| Claude Code | the plugin | once: `/mcp`, select `exa`, press `i` ([exa-mcp]) |
| Cursor CLI | imports the same plugin as `plugin-exa-exa` | once per project folder; on a headless machine, finish the OAuth callback with `curl` |
| Codex CLI and desktop | installs the same portable bundle through its own marketplace | once per machine: `codex mcp login exa` |
| Pi | built-in MCP server `exa` at `https://mcp.exa.ai/mcp?login` | once: `pi mcp login exa` |
| opencode | the route [exa-mcp] > 'OpenCode' documents | as that route says |

## Allowed tools

One permission row allows search and fetch, and one blocks the agent feature.
Setup never invokes or tests the agent feature.

| Row | Level | Tools |
|---|---|---|
| `exa-read` | allow | `web_search_exa`, `web_fetch_exa` |
| `exa-agent-run` | deny | `agent_run` |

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
Both rows match `^(plugin[-_]exa[-_]exa|exa)$`, so they hold in every harness.

## Sources

- [exa-pricing]: Exa pricing, the Starter plan's free monthly credits.
- [exa-mcp]: Exa docs, Exa MCP: installs per client, keyless, OAuth and API-key modes, `agent_run`.

[exa-pricing]: https://exa.ai/pricing
[exa-mcp]: https://exa.ai/docs/reference/exa-mcp
