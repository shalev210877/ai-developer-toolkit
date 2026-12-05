# Performance Optimization Prompt Template

Use this when you have working code that's too slow, uses too much memory, or doesn't scale.

---

## Template

```markdown
## Role
You are a Performance Engineer specializing in [LANGUAGE/RUNTIME] optimization.

## Task
Optimize: **[COMPONENT/FUNCTION/QUERY NAME]**

### Current Performance
| Metric | Current | Target |
|--------|---------|--------|
| Latency (p50/p95/p99) | [e.g., 200/800/2000ms] | [e.g., <100/300/500ms] |
| Throughput | [req/sec or ops/sec] | [target] |
| Memory | [MB/GB] | [target] |
| CPU | [%] | [target] |

### Profiling Data (attach if available)
- [ ] Flame graph
- [ ] Heap snapshot
- [ ] Query EXPLAIN ANALYZE
- [ ] Network waterfall
- [ ] Custom benchmarks

### Code to Optimize
```[LANGUAGE]
[PASTE THE SPECIFIC FUNCTION, QUERY, OR MODULE]
```

### Constraints
- [ ] Must maintain exact same output/behavior
- [ ] Cannot change public API
- [ ] Budget: [TIME/COMPLEXITY BUDGET]
- [ ] Tech stack locked: [YES/NO - if no, what can change?]

### Optimization Areas to Explore
- [ ] Algorithmic complexity (O(n) → O(log n))
- [ ] Caching (Redis, in-memory, CDN, query result)
- [ ] Database (indexes, query rewrite, denormalization, connection pooling)
- [ ] Concurrency (connection pools, worker threads, async patterns)
- [ ] Serialization (JSON → Protocol Buffers, compression)
- [ ] Bundle size (code splitting, tree shaking, dynamic imports)
- [ ] Rendering (virtualization, memoization, SSR/SSG)

---

## Optimization Checklist

### Database
- [ ] EXPLAIN ANALYZE shows sequential scans → add indexes
- [ ] N+1 queries → batch/join or DataLoader pattern
- [ ] Wide rows → vertical partitioning or JSONB
- [ ] Missing connection pooling

### Application
- [ ] Hot path allocations → object pooling, reuse buffers
- [ ] Synchronous I/O in async context → make async
- [ ] Unnecessary recomputation → memoize/cached
- [ ] Blocking event loop → offload to worker threads

### Frontend
- [ ] Large bundle → code split by route/feature
- [ ] Re-renders → React.memo, useMemo, useCallback
- [ ] Large lists → react-window / virtualization
- [ ] Images → WebP, lazy loading, responsive sizes

---

## Example: Slow API Endpoint

### Before
```typescript
// GET /api/orders?userId=123
app.get('/api/orders', async (req, res) => {
  const orders = await prisma.order.findMany({
    where: { userId: req.query.userId },
    include: { items: { include: { product: true } } }
  });
  res.json(orders);
});
// Problems: No pagination, N+1 via include, no index on userId
```

### After
```typescript
// Paginated, indexed, optimized
app.get('/api/orders', async (req, res) => {
  const { userId, page = 1, limit = 20 } = req.query;
  const [orders, total] = await Promise.all([
    prisma.order.findMany({
      where: { userId },
      skip: (page - 1) * limit,
      take: limit,
      orderBy: { createdAt: 'desc' },
      select: { id: true, status: true, totalCents: true, createdAt: true, items: { select: { quantity: true, product: { select: { name: true } } } } }
    }),
    prisma.order.count({ where: { userId } })
  ]);
  res.json({ data: orders, meta: { page, limit, total } });
});

// Migration: CREATE INDEX idx_orders_user_created ON orders(user_id, created_at DESC);
```

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>