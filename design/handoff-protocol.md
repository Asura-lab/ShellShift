---
tags: [project, handoff, protocol, design]
parent: [[00-overview]]
status: draft
repo-file: 01-handoff.md (clone энэ файл → repo-д)
---

# Handoff Protocol

> Ажил хэрхэн дамждаг вэ. Repo-д `01-handoff.md` нэрээр хуулагдана.

---

## Гурван дүрэм

1. **Default pipeline:** domain agent → qa-engineer → code-reviewer → (security-auditor хэрэв шаардлагатай) → devops-engineer
2. **Хэзээ ч skip бүү хий** — бүр "жижиг" feature-д ч qa + review хийнэ
3. **Hand off = бичгээр** — [[team-principles]] дахь "Return results" форматаар

---

## Hand off формат

Ажил дуусахад бүх agent **дараах бүтэцтэй** response бичнэ:

```markdown
## ✅ What changed
- `src/api/subscribe.ts` — POST /subscribe handler with Zod validation
- `src/components/SubscribeForm.tsx` — Form with loading + error states
- `prisma/schema.prisma` — Newsletter table + indexes
- `tests/subscribe.test.ts` — 4 cases (happy, dup, invalid, rate-limit)

## 🧪 How I verified
- `pnpm typecheck` → ✅ pass
- `pnpm test src/api/subscribe` → ✅ 4/4 pass
- Browser: localhost:3000/subscribe → submit, see success toast ✅
- `pnpm build` → ✅ pass

## ⚠️ Known limitations / follow-ups
- Rate limiting: 5/min per IP (basic in-memory; upgrade to Redis for prod)
- Double-opt-in token: 24h expiry, 32-byte random (per security-auditor rec)
- Email template: copy placeholder (technical-writer-д hand off)

## → Next owner: `qa-engineer`
Reason: feature ready for test coverage audit + edge case hunt
```

---

## Хэзээ хэнд hand off хийх

### Domain agent → qa-engineer
**Trigger:** Feature "done" гэж болоход (код бичигдсэн, build pass, өөрийн test бичсэн).

**Format:** Дээрх формат.

### qa-engineer → code-reviewer
**Trigger:** Test coverage adequate, edge cases олдсон/шийдэгдсэн.

**Format:** Test summary + bug list (хэрэв байвал):
```markdown
## Tests added
- Unit: 6 cases for /subscribe
- E2E: 1 happy path (Playwright)

## Bugs found
- [P1] Unsubscribe link in email is placeholder URL
- [P2] No rate limit on /submit (handled in domain agent follow-up)

## → Next owner: `code-reviewer`
Reason: feature tested, ready for diff review
```

### code-reviewer → security-auditor (заавал биш, зөвхөн хэрэв)
**Trigger:** 
- Auth/permission өөрчлөлт
- Public API exposure
- PII / sensitive data
- External integration (OAuth, payment, etc.)

**Format:** Review summary + flagged concerns.

### code-reviewer → devops-engineer
**Trigger:** PR approved, merge-ready.

**Format:** Standard deploy handoff:
```markdown
## Approved diff
- Branch: feat/newsletter-signup
- Files: 8 changed (147 +, 23 -)
- Tests: ✅ CI green
- Security: ✅ security-auditor cleared (эсвэл N/A)

## → Next owner: `devops-engineer`
Reason: deploy to production
```

### Product launch → technical-writer (заавал биш, сүүлд)
**Trigger:** User-facing feature эсвэл public API stable.

**Format:** "Юу шинэ, юу өөрчлөгдсөн, хэрхэн хэрэглэх" + техникийн дэлгэрэнгүй.

---

## Хэрхэн буруу hand off хийдэггүй

❌ **"Дууслаа"** гэж хэлээд, юу өөрчлөгдсөнгүй хэлэхгүй байх  
✅ Дэлгэрэнгүй: files, verified, limitations, next owner

❌ **"Test бичсэн"** гэж хэлээд, ямар test, яаж ажиллуулахыг хэлэхгүй  
✅ Test commands + output + cases covered

❌ **"Ажиллаж байгаа"** гэж хэлээд, verification хийхгүй байх  
✅ Build/test/browser output + screenshot (UI-д)

❌ **Hand off target-гүй** байх — "Хэн үүнийг харна?"  
✅ Тодорхой next owner + reason

---

## Special case: хэрэглэгч блокдсон

Хэрэглэгч хариулт өгөх шаардлагатай бол **default-ыг санал болгож, тодорхой асуулт асуу**.

Жишээ:
```
Блокдсон: "OAuth provider сонгох шаардлагатай (Google, GitHub, эсвэл хоёулаа)"

Зөвлөмж: Google нь хамгийн өргөн хэрэглээтэй, гэхдээ GitHub нь developer-д тохиромжтой.

Асуулт: Хоёулаа эхлээд, дараа нь цөөлж болох уу? Эсвэл MVP-д зөвхөн нэгийг сонгоё?
```

**Блокдсон үед бүү зөвшөөрөөд өнгөр. Асуу.**
