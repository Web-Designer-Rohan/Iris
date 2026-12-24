# Test History

## Automated tests — full suite results (attempt 2)

Aggregated from Gradle JUnit XML files (`**/build/test-results/test/TEST-*.xml`):

| Module | Tests | Failures | Errors | Skipped | Time |
|---|---:|---:|---:|---:|---:|
| buildSrc | 84 | 0 | 0 | 0 | 3.2 s |
| spi | 27 | 0 | 0 | 0 | 0.1 s |
| core | 7634 | 3 | 0 | 20 | 1404.7 s |
| adapters/bukkit/plugin | 444 | 0 | 0 | 0 | 24.6 s |
| adapters/bukkit/nms/v26_2_R1 | 296 | 0 | 0 | 1 | 61.3 s |
| adapters/bukkit/nms/v26_3_R1 | 398 | 0 | 0 | 5 | 343.6 s |
| **Total** | **8883** | **3** | **0** | **26** | — |

Passed: 8854 (8883 total minus 3 failed and 26 skipped).

The test suite was not modified.

## Environment-dependent failures (uid 0 only)

All 3 failures occur because tests run as root (uid 0). Root can write to read-only files and remove entries in read-only directories, so the failure paths the tests set up do not trigger.

1. `art.arcane.iris.configuration.IrisSettingsRewriteFailureTest.anUnwritableSettingsFileIsReported`
   - Test marks `iris.json` read-only with `setWritable(false)` and expects `reportError`.
   - As root the file is still writable, so no error is reported.
2. `art.arcane.iris.pack.PackResourceCleanupTest.restoreCopyFailureRollsBackCreatedDestinations`
   - Test makes a quarantined file unreadable with POSIX permissions.
   - As root the restore copy succeeds/removes the source anyway, and the `finally` block then fails with `NoSuchFileException` on `setPosixFilePermissions`.
3. `art.arcane.iris.pack.PackResourceCleanupTest.restoreSourceRemovalFailureRollsBackDestinationsAndPreservesDump`
   - Test makes the quarantine directory read-only.
   - As root source removal succeeds, then the `finally` block fails with `NoSuchFileException` on `setPosixFilePermissions`.

These are not source failures. Run the core test suite as an unprivileged user for a fully green run. In this root container, the packaging build was completed with `-x :core:test` after the full core suite ran in attempt 2.

## Purpur 26.3 smoke test

- Server: official Purpur 26.3 build 2662 (`26.3-2662-f819952`), downloaded from `https://api.purpurmc.org/v2/purpur/26.3/latest/download`.
- Directory: `/root/ChadStack/purpur-smoke-26.3` (disposable, outside any production directory).
- Configuration: `online-mode=false`, 1-2 GB heap, EULA accepted, test-only `server.properties`.
- Plugin: `artifacts/Iris-v4.3.8-hotfix-CraftBukkit-26.1.2-26.3.jar` copied into `plugins/`.
- Result:
  - Iris discovered and loaded: `[Iris]: Enabled in 669ms ...`.
  - Runtime injection deferred to first world load (default setting).
  - Server started fully: `Done (21.638s)!`.
  - Clean shutdown via `stop`: `SERVER_EXIT=0`.
  - No Iris errors or stack traces. Expected warnings: low memory (2 GB heap vs 3 GB+ recommended), default pack `overworld` not installed, offline insecure mode (test config).
  - The JAR also downloaded its SlimJar runtime libraries successfully from the configured repositories during startup.
- Full console log: `reports/purpur-26.3-smoke-console.txt`.

## Known limitations

- The 3 root-only tests above were not run as an unprivileged user in this container.
- No in-game world creation or pack download was tested; the smoke test covers plugin discovery, load, startup and clean shutdown only.
