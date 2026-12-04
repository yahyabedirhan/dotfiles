# AGENTS.md

Rules for agents working in this repo.
Read [VISION.md](VISION.md), [GLOSSARY.md](GLOSSARY.md) and [DESIGN.md](DESIGN.md) before a change.

## Content

- Add a line only when it is mechanics, as [VISION.md](VISION.md) > 'Test for a new line' defines.
- Secrets and personal information stay out: tokens, keys, usernames, home paths, emails and IPs.
  Write `$HOME`, `<user>`, `<vps-ip>`.
  The gitleaks pre-commit hook blocks the rest.
- Link only to files in this repository and to public sources.
- Leave out a value that belongs to one person, such as a repo they own or a folder path on their machine.
  This repo can name a role and never its value.
- Define the workstation as a kind of source, and never name a specific workstation repo.

## Layout

Put each file where [DESIGN.md](DESIGN.md) says, in the shape [templates/dotfiles.md](templates/dotfiles.md) gives.
A change to the shape of the repo changes [templates/dotfiles.md](templates/dotfiles.md) first, then the repo.

## Communication Style

- Do not overuse the em dash character (—) anywhere.

## Writing

- **Break lines at sentences.** Put one sentence on each line, and keep a paragraph as consecutive lines.
  Sentences stay easy to scan and to compare in a diff, and no tool needs to rewrap them.
- **Name each section with a noun phrase.** Use one name for one part across pages, such as `Verification`, `Limitations`, `Notes` and `Steps`.
  Keep every heading that another file points to, and fix the pointers when you change one.
- **Point with breadcrumbs.** Write `file.md` > 'Section', and put files, paths and code in backticks.

## Leak check

- Before the first commit in a clone, run `./scripts/install-hooks.sh`.
  The check is installed when it prints `pre-commit hook installed`.
  Every commit then runs gitleaks on the staged changes and on its message.
- The hook reads [.gitleaks.toml](.gitleaks.toml), and `.gitleaks.local.toml` when it exists.
  The local file is gitignored and holds terms that must never appear here, so keep it on the machine only.
- When the hook blocks a commit, remove the finding.
  Never skip the hook.
- Before a pull request opens, an agent does a leak review of the whole change and its commit messages.
  When it finds a leak, rewrite the branch's history so no commit holds it.
