# Architecture Decision Record (ADR) Prompt Template

Use this to document significant architectural decisions with context, trade-offs, and consequences.

---

## Template

```markdown
# ADR-[NNN]: [SHORT TITLE IN IMPERATIVE MOOD]

**Date**: [YYYY-MM-DD]
**Status**: [PROPOSED | ACCEPTED | SUPERSEDED | DEPRECATED]
**Deciders**: [NAMES/ROLES]
**Consulted**: [NAMES/ROLES]

---

## Context

[Describe the situation requiring a decision. What is the problem? What forces are at play? Link to related issues, PRs, or discussions.]

### Problem Statement
[Clear, concise statement of what needs to be decided.]

### Constraints
- **Technical**: [e.g., must support 10k RPS, <100ms p99]
- **Organizational**: [e.g., team has no Go experience, 2-week deadline]
- **Compliance**: [e.g., GDPR, SOC2, data residency]
- **Budget**: [e.g., managed services only, no new vendor contracts]

---

## Decision

**We will [ACTION] because [JUSTIFICATION].**

### Chosen Option: [OPTION NAME]

[Detailed description of the chosen approach, including key implementation details.]

---

## Alternatives Considered

| Option | Pros | Cons | Verdict |
|--------|------|------|---------|
| [OPTION A] | [PRO 1], [PRO 2] | [CON 1], [CON 2] | Rejected: [REASON] |
| [OPTION B] | [PRO 1], [PRO 2] | [CON 1], [CON 2] | Rejected: [REASON] |
| [OPTION C - CHOSEN] | [PRO 1], [PRO 2] | [CON 1], [CON 2] | **Accepted** |

---

## Consequences

### Positive
- [BENEFIT 1]: [IMPACT]
- [BENEFIT 2]: [IMPACT]

### Negative (Trade-offs)
- [DRAWBACK 1]: [MITIGATION STRATEGY]
- [DRAWBACK 2]: [MITIGATION STRATEGY]

### Risks
| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| [RISK 1] | [HIGH/MED/LOW] | [HIGH/MED/LOW] | [MITIGATION] |
| [RISK 2] | [HIGH/MED/LOW] | [HIGH/MED/LOW] | [MITIGATION] |

---

## Implementation Plan

1. [STEP 1] — [OWNER] — [DEADLINE]
2. [STEP 2] — [OWNER] — [DEADLINE]
3. [STEP 3] — [OWNER] — [DEADLINE]

### Rollback Plan
[If this decision proves wrong, how do we revert? What's the cost?]

---

## Validation

- [ ] Prototype/Spike completed
- [ ] Load tested at [X]% expected scale
- [ ] Security review passed
- [ ] Cost projection validated
- [ ] Team trained / docs updated

---

## Related ADRs
- ADR-[NNN]: [TITLE] — [RELATIONSHIP]
- ADR-[NNN]: [TITLE] — [RELATIONSHIP]

---

## References
- [LINK 1] — [DESCRIPTION]
- [LINK 2] — [DESCRIPTION]

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
Co-Authored-By: Claude Code <noreply@anthropic.com>