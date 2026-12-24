# Iris 4.3.8 / Minecraft 26.3 Recovery Status

Status: **COMPLETE** (local build, tests, smoke test, artifact, documentation and GitHub publication done).

- Source tag: `4.3.8-hotfix-26.1.2-26.3`
- Source commit: `1bc7843a5251ba4ac85817969b0e1855efb3ed75`
- Release tag: `4.3.8-26.1.2-26.3` (`ed037ea40bd615f21fbfde57299192ff11b9b323`)
- Target: Iris 4.3.8, Bukkit/Paper/Purpur, Minecraft 26.1.2 - 26.3 (built on 26.3)
- Java: Temurin 25.0.5.1+2
- Gradle wrapper: 9.5.1
- Build command: `./gradlew buildBukkit --console=plain -PlocalVolmLibDirectory=/root/ChadStack/VolmLib-4.3.8`
- Build result: `BUILD SUCCESSFUL` for packaging with `-x :core:test` after the full core test run (3 root-only test failures, see TEST_HISTORY.md)
- Smoke test: Purpur 26.3 build 2662, Iris enabled, server `Done`, clean stop with exit 0
- Final JAR: `artifacts/Iris-v4.3.8-hotfix-CraftBukkit-26.1.2-26.3.jar`
- SHA-256: `b8f42214032be56f74e9e6ade2a3a250647e82cbe9ede7e750967c2ce69c3731`
- GitHub fork: `https://github.com/Web-Designer-Rohan/Iris`
- Published branch: `recovery/4.3.8-hotfix-purpur-26.3`
- Recovery release: `https://github.com/Web-Designer-Rohan/Iris/releases/tag/recovery-4.3.8-hotfix-26.3`
- Mirror copies also placed in `/root/ChadStack/Iris/artifacts/` and `/root/ChadStack/Iris/context/`.

Next steps: none.
