# Workstation template

The design of a workstation repo.
A new workstation starts from it.

## Purpose

A workstation repo is the private source for everything personal to the owner.
It holds the owner's preferences, conventions, permissions, accounts and machines.
It can also hold anything else the owner wants, such as notes or a journal.
The machine setup reads only its `setup/` folder and the files `setup/` points to, after the dotfiles.
Everything in it is private, except the parts its sharing index lists as shareable.

## Layout

```text
workstation/
├── README.md             what the repo is, for the owner
├── AGENTS.md             rules for agents working in the repo; points to the dotfiles Sources topic
├── CLAUDE.md             a link to AGENTS.md
├── DESIGN.md             follows this template; adds the repo's own folders
├── GLOSSARY.md           optional: the owner's own terms, beyond the dotfiles glossary
├── SHARING.md            optional: the sharing index, the parts the owner may share outside the repo
├── .gitleaks.toml        pattern-only leak rules
├── .gitignore            includes .scratch/ and .handoff/
├── scripts/
│   └── install-hooks.sh  installs the gitleaks hooks for staged changes and commit messages
├── setup/                what the machine setup reads
│   ├── index.md
│   ├── instructions.toml personal roles and topics
│   ├── installs.json     optional: personal skills, plugins and commands
│   ├── permissions.json  optional: personal permission rows
│   ├── harnesses.json    optional: paths to each harness's own instructions and config
│   └── releasing.md      optional: release rules every project of the owner shares
├── harnesses/<harness>/  optional: each harness the owner uses, in the harness folder shape
├── tools/<tool>/         optional: each tool the owner uses, in the tool folder shape
├── platforms/<name>/     optional: accounts and machines on a platform
├── runbooks/             optional: procedures the owner repeats, one file each, in the runbook shape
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
- **Leak check:** secrets stay out; the gitleaks hooks run on every commit and its message.

### DESIGN.md

- **Job:** says where things are in this repo and how they work together.
- **Layout:** says the repo follows the dotfiles `templates/workstation.md`, then lists only what this repo adds.

### SHARING.md

- **Job:** the sharing index: the list of what the owner may share outside the repo.
- **Default:** everything is private. A part is shareable only when a row here names it.
- **Rows:** one per shareable part: a whole file, a section of a file by its heading, or a `setup/` entry by its `id`. Each row says why the part is shareable, in one line.
- **Mixed files:** a file with shareable and private content groups its shareable content under its own headings, and the index names those headings. No file is copied to hold one half.
- **Checks:** the fast leak check reads the shareable parts on every commit. A shareable part holds no term from the owner's private term list.

```markdown
| Part | Kind | Why it is shareable |
|---|---|---|
| `PRINCIPLES.md` > 'Principles' | section | how the owner works with agents, with no names |
| `setup/instructions.toml` > `writing` | topic | a writing rule that holds anywhere |
```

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
<the commit style the owner's projects use>
"""
```

### setup/installs.json

- **Job:** the skills, plugins and commands that only this workstation installs.
- **Entries:** the owner's own skill repos, private tools, and optional groups such as a secrets manager.

### setup/permissions.json

- **Job:** the owner's own permission rows, in the format of the machine setup's rule table.
- **Entries:** an allow row for a tool the owner trusts, or a deny row only the owner wants.

### setup/harnesses.json

- **Job:** paths to each harness's own instructions file and declared config, inside this repo.
- **Entries:** one per harness that has a file of its own.

## Folder shapes

The optional folders keep one subject per folder, and every folder of one kind has the same shape.
Fill them with the owner's own harnesses, tools and procedures.

### Harness folder

```text
harnesses/<harness>/
├── index.md          the environments, then the shared pages
├── preferences.md    the settings the machine setup does not write
├── plugins.md        every plugin: In use, Later, Passed on
├── instructions.md   when the harness has its own instructions
└── environments/<env>/
    ├── index.md          the environment's pages
    ├── new-machine.md    the choices and the owner's steps on a new machine
    ├── capabilities.md   one status per setup area
    ├── config/           config copies, named like the real file
    └── scripts/          the environment's executables
```

A harness with one environment still has `environments/<env>/`, so a second environment is one new folder.

### Tool folder

```text
tools/<tool>/
├── index.md          what it is in one line, why the owner uses it, and its pages
├── new-machine.md    the choices and the owner's steps on a new machine
├── usage.md          how it is used day to day, and its surprises
├── config/           config copies, named like the real file
└── scripts/          its executables
```

A tool the dotfiles already describe keeps only the owner's choices here, and points to the dotfiles folder for the mechanics.

### Runbook

```text
# <procedure>

<one paragraph: what it keeps in order, on which machines, and when to run it>

## Rules
- what an agent may do alone, what needs the owner, and what is never touched

## 1. <step>
<one sentence per command saying why, then the command in its own code block>

## <N>. Check
how to see that it worked

## Notes
optional: how and when it was run
```

A runbook holds steps, not results.

## Rules

- Anything personal belongs here, and nothing here is copied into the dotfiles.
- Everything is private unless `SHARING.md` lists it.
- A topic `id` or a role lives in one source only.
- The machine setup reads only `setup/` and the files it points to, such as harness files in `harnesses.json`; every other folder is the owner's.
- A change to the shape of a workstation repo changes the dotfiles template first, then the repo.

## Creation

1. Create the repository as private, and clone it.
2. Read the dotfiles Sources topic and this template.
3. Write `README.md`, `AGENTS.md`, `DESIGN.md`, `.gitleaks.toml`, `.gitignore` and `scripts/install-hooks.sh` as 'Files' describes.
4. Run `./scripts/install-hooks.sh`.
5. Write `setup/instructions.toml` with the owner's roles and topics.
   Add `installs.json`, `permissions.json` and `harnesses.json` only when the owner needs them.
6. Add the repo to the source list of each machine that uses it with the machine setup, after the dotfiles.
   A machine can give each source an instruction on how to use it, such as skipping an install group.
