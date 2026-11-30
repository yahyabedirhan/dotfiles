# Glossary

Each term names one part of an agent setup.
`_Avoid_` lists the words not to use for that part.

## Agent setup

**Harness**:
The program an agent runs in, such as Claude Code, Codex, Cursor, opencode or Pi.

**Environment**:
One place a harness runs, such as its CLI, its desktop app or its cloud agents.
_Avoid_: machine (an environment runs on a machine)

**Session**:
One agent conversation.
_Avoid_: session (for the Herdr server)

**Machine setup**:
The workflow that makes one machine ready for agents: every harness gets its instructions, permissions, plugins and skills, and the result is checked.

**Plugin**:
Anything a harness plugs in for new tools: a plugin bundle or a standalone MCP server.

**MCP server**:
A server that gives a harness tools over the Model Context Protocol.

**Permission row**:
One rule that allows, asks about or denies a tool call, by meaning, in every harness.

**Pre-tool hook**:
A script every harness runs before each tool call, which applies the permission rows.

**Session host**:
The program that agent sessions run in, such as Herdr.

**Handoff**:
A note for a future agent.
_Avoid_: handover (for the note)

**Handover**:
Starting a new session and giving it the work, wherever it runs.
_Avoid_: handoff (for the act)

**Worktree**:
A second checkout of a repository, on its own branch, that shares the repository's history.

**Worktree tool**:
The program that makes, leases and frees worktrees, such as treehouse.

**Lease**:
A worktree reserved for one holder until it is returned.

**Local machine**:
The machine a person works from.

**Remote machine**:
Every other machine the agents run on, such as a VPS.

## Herdr

**Herdr server**:
The Herdr process on one machine, holding all its workspaces.
_Avoid_: session

**Workspace**:
A Herdr sidebar workspace, one per repository.

**Sub-workspace**:
A linked worktree workspace under a repository's workspace, for one branch.
_Avoid_: tab, a separate top-level workspace

**Tab**:
A part of a workspace that holds panes.

**Pane**:
A split in a tab.
One session runs in one pane.

**Saved Herdr machine**:
A remote machine that Herdr knows by its profile and label, reached with `herdr --remote <machine>`.
