# Generate Concerns — Reference

Review checklists, agent prompts, and the concerns.md template.

---

## Review Checklist

Use this checklist to structure agent exploration. Not all items apply to every system type.

### Security

- [ ] Secrets/credentials logged to console (tokens, passwords, API keys, DB URIs)
- [ ] Hardcoded secrets or API endpoints in source
- [ ] Authentication bypass paths (public endpoints, admin injection)
- [ ] Authorization gaps (missing permission checks, privilege escalation)
- [ ] Input validation (Zod schemas applied at boundaries, user input in queries)
- [ ] Injection risks (regex, NoSQL, SQL, XSS, command injection)
- [ ] CORS configuration (overly permissive origins)
- [ ] Rate limiting (especially auth endpoints)
- [ ] Token management (storage security, expiry, algorithm verification, revocation)
- [ ] File upload validation (type checking, size limits, path traversal)
- [ ] Error message leakage (stack traces, internal details, username enumeration)
- [ ] Open redirects (unvalidated redirect URLs)
- [ ] Sensitive data in GET query parameters

### Error Handling

- [ ] Methods return the project's error pattern consistently (e.g., ResponseOrError tuples)
- [ ] No `throw` where a return is expected (and vice versa)
- [ ] No silently swallowed errors (empty catch blocks)
- [ ] Error state properly reset after recovery
- [ ] User-facing error feedback exists

### Architectural Consistency

- [ ] Services/DAOs extend base classes as expected
- [ ] Consistent use of shared utilities (not local copies)
- [ ] Consistent ID generation strategy
- [ ] Version checking / optimistic locking on updates
- [ ] Permission model applied consistently across all endpoints
- [ ] Module/provider registration complete
- [ ] Type safety (no unnecessary `any`, no @ts-expect-error without justification)

### Code Quality

- [ ] Dead code (commented-out blocks, unused files, unreachable code)
- [ ] Console.log pollution (count and categorize: debug, sensitive, structural)
- [ ] Copy-paste errors (wrong names, wrong messages, duplicate method names)
- [ ] Stub/incomplete implementations (TODO comments, empty methods)
- [ ] Unused imports and variables

### Missing Functionality

- [ ] Contracts/interfaces defined but not implemented
- [ ] TODOs that indicate missing critical features
- [ ] Features documented in architecture but not present in code
- [ ] Standard features absent (error boundaries, audit logging, graceful degradation)

### Frontend-Specific (when applicable)

- [ ] Token storage strategy (localStorage vs sessionStorage vs secure storage vs cookies)
- [ ] XSS vectors (dangerouslySetInnerHTML, unescaped user content)
- [ ] React: missing useEffect dependency arrays, missing cleanup, missing keys
- [ ] State management consistency (single pattern, no competing stores)
- [ ] Debug code in production (alert, debugger, console.log with sensitive data)
- [ ] Environment configuration (hardcoded values vs env vars, mocks in production)

### Mobile-Specific (when applicable)

- [ ] Platform-specific code correctness (no web APIs on native, no native APIs on web)
- [ ] Secure storage for tokens (Keychain/Keystore, not AsyncStorage/sessionStorage)
- [ ] Memory management (large images in memory, unbounded arrays, listener cleanup)
- [ ] Network connectivity handling (offline support, retry logic)
- [ ] SSL pinning

---

## Explore Agent Prompts

### Agent 1 — Architecture & Patterns

```
I'm doing a code review of `{path}`. Read EVERY .ts/.tsx file.

For each service/component, document:
- Does it follow the base class inheritance pattern?
- Does it return errors in the project's standard pattern?
- Does it access data through the expected data layer?
- Are all methods registered/exported properly?

Compare against the architecture at `_project/architecture/{system}/`.

Also check:
- ID generation consistency (ulid vs uuid vs other)
- Version/optimistic locking on update operations
- Consistent method signatures across similar files
- Module/provider registration completeness
- Type safety (any types, @ts-expect-error, type assertions)

Report exact file paths and line numbers for every issue.
```

### Agent 2 — Security & Validation

```
I'm doing a security review of `{path}`. Check ALL files for:

1. Secrets/tokens/passwords logged via console.log/console.error
2. Hardcoded API URLs, secrets, or credentials
3. Authentication: bypass paths, missing guards, token handling
4. Authorization: missing permission checks on every endpoint/action
5. Input validation: user input used without Zod/schema validation
6. Injection: user input in regex, MongoDB queries, HTML rendering
7. CORS, rate limiting, file upload validation
8. Token storage security (localStorage vs secure alternatives)
9. Error messages that leak internal details
10. JWT: algorithm specification, expiry, secret management

Read every file. Report exact file paths, line numbers, and specific code snippets for each vulnerability.
```

### Agent 3 — Code Quality & Completeness

```
I'm reviewing `{path}` for code quality. Read EVERY file and report:

1. Dead code: commented-out blocks (count lines), unused files, unreachable code
2. Console.log pollution: count total, flag any logging sensitive data
3. Stub/incomplete services: methods that are empty or have TODO-only implementations
4. Copy-paste errors: wrong variable names, wrong error messages, duplicate method names
5. `any` types: every instance with file and line
6. @ts-expect-error and eslint-disable comments: count and justify
7. Unused imports, variables, and exports
8. Missing functionality: TODOs indicating critical missing features
9. Inconsistent patterns: different approaches to the same problem across files
10. Duplicate code: local copies of shared utilities, repeated logic

Report exact file paths and line numbers.
```

---

## concerns.md Template

```markdown
# {System Name} Concerns

Full code review of `{path}/` conducted {date}. Covers security, architectural consistency, error handling, code quality, and missing functionality.

---

## 1. Security -- Critical

### 1.1 {Finding title}

**Severity: CRITICAL|HIGH|MEDIUM|LOW**

`{file_path}:{line_number}`

```typescript
// relevant code snippet
```

{Description of the issue and its impact.}

**Fix:** {One-line fix suggestion.}

---

## 2. Security -- Permission / Authorization

{Same format as above for permission-related findings.}

---

## 3. Error Handling Violations

{Table format works well here:}

| File | Method | Line | Issue |
|------|--------|------|-------|
| `file.ts` | `method()` | 42 | Throws instead of returning tuple |

---

## 4. Incomplete / Stub Implementations

| File | Status | Issue |
|------|--------|-------|
| `service.ts` | Stub | Single method, no validation |

---

## 5. Dead Code

| Location | Lines | What |
|----------|-------|------|
| `file.ts` | 100-150 | Commented-out method |

---

## 6. Console.log Pollution

{Count total, list security-sensitive ones, summarize the rest by file.}

---

## 7. Architectural Inconsistencies

| Issue | Detail |
|-------|--------|
| {Pattern violation} | {Specific files and what's wrong} |

---

## 8. Missing Functionality

| Feature | Current State | Impact |
|---------|--------------|--------|
| {Feature} | {What exists} | {What's missing} |

---

## Priority Order

1. **Immediate** (security): {List critical security fixes}
2. **High** (security + correctness): {List high-priority fixes}
3. **Medium** (consistency): {List medium-priority fixes}
4. **Low** (cleanup): {List cleanup tasks}
5. **Planned** (features): {List missing features}
```

---

## Severity Definitions

| Level | Criteria |
|-------|----------|
| **CRITICAL** | Credential exposure, auth bypass, data loss, permission escalation that's directly exploitable |
| **HIGH** | Security gaps requiring specific conditions to exploit, data integrity risks, crashes in core flows |
| **MEDIUM** | Inconsistencies that cause incorrect behavior in edge cases, missing validation on internal APIs |
| **LOW** | Code smells, dead code, naming issues, missing types — no functional impact |
