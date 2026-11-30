# Design

Where things are in this repository and the shape of each kind of folder.
What belongs here is in [VISION.md](VISION.md).

## Requirements

1. **One job per document.** Everything in a document serves its job.
2. **One subject per folder.** A tool folder holds that tool's pages, config and scripts.
3. **Name the role, not the current entries.** A file name, title or index line stays true when entries are added.
4. **`index.md` only points.** One line per file, saying its role.
5. **Config copies are named like the real file.** They sit in a `config/` folder.
   A partial copy says it holds only the keys the machine setup writes.
6. **Same kind, same shape.** Every folder of one kind follows one shape.
   A new file copies the shape of its siblings.
   When no shape fits, change this file first.
7. **One vocabulary.** Every term is defined once, in [GLOSSARY.md](GLOSSARY.md), before a page uses it.
8. **Each page stands alone.** A page links only to files in this repository and to public sources.

## Layout

```text
dotfiles/
├── README.md         # what this repository is, for a person
├── VISION.md         # what this repository is for and what belongs in it
├── AGENTS.md         # rules for agents that maintain this repository
├── CLAUDE.md         # link to AGENTS.md
├── GLOSSARY.md       # every term, by what it names
├── DESIGN.md         # this file
├── LICENSE
├── scripts/          # repository maintenance: install-hooks.sh
├── tools/
│   ├── index.md
│   └── <tool>/       # one folder per tool that is not a harness
├── frameworks/
│   ├── index.md
│   └── <framework>/  # one folder per framework
└── platforms/
    ├── index.md
    └── <platform>/   # one folder per platform
```

Each later folder gets its own shape here before its first file: `setup/` and `harnesses/`.

### Tool folder

```text
tools/<tool>/
├── index.md          # what it is in one line, its pages and its official docs
├── new-machine.md    # the steps on a new machine, when it installs
├── usage.md          # how it is driven day to day
├── config/           # config copies, named like the real file
└── scripts/          # its executables
```

### Framework folder

```text
frameworks/<framework>/
├── index.md          # what it is in one line, its pages and its official docs
└── usage.md          # how to set up a project with it, the patterns and the pitfalls
```

### Platform folder

```text
platforms/<platform>/
├── index.md          # what it is in one line, its pages and its official docs
├── new-machine.md    # the CLIs and the sign-in, and the steps only the account owner does
├── usage.md          # how a project is configured and deployed, what agents can do and what needs the account owner
├── config/           # config copies, named like the real file
└── scripts/          # its executables
```

A framework folder links to the platform folder where its builds run, and the platform folder links back.
Framework and platform pages stay project-agnostic: what one project does lives in that project's repository.
