# Treehouse on a new machine

The install route on each machine, and the trap in `go install`.

- **macOS:** the release binary, downloaded by hand for darwin-arm64 into `~/go/bin/treehouse`, with `export PATH="$HOME/go/bin:$PATH"` in `~/.zshrc`.
  The official `install.sh` was skipped: `~/.local/bin` was not on `PATH`, so it would have picked `/usr/local/bin` with sudo.
- **A Linux server:** `go install` at a release commit, then `treehouse update`.

`go install github.com/kunchenguid/treehouse@latest` gives v1.8.0, because the module path has no `/v2` suffix, so Go cannot see the v2 tags.
