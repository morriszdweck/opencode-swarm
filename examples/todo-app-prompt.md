# Example: swarm prompt for a todo app

Paste into opencode with swarm selected:

```text
/swarm Build a minimal todo app in ./examples/todo-demo — tasks with title,
      done toggle, filter (all/active/done), localStorage persistence.

      Explore current repo conventions, then fan out:
        - builder #1: data model + storage
        - builder #2: UI components (list, item, filters)
        - builder #3: interactions + persistence wiring
      Then verification wave:
        - reviewer: correctness, edge cases (empty title, rapid toggles), tests
        - optimizer: bundle/profile
        - uiux-designer: spacing, empty state, a11y

      Iterate reviewer→build until tests pass. Deliver runnable app + instructions.
```
