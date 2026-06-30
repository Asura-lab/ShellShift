# ShellShift Agent Team

Claude Code-д зориулсан **curated 9 specialist subagents** — web/app team.

- ✅ One install — нэгэн зэрэг багцалсан ажиллагаа
- ✅ Shared handoff protocol + verification mindset
- ✅ MIT license (fork, customize, ship)

## Install

### Option A (recommended): npx

```bash
npx @shellshift/agent-team install
```

### Option B: install.sh

```bash
curl -fsSL https://raw.githubusercontent.com/Asura-lab/ShellShift/main/install.sh | bash
```

After install, check:
- `~/.claude/team/`
- `~/.claude/agents/`

## 9 specialist subagents

- `product-planner`
- `fullstack-engineer`
- `ui-ux-designer`
- `qa-engineer`
- `threed-web-developer`
- `code-reviewer`
- `security-auditor`
- `devops-engineer`
- `technical-writer`

## How the team works

Default shipping pipeline:

```
product-planner ─────┐
                     ├──► fullstack-engineer ──► qa-engineer ──► code-reviewer ──► security-auditor
ui-ux-designer ──────┘                              ▲                                    │
                                                     │                                    ▼
threed-web-developer ─► qa-engineer                │                              devops-engineer
                                                     │
                                                     └── (бүх domain-аас) ◄─── technical-writer
```

Core rules (handoff-based):
- Domain agent → `qa-engineer` gate
- Then `code-reviewer` (and `security-auditor` only when needed)
- `technical-writer` is optional/late (docs + ADR + changelog)

See: `design/handoff-protocol.md` and `design/team-principles.md`.

## Vault docs (this repo’s design source)

Design docs:
- `00-overview`
- `01-vision`
- `02-roadmap`
- `team-roster`
- `design/agent-format`
- `design/handoff-protocol`
- `design/team-principles`

Example end-to-end:
- `examples/shipping-a-feature.md`

## License

MIT — see `LICENSE`.
