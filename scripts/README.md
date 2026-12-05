# Automation Scripts

Lightweight, dependency-free utilities for developer productivity. All scripts are POSIX-compliant Bash or standard Python 3.

---

## 📁 Scripts Index

| Script | Language | Purpose |
|--------|----------|---------|
| `scaffold-project.sh` | Bash | Create standardized project structure in seconds |
| `git-hygiene.sh` | Bash | Automated git workflow checks & cleanup |
| `env-doctor.py` | Python | Validate environment setup & dependencies |
| `deps-audit.sh` | Bash | Check for outdated/vulnerable dependencies |
| `bench-compare.sh` | Bash | Quick A/B performance comparison |

---

## 🚀 Usage

```bash
# Make executable (once)
chmod +x scripts/*.sh

# Run any script
./scripts/scaffold-project.sh my-new-app
./scripts/git-hygiene.sh
python3 scripts/env-doctor.py
```

---

## 🔧 Requirements

- **Bash 4+** (macOS: `brew install bash`, Windows: Git Bash or WSL)
- **Python 3.8+** (standard library only)
- **Git** (for git-related scripts)
- **Standard CLI tools**: `curl`, `jq`, `git`, `npm`/`pnpm`/`yarn` (for relevant scripts)

---

## 📝 Customization

All scripts accept configuration via:
1. **Environment variables** (prefix: `NF_`)
2. **Config file**: `.nexusforge/config.yaml` in project root
3. **Command-line flags** (run with `--help`)

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>