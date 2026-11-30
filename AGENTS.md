# AGENTS.md

Rules for agents that maintain this repository.
Read [VISION.md](VISION.md), [GLOSSARY.md](GLOSSARY.md) and [DESIGN.md](DESIGN.md) before a change, and check the change against the vision.

## Content

- Add a line only when it passes [VISION.md](VISION.md) > 'Test for a new line'.
- Keep a reason only when it is about how a tool behaves, such as a key that collides with another.
- Keep personal information out: names of people, usernames, emails, home paths, IP addresses, hostnames, account names, machine names and tokens.
  Write `$HOME`, `<user>`, `<host>` and `<machine>` instead.
- Link only to files in this repository and to public sources.
- Use each term as [GLOSSARY.md](GLOSSARY.md) defines it.
  Add a new term there before a page uses it.

## Layout

- Put each file where [DESIGN.md](DESIGN.md) > 'Layout' says.
- Copy the shape of the new file's siblings.
  When no shape fits, change [DESIGN.md](DESIGN.md) first.
- Give every folder an `index.md` that only points at its files, one line per file.

## Writing

- Put one sentence on each line.
- Name each section with a noun phrase, and keep a heading that another file points to.
- Put files, paths, commands and keys in backticks.
- Point to a section as `file.md` > 'Section'.
- Do not overuse the em dash.

## Leak check

- Run `./scripts/install-hooks.sh` once after cloning.
  Every commit then runs gitleaks on the staged changes.
- The hook reads [.gitleaks.toml](.gitleaks.toml), and `.gitleaks.local.toml` when it exists.
  The local file is gitignored and holds terms that must never appear here, so keep it on the machine only.
- When the hook blocks a commit, remove the finding.
  Never skip the hook.
