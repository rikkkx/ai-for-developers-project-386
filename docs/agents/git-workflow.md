# Git workflow

This document is the single source of truth for how changes move through this repository. Follow it without asking for clarification.

## Flow

This repo uses GitHub flow.

- `main` is the only long-lived branch.
- Changes reach `main` only through a pull request. Direct pushes to `main` are forbidden.
- New branches are created from an up-to-date `origin/main`.
- A branch may be created from another branch when the task genuinely requires it. Say so in the PR description.

## Branches

Name every branch as:

```
<type>/[ticket-number]/<kebab-case-description>
```

- `type` is one of `feature`, `fix`, `docs`, `refactor`, `chore`.
- `ticket-number` is the GitHub Issue number. It may be omitted.
- `kebab-case-description` is a short, lowercase, hyphen-separated summary.

Examples:

```
feature/12/user-login
fix/null-pointer-on-empty-cart
docs/3/git-workflow-documentation
```

## Docs from design sessions

Design sessions (interviews that sharpen an idea before a task exists) may edit
`GLOSSARY.md` and `docs/adr/`. No task branch is created for the session itself.

- Let doc changes accumulate in the working tree during the session.
- Land them at the end of the session, one of two ways:
  - Default: one small `docs/...` branch with a single PR to `main`, before the
    feature branch is created. The feature branch then starts from updated `main`.
  - Exception: if a document (typically an ADR) directly justifies the design of
    the upcoming feature, put its commit at the start of the feature branch and
    include it in the feature's PR.
- The spec and the tickets live in the issue tracker, not in the repository.
  They never need a branch.
- If the working tree is busy with another task, put the doc changes in a
  worktree instead.

## Commits

- Use Conventional Commits: `feat:`, `fix:`, `docs:`, and so on, with an optional scope such as `feat(api): ...`.
- Write commit messages in Russian.
- Every commit must leave the repository working.
- Before each commit, run the quick checks for the affected area and the linter.
- Before every push or PR, run the full test suite.

Example:

```
docs: описать git workflow в docs/agents/git-workflow.md
```

## Pull requests

- Every PR targets `main`.
- Merge with a merge commit that preserves the full commit history. Do not squash.
- Before opening a PR:
  1. Run `git fetch origin`.
  2. Rebase the branch onto `origin/main`.
  3. Force-push your own branch if the rebase changed its history.
- Never force-push `main`.

## Worktrees

- Create worktrees inside the repository under `.worktrees/`. This directory is git-ignored.
- Create a separate worktree whenever the current checkout is dirty or busy with another task. Otherwise, work in the current checkout.
- After your PR is opened, check its state with:

  ```
  gh pr view <number> --json state,mergedAt
  ```

- Only if `state` is `MERGED`, remove the worktree and delete the local branch that belonged to it:

  ```
  git worktree remove .worktrees/<name>
  git branch -d <branch>
  ```

  If `state` is not `MERGED`, leave the worktree and branch in place.
- Remove a worktree with unsaved changes (`git worktree remove --force`) only after the user has explicitly confirmed it.
