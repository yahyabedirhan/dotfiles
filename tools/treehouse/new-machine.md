# Treehouse on a new machine

The install routes, and the trap in `go install`.

## Install

- **macOS:** download the release binary for `darwin-arm64` into `~/go/bin/treehouse`, and add `export PATH="$HOME/go/bin:$PATH"` to `~/.zshrc`.
  The official `install.sh` falls back to `/usr/local/bin` with `sudo` when `~/.local/bin` is not on `PATH`.
- **Linux:** run `go install github.com/kunchenguid/treehouse@<commit>`, then `treehouse update`.
- **Update:** run `treehouse update`.

## Pitfalls

- `go install github.com/kunchenguid/treehouse@latest` gives v1.8.0.
  The module path has no `/v2` suffix, so Go cannot see the v2 tags.
  Install at a commit, then run `treehouse update`.
