# Treehouse usage

How an agent leases, checks and returns a worktree, and the pitfalls.
Driving the agents from a pane is in [Herdr usage](../herdr/usage.md).

## Lease, check, return

- Lease one worktree per agent, from the repository root: `treehouse get --lease --lease-holder <name> --json` returns its path.
  The pool lives under `~/.treehouse/<repo>-<hash>/<N>/<repo>`.
- A lease survives with no process inside it, so a slot stays reserved across agent restarts until it is returned.
- `treehouse status` lists the processes living in each slot.
- Return each worktree with `treehouse return --force <worktree-path>`.
- Remove a whole pool with `treehouse destroy <pool> --all --yes`.

The work is done when `treehouse status` shows every slot free and `git status` in the main checkout is clean.

## Pitfalls

- A leased worktree is a detached HEAD at `main`.
  Run `git switch -c <branch>` before the first commit.
- Without a `treehouse.toml` or `.worktreeinclude`, gitignored files such as `node_modules` are not seeded into worktrees.
- `treehouse return --all`, from the README, does not exist in v2.3.0.
  Return each path.
- `destroy` is a dry run until `--yes`, and it removes only the slots it calls `[disposable]`.
  Each riskier kind needs its own flag: `--include-unlanded`, `--include-in-use` or `--include-leased`.
- `destroy` calls free slots `[unmerged]` after `main`'s history is rewritten.
  `git cherry origin/main HEAD` with no `+` line shows the commits are already on `main`.
- `destroy` removes ignored files too, such as `.scratch/`.
