# Logic Bug Finder Prompt Template

Use this when code runs without errors but produces wrong results—off-by-one, edge cases, state mutations, race conditions.

---

## Template

```markdown
## Role
You are a Logic Verification Specialist with expertise in formal reasoning and [LANGUAGE].

## Task
Find logic bugs in: **[FUNCTION/MODULE NAME]**

### Code Under Review
```[LANGUAGE]
[PASTE THE COMPLETE FUNCTION OR MODULE]
```

### Specification (What It SHOULD Do)
- **Input**: [DESCRIBE VALID INPUTS, TYPES, CONSTRAINTS]
- **Output**: [DESCRIBE EXPECTED OUTPUT FOR EACH INPUT CLASS]
- **Invariants**: [PROPERTIES THAT MUST ALWAYS HOLD]
- **Edge Cases**: [BOUNDARY CONDITIONS, EMPTY INPUTS, NULLS, MAX VALUES]

### Suspected Issues (if any)
- [ ] Off-by-one in loop/array access
- [ ] Floating-point precision
- [ ] Integer overflow/underflow
- [ ] Race condition / non-atomic operations
- [ ] Incorrect boolean logic (De Morgan's law violations)
- [ ] State mutation leaking between calls
- [ ] Cache invalidation missed
- [ ] Timezone/date handling
- [ ] Regex catastrophic backtracking

### Verification Requested
- [ ] Trace through with concrete examples (provide 3-5 test cases)
- [ ] Identify all code paths and their outputs
- [ ] Prove or disprove each invariant
- [ ] Suggest property-based tests to catch regressions

---

## Systematic Analysis Method

### 1. Control Flow Enumeration
List every distinct path through the code:
- Happy path
- Each early return
- Each exception handler
- Loop: 0 iterations, 1 iteration, N iterations

### 2. State Transition Table
| Input State | Preconditions | Code Path | Output State | Postconditions Met? |
|-------------|---------------|-----------|--------------|---------------------|

### 3. Boundary Value Testing
For each numeric/collection input, test:
- Min, Min+1, Nominal, Max-1, Max
- Empty, Single element, Large collection

### 4. Invariant Checking
Assert these at function entry/exit and loop headers:
```typescript
// Example invariants
assert(input.length >= 0);
assert(result.length === input.length);  // 1:1 mapping
assert(result.every(x => x > 0));        // All positive
```

---

## Example: Buggy Discount Calculator

### Code
```python
def calculate_discount(price: float, quantity: int, is_member: bool) -> float:
    discount = 0.0
    if quantity >= 10:
        discount += 0.10
    if quantity >= 50:
        discount += 0.15  # BUG: Should be 0.20 total, not 0.25
    if is_member:
        discount += 0.05
    return price * (1 - discount)
```

### Analysis
**Bug**: Stacking discounts incorrectly. At quantity 50+, member gets 30% (10+15+5) instead of intended 25%.

**Fix**:
```python
def calculate_discount(price: float, quantity: int, is_member: bool) -> float:
    if quantity >= 50:
        base_discount = 0.20
    elif quantity >= 10:
        base_discount = 0.10
    else:
        base_discount = 0.0
    
    member_bonus = 0.05 if is_member else 0.0
    total_discount = min(base_discount + member_bonus, 0.25)  # Cap at 25%
    return price * (1 - total_discount)
```

**Tests Added**:
```python
assert calculate_discount(100, 9, False) == 100      # No discount
assert calculate_discount(100, 10, False) == 90      # 10%
assert calculate_discount(100, 50, False) == 80      # 20%
assert calculate_discount(100, 50, True) == 75       # 25% (capped)
assert calculate_discount(100, 100, True) == 75      # Still 25% (capped)
```

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>