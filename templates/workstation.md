# Workstation template

The design of a workstation repo.
Each account starts its own workstation from it.

## Purpose

A workstation repo is the private source for everything personal to one account.
It holds the owner's preferences, conventions, permissions, accounts and machines.
It can also hold anything else the owner wants, such as notes or a journal.
The machine setup reads only its `setup/` folder and the files `setup/` points to, after the dotfiles.
One account's workstation never needs another account's workstation.

## Layout

```text
workstation/
├── README.md             what the repo is, for its owner
├── AGENTS.md             rules for agents working in the repo; points to the dotfiles Sources topic
├── CLAUDE.md             a link to AGENTS.md
├── DESIGN.md             follows this template; adds the repo's own folders
├── GLOSSARY.md           optional: the owner's own terms, beyond the dotfiles glossary
├── .gitleaks.toml        pattern-only leak rules
├── .gitignore            includes .scratch/ and .handoff/
├── scripts/
│   └── install-hooks.sh  installs the gitleaks pre-commit hook
├── setup/                what the machine setup reads
│   ├── index.md
│   ├── instructions.toml personal roles and topics
│   ├── installs.json     optional: personal skills, plugins and commands
│   ├── permissions.json  optional: personal permission rows
│   ├── harnesses.json    optional: paths to each harness's own instructions and config
│   └── releasing.md      optional: release rules every project of the owner shares
├── harnesses/<harness>/  optional: each harness's personal instructions and config
├── tools/<tool>/         optional: the personal parts of a tool, such as accounts and machines
├── platforms/<name>/     optional: accounts and machines on a platform
├── docs/decisions/       optional: why things are this way
└── notes/                optional: a journal, brainstorming, anything else; never read by the machine setup
```

Every folder has an `index.md` that only points at its files, one line per file.

## Files

### README.md

- **Job:** tells the owner what the repo is and that it is private.
- **Sections:** Contents, Contributing.

### AGENTS.md

- **Job:** the rules for agents working in the repo.
- **Content:** what this repo holds, and that the split between dotfiles and workstation is the dotfiles Sources topic.
- **Leak check:** secrets stay out; the gitleaks hook runs on every commit.

### DESIGN.md

- **Job:** says where things are in this repo and how they work together.
- **Layout:** says the repo follows the dotfiles `templates/workstation.md`, then lists only what this repo adds.

### setup/instructions.toml

- **Job:** the personal parts of the global-level instructions.
- **Roles:** values that belong to the owner, such as `agent`, `notification-method`, `skills-repo` and `path-to-skills-repo`.
- **Topics:** the working agreement, the owner's own glossary terms, and the personal workflow, such as git, pull requests, issues, writing, privacy and secrets.
- **Never:** a topic `id` or a role that the dotfiles already has.

```toml
version = 1

[roles]
# The command that starts a new agent session.
agent = "<command>"

[[topic]]
id = "working-agreement"
section = "agreement"
text = """
- **<agreement-name>.** <agreement>
"""

[[topic]]
id = "git-commits"
section = "workflow"
title = "Git Commits"
text = """
<the commit style this account's projects use>
"""
```

### setup/installs.json

- **Job:** the skills, plugins and commands that only this account installs.
- **Entries:** the owner's own skill repos, private tools, and optional groups such as a secrets manager.

### setup/permissions.json

- **Job:** the owner's own permission rows, in the format of the machine setup's rule table.
- **Entries:** an allow row for a tool the owner trusts, or a deny row only the owner wants.

### setup/harnesses.json

- **Job:** paths to each harness's own instructions file and declared config, inside this repo.
- **Entries:** one per harness that has a file of its own.

## Rules

- Anything personal belongs here, and nothing here is copied into the dotfiles.
- A topic `id` or a role lives in one source only.
- The machine setup reads only `setup/` and the files it points to, such as harness files in `harnesses.json`; every other folder is the owner's.
- A change to the shape of a workstation repo changes the dotfiles template first, then the repo.

## Creation

1. Create the repository as private in the account it belongs to, and clone it.
2. Read the dotfiles Sources topic and this template.
3. Write `README.md`, `AGENTS.md`, `DESIGN.md`, `.gitleaks.toml`, `.gitignore` and `scripts/install-hooks.sh` as 'Files' describes.
4. Run `./scripts/install-hooks.sh`.
5. Write `setup/instructions.toml` with this account's roles and topics.
   Add `installs.json`, `permissions.json` and `harnesses.json` only when the account needs them.
6. Add the repo to the source list of each of the account's machines with the machine setup, after the dotfiles.
   A machine can give each source an instruction on how to use it, such as skipping an install group.
