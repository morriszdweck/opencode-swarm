# Examples — OpenCode Swarm

## 1. Full feature: auth flow

```text
/swarm Build a complete auth flow — signup, login, logout, password reset, email verification.
      Research the best auth approach for this stack, explore existing user model,
      then parallelize: one builder per route + one for email + reviewer + tests.
      Iterate until all tests pass.
```

What happens:
- researcher explores auth libs (e.g., Lucia vs Auth.js vs custom)
- explore maps current DB/user model
- plan sequences: schema → routes → email → tests
- 3–4 builders in parallel (routes, middleware, email, UI)
- reviewer + optimizer + uiux-designer verify in parallel wave
- build fixes flagged issues, loop to green

## 2. Research → implement

```text
/swarm Research the best markdown parser for opencode (compare marked, markdown-it,
      micromark on bundle size, perf, extensibility). Pick a winner, then implement
      a streaming markdown renderer with tests — benchmark before/after.
```

- researcher produces comparison table with links/file paths
- build implements winner; optimizer benchmarks

## 3. Parallel refactor + bug hunt

```text
/swarm This repo has 40 TODOs and feels slow. Optimizer profiles the hot paths,
      reviewer audits for correctness/edge cases, explore maps ownership.
      Then fan out fixes: one builder per bottleneck/bug cluster, all in parallel.
      Verify with lint + tests + bench.
```

## 4. Dashboard with fan-out

```text
/swarm Plan and build an analytics dashboard: explore codebase conventions first,
      then parallelize components — chart, table, filters, CSV export — one builder
      each. uiux-designer ensures consistent tokens, reviewer checks a11y, optimizer
      checks bundle size.
```

## 5. Flaky tests → green

```text
/swarm Tests are flaky — reviewer reproduces and root-causes the flakes
      (shared state? concurrency? env?), build fixes minimal, optimizer checks
      if parallelization helps, loop reviewer→build until 3 green runs.
```

## 6. Multi-step with sequencing

```text
/swarm Migrate from pages/ to app/ router (Next.js). Plan the steps with dependencies,
      then wave 1: move layout + middleware, wave 2: parallelize per-route migration
      (one builder per route), wave 3: reviewer + optimizer verify no regressions.
```

## 7. Design-first

```text
/swarm Design and build a pricing page — uiux-designer proposes layout/tokens first,
      then build implements, reviewer checks a11y/contrast/keyboard nav,
      optimizer checks image weight.
```

## 8. Doc + code together

```text
/swarm Add vector search (pgvector). Research pgvector vs alternatives, implement
      the feature, and have a parallel uiux/design + reviewer wave that also writes
      docs/README and migration guide.
```

---

## Prompt template

```
Use swarm to <GOAL>.
Research <OPTIONS/CONTEXT> first, explore <CODEBASE AREA>.
Then parallelize: <LIST OF INDEPENDENT UNITS — one per builder>.
Include reviewer + optimizer + uiux-designer in a verification wave.
<CONSTRAINTS — stack, style, scope>.
Verify with <TESTS/LINT/BENCH> until green.
```

Plug in your goal and watch the hive go.
