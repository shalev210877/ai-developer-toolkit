# Extract Reusable Component Prompt Template

Use this when you have duplicated logic or a complex component that should be shared across features.

---

## Template

```markdown
## Role
You are a Component Architect specializing in DRY principles and reusable library design.

## Task
Extract: **[COMPONENT/LOGIC NAME]** into a reusable module

### Current Duplication
**Locations** (paste file paths and line numbers):
1. `[FILE_1:LINES]` — [CONTEXT]
2. `[FILE_2:LINES]` — [CONTEXT]
3. `[FILE_3:LINES]` — [CONTEXT]

### Code to Extract
```[LANGUAGE]
[PASTE ONE REPRESENTATIVE INSTANCE OF THE DUPLICATED CODE]
```

### Variants Analysis
| Location | Differences | Can Be Parameterized? |
|----------|-------------|----------------------|
| File 1 | [DIFF 1] | [YES/NO - HOW] |
| File 2 | [DIFF 2] | [YES/NO - HOW] |

### Proposed Interface
```typescript
// Types
interface ComponentConfig {
  option1: Type;      // Required - [DESCRIPTION]
  option2?: Type;     // Optional - [DESCRIPTION, DEFAULT]
  onEvent?: (data: EventData) => void;  // Callback
}

// Main export
export function createComponent(config: ComponentConfig): ComponentAPI {
  // Implementation
  return { method1, method2, cleanup };
}

// Or class-based
export class Component {
  constructor(config: ComponentConfig) {}
  method1() {}
  method2() {}
  destroy() {}
}
```

### Migration Plan
1. [ ] Create new module at `[NEW_PATH]`
2. [ ] Add comprehensive tests
3. [ ] Update Location 1 to use new module
4. [ ] Update Location 2 to use new module
5. [ ] Update Location 3 to use new module
6. [ ] Verify no behavioral changes
7. [ ] Delete duplicated code

### Documentation Required
- [ ] README with usage examples
- [ ] TypeScript types / JSDoc
- [ ] Migration guide for existing usages
- [ ] Changelog entry

---

## Example: Duplicate Date Formatting → Shared Utility

### Before (3 locations)
```typescript
// components/OrderCard.tsx
const formatted = new Date(order.date).toLocaleDateString('en-US', {
  year: 'numeric', month: 'short', day: 'numeric'
});

// components/InvoiceTable.tsx
const formatted = new Date(invoice.createdAt).toLocaleDateString('en-US', {
  year: 'numeric', month: 'short', day: 'numeric'
});

// hooks/useActivityFeed.ts
const formatted = new Date(activity.timestamp).toLocaleDateString('en-US', {
  year: 'numeric', month: 'short', day: 'numeric'
});
```

### After
```typescript
// lib/date-format.ts
export type DateFormatStyle = 'short' | 'medium' | 'long' | 'relative';

export function formatDate(
  date: Date | string | number,
  style: DateFormatStyle = 'medium',
  locale: string = 'en-US'
): string {
  const d = date instanceof Date ? date : new Date(date);
  
  const options: Intl.DateTimeFormatOptions = 
    style === 'short'   ? { year: 'numeric', month: 'short', day: 'numeric' } :
    style === 'medium'  ? { year: 'numeric', month: 'long', day: 'numeric' } :
    style === 'long'    ? { year: 'numeric', month: 'long', day: 'numeric', weekday: 'long' } :
    /* relative */      null;
  
  if (style === 'relative') {
    const diff = Date.now() - d.getTime();
    const days = Math.floor(diff / 86400000);
    if (days === 0) return 'Today';
    if (days === 1) return 'Yesterday';
    if (days < 7) return `${days} days ago`;
    return d.toLocaleDateString(locale, { year: 'numeric', month: 'short', day: 'numeric' });
  }
  
  return d.toLocaleDateString(locale, options);
}

// Usage
import { formatDate } from '@/lib/date-format';
formatDate(order.date);           // "Jan 15, 2024"
formatDate(order.date, 'short');  // "Jan 15, 2024"
formatDate(activity.ts, 'relative'); // "2 days ago"
```

---

## Extraction Decision Matrix

| Situation | Extract? | Approach |
|-----------|----------|----------|
| Exact duplicate, 2+ locations | ✅ Yes | Function/hook/util |
| Similar logic, different params | ✅ Yes | Parameterized function |
| Similar logic, different types | ⚠️ Maybe | Generics or separate fns |
| One-off, unlikely to reuse | ❌ No | Keep inline, add comment |
| Framework-specific coupling | ⚠️ Maybe | Adapter pattern |

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>