# Dotfiles template

The design of a dotfiles repo.
This repo follows it, and another person's dotfiles repo can start from it.

## Purpose

A dotfiles repo is the public source for the mechanics of an agent setup.
It says what is set up and how each tool is driven.
It holds nothing personal, so any machine can read it.
The machine setup reads its `setup/` folder before the workstation.

## Layout

```text
dotfiles/
├── README.md             what the repo is, for a person
├── VISION.md             what the repo is for, and the test for a new line
├── AGENTS.md             rules for agents working in the repo
├── CLAUDE.md             a link to AGENTS.md
├── GLOSSARY.md           every term the pages use
├── DESIGN.md             follows this template; adds the repo's own tools, frameworks and platforms
├── LICENSE               a license that lets others copy the repo
├── .gitleaks.toml        pattern-only leak rules
├── .gitignore            includes .gitleaks.local.toml, .scratch/ and .handoff/
├── scripts/
│   ├── index.md
│   └── install-hooks.sh  installs the gitleaks hooks for staged changes and commit messages
├── setup/                what the machine setup reads
│   ├── index.md
│   ├── instructions.toml the mechanical parts of the global-level instructions
│   └── installs.json     the public skills, plugins and commands a machine installs
├── templates/            one design document per kind of source
├── tools/<tool>/         one folder per tool that is not a harness
├── frameworks/<name>/    optional: one folder per framework
└── platforms/<name>/     optional: one folder per platform
```

Every folder has an `index.md` that only points at its files, one line per file.

## Files

### README.md

- **Job:** tells a person what the repo is and how to use it.
- **Sections:** Contents, Use, Contributing, License.
- **Use:** says that each `config/` file is a copy of a real config file, and to read a file before copying it.

### VISION.md

- **Job:** says what the repo is for and what belongs in it, in positive terms only.
- **Sections:** Purpose, Contents, Test for a new line.
- **Test for a new line:** a line belongs when it is mechanics: what is set up, how a tool is driven, or how a tool behaves.

### AGENTS.md

- **Job:** the rules for agents working in the repo.
- **Sections:** Content, Layout, Communication Style, Writing, Leak check.
- **Content:** add a line only when it passes the test in `VISION.md`; keep personal information and personal values out; name a role and never its value.
- **Leak check:** run `./scripts/install-hooks.sh` before the first commit in a clone; never skip the hook.
- **Leak review:** before a pull request opens, an agent reads the whole change and its commit messages for anything that tells a reader more than it should, and rewrites the branch's history when it finds a leak.

### GLOSSARY.md

- **Job:** defines every term once, by what it names.
- **Starting terms:** setup source, source list, default pattern, machine setup, harness, environment, session, session host, worktree tool, and one group of terms per tool.

### DESIGN.md

- **Job:** says where things are in this repo and how they work together.
- **Layout:** says the repo follows `templates/dotfiles.md`, then lists only what this repo adds, such as its tools.
- **Folder shapes:** the tool, framework and platform folder shapes below.

### setup/instructions.toml

- **Job:** the mechanical parts of the global-level instructions, in the format the machine setup reads.
- **Roles:** the tool roles anyone could use, such as `session-host` and `worktree-tool`, each with a comment that says what the tool does.
- **Topics:** the core glossary with the terms dotfiles and workstation, one glossary per tool, the Sources topic, and the mechanical workflow topics.
- **Never:** a role whose value belongs to one person, such as a skills repo or a folder path.

```toml
version = 1

[roles]
# Agent sessions run in herdr so a pane can outlive the terminal that started it.
session-host = "herdr"

[[topic]]
id = "sources"
section = "workflow"
title = "Sources"
text = """
- My setup comes from two kinds of source: dotfiles and workstation. …
"""
```

### setup/installs.json

- **Job:** the public skills, plugins and commands that every machine installs.
- **Entries:** public skill sources, plugins for public tools, and commands such as a session host's integration.
- **Never:** a source that only one person can clone.

### Tool folder

```text
tools/<tool>/
├── index.md          what it is in one line, its pages and its official docs
├── new-machine.md    the steps on a new machine (when it installs)
├── usage.md          how it is used day to day, and its surprises
├── config/           config copies, named like the real file
└── scripts/          its executables
```

### Framework and platform folders

```text
frameworks/<name>/    index.md, usage.md: how to set up a project with it, the patterns, and the traps
platforms/<name>/     index.md, new-machine.md, usage.md: sign-in, configuration and deploys
```

A framework folder links to the platform folder where its builds run, and the platform folder links back.

## Rules

- Nothing personal: no names, accounts, emails, hostnames, home paths, IP addresses, tokens or a person's repositories.
- A line belongs only when it passes the test in `VISION.md`.
- A moved line keeps its original words; only private details change.
- A change to the shape of a dotfiles repo changes this template first, then the repo.

## Creation

1. Create the repository, and clone it.
   It may start private and turn public later, so write it as public from the first commit.
2. Write the root files, `scripts/`, `.gitleaks.toml` and `.gitignore` as 'Files' describes.
3. Run `./scripts/install-hooks.sh`.
4. Write `setup/instructions.toml` and `setup/installs.json` with only lines that pass the test in `VISION.md`.
5. Add one folder per tool, with only its mechanics.
6. Add the repo to each machine's source list with the machine setup, as the first source.
