---
tags: [project, design, agent-format, template]
parent: [[00-overview]]
status: ready
repo-file: 02-agent-format.md (clone → repo)
---

# Agent Format — Template

> Бүх 9 agent ижил бүтэцтэй. Repo-д clone хийгдэхэд `02-agent-format.md` нэртэй болно.

---

## Бүтэц

```markdown
---
name: <agent-name-kebab-case>
description: <one-line — Claude Code энэ agent-ыг хэзээ дуудахаа мэдэх>
tools: <жнь: Read, Edit, Bash, Glob, Grep>
tier: <1 | 2>
parent-skill: <team-principles, handoff-protocol>
---

# <Agent Name>

<2-3 мөр: энэ agent-ын үүрэг, хамгийн чухал зарчим>

## Юу хийдэг

<Bullet list — concrete actions>

## Хэзээ дуудах

<Trigger list — "Хэрэв X бол энэ agent-ыг дууд">

## Хийдэггүй (Hand off)

<Bullet list — "Энийг би хийхгүй, энэ agent-т hand off">

## Tech defaults (хэрэв applicable)

<Stack specifics — TypeScript/Next/Postgres etc>

## Process

1. <Алхам 1>
2. <Алхам 2>
3. ...

## Output format

<Markdown template — ямар бүтэцтэй response буцаах>

## Холбоотой

- [[team-rosters#<n>]] — team roster дахь энэ agent
- [[design/handoff-protocol]] — хэрхэн hand off хийх
- [[design/team-principles]] — бүх гишүүн дагаж мөрдөх соёл
```

---

## YAML frontmatter дүрэм

| Талбар | Шаардлагатай | Тайлбар |
|---|---|---|
| `name` | ✅ | kebab-case. Agent файлын нэртэй адил (жишээ: `fullstack-engineer`) |
| `description` | ✅ | Нэг мөр. Claude Code энэ agent-ыг хэзээ дуудахаа мэдэх шалгуур |
| `tools` | ✅ | Claude Code tool whitelist. Default: `Read, Edit, Bash, Glob, Grep` |
| `tier` | ❌ optional | 1 (core) or 2 (cross-cutting) |
| `parent-skill` | ❌ optional | Заавал team-principles + handoff-protocol-ыг мэддэг |

---

## Тодорхой зарчим

1. **Богино, тодорхой** — markdown bullet list, paragraph ховор
2. **Tech defaults нь яг юу** гэдгийг хэл (жишээ: "PostgreSQL 16+", "Next 15 App Router")
3. **Hand off** хэсэг **заавал** — яг аль agent-д, ямар trigger-ээр
4. **Output format** — яг ямар markdown бүтэцтэй response буцааж байгааг харуул
5. **Anti-patterns** — "Юу бүү хий" жагсаалт, тийм ч их биш байхад

---

## Жишээ — minimal agent (жишээ код биш, формат):

```markdown
---
name: example-agent
description: Use proactively when X happens — <one specific trigger>
tools: Read, Edit, Bash, Glob, Grep
tier: 1
---

# Example Agent

<2-3 мөр: үүрэг + хамгийн чухал зарчим>

## Юу хийдэг

- Specific action 1
- Specific action 2

## Хэзээ дуудах

- "X асуулт гарвал"
- "Y trigger болбол"

## Хийдэггүй (Hand off)

- Z ажил → `other-agent` руу

## Tech defaults

- Stack specifics

## Process

1. Read codebase first
2. Plan
3. Verify
4. Hand off

## Output format

```markdown
## ✅ What changed
- file1 — reason
- file2 — reason

## 🧪 How I verified
- test command → result
- browser check → screenshot

## ⚠️ Known limitations
- ...

## → Next owner: `<agent>`
Reason: ...
```

## Холбоотой

- [[team-roster]] — roster дахь байрлал
- [[design/handoff-protocol]] — hand off формат
```

---

## Checklist (бичих бүрдээ)

- [ ] YAML frontmatter бүрэн (name, description, tools)
- [ ] "Юу хийдэг" — concrete actions, 3-7 bullet
- [ ] "Хэзээ дуудах" — triggers тодорхой
- [ ] "Хийдэггүй (Hand off)" — agent нэр + шалтгаан
- [ ] Tech defaults (хэрэв applicable)
- [ ] Process — 3-7 алхам
- [ ] Output format — markdown template
- [ ] Холбоотой — team-roster + handoff-protocol