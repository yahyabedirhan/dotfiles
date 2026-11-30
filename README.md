# dotfiles

The mechanics of one agent setup: the tools, the coding-agent harnesses and the setup sources a machine reads.

## Contents

- [VISION.md](VISION.md) - what this repository is for and what belongs in it
- [GLOSSARY.md](GLOSSARY.md) - every term, by what it names
- [DESIGN.md](DESIGN.md) - where things are and the shape of each folder
- [AGENTS.md](AGENTS.md) - rules for agents that maintain this repository; `CLAUDE.md` points to it
- [tools/](tools/index.md) - one folder per tool: how it is driven, and a copy of its config
- [frameworks/](frameworks/index.md) - one folder per framework: how a project is set up with it
- [platforms/](platforms/index.md) - one folder per platform: how a project is configured and deployed there
- [setup/](setup/index.md) - the setup sources the machine setup reads
- [templates/](templates/index.md) - the design of each kind of source: dotfiles and workstation
- [scripts/](scripts/index.md) - repository maintenance

## Use

Each `config/` file is a copy of a real config file.
Its folder's `index.md` names the path the real file lives at.
Read a file before you copy it to your machine: it is one person's setup.

## Contributing

Run `./scripts/install-hooks.sh` once after cloning.
It installs the gitleaks pre-commit hook that keeps secrets and personal information out of the repo.

## License

[MIT](LICENSE)
