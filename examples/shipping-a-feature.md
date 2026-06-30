---
tags: [project, shellshift, examples, end-to-end]
parent: [[00-overview]]
status: draft
---

# Example — Shipping a Feature (End-to-end)

> Энэ жишээ нь **бүх team agent хэрхэн хамтарч feature ship** хийхийг харуулна.

## Feature idea

- Marketing page дээр **Newsletter subscribe** нэмэх
- Subscriber бүр double-opt-in workflow-т орно

## Actors (default pipeline)

- `product-planner` — requirements + acceptance criteria
- `fullstack-engineer` — DB schema + API + server logic
- `ui-ux-designer` — form UX + interaction states + accessibility
- `qa-engineer` — unit/integration/E2E tests + edge cases
- `code-reviewer` — diff review
- `security-auditor` — auth/threat model review (зөвхөн шаардлагатай үед)
- `devops-engineer` — deploy/config
- `technical-writer` — README / API docs / ADR (сүүлд)

## Timeline

### 1) product-planner → fullstack-engineer

**Inputs:** user story, acceptance criteria.

**Planner output (RFC sketch):**
- DB model: `Newsletter` / `Subscriber`
- API: `POST /subscribe` (Zod validated)
- Email: double opt-in token (24h expiry)
- Rate limit: 5/min per IP

**Handoff contract:** domain agent юу хийхийг яг зааж өгнө.

---

### 2) fullstack-engineer → ui-ux-designer

Fullstack builds:
- DB schema + migrations
- API endpoint / server action
- Return shape contract

**Hand off:** UI-д юу рүү sign/submit хийх, error mapping ямар байгааг хэлнэ.

---

### 3) ui-ux-designer → qa-engineer

UI implements:
- Accessible form (labels, aria-describedby)
- Loading/empty/error/success states
- Disabled state while pending

**Hand off:** QA-д validated UX states дээр assertions бичих боломж өгнө.

---

### 4) qa-engineer → code-reviewer

QA verifies:
- Unit/integration: input validation + duplicates + error mapping
- E2E: Playwright submit flow + edge cases
- Race conditions: double submit handling

**Hand off:**
- Test summary
- Bugs found (if any)

---

### 5) code-reviewer → security-auditor (if needed) → devops-engineer

- Code review confirms correctness/perf/readability.
- Security audit only if auth/PII/public API/integration changes exist.
- Devops deploys & sets env/config.

---

### 6) technical-writer (optional)

- Adds README section: how to configure tokens/email provider
- Adds API docs snippet
- (Optional) ADR about double-opt-in choice & tradeoffs

## Acceptance criteria (example)

- Subscribe form submits and shows success state
- Invalid email shows error message + focuses correct field
- Duplicate subscribe returns user-friendly error (no 500)
- Double-submit doesn’t create inconsistent DB state
- Rate limit returns throttling UX

## Verification checklist (example)

- `pnpm typecheck` → ✅
- `pnpm test` → ✅
- `pnpm test:e2e` → ✅
- Browser smoke: loading/error/success states manually checked

