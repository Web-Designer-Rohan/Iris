# Build History

## Environment

- OS: Ubuntu 26.04.1 LTS
- Java: OpenJDK 25.0.5.1 (Temurin-25.0.5.1+2)
- Gradle wrapper: 9.5.1
- Git: 2.56.1
- GitHub CLI: 2.108.0
- CPU: 4 vCPU, RAM: 15 GiB
- Upstream remote: `https://github.com/VolmitSoftware/Iris.git`

## Attempt 1 — failed (dependency snapshot drift)

Command:
```
./gradlew buildBukkit --console=plain --stacktrace
```
Log: `reports/build-bukkit-attempt1.txt`

Result: `:core:compileJava FAILED` with 5 errors:
- `ImportedFeaturePolicy` does not implement `placement(int,int)`.
- `NativeImportedFeaturePolicy.Placement` constructor requires 7 args, source passes 6.
- `NMSBinding1X` does not implement `NativeRegistryAccess.getTagKeys(String)`.

Cause: JitPack `master-SNAPSHOT` of VolmLib was newer than Iris 4.3.8 expects. Fixed by pinning local VolmLib at `c870eef53d15c032edfe15e8506c2f8bf7e9a8e8` with `-PlocalVolmLibDirectory`.

## Attempt 2 — compilation, packaging and tests (3 root-only test failures)

Command:
```
./gradlew buildBukkit --console=plain -PlocalVolmLibDirectory=/root/ChadStack/VolmLib-4.3.8
```
Log: `reports/build-bukkit-attempt2.txt`

Result:
- Compilation succeeded.
- `:jar`, `:verifyDistributionPackaging`, `:verifyBukkitArtifact` and `:verifyPluginJars` ran and verified the artifact.
- `:core:test`: 7634 tests, 3 failed, 20 skipped. All 3 failures are root-only POSIX permission assumptions.
- Build ended `BUILD FAILED` because of those 3 test failures; packaging steps had already succeeded.

## Attempt 3 — successful packaging build excluding core tests already run

Command:
```
./gradlew buildBukkit -x :core:test --console=plain -PlocalVolmLibDirectory=/root/ChadStack/VolmLib-4.3.8
```
Log: `reports/build-bukkit-attempt3.txt`

Result: `BUILD SUCCESSFUL`, `:buildBukkit` up-to-date or verified. Final JAR in `build/libs/`.

## Artifact verification

- Path: `build/libs/Iris v4.3.8 [CraftBukkit] 26.1.2-26.3.jar`
- Size: 5,742,547 bytes
- SHA-256: `b8f42214032be56f74e9e6ade2a3a250647e82cbe9ede7e750967c2ce69c3731`
- Contains `plugin.yml` (name Iris, version 4.3.8, main art.arcane.iris.Iris), `paper-plugin.yml`, `agent.jar`, `slimjar.dat`, `META-INF/volmit/volmlib.properties`.
- `META-INF/volmit/volmlib.properties`: `source=local`, `commit=c870eef53d15c032edfe15e8506c2f8bf7e9a8e8`, `dirty=false`.
- Copied to `artifacts/Iris-v4.3.8-hotfix-CraftBukkit-26.1.2-26.3.jar` with `.sha256` file.

## Reproduction

Run `recovery/build-iris-4.3.8.sh` from any directory. On a root container, see `context/TEST_HISTORY.md` before running the core tests.
