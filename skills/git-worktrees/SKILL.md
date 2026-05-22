---
name: git-worktrees
description: Guide for working with git worktrees. Use this when the user asks to set up, add, list, remove, or manage git worktrees, or wants to work on multiple branches simultaneously without stashing.
allowed-tools: shell
---

# Git Worktrees

Git worktrees let you check out multiple branches simultaneously in separate directories — all sharing the same `.git` folder. Use this skill when the user wants to work on multiple branches at once.

## Core rules

- Always place new worktrees **outside** the main repo directory (sibling directories) to avoid nested-repo confusion.
- Never check out the same branch in two worktrees at the same time.
- Always clean up with `git worktree remove` or `git worktree prune` when done.

## Common operations

### Add a worktree for an existing branch
```bash
git worktree add ../REPO-BRANCH-NAME BRANCH-NAME
# Example: git worktree add ../myrepo-feature feature/my-feature
```

### Add a worktree and create a new branch
```bash
git worktree add -b NEW-BRANCH-NAME ../REPO-BRANCH-NAME BASE-BRANCH
# Example: git worktree add -b hotfix/urgent ../myrepo-hotfix main
```

### List all worktrees
```bash
git worktree list
```

### Remove a worktree
```bash
git worktree remove ../REPO-BRANCH-NAME
# Force remove if there are uncommitted changes:
git worktree remove --force ../REPO-BRANCH-NAME
```

### Prune stale worktree metadata (after manually deleting a directory)
```bash
git worktree prune
```

### Move a worktree to a different path
```bash
git worktree move ../OLD-PATH ../NEW-PATH
```

## Typical workflow

When the user wants to work on a feature or hotfix while staying on their current branch:

1. Determine the repo name and branch: ask the user or detect from `git remote get-url origin` and `git branch --show-current`.
2. Construct a sensible sibling path: `../REPO-hotfix` or `../REPO-BRANCH`.
3. Run `git worktree add` with the appropriate flags.
4. Tell the user to `cd` into the new worktree directory to start working.
5. When done, `git worktree remove` the path.

## Setting up a worktree for an existing repo

If the user already has a cloned repo, no re-cloning is needed. Just run `git worktree add` from inside their existing repo directory.

## Tips

- All worktrees share refs, remotes, stashes, and configs — a `git fetch` in one is visible in all.
- `git stash` is per-worktree, not shared.
- Use `git worktree list --porcelain` for machine-readable output.
- IDE integrations (VS Code, JetBrains) can open each worktree directory as a separate project window.
