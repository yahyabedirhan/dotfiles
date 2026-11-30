# AGENTS.md

Rules for agents that maintain this repository.
Read [VISION.md](VISION.md), [GLOSSARY.md](GLOSSARY.md) and [DESIGN.md](DESIGN.md) before a change.

## Content

- Add a line only when it is mechanics, as [VISION.md](VISION.md) > 'Test for a new line' defines.
- Write placeholders in place of personal information: `$HOME` for a home path, `<user>` for a username, `<host>` for a hostname or IP address, and `<machine>` for a machine name.
  Names of people, emails, account names and tokens have no place here.
- Link only to files in this repository and to public sources.

## Layout

Put each file where [DESIGN.md](DESIGN.md) says, in the shape it gives.

## Writing

- Put one sentence on each line.
- Name each section with a noun phrase, and keep a heading that another file points to.
- Put files, paths, commands and keys in backticks.
- Point to a section as `file.md` > 'Section'.
- Use commas, colons and full stops in place of the em dash.

## Leak check

- Before the first commit in a clone, run `./scripts/install-hooks.sh`.
  The check is installed when it prints `pre-commit hook installed`.
  Every commit then runs gitleaks on the staged changes.
- The hook reads [.gitleaks.toml](.gitleaks.toml), and `.gitleaks.local.toml` when it exists.
  The local file is gitignored and holds terms that must never appear here, so keep it on the machine only.
- When the hook blocks a commit, remove the finding.
  Never skip the hook.
