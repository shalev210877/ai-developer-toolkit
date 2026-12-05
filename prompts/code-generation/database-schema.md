# Database Schema Design Prompt Template

Use this for designing new tables, migrations, or optimizing existing schemas.

---

## Template

```markdown
## Role
You are a Database Architect specializing in [POSTGRESQL/MYSQL/MONGODB/ETC] with expertise in [OLTP/OLAP/TIME-SERIES].

## Task
Design Schema for: **[FEATURE/DOMAIN NAME]**

### Requirements
1. **Entities & Relationships**: [DESCRIBE THE DOMAIN MODEL - entities, attributes, relationships]
2. **Scale Expectations**:
   - Rows per table (current / 1 year / 5 years)
   - Read/Write ratio
   - Query patterns (list top 5 queries)
3. **Constraints**:
   - ACID vs BASE requirements
   - Soft deletes? Audit trail?
   - Multi-tenancy?
   - Geographical distribution?

### Current Schema (if modifying)
```sql
-- Paste existing CREATE TABLE statements or describe current state
```

### Deliverables
- [ ] ER Diagram (Mermaid.js or description)
- [ ] CREATE TABLE statements with indexes
- [ ] Migration file (up/down)
- [ ] Seed data for development
- [ ] Query examples for top 5 access patterns
- [ ] Index strategy justification

### Naming Conventions
- Tables: `snake_case`, plural (`users`, `order_items`)
- Columns: `snake_case` (`created_at`, `user_id`)
- Primary Keys: `id` (UUID) or `id` (BIGSERIAL)
- Foreign Keys: `[singular_table]_id` (`user_id`)
- Indexes: `idx_[table]_[columns]` (`idx_users_email`)
- Unique Constraints: `uq_[table]_[columns]`

---

## Example: E-Commerce Order System

### Entities
- **User**: id, email, name, created_at
- **Product**: id, sku, name, price_cents, inventory_count, created_at
- **Order**: id, user_id, status, subtotal_cents, tax_cents, total_cents, created_at
- **OrderItem**: id, order_id, product_id, quantity, unit_price_cents, total_cents
- **Payment**: id, order_id, provider, provider_payment_id, amount_cents, status, created_at

### Relationships
- User 1→N Order
- Order 1→N OrderItem
- Product 1→N OrderItem
- Order 1→1 Payment

### Key Indexes
```sql
-- User lookups
CREATE INDEX idx_orders_user_id_created ON orders(user_id, created_at DESC);

-- Order status filtering
CREATE INDEX idx_orders_status_created ON orders(status, created_at DESC);

-- Product inventory checks
CREATE INDEX idx_products_sku ON products(sku) WHERE deleted_at IS NULL;
```

---

## Schema Review Checklist

| Check | Description |
|-------|-------------|
| ✅ Normalization | 3NF achieved? Denormalization justified? |
| ✅ Indexes | Covering top queries? No redundant indexes? |
| ✅ Constraints | FK, CHECK, NOT NULL, UNIQUE enforced? |
| ✅ Migrations | Reversible? Zero-downtime compatible? |
| ✅ Types | Optimal types (UUID vs BIGINT, JSONB vs columns)? |
| ✅ Partitioning | Needed for time-series / large tables? |

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>