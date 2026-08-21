# Architecture — OpenCode Swarm

## Mental model

```
Swarm = queen bee + specialists + waves
```

- **Queen (swarm.md)** — never builds directly. Decomposes, delegates, merges.
- **Specialists** — each owns one lens (research, review, optimize, design).
- **Waves** — parallel batches; results feed next wave.

## Agent modes

All swarm agents are `mode: all` — they can read, edit, bash, task, etc.

| Agent | File | Mode | Delegates? |
|---|---|---|---|
| swarm | `agents/swarm.md` | all | yes — to all others |
| researcher | `agents/researcher.md` | all | no (leaf) |
| reviewer | `agents/reviewer.md` | all | can spawn sub-tasks if needed |
| optimizer | `agents/optimizer.md` | all | can spawn sub-tasks |
| uiux-designer | `agents/uiux-designer.md` | all | can spawn sub-tasks |
| explore/plan/build/general | *native* | — | built into opencode |

## The 7 rules, compressed

1. **Decompose** — max sensible slices; note dependencies.
2. **Delegate** — `task(subagent_type, prompt)` for every slice.
3. **Parallelize** — one message, many `task` calls (5–10+).
4. **Use all** — if < half the roster is idle, you're under-delegating.
5. **Iterate** — waves can loop (build → review → fix).
6. **Coordinate** — reconcile divergences, hand context between agents.
7. **Synthesize** — attributed final output, not log dump.

## Wave sequencing

```
WAVE 1: research + explore + plan   (no dependencies, all parallel)
   ↓ results
WAVE 2: build #1, build #2, ...     (partitioned by feature/file)
   ↓ results
WAVE 3: reviewer + optimizer +      (verification, parallel)
        uiux-designer
   ↓ results
WAVE 4: build fix-ups               (parallel fixes per issue)
   ↓
SYNTHESIS: merged, tested, explained
```

Swarm notes which units need prior output, but treats everything without a hard dependency as immediately parallelizable. While waiting on a wave, it launches any ready units.

## Prompt design

Each delegation includes:

- **Goal** — what to do
- **Context** — relevant files, prior wave results
- **Constraints** — patterns, libs, style, scope
- **Expected output** — file paths + shape, test commands, report format

## Why not just use `build`?

| Solo | Swarm |
|---|---|
| 1 thread | N threads |
| 1 lens | Many lenses at once |
| Sequential review | Review happens in parallel with optimization/design |
| You coordinate | Swarm coordinates |

Swarm trades a bit of orchestration overhead for large parallel wins on non-trivial tasks. For one-liners, overhead dominates — use solo.

## File layout

```
opencode-swarm/
├── agents/swarm.md              # queen
├── agents/reviewer.md etc.      # specialists
├── skills/opencode-swarm/SKILL.md
├── install.sh / uninstall.sh
├── docs/
└── examples/
```

Installed to `~/.config/opencode/agents/` (global) or `.opencode/agents/` (project).

## Extending

- Add a new specialist: create `agents/my-agent.md` with `mode: all` and a sharp `description`, then have swarm delegate via `task(subagent_type="my-agent", ...)`.
- Fork swarm: copy `agents/swarm.md` → `.opencode/agents/swarm.md` and edit the rules.
- Add a skill: put `SKILL.md` under `.opencode/skills/<name>/`.

## opencode primitives Swarm relies on

- `task` tool with `subagent_type` — delegation
- `read`/`edit`/`bash`/`glob`/`grep` — leaf work
- Agent frontmatter (`mode`, `description`, `color`, `permission`)
- Skill auto-loading (`**/SKILL.md`)

See https://opencode.ai for the full spec.
