#!/usr/bin/env bash
# git-hygiene.sh — Automated git workflow checks & cleanup
# Part of NexusForge AI Developer Toolkit

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info()  { echo -e "${BLUE}[INFO]${NC} $*"; }
log_ok()    { echo -e "${GREEN}[OK]${NC}  $*"; }
log_warn()  { echo -e "${YELLOW}[WARN]${NC} $*"; }
log_error() { echo -e "${RED}[ERROR]${NC} $*" >&2; }

show_help() {
  cat <<EOF
Usage: $0 [options]

Automated git hygiene checks and cleanup operations.

Options:
  --check         Run all checks (default)
  --fix           Auto-fix issues where possible
  --clean         Clean up merged branches, stale remotes
  --hooks         Install git hooks (pre-commit, commit-msg)
  -h, --help      Show this help

Checks performed:
  - Branch naming convention
  - Commit message format (Conventional Commits)
  - No merge commits in feature branches
  - No large files (>10MB) in history
  - No secrets/credentials in history (basic scan)
  - Upstream tracking configured
  - Worktree clean status
EOF
}

MODE="check"
while [[ $# -gt 0 ]]; do
  case $1 in
    --check) MODE="check" ;;
    --fix) MODE="fix" ;;
    --clean) MODE="clean" ;;
    --hooks) MODE="hooks" ;;
    -h|--help) show_help; exit 0 ;;
    *) log_error "Unknown option: $1"; show_help; exit 1 ;;
  esac
  shift
done

# Ensure we're in a git repo
if ! git rev-parse --git-dir >/dev/null 2>&1; then
  log_error "Not a git repository"
  exit 1
fi

ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"

run_checks() {
  local issues=0

  log_info "Running git hygiene checks..."

  # 1. Branch naming
  local branch=$(git branch --show-current)
  if [[ ! "$branch" =~ ^(main|master|develop|feature|fix|chore|docs|refactor|test|release|hotfix)/[a-z0-9-]+$ ]]; then
    log_warn "Branch name '$branch' doesn't follow convention: <type>/<short-description>"
    ((issues++))
  else
    log_ok "Branch name follows convention"
  fi

  # 2. Commit message format (last 10 commits)
  log_info "Checking recent commit messages..."
  local bad_commits=0
  while IFS= read -r commit; do
    local msg=$(git log -1 --pretty=%s "$commit")
    if [[ ! "$msg" =~ ^(feat|fix|chore|docs|refactor|test|perf|build|ci|revert|style)(\(.+\))?: .+ ]]; then
      log_warn "Non-conventional commit: $commit — \"$msg\""
      ((bad_commits++))
    fi
  done < <(git log --oneline -10 --pretty=format:"%H")
  if [[ $bad_commits -eq 0 ]]; then
    log_ok "All recent commits follow Conventional Commits"
  fi
  issues=$((issues + bad_commits))

  # 3. No merge commits in feature branches
  if [[ "$branch" != "main" && "$branch" != "master" && "$branch" != "develop" ]]; then
    local merge_commits=$(git log --oneline --merges HEAD ^main ^master ^develop 2>/dev/null | wc -l)
    if [[ $merge_commits -gt 0 ]]; then
      log_warn "Feature branch has $merge_commits merge commit(s) — consider rebasing"
      ((issues++))
    else
      log_ok "No merge commits in feature branch"
    fi
  fi

  # 4. Large files in history
  log_info "Scanning for large files in history..."
  local large_files=$(git rev-list --objects --all | git cat-file --batch-check='%(objecttype) %(objectname) %(objectsize) %(rest)' | awk '$1=="blob" && $3>10000000 {print $3, $4}' | sort -rn | head -5)
  if [[ -n "$large_files" ]]; then
    log_warn "Large files found in history (>10MB):"
    echo "$large_files" | while read size path; do
      echo "  $(numfmt --to=iec $size) — $path"
    done
    ((issues++))
  else
    log_ok "No large files in history"
  fi

  # 5. Basic secret scan
  log_info "Scanning for potential secrets..."
  local secrets=$(git log --all --full-history --oneline -S "API_KEY" -S "SECRET" -S "PASSWORD" -S "TOKEN" -S "PRIVATE_KEY" -- "*.env" "*.json" "*.yaml" "*.yml" "*.toml" "*.ini" "*.config" 2>/dev/null | head -5)
  if [[ -n "$secrets" ]]; then
    log_warn "Potential secrets referenced in history — review these commits:"
    echo "$secrets"
    ((issues++))
  else
    log_ok "No obvious secrets in tracked files"
  fi

  # 6. Upstream tracking
  local upstream=$(git rev-parse --abbrev-ref --symbolic-full-name @{u} 2>/dev/null || echo "")
  if [[ -z "$upstream" ]]; then
    log_warn "No upstream tracking branch configured for '$branch'"
    ((issues++))
  else
    log_ok "Upstream tracking: $upstream"
  fi

  # 7. Worktree status
  if [[ -n $(git status --porcelain) ]]; then
    log_warn "Working tree has uncommitted changes"
    ((issues++))
  else
    log_ok "Working tree clean"
  fi

  # 8. Stale remote branches
  local stale=$(git branch -r --format='%(refname:short) %(upstream:track)' | grep '\[gone\]' | wc -l)
  if [[ $stale -gt 0 ]]; then
    log_warn "$stale remote tracking branch(es) gone — run with --clean to remove"
    ((issues++))
  fi

  echo
  if [[ $issues -eq 0 ]]; then
    log_ok "All checks passed! ✨"
  else
    log_warn "Found $issues issue(s). Run with --fix to auto-resolve where possible."
  fi
  return $issues
}

run_fix() {
  log_info "Attempting auto-fixes..."

  # Fix upstream tracking
  local branch=$(git branch --show-current)
  local upstream=$(git rev-parse --abbrev-ref --symbolic-full-name @{u} 2>/dev/null || echo "")
  if [[ -z "$upstream" ]]; then
    if git ls-remote --exit-code origin "$branch" >/dev/null 2>&1; then
      git branch --set-upstream-to="origin/$branch" "$branch"
      log_ok "Set upstream to origin/$branch"
    else
      log_warn "Remote branch doesn't exist — push first: git push -u origin $branch"
    fi
  fi

  # Clean stale remote refs
  git remote prune origin
  log_ok "Pruned stale remote refs"

  # Suggest commit message fix
  log_info "For commit message fixes, use: git commit --amend or git rebase -i"
}

run_clean() {
  log_info "Cleaning up..."

  # Remove stale remote tracking branches
  git remote prune origin
  log_ok "Pruned remote tracking branches"

  # List merged local branches (except main/master/develop)
  local merged=$(git branch --merged | grep -vE '^\*|main$|master$|develop$' | sed 's/^[ *]*//')
  if [[ -n "$merged" ]]; then
    log_info "Merged branches (safe to delete):"
    echo "$merged"
    read -rp "Delete these? [y/N]: " confirm
    if [[ "$confirm" =~ ^[Yy]$ ]]; then
      echo "$merged" | xargs git branch -d
      log_ok "Deleted merged branches"
    fi
  fi

  # GC
  git gc --prune=now --aggressive
  log_ok "Git garbage collection complete"
}

install_hooks() {
  log_info "Installing git hooks..."

  local hook_dir="$ROOT/.git/hooks"

  # pre-commit
  cat > "$hook_dir/pre-commit" <<'HOOK'
#!/usr/bin/env bash
# NexusForge pre-commit hook

# Run lint/typecheck if config exists
if [[ -f "package.json" ]] && grep -q '"lint"' package.json; then
  npm run lint 2>/dev/null || { echo "Lint failed"; exit 1; }
fi
if [[ -f "pyproject.toml" ]] && grep -q "ruff" pyproject.toml; then
  ruff check . 2>/dev/null || { echo "Ruff check failed"; exit 1; }
fi

# Check for large files
large=$(git diff --cached --name-only | xargs -I{} sh -c 'test -f {} && test $(stat -c%s {}) -gt 10000000 && echo {}' 2>/dev/null)
if [[ -n "$large" ]]; then
  echo "Large files staged (>10MB):"
  echo "$large"
  exit 1
fi

# Check for secrets in staged files
secrets=$(git diff --cached --name-only | xargs grep -l -i "api_key\|secret\|password\|token\|private_key" 2>/dev/null | head -5)
if [[ -n "$secrets" ]]; then
  echo "Potential secrets in staged files:"
  echo "$secrets"
  exit 1
fi
HOOK
  chmod +x "$hook_dir/pre-commit"

  # commit-msg (Conventional Commits)
  cat > "$hook_dir/commit-msg" <<'HOOK'
#!/usr/bin/env bash
# Enforce Conventional Commits

msg=$(cat "$1")
pattern='^(feat|fix|chore|docs|refactor|test|perf|build|ci|revert|style)(\(.+\))?: .+'

if ! [[ "$msg" =~ $pattern ]]; then
  echo "❌ Commit message must follow Conventional Commits format:"
  echo "   <type>(<scope>): <description>"
  echo ""
  echo "Types: feat, fix, chore, docs, refactor, test, perf, build, ci, revert, style"
  echo "Example: feat(auth): add OAuth2 login"
  exit 1
fi
HOOK
  chmod +x "$hook_dir/commit-msg"

  log_ok "Git hooks installed: pre-commit, commit-msg"
}

case $MODE in
  check) run_checks ;;
  fix) run_fix ;;
  clean) run_clean ;;
  hooks) install_hooks ;;
esac