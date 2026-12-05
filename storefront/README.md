# NexusForge Storefront — Gumroad & Substack Setup

This directory contains everything needed to launch your digital products on **Gumroad** (free to list, fee per sale) and **Substack** (free newsletter + paid subscriptions).

---

## 📦 Products to Launch

| Product | Type | Price Model | Target Audience |
|---------|------|-------------|-----------------|
| **AI Prompt Engineering Masterkit** | Digital Download | Pay-What-You-Want ($0+) | Developers, AI users, content creators |
| **Developer Automation Scripts Pack** | Digital Download | Pay-What-You-Want ($0+) | DevOps, backend/frontend engineers |
| **NexusForge Pro Newsletter** | Substack Subscription | Free + $5/mo Pro | Developers wanting weekly AI workflow tips |

---

## 🚀 Gumroad Setup (100% Free to Start)

### Step 1: Create Account
1. Go to [gumroad.com](https://gumroad.com) → Sign up (free)
2. Complete profile: Name → **NexusForge**, Bio → "AI Developer Tools & Productivity Templates"

### Step 2: Create Products
For each product below, click **Products → New Product → Digital Product**:

#### Product 1: AI Prompt Engineering Masterkit
- **Name**: `AI Prompt Engineering Masterkit`
- **Description**: Paste from `gumroad-prompt-masterkit.md`
- **Price**: `Pay what you want` → Minimum: `$0` → Suggested: `$19`
- **Files to upload**: 
  - `prompts/` (entire directory as ZIP)
  - `BONUS: prompt-cheatsheet.pdf` (create from template)
- **Tags**: `ai`, `prompts`, `developer-tools`, `productivity`, `claude`, `chatgpt`
- **Custom Fields**: Add "Email" for newsletter capture

#### Product 2: Developer Automation Scripts Pack
- **Name**: `Developer Automation Scripts Pack`
- **Description**: Paste from `gumroad-automation-scripts.md`
- **Price**: `Pay what you want` → Minimum: `$0` → Suggested: `$14`
- **Files to upload**: `scripts/` (entire directory as ZIP)
- **Tags**: `automation`, `bash`, `python`, `devops`, `productivity`, `cli`

### Step 3: Configure Settings
- **Settings → Custom Domain**: Connect `nexusforge.dev` (optional, buy domain later)
- **Settings → Email**: Set up welcome email with download links + Substack CTA
- **Settings → Affiliates**: Enable (50% commission) to let others promote for you

### Step 4: Get Affiliate Links
- **Settings → Affiliate Program** → Generate your unique affiliate links
- Add these to your GitHub README, Substack, and social profiles

---

## 📬 Substack Setup (Free Newsletter + Paid Tiers)

### Step 1: Create Publication
1. Go to [substack.com](https://substack.com) → Start writing
2. Name: **NexusForge** | Tagline: *AI Developer Workflows That Ship*
3. Subdomain: `nexusforge.substack.com`

### Step 2: Configure Tiers
- **Free**: Weekly AI prompt tip + tool spotlight (builds audience)
- **Pro ($5/mo / $50/yr)**: 
  - Deep-dive tutorials (video + code)
  - Exclusive prompt templates
  - Early access to scripts
  - Private Discord community

### Step 3: Import Content
- Use `substack-welcome-post.md` for your first post
- Use `substack-weekly-template.md` for recurring posts
- Cross-post GitHub releases as "Product Updates"

### Step 4: Growth Settings
- **Settings → Publication → Recommendations**: Add complementary newsletters
- **Settings → Network → Referral Program**: Enable (free tier gets Pro for referrals)
- **Settings → SEO**: Add description, social image

---

## 🔗 Cross-Linking Strategy

| Platform | CTA Placement |
|----------|---------------|
| **GitHub README** | "⭐ Star this repo • 📥 Get the full Prompt Masterkit on Gumroad • 📬 Subscribe to NexusForge on Substack" |
| **Gumroad Thank You Page** | "Join 1,000+ devs on the NexusForge newsletter → [Substack link]" |
| **Substack Posts** | "Download the scripts mentioned in this post → [Gumroad link]" |
| **Twitter/X Bio** | "AI Dev Tools • NexusForge → gumroad.com/nexusforge • substack.com/@nexusforge" |
| **LinkedIn** | Featured section: Gumroad products + Substack |

---

## 📈 Launch Checklist

- [ ] Gumroad account created + 2 products published
- [ ] Substack publication created + welcome post published
- [ ] GitHub repo public with professional README
- [ ] Twitter/X account @nexusforge_dev created
- [ ] LinkedIn page for NexusForge created
- [ ] First "Launch Week" content scheduled (5 posts across platforms)
- [ ] Affiliate program enabled on Gumroad
- [ ] Referral program enabled on Substack
- [ ] Analytics: Gumroad + Substack + Google Analytics on custom domain

---

## 💰 Revenue Projections (Conservative)

| Month | Gumroad Sales | Substack Pro Subs | Total MRR |
|-------|--------------|-------------------|-----------|
| 1 | $50 | $0 | $50 |
| 3 | $200 | $25 | $225 |
| 6 | $500 | $100 | $600 |
| 12 | $1,200 | $300 | $1,500 |

*Assumes: 5% conversion from free downloads, 2% free→paid newsletter conversion, organic growth*

---

## 🤖 Automated Maintenance

Use the scripts in `../scripts/` to:
- `./scripts/deps-audit.sh` — Keep dependencies secure (run monthly)
- `./scripts/git-hygiene.sh --check` — Keep repo professional (run weekly)
- `./scripts/bench-compare.sh` — Benchmark script performance (run quarterly)

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>