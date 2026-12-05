#!/usr/bin/env bash
# deps-audit.sh — Check for outdated/vulnerable dependencies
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

Audit project dependencies for outdated packages and known vulnerabilities.

Options:
  --fix           Auto-update non-breaking updates (patch/minor)
  --major         Include major version updates (use with caution)
  --audit-only    Only run security audit, skip outdated check
  -h, --help      Show this help

Supported ecosystems:
  - Node.js (npm, pnpm, yarn, bun)
  - Python (pip, uv, poetry)
  - Rust (cargo)
  - Go (go modules)
EOF
}

FIX=false
MAJOR=false
AUDIT_ONLY=false

while [[ $# -gt 0 ]]; do
  case $1 in
    --fix) FIX=true ;;
    --major) MAJOR=true ;;
    --audit-only) AUDIT_ONLY=true ;;
    -h|--help) show_help; exit 0 ;;
    *) log_error "Unknown option: $1"; show_help; exit 1 ;;
  esac
  shift
done

ROOT=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
cd "$ROOT"

audit_node() {
  log_info "Auditing Node.js dependencies..."

  if [[ -f "package.json" ]]; then
    # Security audit
    if command -v npm >/dev/null; then
      log_info "Running npm audit..."
      npm audit --audit-level=moderate 2>/dev/null || true
    fi

    if [[ "$AUDIT_ONLY" == "true" ]]; then
      return
    fi

    # Outdated check
    log_info "Checking for outdated packages..."
    if command -v pnpm >/dev/null && [[ -f "pnpm-lock.yaml" ]]; then
      pnpm outdated 2>/dev/null || true
      if [[ "$FIX" == "true" ]]; then
        if [[ "$MAJOR" == "true" ]]; then
          pnpm update --latest
        else
          pnpm update
        fi
      fi
    elif command -v yarn >/dev/null && [[ -f "yarn.lock" ]]; then
      yarn outdated 2>/dev/null || true
      if [[ "$FIX" == "true" ]]; then
        if [[ "$MAJOR" == "true" ]]; then
          yarn upgrade --latest
        else
          yarn upgrade
        fi
      fi
    elif command -v bun >/dev/null && [[ -f "bun.lockb" ]]; then
      bun pm outdated 2>/dev/null || true
      if [[ "$FIX" == "true" ]]; then
        bun update
      fi
    else
      npm outdated 2>/dev/null || true
      if [[ "$FIX" == "true" ]]; then
        if [[ "$MAJOR" == "true" ]]; then
          npx npm-check-updates -u && npm install
        else
          npm update
        fi
      fi
    fi
  fi
}

audit_python() {
  log_info "Auditing Python dependencies..."

  if [[ -f "pyproject.toml" ]] || [[ -f "requirements.txt" ]]; then
    # Security audit with pip-audit
    if command -v pip-audit >/dev/null; then
      log_info "Running pip-audit..."
      pip-audit 2>/dev/null || true
    elif command -v uv >/dev/null; then
      log_info "Running uv audit..."
      uv pip audit 2>/dev/null || true
    else
      log_warn "pip-audit not installed — install with: pip install pip-audit"
    fi

    if [[ "$AUDIT_ONLY" == "true" ]]; then
      return
    fi

    # Outdated check
    log_info "Checking for outdated packages..."
    if command -v uv >/dev/null; then
      uv pip list --outdated 2>/dev/null || true
      if [[ "$FIX" == "true" ]]; then
        uv pip install --upgrade $(uv pip list --outdated --format=freeze | cut -d= -f1)
      fi
    elif command -v pip >/dev/null; then
      pip list --outdated 2>/dev/null || true
      if [[ "$FIX" == "true" ]]; then
        pip install --upgrade $(pip list --outdated --format=freeze | cut -d= -f1)
      fi
    fi
  fi
}

audit_rust() {
  log_info "Auditing Rust dependencies..."

  if [[ -f "Cargo.toml" ]]; then
    # Security audit
    if command -v cargo-audit >/dev/null; then
      log_info "Running cargo-audit..."
      cargo audit 2>/dev/null || true
    else
      log_warn "cargo-audit not installed — install with: cargo install cargo-audit"
    fi

    if [[ "$AUDIT_ONLY" == "true" ]]; then
      return
    fi

    # Outdated check
    if command -v cargo-outdated >/dev/null; then
      log_info "Checking for outdated crates..."
      cargo outdated 2>/dev/null || true
      if [[ "$FIX" == "true" ]]; then
        cargo upgrade 2>/dev/null || true
      fi
    else
      log_warn "cargo-outdated not installed — install with: cargo install cargo-outdated"
    fi
  fi
}

audit_go() {
  log_info "Auditing Go dependencies..."

  if [[ -f "go.mod" ]]; then
    # Vulnerability check
    if command -v govulncheck >/dev/null; then
      log_info "Running govulncheck..."
      govulncheck ./... 2>/dev/null || true
    else
      log_warn "govulncheck not installed — install with: go install golang.org/x/vuln/cmd/govulncheck@latest"
    fi

    if [[ "$AUDIT_ONLY" == "true" ]]; then
      return
    fi

    # Outdated check
    log_info "Checking for outdated modules..."
    go list -u -m all 2>/dev/null | grep '\[' || log_ok "All modules up to date"

    if [[ "$FIX" == "true" ]]; then
      if [[ "$MAJOR" == "true" ]]; then
        go get -u ./...
      else
        go get -u=patch ./...
      fi
      go mod tidy
    fi
  fi
}

# Run audits based on detected projects
audit_node
audit_python
audit_rust
audit_go

log_ok "Dependency audit complete!"

if [[ "$FIX" == "true" ]]; then
  log_warn "Updates applied — run tests to verify nothing broke!"
  log_info "Consider running: ./scripts/git-hygiene.sh --check"
fi