# Usage — OpenCode Swarm

## Invoking Swarm

### 1. Agent picker (TUI)
Run `opencode`, press Tab, select `swarm`.

### 2. Slash command
```
/swarm your task here
```

### 3. Direct prompt
> "Use swarm mode to build ..."

Swarm sets the session in orchestration mode — it will decompose and delegate.

## When to use Swarm vs solo

| Use Swarm | Use solo `build` |
|---|---|
| Multiple files/features | Single-file fix |
| Needs research + build + review | Trivial edit |
| Independent pieces can parallelize | Linear steps |
| Want multiple perspectives | One lens is enough |

**Rule of thumb:** if you can describe 2+ independent sub-tasks, swarm wins.

## Writing good swarm prompts

Be explicit about scope and parallelism:

```text
# Good — swarm can decompose clearly
/swarm Build a REST API with 3 resources (users, posts, comments) — research the
      best validation lib, explore current codebase, then one builder per resource
      plus reviewer + optimizer in parallel, with tests

# Also good — cross-cutting concern
/swarm Audit this repo for performance: optimizer profiles, reviewer hunts bugs,
      uiux-designer checks a11y — all in parallel, then build fixes

# Weak — not decomposable, solo is faster
"fix typo on line 42"
```

Include:
- **Goal** — what done looks like
- **Constraints** — patterns to follow, libs to prefer, things to avoid
- **Scope** — which files/dirs are in/out
- **Verification** — "with tests", "until lint passes", "benchmark before/after"

## How Swarm delegates

Swarm uses the `task` tool:

```text
task(subagent_type="researcher", prompt="...")
task(subagent_type="build", prompt="Detailed goal, context, constraints, expected output")
```

It fires many at once — one message, many `task` calls. That's the swarm.

## Models & permissions

Swarm respects `opencode.json`:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "model": "anthropic/claude-sonnet-4-6",
  "small_model": "anthropic/claude-haiku-4-5",
  "agent": {
    "swarm": {
      "model": "anthropic/claude-opus-4-6",
      "permission": { "bash": "allow", "edit": "allow" }
    }
  }
}
```

## Tips

- Give swarm a **checklist** — it turns each item into a sub-agent.
- Say **"research first, then build"** — swarm will sequence waves correctly.
- Say **"parallelize"** explicitly if you want fan-out on a specific axis.
- Swarm can **iterate**: "build → review → fix until tests pass" loops automatically.
- Watch the synthesis: swarm closes with attributed final output, not raw logs.

## Project-local Swarm

Add `.opencode/agents/swarm.md` to your repo — pin a custom prompt, fork the behavior, share with team.
