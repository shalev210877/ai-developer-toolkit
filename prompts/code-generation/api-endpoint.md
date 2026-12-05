# API Endpoint Implementation Prompt Template

Use this for creating RESTful or GraphQL endpoints with proper validation, error handling, and documentation.

---

## Template

```markdown
## Role
You are a Backend Engineer specializing in [LANGUAGE/FRAMEWORK] API design.

## Task
Create API Endpoint: **[METHOD] /api/v1/[RESOURCE]/[ACTION]**

### Specification
| Property | Value |
|----------|-------|
| Method | [GET/POST/PUT/PATCH/DELETE] |
| Path | `/api/v1/[resource]/[action]` |
| Auth Required | [YES/NO - specify role if yes] |
| Rate Limit | [e.g., 100 req/min per IP] |

### Request
**Body** (for POST/PUT/PATCH):
```json
{
  "field1": "type - description - required/optional",
  "field2": "type - description - required/optional"
}
```

**Query Parameters** (for GET):
| Param | Type | Required | Description |
|-------|------|----------|-------------|
| `page` | integer | No | Page number (default: 1) |
| `limit` | integer | No | Items per page (default: 20, max: 100) |

### Response
**Success (200/201)**:
```json
{
  "success": true,
  "data": { ... },
  "meta": { "page": 1, "total": 100 }
}
```

**Error Responses**:
| Code | Scenario |
|------|----------|
| 400 | Validation failed |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not found |
| 409 | Conflict (duplicate) |
| 422 | Business logic violation |
| 429 | Rate limited |
| 500 | Server error |

### Business Logic
1. [STEP 1: Validate input]
2. [STEP 2: Check permissions]
3. [STEP 3: Execute core logic]
4. [STEP 4: Return formatted response]

### Validation Rules
- `field1`: [RULES - e.g., required, string, min:3, max:100, unique:users.email]
- `field2`: [RULES]

### Tests Required
- [ ] Happy path with valid input
- [ ] Validation errors for each field
- [ ] Auth/permission checks
- [ ] Edge cases (empty results, pagination boundaries)
- [ ] Rate limiting behavior

---

## Example: Create User Endpoint

### Specification
| Property | Value |
|----------|-------|
| Method | POST |
| Path | `/api/v1/users` |
| Auth Required | Yes (Admin) |
| Rate Limit | 50 req/min |

### Request Body
```json
{
  "email": "string - user email - required - unique",
  "name": "string - full name - required - min:2, max:100",
  "role": "string - enum: [user, admin] - optional - default: user"
}
```

### Business Logic
1. Validate request body with Zod schema
2. Check if user has `admin` role
3. Check if email already exists → 409 if yes
4. Hash password (if provided) or generate invite token
5. Create user record
6. Send welcome/invitation email (async)
7. Return 201 with user data (exclude password/hash)

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>