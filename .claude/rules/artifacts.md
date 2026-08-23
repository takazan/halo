# Layout of specs, plans, tasks, and the board

Permanent, version-controlled:

- `docs/specs/<spec-name>.md`: a spec. States how the app or system should be. Japanese.

Ephemeral, ignored by git (`.halo/`):

- `.halo/board.md`: the single board. One row per task: `state | plan | task | note`. States: empty (not started), `doing`, `hold`, `escalated`, `done`. `hold` is set by the user's decision; `escalated` means the task is waiting for a decision from the user. It also has one row per pull request: `state | plan | pr | note`, states `open`, `merged`, `closed`, and one row per plan: `plan | dominion | note`, recording the id of the dominion agent running it. Never edit this file directly; use `scripts/board` (it finds the one board from inside any worktree) (`add`, `set`, `pr`, `plan`, `show`), which locks the file so concurrent agents do not corrupt it.
- `.halo/plans/<plan-name>/plan.md`: one plan. Lists its tasks, their dependencies, and which spec it serves. Read by dominion only.
- `.halo/worktrees/<plan-name>/`: the git worktree for one plan, on branch `plan/<plan-name>`. Created and used by dominion; removed by `scripts/merged`, which seraph runs after the pull request is merged.
- `.halo/plans/<plan-name>/tasks/<NN>-<task-name>.md`: one task. Self-contained: what to do, the acceptance criteria derived from the spec, where the inputs from prior tasks are, and where to put outputs. An executing agent receives exactly one task file and never reads the others.
