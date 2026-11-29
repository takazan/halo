# Layout of specs, plans, tasks, and the board

One requirement has one name, shared by its spec, plan, branch, and worktrees.

Permanent, version-controlled:

- `docs/concept.md`: the concept. States what the app is for and how it treats its user; specs follow it. Japanese. Read by seraph and cherub only.
- `docs/specs/<name>.md`: a spec. States how the app or system should be. Japanese. Committed on the plan branch when the user approves it; it reaches `main` only through the plan's pull request.

Ephemeral, ignored by git (`.halo/`):

- `.halo/board.md`: the single board. One row per task: `state | plan | task | note`. States: empty (not started), `doing`, `hold`, `escalated`, `done`. `hold` is set by the user's decision; `escalated` means the task is waiting for a decision from the user. It also has one row per pull request: `state | plan | pr | note`, states `open`, `merged`, `closed`. Never edit this file directly; use `scripts/board` (`add`, `set`, `pr`, `show`; it finds the one board from inside any worktree and locks it so concurrent agents do not corrupt it).
- `.halo/plans/<name>/plan.md`: one plan. Starts with `spec: docs/specs/<name>.md`, then its tasks, their dependencies, the files each edits, and dependencies on other plans. Read by dominion and throne only.
- `.halo/plans/<name>/tasks/<NN>-<task-name>.md`: one task. Self-contained: the working directory, what to do, which agent kind, the acceptance criteria derived from the spec, where the inputs from prior tasks are, and where to put outputs. An executing agent receives exactly one task file and never reads the others. Resolution tasks (`<NN>-resolve-<title>.md`) are written by `scripts/resolve` when a merge leaves the plan worktree not satisfying the spec.
- `.halo/worktrees/<name>/plan/`: the plan worktree, branch `plan/<name>`, created from `origin/main` by `scripts/plan start`. Cherub writes the spec here; merges and resolutions happen here.
- `.halo/worktrees/<name>/tasks/<NN>-<task-name>/`: one task's worktree, branch `task/<name>/<NN>-<task-name>`, off the plan branch. Created by `scripts/task start`; committed, merged into the plan branch, and removed by `scripts/task finish`.

Agents never write outside `.halo/`; a hook on the writing agents rejects it. The exception is norn, which maintains the system from outside it (`.claude/agents/norn.md`). The main checkout belongs to the user.

## Scripts

All deterministic; no judgment involved. Run from anywhere inside the repository.

| Script | Who | Does |
|---|---|---|
| `scripts/plan start <name>` | seraph, dominion | plan branch and worktree from `origin/main` (idempotent) |
| `scripts/plan approve <name>` | seraph | commit every change under `docs/specs/` as the plan's first commit |
| `scripts/task start <plan> <task>` | dominion | task branch and worktree off the plan branch (idempotent) |
| `scripts/task finish <plan> <task> <msg>` | dominion | commit the task worktree, merge into the plan branch, remove it; exit 2 on conflict |
| `scripts/merge <plan> <ref>` | dominion | merge `origin/main` or `plan/<other>` into the plan branch; exit 2 on conflict |
| `scripts/merge continue <plan>` | dominion | commit a resolved merge; refuses while markers remain |
| `scripts/resolve <plan> <kind> <title> [files] < text` | dominion | write and register a resolution task |
| `scripts/pr <plan> <title> < body` | dominion | push and open the pull request against `main`; register it |
| `scripts/merged <plan> <url>` | seraph | after the user merges: fast-forward `main`, remove worktrees and branches, mark the board |
| `scripts/board …` | all | the board |
| `scripts/guard` | hook | rejects Write/Edit outside `.halo/` |
