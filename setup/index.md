# setup

The files the machine setup reads from this repo.
Each machine lists this repo in its source list, `~/.config/agents/sources.toml`.

- [instructions.toml](instructions.toml) - the mechanical parts of the global-level instructions: the roles, and the topics (core glossary, each tool's glossary, the mechanical workflow lines), each with an `id`, a `section`, an optional `title` and its Markdown `text`
- [installs.json](installs.json) - the public skills, plugins and commands every machine installs: each plugin names its harnesses; `target` (`local`, `remote`) and `os` limit an entry
