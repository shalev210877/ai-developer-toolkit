# Improve Testability Prompt Template

Use this when code is hard to test due to tight coupling, hidden dependencies, or side effects.

---

## Template

```markdown
## Role
You are a Testability Engineer specializing in dependency injection, pure functions, and test doubles.

## Task
Refactor for testability: **[MODULE/CLASS NAME]**

### Current Code
```[LANGUAGE]
[PASTE THE CODE THAT'S HARD TO TEST]
```

### Testability Issues Identified
- [ ] Direct instantiation of dependencies (`new Database()`)
- [ ] Static method calls (`Config.get()`, `Logger.error()`)
- [ ] Global state mutation (`process.env`, singletons)
- [ ] Side effects in constructors
- [ ] I/O in pure logic functions (file, network, DB, clock)
- [ ] Large private methods that can't be tested in isolation
- [ ] Time-dependent logic (`Date.now()`, `setTimeout`)

### Required Test Scenarios
| Scenario | Current Difficulty | Target Difficulty |
|----------|-------------------|-------------------|
| Happy path | [EASY/HARD/IMPOSSIBLE] | Easy |
| Error handling | [EASY/HARD/IMPOSSIBLE] | Easy |
| Edge case: [DESCRIBE] | [EASY/HARD/IMPOSSIBLE] | Easy |
| Integration boundary | [EASY/HARD/IMPOSSIBLE] | Medium |

### Refactoring Patterns to Apply

#### 1. Dependency Injection
```typescript
// Before: Hardcoded dependency
class UserService {
  private db = new Database();  // ❌ Can't mock
  async getUser(id) { return this.db.find(id); }
}

// After: Injected dependency
interface UserRepository { find(id: string): Promise<User>; }

class UserService {
  constructor(private userRepo: UserRepository) {}  // ✅ Mockable
  async getUser(id) { return this.userRepo.find(id); }
}

// Test
const mockRepo = { find: jest.fn().mockResolvedValue(user) };
const service = new UserService(mockRepo);
```

#### 2. Pure Functions for Logic
```typescript
// Before: Logic mixed with I/O
async function processOrder(orderId) {
  const order = await db.orders.find(orderId);
  const total = calculateTotal(order.items);  // Pure logic buried
  await payment.charge(order.userId, total);
  await db.orders.update(orderId, { status: 'paid' });
}

// After: Separate pure logic
function calculateTotal(items: OrderItem[]): number {  // ✅ Testable in isolation
  return items.reduce((sum, i) => sum + i.price * i.quantity, 0);
}

async function processOrder(orderId, deps: { db, payment, calculateTotal }) {
  const order = await deps.db.orders.find(orderId);
  const total = deps.calculateTotal(order.items);
  await deps.payment.charge(order.userId, total);
  await deps.db.orders.update(orderId, { status: 'paid' });
}
```

#### 3. Clock/Time Abstraction
```typescript
// Before: Direct Date.now()
function isTokenExpired(token) {
  return Date.now() > token.expiresAt;  // ❌ Can't test expiry
}

// After: Injected clock
interface Clock { now(): number; }

function isTokenExpired(token, clock: Clock) {
  return clock.now() > token.expiresAt;
}

// Test
const fixedClock = { now: () => 1000000 };
expect(isTokenExpired(token, fixedClock)).toBe(true);
```

#### 4. Configuration as Parameter
```typescript
// Before: Global config
const API_URL = process.env.API_URL;  // ❌ Must set env in tests

// After: Config object
interface Config { apiUrl: string; timeout: number; }

function createApiClient(config: Config) { ... }

// Test
createApiClient({ apiUrl: 'http://localhost:3000', timeout: 100 });
```

---

## Testability Scorecard

Score each module (0-10) on:
| Dimension | Question |
|-----------|----------|
| **Isolation** | Can I test this without DB/network/fs? |
| **Control** | Can I trigger every code path? |
| **Observability** | Can I verify outputs and side effects? |
| **Speed** | Do unit tests run in <10ms each? |
| **Determinism** | Same input → same output, always? |

**Target**: ≥8 on all dimensions for core logic.

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>