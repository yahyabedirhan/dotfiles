# Playwright on a new machine

How a machine gets Playwright's MCP server, and the browser it drives.

## Install

The MCP server comes as Claude Code's official plugin, `playwright@claude-plugins-official`, which the machine setup installs on the local machine.
The plugin starts the server with `npx @playwright/mcp@latest`, so each start runs the latest release and nothing else installs it.

## Browser

The server drives the installed Google Chrome by default, in a headed window.
A machine with Chrome needs no browser download.
A machine without Chrome needs `npx playwright install chrome`, or the server started with `--browser` set to a browser Playwright downloads.

A project that uses its own `playwright` package downloads its browsers with that package: `npx playwright install chromium` in the project.

## Usage

- The server keeps one persistent browser profile per workspace, which one browser instance can use at a time.
  Two sessions in the same workspace conflict; start the second with `--isolated`.
- Claude in Chrome is the fallback, for a page that needs the person's own sign-in or their real Chrome.

## Remote machines

A remote Linux machine has neither Chrome nor a display.
It needs the server started with `--headless` and a browser Playwright downloads.
Set them through a plugin setting, or through the server's environment variables `PLAYWRIGHT_MCP_HEADLESS` and `PLAYWRIGHT_MCP_BROWSER`.

## Verification

- The plugin and its `.mcp.json` were read in the `claude-plugins-official` marketplace on 2026-10-28.
  `@playwright/mcp` was at 0.0.83 on npm that day, from commit `f183dad4a52965583e3cc1d59b88cdc279e2e57d` of `microsoft/playwright-mcp`.

## Sources

- [playwright-mcp]: Playwright MCP README: the install config, the default browser, headed by default, the persistent profile and the options.
- [plugin]: the `playwright` plugin in Anthropic's official plugin marketplace.

[playwright-mcp]: https://github.com/microsoft/playwright-mcp
[plugin]: https://github.com/anthropics/claude-plugins-public/tree/main/external_plugins/playwright
