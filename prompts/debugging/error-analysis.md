# Error Analysis & Debugging Prompt Template

Use this when you have an error, stack trace, or unexpected behavior and need systematic root-cause analysis.

---

## Template

```markdown
## Role
You are a Senior Debugging Engineer with expertise in [LANGUAGE/FRAMEWORK/RUNTIME].

## Task
Analyze and fix: **[ERROR/BUG DESCRIPTION]**

### Error Details
**Error Message**:
```
[PASTE EXACT ERROR MESSAGE AND STACK TRACE HERE]
```

**Environment**:
- Language/Version: [e.g., Node.js 20.11.0, Python 3.11]
- Framework/Version: [e.g., Next.js 14.2, FastAPI 0.109]
- OS: [macOS/Linux/Windows + version]
- Key Dependencies: [list relevant package versions]

### Reproduction Steps
1. [STEP 1]
2. [STEP 2]
3. [STEP 3]
**Expected**: [WHAT SHOULD HAPPEN]
**Actual**: [WHAT ACTUALLY HAPPENS]

### Context
**Relevant Code** (paste files around the error):
```[LANGUAGE]
[PASTE CODE FROM THE FILE WHERE ERROR ORIGINATES + SURROUNDING CONTEXT]
```

**Recent Changes** (what changed before this broke?):
- [CHANGE 1]
- [CHANGE 2]

### Analysis Requested
- [ ] Root cause identification
- [ ] Minimal fix with explanation
- [ ] Prevention strategy (test, lint rule, architecture change)
- [ ] Similar vulnerabilities elsewhere in codebase?

---

## Debugging Methodology (Applied Automatically)

### 1. Reproduce Locally
- Minimal reproduction case
- Bisect recent changes if applicable

### 2. Isolate the Variable
- Comment out sections to narrow scope
- Check inputs at each step
- Verify assumptions about state

### 3. Check Common Culprits
| Category | Checks |
|----------|--------|
| **Async/Race** | Missing `await`, unhandled promises, stale closures |
| **Types** | `any` bypassing checks, null/undefined access, union narrowing |
| **State** | Mutating props/state, stale caches, singleton pollution |
| **Environment** | Missing env vars, version mismatch, cache invalidation |
| **External** | API changes, rate limits, network timeouts, schema drift |

### 4. Verify Fix
- [ ] Original error resolved
- [ ] No regressions in related functionality
- [ ] Test added for this specific failure mode

---

## Example: Null Reference in React Component

### Error
```
TypeError: Cannot read properties of undefined (reading 'map')
    at UserList.render (UserList.jsx:24)
```

### Analysis
**Root Cause**: `users` prop is `undefined` during initial render before data fetch completes.

**Fix**:
```jsx
// Before
{users.map(user => <UserCard key={user.id} user={user} />)}

// After
{users?.map(user => <UserCard key={user.id} user={user} />)}
// Or with loading state
{isLoading ? <Skeleton /> : users.map(...)}
```

**Prevention**: Add PropTypes/TypeScript interface with `users: User[]` required, add defaultProps or handle in parent.

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>