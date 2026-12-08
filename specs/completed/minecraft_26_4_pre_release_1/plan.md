> Archived release record using an older format. Do not reuse this workflow.

# Implementation Plan - minecraft_26_4_pre_release_1

<!-- Plan/act use specs/active/minecraft_26_4_pre_release_1/plan.md. After Retain: specs/completed/minecraft_26_4_pre_release_1/plan.md. -->
<!-- This plan should align with minecraft_26_4_pre_release_1_spec.md in the same folder. -->

## Summary

Move the Fabric build of `xp_stream` and `saturation_regen` to Minecraft 26.4 pre-release 1, bump each mod's shared `mod_version` once (1.1.10 and 1.0.5), build and verify the Fabric JARs, document deferred-loader behavior, and run a one-client-at-a-time smoke test. NeoForge stays on 26.3 and is not built or published.

Status: Complete. Fabric was smoke-tested by jedtech and published with his approval on 2026-11-28, and the closeout tag is pushed. NeoForge stayed deferred. One follow-up is open: confirm the CurseForge file tags on the dashboard (Risks / Follow-ups).

## Approach

1. Apply the Fabric pins and the shared `mod_version` bumps in root and per-mod `gradle.properties`.
2. Add Fabric-only changelog entries.
3. Build the Fabric variants of both mods with targeted tasks, not `just build`, which also builds NeoForge.
4. Verify JAR names and the packaged `fabric.mod.json`.
5. Document the deferred NeoForge behavior in the flow docs.
6. Record handoffs, commit, push, and open a PR.
7. Smoke test one client at a time with jedtech. Then publish Fabric only, with jedtech's approval, and close out with the `monorepo-*` tag.

## Execution Constraints

- Publish, upload, and tag steps each need jedtech's explicit approval. Approved and run for Fabric only; see `handoff-publish.md`. No GitHub Release.
- No edits to NeoForge pins or `neoforge.mods.toml`. No NeoForge build.
- No edits to `specs/completed/`, `scripts/`, or skill files.
- Use `.\gradlew.bat` with the Java 25 toolchain. PowerShell syntax only.
- Launch one client at a time. The next launch waits for jedtech's recorded result.

## Tasks

- [x] **Task 1: Apply Fabric pins.** Root `gradle.properties`: `fabric_minecraft_version=26.4-pre-1`, `fabric_api_version=0.167.1+26.4`. Loader `0.20.1` and NeoForge lines unchanged.
- [x] **Task 2: Bump shared mod versions.** `mods/xp_stream/gradle.properties` to `1.1.10`, `mods/saturation_regen/gradle.properties` to `1.0.5`.
- [x] **Task 3: Add Fabric-only changelog entries.** `## [1.1.10] - 2026-11-28` and `## [1.0.5] - 2026-11-28`, each with `### Changed` "Updated for Minecraft 26.4 pre-release 1 on Fabric."
- [x] **Task 4: Build Fabric.** `.\gradlew.bat ":mods:xp_stream:fabric:build" ":mods:saturation_regen:fabric:build"` succeeded.
- [x] **Task 5: Verify JARs.** `xp_stream-fabric-26.4-pre-1-1.1.10.jar` and `saturation_regen-fabric-26.4-pre-1-1.0.5.jar`. Both `fabric.mod.json` files show the right version and `depends.minecraft` `>=26.4-alpha.10 <26.5-`.
- [x] **Task 6: Document deferred-loader behavior.** Added step 5 to `02-apply-upgrade.md` and a deferred-loader paragraph to `04-publish.md`.
- [x] **Task 7: Write handoffs.** `handoff-assess.md`, `handoff-apply.md`, `handoff-validate.md`, and `handoff-publish.md` are in this folder.
- [x] **Task 8: Commit, push, and open PR.** Merged as PR #3 (merge commit `11259c8`).
- [x] **Task 9: Smoke test, one client at a time (jedtech).** jedtech reported PASS for both:
  1. `xp_stream` Fabric client (`just xp-stream-fabric-client`): load, burst pickup, XP totals, and Mending.
  2. `saturation_regen` Fabric client (`just saturation-regen-fabric-client`): eat-when-hungry healing, recorded separately. The threshold and natural-regeneration gamerule checks were not run.
- [x] **Task 10: CurseForge catalog check.** Explained, not fully closed. The preflight catalog check passed for `minecraft-26-snapshots` / `26-4-snapshot`, and the slug was kept. Confirming the new file tags on the dashboard is an open follow-up.
- [x] **Task 11: Stop for publish decision.** jedtech approved the Fabric publish of both mods to Modrinth and CurseForge (approval lines in `handoff-publish.md`).
- [x] **Task 12: Publish Fabric.** Modrinth uploads verified through the API. CurseForge uploads succeeded, and their file pages were not verified (see Risks / Follow-ups).
- [x] **Task 13: Closeout tag.** `monorepo-26.4-pre-1-2026-11-28`, annotated, on `3c31a19`, pushed to `origin`. No GitHub Release.

## Validation Strategy

- Fabric builds of both mods succeed under Java 25 (Task 4).
- JAR names and `fabric.mod.json` values match Success Criteria 4 and 5 (Task 5). Runtime acceptance of 26.4-pre-1 by `>=26.4-alpha.10 <26.5-` is confirmed by the `xp_stream` client load (Task 9).
- The PR 3 diff changes only the Fabric lines in `gradle.properties`. No file under `mods/*/neoforge` changed (Success Criteria 1 and 6).
- jedtech's recorded smoke-test results for both mods on Fabric (Task 9, Success Criteria 8).
- Handoffs exist with approval state (Task 7, Success Criteria 10). `just publish-check` passed for both mods on Fabric before upload (`handoff-publish.md`).
- Modrinth uploads verified through the API. CurseForge uploads not verified from this machine (Success Criteria 11).

## Risks / Follow-ups

- **CurseForge file tags (open):** Both Fabric uploads were submitted with `26-4-snapshot`. The CurseForge API returned 403 with the local token, so the file tags are unconfirmed. jedtech should check both files on the author dashboard. This also applies to the next Fabric publish.
- **Smoke coverage gap:** The `saturation_regen` threshold and natural-regeneration gamerule checks were not run on 26.4-pre-1. The routine check was narrowed to eat-when-hungry healing in `ee4ed43`. Run the other checks in a future validation if that behavior matters for this release line.
- **Tag identity:** The closeout tag was created with the repo default identity (`Your Name <your.email@example.com>`), because `git user.name` and `user.email` are not set on this machine. The tag is pushed and was not rewritten. Set the git identity before the next tag.
- **NeoForge deferred:** At release time, no `net.neoforged:neoforge` runtime existed for 26.4-pre-1 (only `neoform-26.4-pre-1-1`). Re-check the NeoForged Maven when the next NeoForge upgrade starts.
- **Shared version with deferred NeoForge:** NeoForge source reads `mod_version` 1.1.10 and 1.0.5, but its last published files stay at 1.1.9 and 1.0.4. The next NeoForge upgrade will use the version in effect then.
- **Mixins:** The smoke tests cover the XP pickup, XP totals, Mending, and eat-when-hungry healing paths. They do not cover the wider 73-fix surface in Mojang's notes.
- **Publish:** Done for Fabric. Any further publish, including NeoForge, needs separate explicit approval.
