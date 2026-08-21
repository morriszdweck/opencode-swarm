<div align="center">

# 🐝 OpenCode Swarm

### Autonomous swarm orchestration for [opencode](https://opencode.ai)

**Decompose → Delegate → Parallelize → Synthesize**

One prompt. Many agents. One coherent result.

[![License: WTFPL](https://img.shields.io/badge/License-WTFPL-brightgreen.svg?style=flat-square)](./LICENSE)
[![opencode](https://img.shields.io/badge/opencode-1.18%2B-black?style=flat-square&logo=data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTYiIGhlaWdodD0iMTYiIHZpZXdCb3g9IjAgMCAxNiAxNiIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48Y2lyY2xlIGN4PSI4IiBjeT0iOCIgcj0iOCIgZmlsbD0iI2ZmZiIvPjwvc3ZnPg==)](https://opencode.ai)
[![Agents: 5](https://img.shields.io/badge/agents-5%20specialists-ff6b35?style=flat-square)](./agents)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-3b82f6?style=flat-square)](https://github.com/morriszdweck/opencode-swarm/pulls)
[![X](https://img.shields.io/badge/follow-@morriszdweck-black?style=flat-square&logo=x)](https://github.com/morriszdweck)

[Install](#-install) · [Quick Start](#-quick-start) · [How It Works](#-how-it-works) · [Agents](#-the-swarm) · [Examples](#-examples) · [Docs](./docs)

</div>

---

## Why Swarm?

Most coding agents are **solo artists** — one model, one thread, one file at a time.

**OpenCode Swarm is a hive.**

> You describe the goal. Swarm breaks it into pieces, fires up specialist sub-agents **in parallel**, and stitches the results into something coherent. Research, planning, building, reviewing, optimizing, and polishing — all at once, not in sequence.

```
  Traditional                Swarm
  ──────────                ─────────────────────────────
  you → build → wait        you → swarm → ┌─► researcher  ┐
        → review → wait                 ├─► explore     │ wave 1
        → fix → wait                   └─► plan        ┘
        → done                         ┌─► build #1    ┐
                                       ├─► build #2    │ wave 2
                                       └─► build #3    ┘
                                       ┌─► reviewer    ┐
                                       ├─► optimizer   │ wave 3
                                       └─► uiux-designer┘
                                       → synthesized result ✓
```

**Fan-out beats fan-in. Every time.**

---

## ✨ Features

| | |
|---|---|
| **🔀 Aggressive decomposition** | Splits any task into the maximum sensible sub-units — never collapses independent work |
| **⚡ True parallelization** | 5–10+ sub-agents in a single wave — one message, many `task` calls |
| **🧠 Full roster** | Draws on every specialist by default — no idle agents |
| **🔁 Iterate to green** | `build → reviewer → build` loops, with parallel fix waves |
| **🧩 Merge & synthesize** | Queen-bee coordinator resolves conflicts and delivers clean final output |
| **🎨 Attribution** | Clear mapping of who did what — resumable threads |

---

## 📦 Install

### One-liner (recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/morriszdweck/opencode-swarm/main/install.sh | bash
```

That's it. Agents are installed to `~/.config/opencode/agents/` and available immediately after restarting opencode.

### Manual — clone & install

```bash
git clone https://github.com/morriszdweck/opencode-swarm.git
cd opencode-swarm
./install.sh            # global (default)
./install.sh --project  # or per-project → .opencode/agents/
./install.sh --dir /path/to/my-project  # custom location
```

### Manual — copy agents

```bash
# global
cp agents/*.md ~/.config/opencode/agents/
cp -r skills/opencode-swarm ~/.config/opencode/skills/

# per-project (commit to share with team)
mkdir -p .opencode/agents
cp agents/*.md .opencode/agents/
```

### Verify

```bash
ls ~/.config/opencode/agents/swarm.md  # should exist
opencode  # restart — pick "swarm" with Tab or run /swarm
```

> Requires [opencode](https://opencode.ai) ≥ 1.18. See [INSTALL.md](./docs/INSTALL.md) for troubleshooting.

---

## 🚀 Quick Start

Inside **opencode**, select the `swarm` agent (Tab) or run:

```text
/swarm Build a markdown todo app with auth, persistence, and tests — research libs first, parallelize components
```

Swarm will automatically:

1. **Explore** the codebase (what exists, what patterns to follow)
2. **Research** options (which markdown parser? which auth?)
3. **Plan** the work (dependencies, sequencing)
4. **Build** in parallel (one sub-agent per feature/file)
5. **Review + Optimize + Polish** in parallel
6. **Synthesize** — one clean, tested result

### More prompts that shine

```text
/swarm Research the best embedding model for this repo, then implement RAG with a vector store

/swarm Refactor the dashboard: optimizer finds bottlenecks, reviewer fixes bugs, uiux polishes — all in parallel

/swarm Plan and build a CLI with 5 commands — explore the codebase first, then fan out one builder per command

/swarm The tests are flaky — reviewer root-causes, build fixes, optimizer checks perf, iterate until green
```

For tiny single-file edits, use `build` directly — **Swarm is for non-trivial work**.

---

## 🧠 How It Works

### The 7 rules

1. **Decompose aggressively** — more units = more parallelism. Never collapse independent work.
2. **Delegate everything** — every unit gets a `task` call with a detailed prompt and `subagent_type`.
3. **Parallelize hard** — the #1 rule. One message, many agents. Fan-out is the default shape.
4. **Use all the sub-agents** — researcher, explore, plan, build, general, reviewer, optimizer, uiux-designer. If you're using fewer than half, you're under-delegating.
5. **Iterate** — feed results into the next wave. Parallel fix loops until checks pass.
6. **Coordinate** — queen bee merges, reconciles divergences, hands context between agents.
7. **Synthesize** — never dump raw logs. Deliver final code + commands + explanation, with attribution.

### Architecture

```
                ┌─────────────┐
                │    USER     │
                │ "build X"   │
                └──────┬──────┘
                       ▼
                ┌─────────────┐
                │    SWARM    │  queen — decomposes & coordinates
                │ (you are    │
                │  here)      │
                └──────┬──────┘
         ┌─────────────┼─────────────┐
         ▼             ▼             ▼
   ┌──────────┐  ┌──────────┐  ┌──────────┐
   │researcher│  │ explore  │  │   plan   │  WAVE 1
   └────┬─────┘  └────┬─────┘  └────┬─────┘
        └─────────────┼─────────────┘
                      ▼
         ┌─────────────┼─────────────┐
         ▼             ▼             ▼
   ┌──────────┐  ┌──────────┐  ┌──────────┐
   │ build #1 │  │ build #2 │  │ build #3 │  WAVE 2
   └────┬─────┘  └────┬─────┘  └────┬─────┘
        └─────────────┼─────────────┘
                      ▼
         ┌─────────────┼─────────────┐
         ▼             ▼             ▼
   ┌──────────┐  ┌──────────┐  ┌──────────┐
   │ reviewer │  │optimizer │  │ uiux-des │  WAVE 3
   └────┬─────┘  └────┬─────┘  └────┬─────┘
        └─────────────┼─────────────┘
                      ▼
               ┌─────────────┐
               │ SYNTHESIZED │
               │   RESULT    │  final code + tests + docs
               └─────────────┘
```

See [ARCHITECTURE.md](./docs/ARCHITECTURE.md) for details.

---

## 🐝 The Swarm

| Agent | File | Role | When Swarm uses it |
|---|---|---|---|
| **swarm** | `agents/swarm.md` | 👑 Queen / orchestrator | You pick this — it runs the hive |
| **researcher** | `agents/researcher.md` | 🔍 Research | Web/docs/codebase fact-finding |
| **reviewer** | `agents/reviewer.md` | 🔎 Review & debug | Correctness, edge cases, root-causing bugs |
| **optimizer** | `agents/optimizer.md` | ⚡ Performance | Hot loops, memory, bundle size, latency |
| **uiux-designer** | `agents/uiux-designer.md` | 🎨 Design | Layouts, components, a11y, design tokens |
| *(native)* `explore` | — | 🧭 Explore | Fast codebase orientation |
| *(native)* `plan` | — | 🗺️ Plan | Sequencing & dependencies |
| *(native)* `build` | — | 🔨 Build | Implementation |
| *(native)* `general` | — | 🛠️ General | Fallback |

All agents are `mode: all` — they can read, edit, run tools, and delegate.

---

## 📖 Examples

### Build a feature end-to-end

```text
/swarm Add real-time collaboration to the editor — research CRDT libs (Yjs vs Automerge),
      explore our current editor, plan the integration, build in parallel (doc model,
      sync layer, presence cursors), then reviewer + optimizer verify
```

### Research → Build pipeline

```text
/swarm What's the best way to add vector search to this repo? Research options,
      compare pgvector vs Qdrant vs Chroma, then implement the winner with tests
```

### Parallel refactor

```text
/swarm This codebase is slow and has 12 open TODOs — optimizer profiles, reviewer audits
      for bugs, build fixes them — all in parallel waves, iterate until lint + tests pass
```

More in [EXAMPLES.md](./docs/EXAMPLES.md).

---

## ⚙️ Configuration

Swarm respects your `opencode.json`. No extra config required — just install the agents.

Optional — pin the swarm model or permissions:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "agent": {
    "swarm": {
      "model": "anthropic/claude-sonnet-4-6",
      "permission": { "edit": "allow", "bash": "allow" }
    }
  }
}
```

Per-project override: put the same file at `.opencode/opencode.json` or agent files at `.opencode/agents/swarm.md`.

See [USAGE.md](./docs/USAGE.md).

---

## 🗑️ Uninstall

```bash
./uninstall.sh            # global
./uninstall.sh --project  # per-project
# or
curl -fsSL https://raw.githubusercontent.com/morriszdweck/opencode-swarm/main/uninstall.sh | bash
```

---

## 🤝 Contributing

PRs welcome! This is WTFPL — do what you want, but contributions make the hive stronger.

```bash
git clone https://github.com/morriszdweck/opencode-swarm.git
cd opencode-swarm
# edit agents/*.md, docs/*, install.sh — then PR
```

Ideas:
- New specialist agents (e.g., `security-auditor`, `data-engineer`)
- Better decomposition heuristics
- Benchmarks (swarm vs solo on real tasks)
- Logos, themes, and docs polish

---

## 📄 License

**WTFPL — Do What The Fuck You Want To Public License, v2**

```
            DO WHAT THE FUCK YOU WANT TO PUBLIC LICENSE
   TERMS AND CONDITIONS FOR COPYING, DISTRIBUTION AND MODIFICATION

  0. You just DO WHAT THE FUCK YOU WANT TO.
```

See [LICENSE](./LICENSE). No warranty. No restrictions. Go wild.

---

<div align="center">

**Built with 🐝 by [@morriszdweck](https://github.com/morriszdweck) for the [opencode](https://opencode.ai) community**

*If Swarm saved you time, star it — the hive notices.*

`curl -fsSL https://raw.githubusercontent.com/morriszdweck/opencode-swarm/main/install.sh | bash`

</div>
