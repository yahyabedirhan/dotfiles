# Using herdr

The habits with herdr, the traps, and how an agent drives sibling agents from a pane.
Keybindings are in the live help, `ctrl+b ?`, and the [docs](https://herdr.dev).

## Layout

- One herdr workspace per repo.
- One sub-workspace per worktree branch, under its repo's workspace.
- A tab holds panes; a session runs in a pane.
- A handover opens its session in a new pane, tab, workspace or sub-workspace, or on another machine through its saved Herdr machine.

## Habits

- **On the always-on machine, never the laptop.** A process started in a plain SSH shell dies when the connection drops; one started inside herdr keeps running and waits for you to reattach, with `herdr --remote <host>` or by running `herdr` over `ssh`.
- **With the Claude Code integration** (`herdr integration install claude`), so the sidebar tracks each agent's state.
  It writes a machine-specific hook path into `~/.claude/settings.json`, so each machine gets its own rather than a copy.
- **Inside Ghostty**, which has no native tabs or splits to collide with the `ctrl+b` prefix.
  iTerm2 worked, but its own tabs and keybindings fought herdr's.
  See [ghostty](../ghostty/index.md).
- **Machine labels** are renamed with `herdr machine list`, which shows each `profile-id`, then `herdr machine rename <profile-id> --label "<name>"`.

## Detach, never close, a long-running agent

| Action | Keys | Effect on processes |
|---|---|---|
| Detach | `ctrl+b q` | Nothing dies. Server, workspaces, panes, agents keep running. This is "pause". |
| Close pane | `ctrl+b x` | Kills that one process. |
| Close tab | `ctrl+b shift+x` | Kills every pane in the tab. |
| Close workspace | `ctrl+b shift+d` | Kills every tab and pane in it. Asks first. |
| Stop server | `herdr server stop` | Kills everything. Only way to stop the server. |

Closing the tab kills the agent mid-task.

## Driving sibling agents from a pane

One herdr workspace per repo, and every agent in its own tab at its own [treehouse](../treehouse/index.md) worktree.
An agent in one pane:

1. Creates the tabs with `--cwd <worktree-path> --no-focus`.
2. Starts sibling agents with `herdr agent start`.
3. Prompts them, waits and reads their output.

Every `herdr` command returns JSON.

## Surprises

- `herdr agent start` blocks until the agent is ready and moves the UI focus to its pane.
- `herdr agent read` with a larger `--lines` cannot recover output that scrolled off the agent's alternate screen.
  Ask the agent to write long output to a file instead.
- Pane IDs and agent names are per herdr server.
  Do not rely on another client's focused pane; use `--current` or explicit IDs.
- A fresh pane's first keystrokes can be eaten by the oh-my-zsh update prompt, so `claude` becomes the answer to the prompt.
  Set `zstyle ':omz:update' mode auto` before sourcing oh-my-zsh in `~/.zshrc`.
