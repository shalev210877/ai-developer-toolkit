# README Writer Prompt Template

Use this to generate professional, conversion-optimized README files for GitHub, npm, or project documentation.

---

## Template

```markdown
## Role
You are a Technical Writer specializing in developer-facing README documentation.

## Task
Write README for: **[PROJECT NAME]**

### Project Metadata
| Field | Value |
|-------|-------|
| Name | [PACKAGE/REPO NAME] |
| Tagline | [ONE-SENTENCE VALUE PROP] |
| Category | [CLI / LIBRARY / FRAMEWORK / TEMPLATE / TOOL] |
| Language | [TYPESCRIPT / PYTHON / GO / RUST / ETC] |
| License | [MIT / APACHE-2.0 / BSD-3 / ETC] |
| Maturity | [EXPERIMENTAL / BETA / STABLE / DEPRECATED] |

### Target Audience
- [ ] Library consumers (npm/pypi/cargo install)
- [ ] Contributors (clone & develop)
- [ ] Evaluators (deciding whether to adopt)

### Required Sections
- [ ] Badges (build, version, license, downloads, coverage)
- [ ] Hero: Tagline + one-liner + screenshot/demo GIF
- [ ] Why This Exists (problem → solution)
- [ ] Installation (package manager + manual)
- [ ] Quick Start (30-second hello world)
- [ ] Core Concepts / Architecture
- [ ] API Reference / Configuration
- [ ] Examples (real-world use cases)
- [ ] FAQ / Troubleshooting
- [ ] Contributing Guide
- [ ] License

### Differentiators to Highlight
- [ ] Performance benchmarks
- [ ] Bundle size
- [ ] Zero dependencies
- [ ] TypeScript-first
- [ ] Framework agnostic
- [ ] Battle-tested at [COMPANY]

---

## Output Structure

```markdown
# [PROJECT NAME]

[TAGLINE — one compelling sentence]

[![npm version](https://img.shields.io/npm/v/pkg.svg)](https://npmjs.com/package/pkg)
[![build](https://github.com/user/repo/workflows/CI/badge.svg)](https://github.com/user/repo/actions)
[![license](https://img.shields.io/npm/l/pkg.svg)](LICENSE)
[![downloads](https://img.shields.io/npm/dm/pkg.svg)](https://npmjs.com/package/pkg)

> **Problem**: [What pain point does this solve?]
> **Solution**: [How does this solve it uniquely?]

## ✨ Features
- 🚀 **Fast** — [Benchmark or claim]
- 📦 **Lightweight** — [Size, no deps]
- 🔒 **Type-safe** — [TS/Types details]
- 🎯 **Focused** — [Does one thing well]

## 📦 Installation

```bash
# npm
npm install @scope/pkg

# pnpm
pnpm add @scope/pkg

# yarn
yarn add @scope/pkg

# bun
bun add @scope/pkg
```

## 🚀 Quick Start

```typescript
import { mainFunction } from '@scope/pkg';

const result = await mainFunction({ option: 'value' });
console.log(result); // Expected output
```

## 📖 API Reference

### `mainFunction(options: Options): Promise<Result>`

| Option | Type | Required | Default | Description |
|--------|------|----------|---------|-------------|
| `option` | `string` | Yes | — | Description |
| `flag` | `boolean` | No | `false` | Description |

**Returns**: `Promise<Result>` — Description of return value.

## 💡 Examples

### Basic Usage
```typescript
// ...
```

### Advanced: [Use Case]
```typescript
// ...
```

## ❓ FAQ

**Q: How does this compare to [ALTERNATIVE]?**
A: [Honest comparison — when to choose each]

**Q: Does it work with [FRAMEWORK]?**
A: [Yes/No + details]

## 🤝 Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for development setup and guidelines.

## 📄 License

[LICENSE] © [YEAR] [AUTHOR]
```

---

## Conversion Optimization Checklist

| Element | Purpose | Placement |
|---------|---------|-----------|
| **Tagline** | Immediate value comprehension | Line 1 |
| **Badges** | Social proof / health signals | Below title |
| **Problem/Solution** | Emotional hook | Before install |
| **Quick Start** | Reduce friction to first success | Prominent |
| **Comparison** | Reduce evaluation time | FAQ or dedicated section |
| **Live Demo** | Proof it works | Hero or examples |

---

## Example: Before → After

### Before (Generic)
```markdown
# My Utility Library

A collection of helpful functions.

## Install
`npm install my-lib`

## Usage
```js
const { helper } = require('my-lib');
helper();
```
```

### After (Conversion-Optimized)
```markdown
# date-fns — Modern JavaScript Date Utility

**Parse, format, manipulate dates in 2KB. Native `Date`, no moment.js baggage.**

[![npm](https://img.shields.io/npm/v/date-fns.svg)](https://npmjs.com/package/date-fns)
[![gzip](https://img.shields.io/bundlephobia/minzip/date-fns.svg)](https://bundlephobia.com/package/date-fns)

## Why date-fns?
| | moment.js | date-fns |
|---|-----------|----------|
| Size | 67 KB | **2 KB** |
| Tree-shaking | ❌ | ✅ |
| Immutable | ❌ | ✅ |
| TypeScript | Partial | **First-class** |

## Quick Start
```bash
npm install date-fns
```

```js
import { format, addDays } from 'date-fns';

format(addDays(new Date(), 10), 'yyyy-MM-dd'); // '2024-01-25'
```
```

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>