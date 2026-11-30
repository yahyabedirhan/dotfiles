# Instructions

The mechanical parts of the global-level instructions.
The machine setup copies each section below into the shared global instructions file, before the parts a private setup source adds.

## Glossary

The words you and I share, for any harness or session host. Each tool that fills a role in the environment defaults has its own glossary there.

- **global-level instructions**: this file.
- **project-level instructions**: a project's own instructions, read in every session in that project.
- **public skills**: my skills repo.
- **local machine**: the machine I work from, typically my macOS. Named from my side, wherever the agent runs.
- **remote machine**: every other machine my agents run on, typically a VPS on a Linux distribution. Named from my side, wherever the agent runs.
- **session**: one agent conversation.
- **remote session**: a session that runs anywhere but my local machine: on one of my remote machines, or in a managed cloud agent, such as Claude's, Cursor's or ChatGPT's.
- **maintainer**: the person who owns a repository and decides what it does. On its own the word means the human maintainer, primarily me. A maintainer agent is named as one.
- **handoff**: a note for a future agent.
- **handover**: starting a new session and giving it the work, wherever it runs.
- **effort**: a spec, its tickets and one pull request.
- **reasoning effort**: the model's low, medium or high.
- **human-readable**: structured for a person to scan, rather than a wall of text only an agent could parse.

## Environment defaults

| Role | Tool | Why |
|---|---|---|
| `session-host` | `herdr` | Agent sessions run in herdr so a pane can outlive the terminal that started it. |
| `worktree-tool` | `treehouse` | Pre-warmed worktrees, leased and returned, instead of `git worktree add` by hand. |
| `skills-repo` | `yahyabedirhan/skills` | The public skills repo. |
| `path-to-skills-repo` | `~/Developer/yahyabedirhan/skills` | Where that repo is cloned on this machine. |
| `handoff-folder` | `~/.agents/.handoff` | Where a session saves a handoff, as `<date>-<topic>.md`, outside every repo so it is never committed. |

### Herdr glossary

Herdr is my session host. My general words map onto its parts like this:

- **workspace**: a Herdr sidebar workspace, one per repo.
- **sub-workspace**: a linked worktree workspace under a workspace, for one branch.
- **tab**: holds panes.
- **pane**: a split in a tab; a session runs in a pane.
- **handover**: opens its session in a new pane, tab, workspace or sub-workspace, or on another machine through its saved Herdr machine.

## Personal workflow

### Sessions

- To continue another session's work, read its pane or transcript. Send it input only when I ask: waking an idle session with an uncached history costs many tokens.

### Handing me commands

- When I must run a command, give each step a one-line reason and its own code block, ready to copy. Never put a command in a table cell: a multi-line command can't be copied from one.

### Machine access

- Drive and check web pages with Playwright by default: its MCP server, or a project's own `playwright` package in a script.
  Use Claude in Chrome only when Playwright isn't enough, such as a page that needs my own sign-in or my real Chrome, and say why.
- Ask before using SSH. Each machine's agent manages its own Herdr server locally.

### Research

- Clone open-source projects into `~/Developer/open-source/` without asking. Cite the repository and commit in public files.
