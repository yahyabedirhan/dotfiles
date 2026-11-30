# Design

Where things are in this repo and how they work together.
What belongs here is in [VISION.md](VISION.md).

## Requirements

1. **One job per document.** Everything in a document serves its job.
2. **Name and describe the role, not the current entries.** A file name, title, index line or opening stays true when entries are added.
   No file is named after one entry.
3. **One subject per folder.** A harness folder holds that harness's pages, instructions, config and scripts.
   A tool folder does the same for its tool.
4. **`index.md` only points.** One line per file, saying its role.
5. **Config copies are named like the real file.** They sit in a `config/` folder.
   A partial copy says it holds only the keys the machine setup writes.
6. **Same kind, same shape.** Every tool, framework and platform folder follows one shape.
7. **The pattern is the guide.** A new file copies the shape of its siblings and the shapes below.
   No recipe list exists.
   When no shape fits, the change is a design change: update this file first.
8. **One vocabulary.** Every term is defined once, in the glossary, before a page uses it.
9. **Each page stands alone.** A page links only to files in this repository and to public sources.

## Layout

```text
dotfiles/
├── README.md         # what this repo is, for a person
├── VISION.md         # what this repo is for and what belongs in it
├── AGENTS.md         # rules for agents working in this repo
├── CLAUDE.md         # link to AGENTS.md
├── GLOSSARY.md       # every shared word
├── DESIGN.md         # where things are and how they work together
├── LICENSE
├── scripts/          # repo maintenance: install-hooks.sh
├── setup/            # the setup sources the machine setup reads, before any private one
│   ├── index.md
│   ├── instructions.toml # the mechanical parts of the global-level instructions
│   └── installs.json     # the public skills, plugins and commands every machine gets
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

Each later folder gets its own shape here before its first file, such as `harnesses/`.

### Setup sources

`setup/` holds the files the machine setup reads, in the format of the skill that reads them.
The machine setup reads this repo's `setup/` first, then a private setup source's, and merges them: the topics of `instructions.toml`, this repo's first, and the entries of `installs.json` together.
Each topic `id` and each role lives in one setup source only.
Each file here holds only lines that pass [VISION.md](VISION.md) > 'Test for a new line'.

### Tool folder

```text
tools/<tool>/
├── index.md          # what it is in one line, and its pages
├── new-machine.md    # the steps on a new machine (when it installs)
├── usage.md          # how it is used day to day
├── config/           # config copies, named like the real file
└── scripts/          # its executables
```

### Platform folder

```text
platforms/<platform>/
├── index.md          # what it is in one line, and its pages
├── new-machine.md    # the CLIs and sign-in, or how a server was built; the steps only the account owner does
├── usage.md          # how a project is configured and deployed, what agents can do and what needs the account owner
├── config/           # config copies, named like the real file
└── scripts/          # its executables
```

### Framework folder

```text
frameworks/<framework>/
├── index.md          # what it is in one line, and its pages
└── usage.md          # how to set up a project with it, the patterns, and the traps
```

A framework folder links to the platform folder where its builds run, and the platform folder links back.
Platform and framework pages stay project-agnostic: what one project does lives in that project's repository.
