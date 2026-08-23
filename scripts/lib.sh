# Shared helpers for the workflow scripts. Source, do not run.
# Every script is deterministic: no judgment, no prompts.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(dirname "$(git -C "$here" rev-parse --path-format=absolute --git-common-dir)")"

plan_branch()  { echo "plan/$1"; }
task_branch()  { echo "task/$1/$2"; }
plan_wt()      { echo "$root/.halo/worktrees/$1/plan"; }
task_wt()      { echo "$root/.halo/worktrees/$1/tasks/$2"; }
plan_dir()     { echo "$root/.halo/plans/$1"; }

die() { echo "error: $*" >&2; exit 1; }

branch_exists() { git -C "$root" show-ref --verify --quiet "refs/heads/$1"; }

# Print files with conflict markers in a worktree (unmerged paths only).
conflicted() {
  git -C "$1" diff --name-only --diff-filter=U
}
