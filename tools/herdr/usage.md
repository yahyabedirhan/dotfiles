# Herdr usage

How agent sessions run in Herdr: the layout, the setup on each machine, the keys that keep a session alive, and how an agent drives sibling agents from a pane.
Keybindings are in the live help, `ctrl+b ?`, and in the [docs](https://herdr.dev).

## Layout

- One workspace per repository.
- One sub-workspace per worktree branch, under its repository's workspace.
- Each tab holds panes, and each pane runs one session.
- A handover opens its session in a new pane, tab, workspace or sub-workspace, or on another machine through its saved Herdr machine.

## Setup

- **Run Herdr on the always-on machine.**
  A process started in a plain SSH shell dies when the connection drops.
  A process started inside Herdr keeps running until you reattach, with `herdr --remote <machine>` or by running `herdr` over `ssh`.
- **Install the Claude Code integration** with `herdr integration install claude`.
  The sidebar then tracks each agent's state.
  It writes a machine-specific hook path into `~/.claude/settings.json`, so run it on each machine instead of copying the file.
- **Run Herdr inside a terminal without its own tabs or splits,** such as [Ghostty](../ghostty/index.md).
  A terminal's own tabs and keybindings collide with the `ctrl+b` prefix.
- **Label each saved Herdr machine.**
  `herdr machine list` shows each `profile-id`.
  `herdr machine rename <profile-id> --label "<name>"` sets its label.

## Detach and close

Detach to leave a long-running agent.
Closing its tab kills the agent mid-task.

| Action | Keys | Effect on processes |
|---|---|---|
| Detach | `ctrl+b q` | Nothing dies. The server, workspaces, panes and agents keep running. |
| Close pane | `ctrl+b x` | Kills that one process. |
| Close tab | `ctrl+b shift+x` | Kills every pane in the tab. |
| Close workspace | `ctrl+b shift+d` | Kills every tab and pane in it. Asks first. |
| Stop server | `herdr server stop` | Kills everything. The only way to stop the server. |

## Sibling agents

Every agent runs in its own tab, at its own worktree from the worktree tool, such as [treehouse](../treehouse/usage.md).
An agent in one pane drives the others:

1. It creates each tab with `--cwd <worktree-path> --no-focus`.
2. It starts each sibling agent with `herdr agent start`.
3. It prompts them, waits, and reads their output.

Every `herdr` command returns JSON.

## Pitfalls

- `herdr agent start` blocks until the agent is ready, and moves the UI focus to its pane.
- `herdr agent read` with a larger `--lines` cannot recover output that scrolled off the agent's alternate screen.
  Ask the agent to write long output to a file instead.
- Pane IDs and agent names are per Herdr server.
  Use `--current` or explicit IDs, not another client's focused pane.
- A fresh pane's first keystrokes can go to the oh-my-zsh update prompt, so `claude` becomes the answer to the prompt.
  Set `zstyle ':omz:update' mode auto` before oh-my-zsh loads in `~/.zshrc`.
