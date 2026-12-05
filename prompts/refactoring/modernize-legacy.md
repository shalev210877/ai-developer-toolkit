# Legacy Modernization Prompt Template

Use this when upgrading old codebases to modern patterns, language versions, or frameworks.

---

## Template

```markdown
## Role
You are a Modernization Architect specializing in [LANGUAGE] migration and technical debt reduction.

## Task
Modernize: **[MODULE/SYSTEM NAME]**

### Current State
- **Language Version**: [e.g., Python 3.7, JavaScript ES5, Java 8]
- **Framework**: [e.g., Express 3.x, Django 2.x, Rails 5]
- **Pain Points**: [WHY MODERNIZE - performance, security, hiring, maintainability]

### Target State
- **Language Version**: [e.g., Python 3.11, TypeScript 5.3, Java 21]
- **Framework**: [e.g., FastAPI, Next.js 14, Spring Boot 3]
- **Patterns**: [Functional, Reactive, Clean Architecture, etc.]

### Code to Modernize
```[LANGUAGE]
[PASTE THE LEGACY CODE - focus on one module at a time]
```

### Constraints
- [ ] Zero-downtime deployment required
- [ ] Must maintain API compatibility
- [ ] Can change internal implementation freely
- [ ] Test coverage: [CURRENT %] → Target: [TARGET %]
- [ ] Budget: [TIME/STORY POINTS]

### Modernization Checklist

#### Language Features
- [ ] Replace callbacks → async/await or Promises
- [ ] Replace var → const/let (JS) or type inference (TS)
- [ ] Add strict typing / type hints
- [ ] Use modern stdlib (Optional, Stream, Path, etc.)
- [ ] Remove deprecated APIs

#### Architecture
- [ ] Extract business logic from framework code
- [ ] Introduce dependency injection
- [ ] Separate: Controllers → Services → Repositories
- [ ] Add configuration management (env-based)
- [ ] Structured logging + correlation IDs

#### Testing
- [ ] Add unit tests for pure logic
- [ ] Add integration tests for boundaries
- [ ] Contract tests for APIs
- [ ] Property-based tests for complex logic

#### Safety
- [ ] Enable strict mode / strict TypeScript
- [ ] Add linting (ESLint, Ruff, Checkstyle)
- [ ] Add pre-commit hooks
- [ ] CI pipeline with quality gates

---

## Example: Express Callback Hell → Async/Await + Services

### Before (Legacy)
```javascript
// routes/users.js - Express 3 style
app.get('/users/:id', function(req, res) {
  db.getUser(req.params.id, function(err, user) {
    if (err) return res.status(500).send('DB error');
    if (!user) return res.status(404).send('Not found');
    
    db.getOrders(user.id, function(err, orders) {
      if (err) return res.status(500).send('DB error');
      
      paymentService.getPayments(user.id, function(err, payments) {
        if (err) return res.status(500).send('Payment error');
        
        res.json({ user, orders, payments });
      });
    });
  });
});
```

### After (Modern)
```typescript
// features/users/user.service.ts
export class UserService {
  constructor(
    private userRepo: UserRepository,
    private orderRepo: OrderRepository,
    private paymentClient: PaymentClient
  ) {}

  async getUserWithDetails(userId: string): Promise<UserDetailsDTO> {
    const [user, orders, payments] = await Promise.all([
      this.userRepo.findByIdOrThrow(userId),
      this.orderRepo.findByUserId(userId),
      this.paymentClient.getByUserId(userId)
    ]);
    return { user, orders, payments };
  }
}

// routes/users.ts
router.get('/:id', async (req, res, next) => {
  try {
    const data = await userService.getUserWithDetails(req.params.id);
    res.json(data);
  } catch (err) {
    next(err); // Centralized error handler
  }
});
```

---

## Migration Strategy: Strangler Fig

1. **Identify** a single bounded context
2. **Create** new implementation alongside old
3. **Route** traffic gradually (feature flags / router)
4. **Verify** parity with shadow traffic / canary
5. **Delete** old code
6. **Repeat**

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>