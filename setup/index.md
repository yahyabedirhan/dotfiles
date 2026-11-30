# setup

The setup sources the machine setup reads from this repo, before any private setup source.
The pointer on each machine is `~/.config/agents/source.md`.

- [instructions.md](instructions.md) - the mechanical parts of the global-level instructions: the core glossary, the environment defaults with each tool's glossary, and the mechanical workflow lines
- [installs.json](installs.json) - the public skills, plugins and commands every machine installs: each plugin names its harnesses; `target` (`local`, `remote`) and `os` limit an entry
