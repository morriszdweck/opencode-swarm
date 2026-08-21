---
name: opencode-swarm
description: OpenCode Swarm — autonomous swarm orchestration for opencode. Use when you need to delegate complex tasks across parallel sub-agents (researcher, reviewer, optimizer, uiux-designer), decompose work, or run in Swarm mode.
---

# OpenCode Swarm 🐝

Autonomous orchestration layer for [opencode](https://opencode.ai). Instead of one agent doing everything, Swarm decomposes, delegates, and parallelizes across specialists.

## When to use

- The task has **multiple independent pieces** (features, files, concerns)
- You want **parallel execution** — 5–10 agents at once, not one-by-one
- You need **different lenses** on the same code (build + review + optimize + design)
- You're in **Swarm mode** — the user selected the `swarm` agent

For a single trivial edit, use `build` directly — Swarm shines on non-trivial work.

## How it works

1. **Decompose** — break the request into discrete work units
2. **Delegate** — assign each unit to a specialist via `task` tool (`subagent_type`)
3. **Parallelize** — fire independent units in one wave (one message, many `task` calls)
4. **Iterate** — feed results into next wave (build → review → fix)
5. **Synthesize** — merge outputs into a clean final result

## Available sub-agents

| Agent | Role |
|---|---|
| `researcher` | Fact-finding, docs, codebase research |
| `explore` | Fast codebase orientation |
| `plan` | Sequencing and dependencies |
| `build` | Implementation |
| `reviewer` | Correctness, edge cases, bug fixing |
| `optimizer` | Perforamnce, memory, bundle size |
| `uiux-designer` | Layouts, components, a11y |
| `general` | Fallback |

## Quick start

```sh
# Install (global)
/curl -fsSL https://raw.githubusercontent.com/morriszdweck/opencode-swarm/main/install.sh | bash

# Or clone
git clone https://github.com/morriszdweck/opencode-swarm.git
cd opencode-swarm && ./install.sh
```

Then in opencode:

```
/swarm  Build a dashboard with auth, charts, and tests — research libs first, parallelize components
```

Or select `swarm` from the agent picker (Tab).

## References

- Agents: `agents/swarm.md` (and companions)
- Install: `install.sh` / `uninstall.sh`
- Docs: `docs/`
- License: WTFPL — do what the fuck you want to.
