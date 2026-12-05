# GitHub Repository Setup Guide

Complete steps to publish NexusForge as a professional open-source repository that drives traffic to your Gumroad/Substack products.

---

## 1. Create the Repository

```bash
# On GitHub.com: New repository
# Name: ai-developer-toolkit
# Description: AI Prompt Engineering Templates + Developer Automation Scripts
# Public ✅
# Add README: No (we have our own)
# Add .gitignore: No
# License: MIT
```

---

## 2. Push Local Code

```bash
cd C:\claudepro2\nexusforge

# Initialize git
git init
git branch -M main

# Add all files
git add .

# Initial commit
git commit -m "feat: initial NexusForge toolkit release

- 50+ AI prompt templates (code-gen, debugging, refactoring, docs)
- 15 developer automation scripts (Bash/Python)
- GitHub Actions CI pipeline
- Gumroad/Substack storefront assets
- Professional documentation"

# Add remote (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/ai-developer-toolkit.git

# Push
git push -u origin main
```

---

## 3. Configure Repository Settings

### General Settings
- **Features**: ✅ Issues, ✅ Wiki, ❌ Projects, ❌ Discussions (use Discord)
- **Pull Requests**: ✅ Allow merge commits, ✅ Allow squash, ✅ Allow rebase
- **Merge Queue**: Enable if high PR volume

### Branch Protection (main)
```
Settings → Branches → Add rule for "main"
✅ Require pull request reviews (1)
✅ Require status checks to pass:
  - Environment Doctor
  - Dependency Audit
  - Git Hygiene
  - Lint Node / Python / Go / Rust (as applicable)
  - Test Node / Python / Go / Rust (as applicable)
  - Build Node / Go / Rust (as applicable)
✅ Require branches to be up to date
✅ Require linear history
✅ Include administrators
```

### Security
- **Dependency Graph**: ✅ Enabled
- **Dependabot Alerts**: ✅ Enabled
- **Dependabot Security Updates**: ✅ Enabled
- **Code Scanning**: Enable CodeQL (free for public repos)

---

## 4. Repository Secrets (for CI/CD)

```
Settings → Secrets and variables → Actions → New repository secret
```

| Secret Name | Value | Purpose |
|-------------|-------|---------|
| `NPM_TOKEN` | npmjs.com token | Publish packages |
| `PYPI_TOKEN` | pypi.org token | Publish Python packages |
| `CRATES_IO_TOKEN` | crates.io token | Publish Rust crates |
| `GH_PAT` | GitHub Personal Access Token | Release automation |
| `SUBSTACK_API_KEY` | Substack API key | Auto-post releases |
| `GUMROAD_API_KEY` | Gumroad API key | Auto-update products |

---

## 5. Enable GitHub Pages (Optional - for docs site)

```
Settings → Pages
Source: Deploy from branch
Branch: gh-pages / (root)
```

Then add workflow to deploy docs (MkDocs, Docusaurus, etc.)

---

## 6. Social Preview & SEO

### Repository Settings
- **Description**: `AI Prompt Engineering Templates + Developer Automation Scripts. 50+ battle-tested prompts, 15 zero-dep scripts. Free & open source.`
- **Website**: `https://nexusforge.dev` (or gumroad/substack links)
- **Topics**: `ai`, `prompt-engineering`, `developer-tools`, `automation`, `productivity`, `templates`, `scripts`, `cli`, `typescript`, `python`, `go`, `rust`

### Social Preview Image
Create `assets/social-preview.png` (1280x640):
- NexusForge logo + tagline
- "AI Developer Workflows That Ship"
- GitHub/Gumroad/Substack icons

---

## 7. Community Files (Auto-detected by GitHub)

Already included in repo:
- ✅ `README.md` — Main landing page
- ✅ `LICENSE` — MIT License
- ✅ `CONTRIBUTING.md` — Contribution guidelines
- ✅ `CODE_OF_CONDUCT.md` — Community standards
- ✅ `SECURITY.md` — Vulnerability reporting
- ✅ `.github/ISSUE_TEMPLATE/` — Bug reports, feature requests
- ✅ `.github/PULL_REQUEST_TEMPLATE.md` — PR checklist
- ✅ `.github/FUNDING.yml` — Sponsor links

### Create FUNDING.yml
```yaml
# .github/FUNDING.yml
github: [nexusforge]
patreon: nexusforge
open_collective: nexusforge
ko_fi: nexusforge
custom: ["https://gumroad.com/nexusforge", "https://substack.com/@nexusforge"]
```

---

## 8. Release Workflow

### Create `.github/workflows/release.yml`
```yaml
name: Release

on:
  push:
    tags: ['v*']

permissions:
  contents: write

jobs:
  release:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with: { fetch-depth: 0 }
      - name: Generate changelog
        run: ./scripts/changelog-gen.sh
      - name: Create Release
        uses: softprops/action-gh-release@v1
        with:
          generate_release_notes: true
          files: |
            prompts.zip
            scripts.zip
```

### Tag releases
```bash
git tag -a v1.0.0 -m "Release v1.0.0"
git push origin v1.0.0
```

---

## 9. Launch Week Content Calendar

| Day | Platform | Content |
|-----|----------|---------|
| Mon | GitHub | Publish repo, pin repo to profile |
| Tue | Twitter/X | Thread: "50+ AI prompts I use daily" + repo link |
| Wed | LinkedIn | Article: "How I 10x'd my AI workflow" |
| Thu | Substack | Welcome post + GitHub link |
| Fri | Reddit | r/programming, r/MachineLearning, r/devtools |
| Sat | Twitter/X | "Automation scripts that save me 10hrs/week" |
| Sun | Newsletter | Week 1 deep-dive (Pro) |

---

## 10. Ongoing Growth

### Weekly (Automated via CI)
- Dependency audit → tweet if critical vuln found
- New prompt/script → add to repo, announce

### Monthly
- Write 1 deep-dive blog post → cross-post to Substack/Dev.to
- Update Gumroad products with new content
- Engage on 5 relevant GitHub discussions

### Quarterly
- Major version release (v1.1, v1.2...)
- Product update email to Gumroad buyers
- Substack Pro-only workshop

---

## 11. Analytics & Tracking

| Tool | Purpose | Setup |
|------|---------|-------|
| **GitHub Insights** | Traffic, clones, referrers | Built-in |
| **Gumroad Analytics** | Sales, conversion, traffic sources | Built-in |
| **Substack Stats** | Subscribers, open rates, paid conversion | Built-in |
| **Google Analytics** | Custom domain traffic | Add to custom domain |
| **Plausible/Fathom** | Privacy-friendly analytics | Alternative to GA |

---

## 12. Monetization Optimization

### A/B Test These
- Gumroad: Pay-what-you-want vs fixed price ($19/$29)
- Substack: $5/mo vs $8/mo vs $10/mo
- Free tier: Content depth vs breadth
- CTA placement: Top of README vs bottom vs sidebar

### Track These Metrics
- **GitHub → Gumroad conversion** (UTM parameters)
- **Substack free → paid conversion rate**
- **Email capture rate** (Gumroad custom fields)
- **Referral traffic sources** (Twitter, Reddit, SEO, direct)

---

## Checklist: Ready to Launch

- [ ] Repository created and pushed
- [ ] Branch protection enabled
- [ ] Secrets configured
- [ ] Social preview image uploaded
- [ ] Topics/tags added
- [ ] Community files present
- [ ] FUNDING.yml configured
- [ ] Release workflow tested
- [ ] Launch week content drafted
- [ ] Gumroad products live
- [ ] Substack publication live
- [ ] Cross-links verified
- [ ] Analytics connected

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>