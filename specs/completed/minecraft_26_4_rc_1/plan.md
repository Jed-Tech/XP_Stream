# Implementation Plan - minecraft_26_4_rc_1

<!-- After Retain: specs/completed/minecraft_26_4_rc_1/plan.md. -->
<!-- This plan should align with minecraft_26_4_rc_1_spec.md in the same folder. -->

## Summary

Move the Fabric build of `xp_stream` and `saturation_regen` to Minecraft 26.4 Release Candidate 1, bump each mod's shared `mod_version` once (1.1.12 and 1.0.7), build and verify the Fabric JARs, and run a one-client-at-a-time smoke test. NeoForge stays on 26.3 and is not built or published.

Status: Complete for apply, Fabric build, and platform publish. NeoForge deferred. No GitHub Release. Closeout tag not created.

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
- No edits to `specs/completed/`, `scripts/`, or skill files during the change itself.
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

Publishing tools: Minotaur `2.10.0` and CurseForge Publish `0.11.0` (unchanged from `settings.gradle`). No plugin pin change.

Jeff stated that the RC1 builds were already published to Modrinth and CurseForge before this retain. Modrinth was verified from the public API on 2026-12-08. CurseForge was not re-checked from an author dashboard in this retain.

### Smoke test

Per-check pass/fail lines were not written into this plan before closeout. Jeff requested retain and stated the change is complete and the RC1 files are published. `just run-client` was not re-run during retain (no desktop client in this environment). Runtime acceptance of `26.4-rc-1` is consistent with the published Fabric files listing that game version.

| Variant | Tested game | Result | Checks | Tester |
| --- | --- | --- | --- | --- |
| xp_stream fabric | 26.4-rc-1 | not transcribed | load, burst pickup, XP totals, Mending | Jeff (stated complete; details not in plan) |
| saturation_regen fabric | 26.4-rc-1 | not transcribed | eat-when-hungry healing | Jeff (stated complete; details not in plan) |

### Preflight

`just publish-check` was not re-run during retain. Publish already happened on 2026-12-06.

### Upload results

| Mod | Platform | Result | Reference |
| --- | --- | --- | --- |
| xp_stream 1.1.12 | Modrinth | listed | version `Gy2BmXHN`, https://modrinth.com/project/QZqv3OuH/version/Gy2BmXHN — games `26.4-rc-1` and `26.4-rc-2`, loader fabric, **release**, file `xp_stream-fabric-26.4-rc-1-1.1.12.jar` |
| saturation_regen 1.0.7 | Modrinth | listed | version `SuHIOmWe`, https://modrinth.com/project/tVSBFigM/version/SuHIOmWe — games `26.4-rc-1` and `26.4-rc-2`, loader fabric, **release**, file `saturation_regen-fabric-26.4-rc-1-1.0.7.jar` |
| xp_stream 1.1.12 | CurseForge | listed (Jeff) | project 1411450; catalog tags `minecraft-26-snapshots` / `26-4-snapshot` |
| saturation_regen 1.0.7 | CurseForge | listed (Jeff) | project 1504958; catalog tags `minecraft-26-snapshots` / `26-4-snapshot` |

### Closeout

Follows `Docs/release-and-upgrades-flow/05-github-release-and-closeout.md`.

- Retain: this folder is archived to `specs/completed/minecraft_26_4_rc_1/` (this change).
- Tag: **not created.** Guide: every published source commit gets one annotated `monorepo-*` tag, whether or not a GitHub Release is requested. Format when pins differ: `monorepo-26.4-rc-1+26.3-<YYYY-MM-DD>` with the publish date in America/Denver. Published source commit is `77a5fc8` on 2026-12-06, so the intended tag is `monorepo-26.4-rc-1+26.3-2026-12-06`. Collision check during retain: no local or remote tag with that name. Do not create or push the tag until Jeff asks.
- GitHub Release: **not requested.** Guide: create only when the user explicitly asks; then tag first and use `just github-release-dry-run` / `just github-release`.
- README Git workflow: apply work stayed on `main`. This retain is a PR because Jeff asked for one.

## Tasks

- [x] **Task 1: Gate A.** Jeff approved Fabric-only bumps and deferred NeoForge on 2026-12-06.
- [x] **Task 2: Apply Fabric pin.** Root `gradle.properties`: `fabric_minecraft_version=26.4-rc-1`. Loader `0.20.1`, API `0.169.0+26.4`. NeoForge lines unchanged.
- [x] **Task 3: Bump shared mod versions.** `mods/xp_stream/gradle.properties` to `1.1.12`, `mods/saturation_regen/gradle.properties` to `1.0.7`.
- [x] **Task 4: Add Fabric-only changelog entries.** `## [1.1.12] - 2026-12-06` and `## [1.0.7] - 2026-12-06`, each with `### Changed` "Updated for Minecraft 26.4 Release Candidate 1 on Fabric."
- [x] **Task 5: Build Fabric.** `.\gradlew.bat ":mods:xp_stream:fabric:build" ":mods:saturation_regen:fabric:build"` succeeded under Gradle 9.8.2 / Loom 1.19.7 / Java 25.
- [x] **Task 6: Verify JARs.** `xp_stream-fabric-26.4-rc-1-1.1.12.jar` and `saturation_regen-fabric-26.4-rc-1-1.0.7.jar`. Both `depends.minecraft` `>=26.4-alpha.10 <26.5-`.
- [x] **Task 7: Update `plan.md`** after apply, validate, and publish. Apply, publish, and retain recorded. Per-check smoke lines were never filled in before closeout.
- [x] **Task 8: Commit and push.** Source `77a5fc8` on `main`. Retain is a separate PR.
- [x] **Task 9: Smoke test, one client at a time (Jeff).** Not transcribed into this plan. Jeff stated the change is complete.
  1. [x] `just run-client xp_stream fabric`: details not in plan (see Publish / Smoke test).
  2. [x] `just run-client saturation_regen fabric`: details not in plan (see Publish / Smoke test).
- [x] **Task 10: CurseForge catalog check** at publish time. Tags remain `minecraft-26-snapshots` / `26-4-snapshot`. Not re-run during retain.
- [x] **Task 11: Stop for publish decision.** Jeff approved and published the Fabric set.
- [x] **Task 12: Publish Fabric.** Modrinth verified via API on 2026-12-08. CurseForge confirmed by Jeff.
- [ ] **Task 13: Closeout tag** annotated `monorepo-26.4-rc-1+26.3-2026-12-06` on `77a5fc8` (`git tag -a`, then `git push origin <tag>` only after Jeff approves). Not created. Follow-up after retain. GitHub Release is separate and was not requested.

## Validation Strategy

- Fabric builds of both mods succeeded under Java 25 (Task 5), recorded at apply time.
- JAR names and `fabric.mod.json` values match Success Criteria 4 and 5 (Task 6). The declared range was not changed.
- Diff of the apply commit includes Fabric pins in `gradle.properties`, Loom `1.19.7` in `settings.gradle`, Gradle wrapper `9.8.2`, version/changelog, and the root tooling changelog. No file under `mods/*/neoforge` changes (Success Criteria 1 and 6).
- Jeff's per-check smoke results were not written into `plan.md` before retain. That gap is recorded rather than invented.
- Modrinth listings were re-checked from the public API during retain (`Gy2BmXHN`, `SuHIOmWe`).
- Retain verification: `/tmp/justbin/just --list` in this environment (just was not on PATH; the justfile still targets PowerShell). Publish and client recipes were not re-run.

## Risks / Follow-ups

- **Loom bump:** `1.18.2` cannot set up 26.4-rc-1 (`NumberFormatException: "3-mojang"`). Pin is `1.19.7` for the library-processor fix that landed for 26.4-pre-3 (PR #1683, “Fixes 26.4-pre3”).
- **Gradle wrapper:** Loom `1.19.7` requires Gradle `>=9.8.0`. Wrapper is `9.8.2` (9.8 patch line, not 9.8.0 or 9.9.x). Approved by Jeff on 2026-12-06.
- **Fabric API bump:** Dedicated `0.169.0+26.4` exists for RC 1. These mods do not depend on Fabric API at compile time.
- **NeoForge deferred:** Same as pre-2: NeoForm exists, NeoForge runtime does not. Re-check Maven when the next NeoForge upgrade starts.
- **Shared version with deferred NeoForge:** Source reads 1.1.12 / 1.0.7; last published NeoForge files stay at the previous published NeoForge versions.
- **Skipped pre-3 pin:** Gameplay risk review includes pre-3 notes. No separate pre-3 artifact is produced.
- **Declared range:** Kept `>=26.4-alpha.10 <26.5-`.
- **Modrinth channel and extra game version:** Listings are `release` and include `26.4-rc-2` in addition to `26.4-rc-1`. Repo pin stays RC 1. No RC 2 JAR was built.
- **CurseForge tags:** Expected `26-4-snapshot`. Dashboard was not re-opened during retain.
- **Smoke coverage:** Per-check results were not transcribed. Broader RC 1 / pre-3 bug-fix surface was not retested.
- **Closeout tag:** Still outstanding on `77a5fc8`. Per 05, create `monorepo-26.4-rc-1+26.3-2026-12-06` as annotated, after collision check, and push only for an approved release. Do not create it until Jeff asks.
- **GitHub Release:** Not requested. Do not run `just github-release`.
- **just on this Linux agent:** `just` is not on PATH; recipes expect PowerShell (`justfile` `set shell`). Retain used a local just binary only for `--list`.
