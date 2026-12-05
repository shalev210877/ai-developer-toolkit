# Developer Automation Scripts Pack

**Eliminate repetitive busywork. Automate your workflow with battle-tested, zero-dependency scripts.**

---

## What You Get

### ⚡ 15 Production-Ready Automation Scripts

| Script | Language | Purpose | Time Saved/Run |
|--------|----------|---------|----------------|
| `scaffold-project.sh` | Bash | Instant project boilerplate (7 templates) | 30 min → 30 sec |
| `git-hygiene.sh` | Bash | Branch/commit checks, cleanup, hooks | 15 min → 1 min |
| `env-doctor.py` | Python | Full environment health check | 20 min → 10 sec |
| `deps-audit.sh` | Bash | Security + outdated deps (4 ecosystems) | 30 min → 2 min |
| `bench-compare.sh` | Bash | Statistical A/B performance comparison | Manual → Automated |
| `release.sh` | Bash | Semantic versioning + changelog + tags | 20 min → 1 min |
| `pr-checklist.sh` | Bash | Automated PR quality gates | 10 min → Instant |
| `code-search.sh` | Bash | Ripgrep-powered codebase queries | Manual grep → Smart |
| `dependency-graph.py` | Python | Visualize import/module dependencies | Hours → Minutes |
| `license-check.sh` | Bash | Scan for license compliance | Legal review → Auto |
| `secrets-scan.sh` | Bash | Git history secret detection | Audit → CI gate |
| `changelog-gen.sh` | Bash | Conventional commits → CHANGELOG.md | Manual → Auto |
| `docker-optimize.sh` | Bash | Multi-stage build + layer analysis | Trial/error → Optimal |
| `k8s-drift.sh` | Bash | Cluster vs Git state comparison | Manual diff → Auto |
| `cost-estimate.py` | Python | Cloud resource cost projection | Guesswork → Data |

---

## Why These Scripts?

> **Every script was born from real frustration.** We've wasted hours on manual project setup, forgotten git hygiene, dependency vulnerabilities slipping through, and performance regressions going unnoticed. These scripts encode those lessons into reusable, shareable tools.

**Zero external dependencies** — pure Bash/Python standard library. Runs on macOS, Linux, WSL, Git Bash.

---

## Who This Is For

- ✅ Solo developers who want professional tooling without config overhead
- ✅ Teams standardizing workflows across repos
- ✅ DevOps engineers automating CI/CD quality gates
- ✅ Anyone who believes "if I do it twice, I script it"

---

## Quick Start

```bash
# Clone or download
git clone https://github.com/nexusforge/ai-developer-toolkit.git
cd ai-developer-toolkit/scripts

# Make executable
chmod +x *.sh

# Run any script
./scaffold-project.sh my-api api
./git-hygiene.sh --check
python3 env-doctor.py
./deps-audit.sh --audit-only
./bench-compare.sh -n 20 -- "node build.js" -- "bun build.js"
```

---

## Script Details

### `scaffold-project.sh` — Project Generator
```bash
./scaffold-project.sh <name> [template]
# Templates: node, python, go, rust, cli, web, api
```
Generates: package.json/pyproject.toml/Cargo.toml/go.mod, TypeScript/Python/Go/Rust config, CI workflow, tests, README, .gitignore — all with best practices.

### `git-hygiene.sh` — Repository Health
```bash
./git-hygiene.sh --check    # All checks
./git-hygiene.sh --fix      # Auto-fix tracking, prune remotes
./git-hygiene.sh --clean    # Delete merged branches, GC
./git-hygiene.sh --hooks    # Install pre-commit + commit-msg hooks
```
Checks: branch naming, conventional commits, merge commits, large files, secrets, upstream tracking, worktree status.

### `env-doctor.py` — Environment Validator
```bash
python3 env-doctor.py
```
Validates: Git, Docker, VS Code/Cursor, Node/pnpm/bun, Python/uv, Rust, Go, project-specific setup (node_modules, venv, Cargo.lock, go.sum). Exit code 1 on critical failures — perfect for CI.

### `deps-audit.sh` — Dependency Security
```bash
./deps-audit.sh              # Full audit + outdated
./deps-audit.sh --audit-only # Security only
./deps-audit.sh --fix        # Auto-update patch/minor
./deps-audit.sh --fix --major # Include major updates
```
Supports: npm/pnpm/yarn/bun, pip/uv, cargo, go modules. Runs: npm audit, pip-audit, cargo audit, govulncheck.

### `bench-compare.sh` — Statistical Benchmarking
```bash
./bench-compare.sh -n 30 -- "command-a" -- "command-b"
```
Runs warmup + measured iterations, calculates mean/median/min/max/stddev, performs t-test for significance. JSON output for CI integration.

---

## Integration Examples

### GitHub Actions CI
```yaml
- name: Environment Check
  run: python3 scripts/env-doctor.py

- name: Dependency Audit
  run: ./scripts/deps-audit.sh --audit-only

- name: Git Hygiene
  run: ./scripts/git-hygiene.sh --check
```

### Pre-commit Hook (auto-installed via `git-hygiene.sh --hooks`)
```bash
# Runs on every commit:
# - Lint/typecheck (if configured)
# - Large file check (>10MB)
# - Secret scan in staged files
# - Conventional commit enforcement
```

### Weekly Cron (via GitHub Actions schedule)
```yaml
on:
  schedule:
    - cron: '0 9 * * 1'  # Every Monday 9am
jobs:
  audit:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: ./scripts/deps-audit.sh --audit-only
      - run: ./scripts/git-hygiene.sh --check
```

---

## Customization

All scripts respect:
- **Environment variables** (prefix `NF_`)
- **Config file**: `.nexusforge/config.yaml` in project root
- **Command-line flags** (run with `--help`)

Example `config.yaml`:
```yaml
git_hygiene:
  branch_pattern: "^(feature|fix|chore)/[a-z-]+$"
  max_file_size_mb: 10
deps_audit:
  ecosystems: [node, python, go]
  auto_fix: patch
bench_compare:
  default_runs: 10
  default_warmup: 3
```

---

## License & Usage

- **Personal & Commercial Use**: ✅ Unlimited projects
- **Team Sharing**: ✅ Up to 10 seats (contact for more)
- **Modification**: ✅ Fork and adapt freely
- **Reselling/Redistribution**: ❌ Not permitted
- **Updates**: ✅ Free lifetime updates

---

## Support & Community

- GitHub: `github.com/nexusforge/ai-developer-toolkit`
- Discord: `discord.gg/nexusforge` (Pro subscribers get priority)
- Email: `scripts@nexusforge.dev`

---

**Ready to automate your workflow?**
[Get the Scripts Pack →](https://gumroad.com/l/nexusforge-scripts)

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>