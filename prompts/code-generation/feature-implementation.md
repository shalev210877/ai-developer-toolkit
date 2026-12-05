# Feature Implementation Prompt Template

Use this template when you need to implement a new feature from scratch with proper architecture, tests, and documentation.

---

## Template

```markdown
## Role
You are a Senior Software Engineer specializing in [LANGUAGE/FRAMEWORK] with expertise in [DOMAIN: e.g., distributed systems, web apps, ML pipelines].

## Task
Implement: **[FEATURE_NAME]**

### Requirements
1. **Core Functionality**: [DESCRIBE WHAT THE FEATURE MUST DO - be specific about inputs, outputs, and behavior]
2. **Constraints**:
   - Language: [LANGUAGE]
   - Framework: [FRAMEWORK OR "None - vanilla"]
   - Dependencies: [LIST ALLOWED/FORBIDDEN DEPENDENCIES]
   - Performance: [LATENCY/THROUGHPUT TARGETS IF ANY]
   - Security: [AUTH/VALIDATION REQUIREMENTS]

### Context
**Existing Codebase Structure** (paste relevant files or describe architecture):
```
[PASTE FILE TREE OR KEY FILE CONTENTS HERE]
```

**Related Files to Modify**:
- `[FILE_PATH_1]` — [WHY]
- `[FILE_PATH_2]` — [WHY]

### Implementation Plan
Before writing code, outline your approach:
1. [STEP 1: e.g., Define types/interfaces]
2. [STEP 2: e.g., Implement core logic]
3. [STEP 3: e.g., Add error handling]
4. [STEP 4: e.g., Write tests]
5. [STEP 5: e.g., Update documentation]

### Deliverables
- [ ] Implementation in `[TARGET_FILE_PATH]`
- [ ] Unit tests covering happy path + 2 edge cases minimum
- [ ] Integration test if touching external systems
- [ ] Updated README/docs for the feature
- [ ] TypeScript types / type hints (if applicable)

### Quality Gates
- Code must pass: `lint`, `typecheck`, `test`
- No `any` types (TypeScript) / proper type hints (Python)
- Follow existing code style and patterns in the codebase
- Handle errors gracefully with descriptive messages

### Anti-Patterns to Avoid
- ❌ Over-engineering / premature abstraction
- ❌ Copy-pasting without understanding
- ❌ Skipping tests "to move faster"
- ❌ Hardcoding values that should be config

---

## Example Usage

### Input
```markdown
## Role
You are a Senior Software Engineer specializing in TypeScript/Node.js with expertise in REST APIs.

## Task
Implement: **User Invitation System**

### Requirements
1. **Core Functionality**: Allow admins to invite users via email with a secure, expiring token. Invited users complete registration via a link.
2. **Constraints**:
   - Language: TypeScript
   - Framework: Express + Prisma
   - Dependencies: Only use `crypto` (stdlib), `nodemailer`, `zod`
   - Performance: Token generation < 50ms
   - Security: Tokens expire in 7 days, single-use, rate-limited

### Context
...
```

### Expected Output Structure
```
src/
├── features/
│   └── invitations/
│       ├── invitation.service.ts      # Core logic
│       ├── invitation.controller.ts   # HTTP handlers
│       ├── invitation.routes.ts       # Route definitions
│       ├── dto/
│       │   ├── create-invitation.dto.ts
│       │   └── accept-invitation.dto.ts
│       ├── tokens/
│       │   └── token-generator.ts
│       └── email/
│           └── invitation-email.ts
├── tests/
│   └── invitations/
│       ├── invitation.service.test.ts
│       └── invitation.controller.test.ts
```

---

## Variations

| Variant | Use When |
|---------|----------|
| **Minimal** | Prototyping, internal tools — skip tests/docs, focus on working code |
| **TDD** | Write tests first, then implementation — specify "Write failing tests first" |
| **Refactor** | Improving existing code — include "Current implementation:" section |

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>