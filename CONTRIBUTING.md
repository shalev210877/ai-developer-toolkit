# Contributing to NexusForge

Thank you for contributing! This project thrives on community improvements to prompts, scripts, and documentation.

---

## Ways to Contribute

| Type | Description | Effort |
|------|-------------|--------|
| 🐛 **Bug Fix** | Fix broken script, incorrect prompt, typo | Low |
| ✨ **New Prompt** | Add prompt template for missing workflow | Medium |
| 🔧 **New Script** | Add automation utility (Bash/Python) | Medium |
| 📚 **Docs** | Improve README, add examples, fix clarity | Low |
| 🧪 **Tests** | Add test coverage for scripts | Medium |
| 🌐 **Translation** | Translate prompts/docs to other languages | Medium |

---

## Quick Start

```bash
# 1. Fork the repo on GitHub
# 2. Clone your fork
git clone https://github.com/YOUR_USERNAME/ai-developer-toolkit.git
cd ai-developer-toolkit

# 3. Create branch
git checkout -b feat/amazing-new-prompt

# 4. Make changes
# 5. Test locally
./scripts/git-hygiene.sh --check
python3 scripts/env-doctor.py

# 6. Commit (follow Conventional Commits)
git commit -m "feat(prompts): add GraphQL resolver template

- Covers queries, mutations, subscriptions
- Includes DataLoader pattern example
- Adds pagination and filtering args"

# 7. Push and open PR
git push origin feat/amazing-new-prompt
```

---

## Contribution Standards

### Prompt Templates
- Follow existing structure in `prompts/<category>/`
- Include: Role, Task, Context, Requirements, Deliverables, Anti-Patterns
- Provide at least one concrete example
- Test with at least 2 AI models (Claude, GPT-4, Copilot)
- Name: `kebab-case.md` (e.g., `graphql-resolver.md`)

### Automation Scripts
- **Bash**: POSIX-compliant, `set -euo pipefail`, shellcheck clean
- **Python**: 3.10+, type hints, standard library only (or documented deps)
- Include `--help` and usage examples
- Add to `scripts/README.md` index
- Name: `kebab-case.sh` or `kebab-case.py`

### Code Quality
```bash
# Before committing, run:
./scripts/git-hygiene.sh --check
./scripts/deps-audit.sh --audit-only
```

### Commit Messages (Conventional Commits)
```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

**Types**: `feat`, `fix`, `chore`, `docs`, `refactor`, `test`, `perf`, `build`, `ci`, `revert`, `style`

**Examples**:
- `feat(prompts): add React Server Component template`
- `fix(scripts): handle missing bun.lockb in scaffold-project`
- `docs(readme): clarify installation steps for Windows`

---

## Pull Request Process

1. **Title**: Follow Conventional Commits
2. **Description**: 
   - What changed?
   - Why?
   - How tested?
   - Screenshots (if UI)
3. **Checks**: All CI must pass
4. **Review**: At least 1 maintainer approval
5. **Merge**: Squash and merge (linear history)

---

## Prompt Template Checklist

Before submitting a new prompt:

- [ ] Follows directory structure (`prompts/<category>/`)
- [ ] Includes all required sections (Role, Task, Context, Requirements, Deliverables, Anti-Patterns)
- [ ] Has at least 1 complete worked example
- [ ] Tested with Claude AND one other model
- [ ] No hardcoded project-specific paths
- [ ] Uses `[BRACKETED_PLACEHOLDERS]` for user input
- [ ] Added to `prompts/README.md` index

---

## Script Checklist

Before submitting a new script:

- [ ] Shebang (`#!/usr/bin/env bash` or `#!/usr/bin/env python3`)
- [ ] `set -euo pipefail` (Bash) / type hints (Python)
- [ ] `--help` flag with usage examples
- [ ] Input validation + helpful error messages
- [ ] No external dependencies (stdlib only)
- [ ] Works on macOS, Linux, WSL
- [ ] Added to `scripts/README.md` index
- [ ] Tested with `shellcheck` (Bash) or `ruff`/`mypy` (Python)

---

## Code of Conduct

See [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md). TL;DR: Be respectful, inclusive, and constructive.

---

## Recognition

Contributors are recognized in:
- GitHub Contributors graph
- Release notes
- Discord community (Pro tier)
- Optional: Add yourself to `AUTHORS.md`

---

## Questions?

- Open a [Discussion](https://github.com/nexusforge/ai-developer-toolkit/discussions)
- Join [Discord](https://discord.gg/nexusforge)
- Email: `contrib@nexusforge.dev`

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>