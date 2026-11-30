# Using treehouse

How to lease, check and return worktrees, and the surprises.
Driving the agents from a pane is in [herdr usage](../herdr/usage.md).

## Lease, check, return

- One lease per agent, from the repo root: `treehouse get --lease --lease-holder <name> --json` returns the worktree path.
  The pool lives under `~/.treehouse/<repo>-<hash>/<N>/<repo>`.
- A lease survives with no process inside it, so a slot stays reserved across agent restarts until it is returned.
- `treehouse status` lists the pids living in each slot.
- Return each worktree with `treehouse return --force <worktree-path>`.
  `treehouse destroy <pool> --all --yes` removes a pool entirely.

Done when `treehouse status` shows every slot free and `git status` in the main checkout is clean.

## Surprises

- A leased worktree is a detached HEAD at `main`.
  An agent must `git switch -c <branch>` before committing.
- Without a `treehouse.toml` or `.worktreeinclude`, gitignored files such as `node_modules` are not seeded into worktrees.
- `treehouse return --all` from the README does not exist in v2.3.0; return each path.
- `destroy` is a dry run until `--yes`, and it removes only slots it calls `[disposable]`.
  Each riskier kind needs its own flag: `--include-unlanded`, `--include-in-use` or `--include-leased`.
- It called free slots `[unmerged]` when `main`'s history had been rewritten.
  `git cherry origin/main HEAD` with no `+` line shows the commits are already on `main`.
- `destroy` removes ignored files too, such as `.scratch/`, and it can find a tool's data that a run left in a slot.
