# Implementation Plan - minecraft_26_4_rc_1

<!-- Plan/act use specs/active/minecraft_26_4_rc_1/plan.md. After Retain: specs/completed/minecraft_26_4_rc_1/plan.md. -->
<!-- This plan should align with minecraft_26_4_rc_1_spec.md in the same folder. -->

## Summary

Move the Fabric build of `xp_stream` and `saturation_regen` to Minecraft 26.4 Release Candidate 1, bump each mod's shared `mod_version` once (1.1.12 and 1.0.7), build and verify the Fabric JARs, and run a one-client-at-a-time smoke test. NeoForge stays on 26.3 and is not built or published.

Status: Applied and built. Waiting for smoke test (one client at a time).

## Approach

1. Apply the Fabric Minecraft pin and the dedicated RC 1 Fabric API. Keep Fabric Loader `0.20.1`.
2. Bump shared `mod_version` values and add Fabric-only changelog entries.
3. Build the Fabric variants of both mods with targeted tasks, not `just build`, which also builds NeoForge.
4. Verify JAR names and the packaged `fabric.mod.json`.
5. Update `plan.md`, then commit and push to `origin/main`.
6. Smoke test one client at a time with Jeff. Then publish Fabric only, with Jeff's approval, and close out with the `monorepo-*` tag.

## Execution Constraints

- Publish, upload, and tag steps each need Jeff's explicit approval.
- No edits to NeoForge pins or `neoforge.mods.toml`. No NeoForge build.
- No edits to `specs/completed/`, `scripts/`, or skill files.
- Use `.\gradlew.bat` with the Java 25 toolchain. PowerShell syntax only.
- Launch one client at a time. The next launch waits for Jeff's recorded result.
- Do not bump `mod_version` until Gate A is approved. Approved by Jeff on 2026-12-06.

## Pins (assess)

| Loader | Current pin | Runtime available | Proposed pin | Declared range | Validation target |
| --- | --- | --- | --- | --- | --- |
| fabric | `26.4-pre-2`, loader `0.20.1`, API `0.167.1+26.4` | Yes: Fabric game list includes `26.4-rc-1`; loader `0.20.1` is listed first. Fabric API `0.169.0+26.4` is published for `26.4-rc-1`. | `fabric_minecraft_version=26.4-rc-1`; loader `0.20.1`; API `0.169.0+26.4` | keep `>=26.4-alpha.10 <26.5-` | Fabric client on 26.4-rc-1 |
| neoforge | `26.3` / `26.3.0.16-beta` | No `net.neoforged:neoforge` for 26.4-rc-1. NeoForm `26.4-rc-1-1` only. | unchanged (deferred) | unchanged | none this release |

### Mods

| Mod | Current `mod_version` | Proposed | Notes |
| --- | --- | --- | --- |
| xp_stream | 1.1.11 | 1.1.12 | compatibility-only patch; Fabric publish only |
| saturation_regen | 1.0.6 | 1.0.7 | compatibility-only patch; Fabric publish only |

### Upstream sources

- Mojang RC 1: https://www.minecraft.net/en-us/article/minecraft-26-4-release-candidate-1 (datapack 129.0; `minecraft:shoot_projectile` 0–128; MC-313660 straw-bed sound; MC-313701 dispenser crash). No listed change to XP pickup, Mending, hunger, saturation, exhaustion, or natural regeneration.
- Mojang Pre-Release 3 (skipped pin): https://www.minecraft.net/en-us/article/minecraft-26-4-pre-release-3 (15 fixes; none on those paths).
- Fabric Loader: https://meta.fabricmc.net/v2/versions/loader/26.4-rc-1 (`0.20.1` first, stable).
- Fabric API: Maven latest 26.4 is `0.169.0+26.4`; Modrinth/CurseForge list game `26.4-rc-1`.
- NeoForm: `26.4-rc-1-1` on https://maven.neoforged.net/releases/net/neoforged/neoform/
- NeoForge runtime: none under https://maven.neoforged.net/releases/net/neoforged/neoforge/ (no 26.4 directories).

### Gameplay risk marks

- XP orb pickup / mixin `ExperienceOrb.playerTouch`: no impact listed in RC 1 or skipped pre-3; smoke-test.
- Mending: no impact listed; smoke-test.
- Hunger / saturation / exhaustion / natural regen / mixin `FoodData.tick`: no impact listed; smoke-test eat-when-hungry healing.

## Applied (2026-12-06)

Approved by Jeff: Fabric-only version bumps (`xp_stream` 1.1.12, `saturation_regen` 1.0.7) and deferred NeoForge.

Applied pins: `fabric_minecraft_version=26.4-rc-1`, `fabric_loader_version=0.20.1`, `fabric_api_version=0.169.0+26.4`. Loom `1.18.2` failed Minecraft setup on 26.4-rc-1 (`NumberFormatException: "3-mojang"` in `LibraryContext.supportsJava19OrLater`). Bumped `settings.gradle` Loom pin to `1.19.7` (PR #1683, “Fixes 26.4-pre3”). Gradle wrapper bumped `9.7.1` → `9.8.2` (Jeff approved 2026-12-06). NeoForge pins unchanged. `fabric.mod.json` ranges unchanged (`>=26.4-alpha.10 <26.5-`). No NeoForge descriptor or pin edits.

Changelogs: `mods/xp_stream/CHANGELOG.md` `## [1.1.12] - 2026-12-06`; `mods/saturation_regen/CHANGELOG.md` `## [1.0.7] - 2026-12-06`.

Pairs to test: `xp_stream` Fabric; `saturation_regen` Fabric. Deferred: both mods on NeoForge.

### Build results

| Variant | JAR | `mod_version` | Minecraft pin | `depends.minecraft` | Build |
| --- | --- | --- | --- | --- | --- |
| xp_stream fabric | `mods/xp_stream/fabric/build/libs/xp_stream-fabric-26.4-rc-1-1.1.12.jar` | 1.1.12 | 26.4-rc-1 | `>=26.4-alpha.10 <26.5-` | Success |
| saturation_regen fabric | `mods/saturation_regen/fabric/build/libs/saturation_regen-fabric-26.4-rc-1-1.0.7.jar` | 1.0.7 | 26.4-rc-1 | `>=26.4-alpha.10 <26.5-` | Success |
| xp_stream neoforge | deferred | — | 26.3 | unchanged | not built |
| saturation_regen neoforge | deferred | — | 26.3 | unchanged | not built |

## Publish

Not started. Publishing tools and catalog checks run at publish time.

## Tasks

- [x] **Task 1: Gate A.** Jeff approved Fabric-only bumps and deferred NeoForge on 2026-12-06.
- [x] **Task 2: Apply Fabric pin.** Root `gradle.properties`: `fabric_minecraft_version=26.4-rc-1`. Loader `0.20.1`, API `0.169.0+26.4`. NeoForge lines unchanged.
- [x] **Task 3: Bump shared mod versions.** `mods/xp_stream/gradle.properties` to `1.1.12`, `mods/saturation_regen/gradle.properties` to `1.0.7`.
- [x] **Task 4: Add Fabric-only changelog entries.** `## [1.1.12] - 2026-12-06` and `## [1.0.7] - 2026-12-06`, each with `### Changed` "Updated for Minecraft 26.4 Release Candidate 1 on Fabric."
- [x] **Task 5: Build Fabric.** `.\gradlew.bat ":mods:xp_stream:fabric:build" ":mods:saturation_regen:fabric:build"` succeeded under Gradle 9.8.2 / Loom 1.19.7 / Java 25.
- [x] **Task 6: Verify JARs.** `xp_stream-fabric-26.4-rc-1-1.1.12.jar` and `saturation_regen-fabric-26.4-rc-1-1.0.7.jar`. Both `depends.minecraft` `>=26.4-alpha.10 <26.5-`.
- [ ] **Task 7: Update `plan.md`** after apply, validate, and publish.
- [ ] **Task 8: Commit and push.** Work on `main`, push to `origin/main`. No PR unless Jeff names another branch.
- [ ] **Task 9: Smoke test, one client at a time (Jeff).**
  1. [ ] `just run-client xp_stream fabric`: load, burst pickup, XP totals, Mending. Runtime must accept 26.4-rc-1.
  2. [ ] `just run-client saturation_regen fabric`: eat-when-hungry healing.
- [ ] **Task 10: CurseForge catalog check** at publish time.
- [ ] **Task 11: Stop for publish decision.** Present the Fabric set and wait for Jeff.
- [ ] **Task 12: Publish Fabric** only after recorded approval lines.
- [ ] **Task 13: Closeout tag** `monorepo-26.4-rc-1+26.3-<YYYY-MM-DD>` on the published source commit, after `spar-retain`.

## Validation Strategy

- Fabric builds of both mods succeed under Java 25 (Task 5).
- JAR names and `fabric.mod.json` values match Success Criteria 4 and 5 (Task 6). Runtime acceptance of 26.4-rc-1 by `>=26.4-alpha.10 <26.5-` is confirmed by client load (Task 9).
- Diff includes Fabric pins in `gradle.properties`, Loom `1.19.7` in `settings.gradle`, Gradle wrapper `9.8.2`, version/changelog, and the root tooling changelog. No file under `mods/*/neoforge` changes (Success Criteria 1 and 6).
- Jeff's recorded smoke-test results for both mods on Fabric (Task 9).
- Results and approval are in `plan.md` (Task 7, Success Criteria 9).

## Risks / Follow-ups

- **Loom bump:** `1.18.2` cannot set up 26.4-rc-1 (`NumberFormatException: "3-mojang"`). Pin is `1.19.7` for the library-processor fix that landed for 26.4-pre-3 (PR #1683, “Fixes 26.4-pre3”).
- **Gradle wrapper:** Loom `1.19.7` requires Gradle `>=9.8.0`. Wrapper is `9.8.2` (9.8 patch line, not 9.8.0 or 9.9.x). Approved by Jeff on 2026-12-06.
- **Fabric API bump:** Dedicated `0.169.0+26.4` exists for RC 1. These mods do not depend on Fabric API at compile time. If the client fails to load, record the evidence before changing the pin.
- **NeoForge deferred:** Same as pre-2: NeoForm exists, NeoForge runtime does not. Re-check Maven when the next NeoForge upgrade starts.
- **Shared version with deferred NeoForge:** Source will read 1.1.12 / 1.0.7; last published NeoForge files stay at the previous published NeoForge versions.
- **Skipped pre-3 pin:** Gameplay risk review includes pre-3 notes. No separate pre-3 artifact is produced.
- **Declared range:** Keep `>=26.4-alpha.10 <26.5-`. Confirm 26.4-rc-1 is accepted at client load; do not widen or narrow without evidence.
- **CurseForge tags:** Preflight should still see `minecraft-26-snapshots` / `26-4-snapshot` unless the catalog has an RC-specific slug.
- **Smoke coverage:** Burst pickup, XP totals, Mending, and eat-when-hungry healing. Broader RC 1 / pre-3 bug-fix surface is not retested.
