# Glossary

Each term names one part of an agent setup.
`_Avoid_` lists the words not to use for that part.

## Agent setup

**Harness**:
The program an agent runs in, such as Claude Code, Cursor, Codex, opencode, Pi or Grok Bot.

**Environment**:
One place a harness runs, such as its CLI, its desktop app or its cloud agents.
_Avoid_: machine (an environment runs on a machine)

**Session**:
One agent conversation.
_Avoid_: session (for the Herdr server)

**Machine setup**:
The workflow that makes one machine ready for agents: every harness gets the global-level instructions, the guardrails, the sandbox, the plugins and the skills that the setup sources ask for, then the result is checked.
_Avoid_: setup (alone, as the one doing the work)

**Dotfiles**:
The public source for the mechanics of an agent setup, read by every machine.
Its design is [templates/dotfiles.md](templates/dotfiles.md).

**Workstation**:
A private source for everything personal to the owner.
Its design is [templates/workstation.md](templates/workstation.md).

**Owner**:
The person a workstation belongs to: whose preferences, conventions, accounts and machines it holds, and who decides what it may share.
_Avoid_: account (for the person), user (in page prose)

**Sharing index**:
The file `SHARING.md` in a workstation, which lists the parts the owner may share outside the repo.
A part it does not list is private.

**Shareable**:
Named in the sharing index: private content the owner may share outside the repo.
_Avoid_: public (for shareable content)

**Leak check**:
A fast, rule-based check that stops a commit whose content or message holds a secret or a listed private term.

**Leak review**:
An agent's reading of a change for anything that tells a reader more than it should, done as part of code review.
_Avoid_: leak check (for the agent's reading)

**Template**:
The design document of one kind of source, in `templates/`.
An agent follows it to start a source of that kind.

**Setup source**:
Anything the machine setup reads to set up a machine, such as a repo.
A source in the default pattern has a `setup/` folder, and the machine setup reads only that folder and the files it points to.

**Source list**:
The file `~/.config/agents/sources.toml` on each machine, which lists its setup sources in the order the machine setup reads them, each with its repository, its clone and an optional instruction on how to use it.

**Default pattern**:
The files in a source's `setup/` folder, in the format the machine setup reads directly.
Content in another shape is read by the agent running the machine setup.

**Guardrail**:
A permission or hook that enforces what can't happen, whatever an agent thinks.
_Avoid_: rule (for something only written as an instruction)

**Plugin**:
Anything a harness plugs in for new tools: a plugin bundle or a standalone MCP server.
_Avoid_: extension, integration

**MCP server**:
A server that gives a harness tools over the Model Context Protocol.
Configured on its own, such as an entry in `~/.cursor/mcp.json`, it is a plugin with only an MCP server; inside a plugin bundle, it is part of that plugin.

**Permission row**:
One rule that allows, asks about or denies a tool call, by meaning, in every harness.

**Pre-tool hook**:
A script every harness runs before each tool call, which applies the permission rows.

**Session host**:
The program that agent sessions run in, such as Herdr.

**Handoff**:
A written note for some future agent.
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
The machine you work from, typically a Mac.
Named from your side, wherever the agent runs.

**Remote machine**:
Every other machine the agents run on, typically a VPS on a Linux distribution, reached through its saved Herdr machine.
Named from your side, wherever the agent runs.

## Herdr

**Herdr server**:
The Herdr process on one machine, holding all its workspaces.
_Avoid_: session

**Workspace**:
A Herdr sidebar workspace, one per repo.

**Sub-workspace**:
A linked worktree workspace under a repo's workspace, for one branch.
_Avoid_: tab, a separate top-level workspace

**Tab**:
A part of a workspace that holds panes.

**Pane**:
A split in a tab; a session runs in a pane.

**Saved Herdr machine**:
A remote machine that Herdr knows by its profile and label, reached with `herdr --remote <machine>`.
