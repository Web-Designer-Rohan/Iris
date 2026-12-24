# Decisions

## 1. Source revision: `4.3.8-hotfix-26.1.2-26.3`

- Release tag `4.3.8-26.1.2-26.3` is commit `ed037ea40bd615f21fbfde57299192ff11b9b323`.
- Hotfix tag `4.3.8-hotfix-26.1.2-26.3` is commit `1bc7843a5251ba4ac85817969b0e1855efb3ed75`.
- `git merge-base --is-ancestor` confirms the release tag is an ancestor of the hotfix tag.
- The hotfix is 20 commits ahead. Relevant fixes include `77969617d` ("Fix Bukkit jar build") and `1bc7843a5` ("Move CodeMC repo to codemc.io"), plus other 4.3.x fixes.
- `gradle.properties` at the hotfix tag declares `irisVersion=4.3.8`, `minecraftVersion=26.3`, `apiVersion=26.1`.
- Selected the hotfix tag because it is the official continuation of the 4.3.8 release for 26.3 and contains the build fix.

## 2. Isolated worktree

Created `/root/ChadStack/Iris-4.3.8` on branch `recovery/4.3.8-hotfix-purpur-26.3` from the hotfix tag. The existing `/root/ChadStack/Iris` checkout (master, 4.4.0) was left untouched except for placing the required documentation, reports and artifact copies.

## 3. Build task

`buildBukkit` is the documented task that builds and verifies the packed Bukkit plugin. It produces:
`build/libs/Iris v4.3.8 [CraftBukkit] 26.1.2-26.3.jar` (XZ-packed selected distribution, 5,742,547 bytes).
`verifyBukkitArtifact` and `verifyPluginJars` pass. The final artifact is this packed Bukkit plugin JAR.

## 4. VolmLib dependency pin (build workaround)

The build resolves VolmLib `master-SNAPSHOT` from JitPack. During recovery that snapshot had drifted beyond what Iris 4.3.8 expects:

- `NativeImportedFeaturePolicy.Placement` gained an extra `IntPredicate` parameter.
- `NativeRegistryAccess` gained `getTagKeys(String)`.

This caused compile errors in `ImportedFeaturePolicy.java` and `NMSBinding1X.java` (see `reports/build-bukkit-attempt1.txt`).

Fix: checked out upstream VolmLib at commit `c870eef53d15c032edfe15e8506c2f8bf7e9a8e8` (2026-11-27, the last commit before the hotfix tag commit on 2026-11-30) in a separate worktree `/root/ChadStack/VolmLib-4.3.8`, and passed `-PlocalVolmLibDirectory=/root/ChadStack/VolmLib-4.3.8`. No Iris production source or build files were changed. The resulting JAR records `source=local`, `commit=c870eef53d15c032edfe15e8506c2f8bf7e9a8e8`, `dirty=false` in `META-INF/volmit/volmlib.properties`.

The reproduction script `recovery/build-iris-4.3.8.sh` pins the same VolmLib commit. No dependency versions, plugins or Gradle versions were upgraded.

## 5. Tests

Tests were not modified. Three core tests fail only when run as uid 0 (root), because root can write to read-only files and delete files in read-only directories. They are isolated as environment-dependent failures in `TEST_HISTORY.md`. The packaging build was completed with `-x :core:test` after the full core suite ran in attempt 2.

## 6. Publication method

- Official upstream remains remote `upstream` (`https://github.com/VolmitSoftware/Iris.git`).
- Personal account `Web-Designer-Rohan` has no existing Iris fork, so a fork of `VolmitSoftware/Iris` is created. Work is pushed to branch `recovery/4.3.8-hotfix-purpur-26.3` without force-push.
- A recovery release in the personal fork carries the JAR and SHA-256 file. No official upstream release is created or changed.
