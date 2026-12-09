# Implementation Plan - minecraft_26_4_pre_release_2

<!-- After Retain: specs/completed/minecraft_26_4_pre_release_2/plan.md. -->
<!-- This plan should align with minecraft_26_4_pre_release_2_spec.md in the same folder. -->

## Summary

Move the Fabric build of `xp_stream` and `saturation_regen` to Minecraft 26.4 pre-release 2, bump each mod's shared `mod_version` once (1.1.11 and 1.0.6), build and verify the Fabric JARs, and run a one-client-at-a-time smoke test. NeoForge stays on 26.3 and is not built or published.

Status: Complete. Fabric published and tagged. NeoForge deferred. No GitHub Release.

## Approach

1. Apply the Fabric Minecraft pin. Keep Fabric Loader and Fabric API unless a dedicated pre-2 API appears.
2. Bump shared `mod_version` values and add Fabric-only changelog entries.
3. Build the Fabric variants of both mods with targeted tasks, not `just build`, which also builds NeoForge.
4. Verify JAR names and the packaged `fabric.mod.json`.
5. Update `plan.md`, then commit and push to `origin/main`.
6. Smoke test one client at a time with jedtech. Then publish Fabric only, with jedtech's approval, and close out with the `monorepo-*` tag.

## Execution Constraints

- Publish, upload, and tag steps each need jedtech's explicit approval.
- No edits to NeoForge pins or `neoforge.mods.toml`. No NeoForge build.
- No edits to `specs/completed/`, `scripts/`, or skill files.
- Use `.\gradlew.bat` with the Java 25 toolchain. PowerShell syntax only.
- Launch one client at a time. The next launch waits for jedtech's recorded result.
- Do not bump `mod_version` until Gate A is approved. Approved by jedtech on 2026-11-29.

## Pins (assess)

| Loader | Current pin | Runtime available | Proposed pin | Declared range | Validation target |
| --- | --- | --- | --- | --- | --- |
| fabric | `26.4-pre-1`, loader `0.20.1`, API `0.167.1+26.4` | Yes: Fabric game list includes `26.4-pre-2`; loader `0.20.1` is listed. No Fabric API file for pre-2. | `fabric_minecraft_version=26.4-pre-2`; loader `0.20.1`; API `0.167.1+26.4` | keep `>=26.4-alpha.10 <26.5-` | Fabric client on 26.4-pre-2 |
| neoforge | `26.3` / `26.3.0.16-beta` | No `net.neoforged:neoforge` for 26.4-pre-2. NeoForm `26.4-pre-2-1` only. | unchanged (deferred) | unchanged | none this release |

### Mods

| Mod | Current `mod_version` | Proposed | Notes |
| --- | --- | --- | --- |
| xp_stream | 1.1.10 | 1.1.11 | compatibility-only patch; Fabric publish only |
| saturation_regen | 1.0.5 | 1.0.6 | compatibility-only patch; Fabric publish only |

### Upstream sources

- Mojang: https://www.minecraft.net/en-us/article/minecraft-26-4-pre-release-2 (31 fixes; datapack 128.2; `#wall_side_shape_override`). No listed change to XP pickup, Mending, hunger, saturation, exhaustion, or natural regeneration. Smoke-test those paths anyway.
- Fabric Loader: https://meta.fabricmc.net/v2/versions/loader/26.4-pre-2 (`0.20.1` first).
- Fabric API: Maven latest 26.4 is `0.167.1+26.4`. Modrinth filter for `26.4-pre-2` returned no versions.
- NeoForm: `26.4-pre-2-1` on https://maven.neoforged.net/releases/net/neoforged/neoform/
- NeoForge runtime: none under https://maven.neoforged.net/releases/net/neoforged/neoforge/ (no 26.4 directories).

### Gameplay risk marks

- XP orb pickup / mixin `ExperienceOrb.playerTouch`: no impact listed; smoke-test.
- Mending: no impact listed; smoke-test.
- Hunger / saturation / exhaustion / natural regen / mixin `FoodData.tick`: no impact listed; smoke-test eat-when-hungry healing.

## Applied (2026-11-29)

Approved by jedtech: Fabric-only version bumps (`xp_stream` 1.1.11, `saturation_regen` 1.0.6) and deferred NeoForge.

Applied pins: `fabric_minecraft_version=26.4-pre-2`, `fabric_loader_version=0.20.1`, `fabric_api_version=0.167.1+26.4`. NeoForge pins unchanged. `fabric.mod.json` ranges unchanged (`>=26.4-alpha.10 <26.5-`). No NeoForge descriptor or pin edits.

Changelogs: `mods/xp_stream/CHANGELOG.md` `## [1.1.11] - 2026-11-29`; `mods/saturation_regen/CHANGELOG.md` `## [1.0.6] - 2026-11-29`.

Pairs to test: `xp_stream` Fabric; `saturation_regen` Fabric. Deferred: both mods on NeoForge.

### Build results

| Variant | JAR | `mod_version` | Minecraft pin | `depends.minecraft` | Build |
| --- | --- | --- | --- | --- | --- |
| xp_stream fabric | `mods/xp_stream/fabric/build/libs/xp_stream-fabric-26.4-pre-2-1.1.11.jar` | 1.1.11 | 26.4-pre-2 | `>=26.4-alpha.10 <26.5-` | Success |
| saturation_regen fabric | `mods/saturation_regen/fabric/build/libs/saturation_regen-fabric-26.4-pre-2-1.0.6.jar` | 1.0.6 | 26.4-pre-2 | `>=26.4-alpha.10 <26.5-` | Success |
| xp_stream neoforge | deferred | — | 26.3 | unchanged | not built |
| saturation_regen neoforge | deferred | — | 26.3 | unchanged | not built |

## Publish

Publishing tools: Minotaur `2.10.0` and CurseForge Publish `0.11.0` match current Plugin Portal latest. No plugin pin change.

Approved by jedtech: xp_stream 1.1.11 fabric modrinth 26.4-pre-2 beta
Approved by jedtech: xp_stream 1.1.11 fabric curseforge 26-4-snapshot beta
Approved by jedtech: saturation_regen 1.0.6 fabric modrinth 26.4-pre-2 beta
Approved by jedtech: saturation_regen 1.0.6 fabric curseforge 26-4-snapshot beta

### Preflight

`just publish-check <mod> fabric all` passed for both mods on 2026-11-29. Changelog sections present. Modrinth accepted the token, lists `26.4-pre-2` and `fabric`, and had no existing `1.1.11` / `1.0.6` Fabric versions. CurseForge catalog includes `minecraft-26-snapshots` / `26-4-snapshot` with client and server environments.

### Upload results

| Mod | Platform | Result | Reference |
| --- | --- | --- | --- |
| xp_stream 1.1.11 | Modrinth | listed | version `vOMM6bto`, https://modrinth.com/project/QZqv3OuH/version/vOMM6bto — game `26.4-pre-2`, loader fabric, beta, file `xp_stream-fabric-26.4-pre-2-1.1.11.jar` |
| saturation_regen 1.0.6 | Modrinth | listed | version `6nC9bWHN`, https://modrinth.com/project/tVSBFigM/version/6nC9bWHN — game `26.4-pre-2`, loader fabric, beta, file `saturation_regen-fabric-26.4-pre-2-1.0.6.jar` |
| xp_stream 1.1.11 | CurseForge | listed (jedtech, dashboard) | project 1411450 |
| saturation_regen 1.0.6 | CurseForge | listed (jedtech, dashboard) | project 1504958 |

CurseForge: jedtech confirmed both new Fabric files look good on the author dashboard (2026-11-29).

### Closeout

- Tag: `monorepo-26.4-pre-2+26.3-2026-11-29`, annotated, on `9cacaa0`.
- Collision check: no local or remote tag with that name before create.
- No GitHub Release. Not requested.

Smoke test:

| Variant | Tested game | Result | Checks | Tester |
| --- | --- | --- | --- | --- |
| xp_stream fabric | 26.4-pre-2 | PASS | load, burst pickup, XP totals, Mending | jedtech, 2026-11-29 |
| saturation_regen fabric | 26.4-pre-2 | PASS | eat-when-hungry healing | jedtech, 2026-11-29 |

## Tasks

- [x] **Task 1: Gate A.** jedtech approved Fabric-only bumps and deferred NeoForge on 2026-11-29.
- [x] **Task 2: Apply Fabric pin.** Root `gradle.properties`: `fabric_minecraft_version=26.4-pre-2`. Loader `0.20.1`, API `0.167.1+26.4`, and NeoForge lines unchanged.
- [x] **Task 3: Bump shared mod versions.** `mods/xp_stream/gradle.properties` to `1.1.11`, `mods/saturation_regen/gradle.properties` to `1.0.6`.
- [x] **Task 4: Add Fabric-only changelog entries.** `## [1.1.11] - 2026-11-29` and `## [1.0.6] - 2026-11-29`, each with `### Changed` "Updated for Minecraft 26.4 pre-release 2 on Fabric."
- [x] **Task 5: Build Fabric.** `.\gradlew.bat ":mods:xp_stream:fabric:build" ":mods:saturation_regen:fabric:build"` succeeded.
- [x] **Task 6: Verify JARs.** `xp_stream-fabric-26.4-pre-2-1.1.11.jar` and `saturation_regen-fabric-26.4-pre-2-1.0.6.jar`. Both `depends.minecraft` `>=26.4-alpha.10 <26.5-`.
- [x] **Task 7: Update `plan.md`** after apply, validate, and publish. Apply, validate, publish, and closeout recorded.
- [x] **Task 8: Commit and push.** Source `9cacaa0`; plan closeout `e40eb96`. Pushed to `origin/main`. No PR.
- [x] **Task 9: Smoke test, one client at a time (jedtech).**
  1. [x] `just run-client xp_stream fabric`: PASS (load, burst pickup, XP totals, Mending). Runtime accepted 26.4-pre-2.
  2. [x] `just run-client saturation_regen fabric`: PASS (eat-when-hungry healing).
- [x] **Task 10: CurseForge catalog check** at publish time. Preflight passed `minecraft-26-snapshots` / `26-4-snapshot` for both mods on Fabric.
- [x] **Task 11: Stop for publish decision.** jedtech approved the Fabric set on 2026-11-29 (`proceed`).
- [x] **Task 12: Publish Fabric.** Modrinth verified via API. CurseForge confirmed by jedtech on the author dashboard.
- [x] **Task 13: Closeout tag** `monorepo-26.4-pre-2+26.3-2026-11-29` on `9cacaa0`.

## Validation Strategy

- Fabric builds of both mods succeed under Java 25 (Task 5).
- JAR names and `fabric.mod.json` values match Success Criteria 4 and 5 (Task 6). Runtime acceptance of 26.4-pre-2 by `>=26.4-alpha.10 <26.5-` is confirmed by client load (Task 9).
- Diff changes only Fabric lines in `gradle.properties` plus version/changelog. No file under `mods/*/neoforge` changes (Success Criteria 1 and 6).
- jedtech's recorded smoke-test results for both mods on Fabric (Task 9).
- Results and approval are in `plan.md` (Task 7, Success Criteria 9).

## Risks / Follow-ups

- **Fabric API gap:** No API build lists `26.4-pre-2`. These mods do not depend on Fabric API at compile time. Both Fabric clients loaded on 26.4-pre-2.
- **NeoForge deferred:** Same as pre-1: NeoForm exists, NeoForge runtime does not. Re-check Maven when the next NeoForge upgrade starts.
- **Shared version with deferred NeoForge:** Source will read 1.1.11 / 1.0.6; last published NeoForge files stay at the previous published NeoForge versions.
- **CurseForge tags:** Preflight used `26-4-snapshot`. jedtech confirmed the new files look good on the dashboard.
- **Smoke coverage:** Burst pickup, XP totals, Mending, and eat-when-hungry healing passed. Broader 26.4-pre-2 bug-fix surface was not retested.
- **Git identity:** Closeout tag used this machine's existing git config (`Your Name <your.email@example.com>`). Git config was not changed.
- **Closeout tag:** `monorepo-26.4-pre-2+26.3-2026-11-29` on `9cacaa0`, pushed. The later commit `e40eb96` only updated this plan.
