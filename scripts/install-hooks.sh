#!/usr/bin/env sh
# Purpose: make every commit in this clone run gitleaks on the staged changes.
# Usage:   ./scripts/install-hooks.sh, once per clone. Safe to run again: it rewrites the same hook.
# Checks:  .gitleaks.toml always; .gitleaks.local.toml too when it exists. The local file is gitignored
#          and holds terms that must never appear here, so the term list itself stays off GitHub.
#          The hook looks for it in the current worktree first, then in the main clone, so one copy
#          in the main clone covers every linked worktree.
# Failure: exits 1 when gitleaks is not installed; a blocked commit prints each finding, redacted.
set -e
cd "$(git rev-parse --show-toplevel)"
command -v gitleaks >/dev/null || { echo "install gitleaks first: brew install gitleaks"; exit 1; }
hook="$(git rev-parse --git-path hooks)/pre-commit"
mkdir -p "$(dirname "$hook")"
cat > "$hook" <<'HOOK'
#!/usr/bin/env sh
set -e
gitleaks git --pre-commit --staged --redact --config .gitleaks.toml
main_clone="$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)")"
for local_rules in .gitleaks.local.toml "$main_clone/.gitleaks.local.toml"; do
  if [ -f "$local_rules" ]; then
    gitleaks git --pre-commit --staged --redact --config "$local_rules"
    break
  fi
done
HOOK
chmod +x "$hook"
echo "pre-commit hook installed at $hook"
