# Implementation Plan - minecraft_26_4_pre_release_1

<!-- Plan/act use specs/active/minecraft_26_4_pre_release_1/plan.md. After Retain: specs/completed/minecraft_26_4_pre_release_1/plan.md. -->
<!-- This plan should align with minecraft_26_4_pre_release_1_spec.md in the same folder. -->

## Summary

Move the Fabric build of `xp_stream` and `saturation_regen` to Minecraft 26.4 pre-release 1, bump each mod's shared `mod_version` once (1.1.10 and 1.0.5), build and verify the Fabric JARs, document deferred-loader behavior, and run a one-client-at-a-time smoke test. NeoForge stays on 26.3 and is not built or published.

Status: Tasks 1 to 6 are done on branch `cursor/minecraft-26-4-pre-1-trial-9e65`. Tasks 7 to 9 need Jeff for the smoke test and the CurseForge check. No publish.

## Approach

1. Apply the Fabric pins and the shared `mod_version` bumps in root and per-mod `gradle.properties`.
2. Add Fabric-only changelog entries.
3. Build the Fabric variants of both mods with targeted tasks, not `just build`, which also builds NeoForge.
4. Verify JAR names and the packaged `fabric.mod.json`.
5. Document the deferred NeoForge behavior in the flow docs.
6. Record handoffs, commit, push, and open a PR.
7. Smoke test one client at a time with Jeff. Then stop before any publish.

## Execution Constraints

- No publish, upload, tag, or GitHub Release. Do not run `just publish`, `just publish-check` against live platforms, or any `github-release` recipe.
- No edits to NeoForge pins or `neoforge.mods.toml`. No NeoForge build.
- No edits to `specs/completed/`, `scripts/`, or skill files.
- Use `.\gradlew.bat` with the Java 25 toolchain. PowerShell syntax only.
- Launch one client at a time. The next launch waits for Jeff's recorded result.

## Tasks

- [x] **Task 1: Apply Fabric pins.** Root `gradle.properties`: `fabric_minecraft_version=26.4-pre-1`, `fabric_api_version=0.167.1+26.4`. Loader `0.20.1` and NeoForge lines unchanged.
- [x] **Task 2: Bump shared mod versions.** `mods/xp_stream/gradle.properties` to `1.1.10`, `mods/saturation_regen/gradle.properties` to `1.0.5`.
- [x] **Task 3: Add Fabric-only changelog entries.** `## [1.1.10] - 2026-11-28` and `## [1.0.5] - 2026-11-28`, each with `### Changed` "Updated for Minecraft 26.4 pre-release 1 on Fabric."
- [x] **Task 4: Build Fabric.** `.\gradlew.bat ":mods:xp_stream:fabric:build" ":mods:saturation_regen:fabric:build"` succeeded.
- [x] **Task 5: Verify JARs.** `xp_stream-fabric-26.4-pre-1-1.1.10.jar` and `saturation_regen-fabric-26.4-pre-1-1.0.5.jar`. Both `fabric.mod.json` files show the right version and `depends.minecraft` `>=26.4-alpha.10 <26.5-`.
- [x] **Task 6: Document deferred-loader behavior.** Added step 5 to `02-apply-upgrade.md` and a deferred-loader paragraph to `04-publish.md`.
- [ ] **Task 7: Write handoffs.** `handoff-assess.md`, `handoff-apply.md`, and `handoff-validate.md` in this folder, from `Docs/release-and-upgrades-flow/reference/handoff-template.md`. The validate handoff lists the smoke tests as pending.
- [ ] **Task 8: Commit, push, and open PR.** Commit on `cursor/minecraft-26-4-pre-1-trial-9e65`, push, and open a PR against `main`.
- [ ] **Task 9: Smoke test, one client at a time (Jeff).** Jeff runs each Fabric client in turn and records pass or fail:
  1. `xp_stream` Fabric client: `just xp-stream-fabric-client`. Check burst pickup, XP totals, Mending. Use `Docs/XPCollectionTest.md` for measured numbers.
  2. `saturation_regen` Fabric client: `just saturation-regen-fabric-client`, after step 1 is recorded. Check healing below full hunger and above threshold, and the natural regeneration gamerule.
  Also confirm each mod loads with no mixin or loader errors and the Fabric log shows 26.4-pre-1 accepted.
- [ ] **Task 10: CurseForge catalog check (Jeff or agent with `CURSEFORGE_TOKEN`).** Confirm the Fabric CurseForge type and slug for 26.4 pre-release 1 before any publish. Update the slug only after the catalog is checked.
- [ ] **Task 11: Stop for publish decision.** Report the result and ask Jeff whether to publish Fabric. Do not publish.

## Validation Strategy

- Fabric builds of both mods succeed under Java 25 (Task 4, done).
- JAR names and `fabric.mod.json` values match Success Criteria 4 and 5 (Task 5, done).
- `git diff main -- gradle.properties mods/*/neoforge mods/*/neoforge/src` shows no NeoForge pin or metadata changes (Success Criteria 1 and 6).
- Jeff's recorded smoke-test results for both mods on Fabric (Task 9, Success Criteria 8).
- Handoffs exist with approval state (Task 7, Success Criteria 10).

## Risks / Follow-ups

- **Runtime version acceptance:** The `>=26.4-alpha.10 <26.5-` range is expected to accept 26.4-pre-1, but it is only confirmed when the client loads it (Task 9).
- **CurseForge tags:** The Fabric type and slug still point at Snapshot 10. The preflight could not check them without tokens (Task 10). Publish stays blocked until this is checked.
- **Shared version with deferred NeoForge:** NeoForge source now reads `mod_version` 1.1.10 and 1.0.5, but its last published files stay at 1.1.9 and 1.0.4. The next NeoForge upgrade will use the version in effect then.
- **Mixins:** The Mojang notes say none of the 73 fixes affects XP and food paths, but the smoke test is still required.
- **Publish:** Not part of this plan. Any publish needs separate explicit approval.
