# Project Plan

Goal: recover, build, validate, package and publish the official Iris 4.3.8 codebase for Minecraft 26.3.

| Milestone | Acceptance criteria | Status |
|---|---|---|
| Inspect workspace | Git state, remotes, tags, Java/Gradle/Git/gh, disk and memory recorded | Done |
| Select revision | Hotfix tag confirmed as descendant of release tag with build fixes | Done |
| Isolated worktree | Separate worktree created from selected tag; existing checkout untouched | Done |
| Build recovery | Official build task produces the Bukkit plugin JAR with Java 25 | Done |
| Tests | Full available test suite run; results recorded; environment-only failures isolated | Done |
| Smoke test | Disposable Purpur 26.3 server starts, loads Iris, stops cleanly | Done |
| Artifact | JAR verified, SHA-256 generated, copied to `artifacts/` | Done |
| Documentation | `context/` and `reports/` files written and committed | Done |
| Publication | Branch pushed to personal fork; recovery release with JAR and checksum created | Done: `https://github.com/Web-Designer-Rohan/Iris/releases/tag/recovery-4.3.8-hotfix-26.3` |
