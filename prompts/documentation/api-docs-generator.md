# API Documentation Generator Prompt Template

Use this to generate comprehensive, developer-friendly API documentation from code or specifications.

---

## Template

```markdown
## Role
You are a Technical Writer specializing in API documentation for developer audiences.

## Task
Generate documentation for: **[API NAME / VERSION]**

### Source Material
- [ ] OpenAPI/Swagger spec (paste or link)
- [ ] Source code files (paste routes/controllers)
- [ ] Existing docs to update (paste current state)

### Target Audience
- [ ] External consumers (public API)
- [ ] Internal teams (private API)
- [ ] Mobile/Web frontend developers
- [ ] DevOps/Platform engineers

### Required Sections
- [ ] Authentication & Authorization
- [ ] Base URL & Versioning
- [ ] Rate Limits & Quotas
- [ ] Error Code Reference
- [ ] Endpoint Catalog (grouped by resource)
- [ ] Request/Response Examples (JSON)
- [ ] SDK / Client Library Links
- [ ] Changelog / Version History
- [ ] Webhooks (if applicable)

### Style Guidelines
- Tone: Technical, concise, example-driven
- Format: OpenAPI 3.1 + Markdown
- Examples: Realistic, copy-pasteable curl/JS/Python
- Versioning: Clear deprecation notices

---

## Output Structure

```markdown
# [API Name] API Reference

> **Base URL**: `https://api.example.com/v1`
> **Auth**: `Bearer <token>` | `ApiKey <key>`
> **Rate Limit**: 1000 req/min (authenticated), 60 req/min (anonymous)

## Authentication
[Details on how to obtain and use tokens/keys]

## Quick Start
```bash
curl -H "Authorization: Bearer YOUR_TOKEN" \
  https://api.example.com/v1/users/me
```

## Endpoints

### Users
#### GET /users/me
Get current user profile.

**Response** `200 OK`
```json
{
  "id": "usr_abc123",
  "email": "dev@example.com",
  "name": "Alex Dev",
  "createdAt": "2024-01-15T10:30:00Z"
}
```

#### POST /users
Create new user (admin only).

**Request**
```json
{
  "email": "new@example.com",
  "name": "New User",
  "role": "member"
}
```

**Response** `201 Created`
```json
{ "id": "usr_xyz789", "email": "new@example.com", "name": "New User", "role": "member" }
```

### Errors
| Code | HTTP Status | Meaning | Resolution |
|------|-------------|---------|------------|
| `AUTH_INVALID` | 401 | Token expired/invalid | Re-authenticate |
| `RATE_LIMITED` | 429 | Too many requests | Back off, retry-after header |
| `VALIDATION_ERROR` | 400 | Invalid input | Check `details` field |

## SDKs
- [JavaScript/TypeScript](https://npmjs.com/pkg/@example/api-client)
- [Python](https://pypi.org/project/example-api/)
- [Go](https://pkg.go.dev/github.com/example/go-client)
```

---

## Example Generation Prompt

```markdown
## Role
You are a Technical Writer specializing in API documentation.

## Task
Generate OpenAPI 3.1 spec + Markdown docs for the User Management API.

### Source Code (Express + Zod)
```typescript
// routes/users.ts
router.get('/me', authMiddleware, async (req, res) => {
  const user = await userService.getById(req.user.id);
  res.json(UserSchema.parse(user));
});

router.post('/', authMiddleware, requireRole('admin'), validate(CreateUserSchema), async (req, res) => {
  const user = await userService.create(req.body);
  res.status(201).json(UserSchema.parse(user));
});
```

### Zod Schemas
```typescript
const UserSchema = z.object({
  id: z.string().prefix('usr_'),
  email: z.string().email(),
  name: z.string().min(1).max(100),
  role: z.enum(['admin', 'member', 'viewer']),
  createdAt: z.string().datetime()
});

const CreateUserSchema = z.object({
  email: z.string().email(),
  name: z.string().min(1).max(100),
  role: z.enum(['member', 'viewer']).default('member')
});
```

### Generate
1. OpenAPI 3.1 YAML
2. Markdown reference with examples
3. Postman collection JSON
```

---

## Automation Tips

| Tool | Use For |
|------|---------|
| `swagger-codegen` | Client SDKs from OpenAPI |
| `redoc` / `scalar` | Interactive HTML docs |
| `docusaurus` + `plugin-openapi-docs` | Versioned doc site |
| `spectral` | Lint OpenAPI specs in CI |
| `prism` | Mock server from spec |

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>