# Implementation Plan - minecraft_26_4

<!-- Plan/act use specs/active/minecraft_26_4/plan.md. After Retain: specs/completed/minecraft_26_4/. -->
<!-- This plan should align with minecraft_26_4_spec.md in the same folder. -->

## Summary

Two separately gated Minecraft 26.4 upgrades of `xp_stream` and `saturation_regen`, each running [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md) on its own.

- **Bump A (Fabric):** when Fabric meta lists stable `26.4`, pin Fabric to `26.4`, set versions to 1.1.13 / 1.0.8, validate Fabric pairs, publish Fabric, tag. NeoForge pins stay on 26.3.
- **Bump B (NeoForge):** when Maven has `net.neoforged:neoforge` for 26.4, pin NeoForge to that runtime, set versions to 1.1.14 / 1.0.9 if A already shipped, validate NeoForge pairs, publish **both** mods on NeoForge, tag. Do not start B because A is in progress.

Do not combine the bumps. Do not implement until Jeff confirms this plan. Spec-only work stays on PR #5; apply/publish follows the flow git rule (`main` unless Jeff names another branch).

## Approach

1. Treat Fabric and NeoForge as independent workstreams. Check each gate at the start of that bump's assess. If the gate is false, record evidence in this file and stop that bump. Continue the other bump only if *its* gate is true.
2. For a true gate: assess that loader only (01), apply that loader's pins/descriptors plus the approved `mod_version` and changelog (02), validate with per-pair Gradle `build` then `just run-client` (03), publish with `just publish-check` / `just publish` and an explicit loader (04), close out with a `monorepo-*` tag (05). `spar-retain` this folder only after Bump B has shipped or been explicitly deferred.
3. Pick `fabric_api_version` during Bump A apply from whatever Fabric recommends at that moment. Record the chosen version here before editing `gradle.properties`.
4. Publish XP Stream before Saturation Regen on each platform. Both mods are public on Fabric (A) and on NeoForge (B).

## Execution Constraints

- Spec decisions 1–13 are fixed. Do not edit `minecraft_26_4_rc_1`, `Docs/technicalBrief.md`, `specs/completed/`, `scripts/`, skill files, or project guides.
- PowerShell-compatible commands. Java 25 (`org.gradle.java.home`). Prefer `just` recipes except the validate-phase pair builds, which must be:

  ```text
  .\gradlew.bat ":mods:<mod>:<loader>:build"
  ```

- Do not use `just build`, `just build-all`, `just xp-stream-build`, or `just saturation-regen-build` as one-loader proof.
- `just publish <mod>` without a loader publishes both loaders. Always pass `fabric` or `neoforge`.
- One client at a time. The next `just run-client` waits for Jeff's recorded result.
- Publish, upload, and tag: record `Approved by <name>: <mod> <version> <loader> <platform> <game tag> <channel>` in this file before the upload command.
- Do not apply Bump A while Fabric meta still lists an RC as the latest game version. Do not apply Bump B on NeoForm or PR #3748 alone.
- If Bump B's gate is true before Bump A has shipped, stop and confirm versions with Jeff (approved 1.1.14 / 1.0.9 assume A shipped first).

## Tasks

### Bump A — Fabric 26.4

Do not start these tasks until the Fabric gate is true. Bump B tasks are not part of this section.

- [ ] **A1. Gate check (01-assess).** Confirm Fabric meta lists stable game version `26.4` (not only `26.4-rc-2`). If false: record the listed versions here, stop Bump A, do not apply. If true: continue.
- [ ] **A2. Assess Fabric (01-assess).** Review Mojang notes from `26.4-rc-1` through `26.4` (include RC2). Check Loader (keep `0.20.1` if still first stable for `26.4`) and Loom (`1.19.7` unless setup of `26.4` will fail). Mark XP pickup, Mending, hunger, saturation, exhaustion, natural regeneration, and mixin targets. Fill the Fabric row under Pins (A) below. Do not fill or change the NeoForge pin row.
- [ ] **A3. Choose Fabric API (spec decision 11).** At this apply time, take the Fabric API build Fabric recommends for `26.4`. Record the exact version in Pins (A). Do not use a version invented in the spec. Then set `fabric_api_version` in root `gradle.properties` to that recorded value.
- [ ] **A4. Apply Fabric (02-apply).** Set `fabric_minecraft_version=26.4` and the assessed loader. Keep `depends.minecraft` `>=26.4-alpha.10 <26.5-` unless A2 recorded evidence to change it. Do not edit NeoForge pins or either `neoforge.mods.toml`. Set `mods/xp_stream` `mod_version=1.1.13` and `mods/saturation_regen` `mod_version=1.0.8`. Add `## [1.1.13]` / `## [1.0.8]` changelog entries with `### Changed` naming Minecraft 26.4 on Fabric. Root changelog only if Loom/wrapper/tooling actually changed.
- [ ] **A5. Toolchain.** `just doctor` succeeds (Success Criterion 1).
- [ ] **A6. Pair builds (03-validate, Success Criterion 7).**

  ```text
  .\gradlew.bat ":mods:xp_stream:fabric:build"
  .\gradlew.bat ":mods:saturation_regen:fabric:build"
  ```

  Confirm `xp_stream-fabric-26.4-1.1.13.jar` and `saturation_regen-fabric-26.4-1.0.8.jar`, packaged versions, and `depends.minecraft`.
- [ ] **A7. Record apply.** Update Pins (A), changelog pointers, and pairs-to-test in this file. `git diff` must show no NeoForge pin or descriptor edits (Success Criterion 3).
- [ ] **A8. Commit/push apply.** Follow the flow git rule: `main` / `origin/main` unless Jeff names another branch.
- [ ] **A9. Smoke tests (03-validate, Success Criterion 8).** One client at a time:
  1. `just run-client xp_stream fabric` (or `just xp-stream-fabric-client`): burst pickup, XP totals, Mending; runtime accepts `26.4`.
  2. After Jeff's recorded result: `just run-client saturation_regen fabric` (or `just saturation-regen-fabric-client`): eat-when-hungry healing.
- [ ] **A10. Publish-tool review (04-publish).** Compare Minotaur and CurseForge Publish pins in `settings.gradle` to current releases. Change them only if needed for this Fabric publish; rebuild and re-validate if a plugin change alters artifacts.
- [ ] **A11. Preflight (04-publish, Success Criterion 9).** For each of `xp_stream` then `saturation_regen`, each platform:

  ```text
  just publish-check <mod> fabric modrinth
  just publish-check <mod> fabric curseforge
  ```

  If CurseForge requires a 26.4 release slug instead of `minecraft-26-snapshots` / `26-4-snapshot`, change `curseforge_fabric_game_version_type` and `curseforge_fabric_game_version_slug` (approved) and re-run preflight. Record the tags used.
- [ ] **A12. Stop for publish approval.** Present the Fabric set. Wait. Before any upload, write approval lines in this file.
- [ ] **A13. Publish Fabric (04-publish).** `just publish <mod> fabric modrinth` then `just publish <mod> fabric curseforge`, XP Stream before Saturation Regen. Verify each file before the next. Do not pass loader `all`.
- [ ] **A14. Closeout tag (05).** Annotated `monorepo-26.4+26.3-<YYYY-MM-DD>` (America/Denver publish date) on the published source commit. Push the tag only after Jeff's approval. No GitHub Release unless requested. Do **not** `spar-retain` yet.

### Bump B — NeoForge 26.4

Do not start these tasks until the NeoForge gate is true. Do not start them because Bump A is in progress or finished.

- [ ] **B0. Order check.** If Bump A has not shipped, stop and confirm versions with Jeff before any Bump B apply. Approved 1.1.14 / 1.0.9 assume A shipped first.
- [ ] **B1. Gate check (01-assess).** Confirm a `net.neoforged:neoforge` artifact for Minecraft 26.4 on https://maven.neoforged.net/releases/net/neoforged/neoforge/. NeoForm and PR #3748 are not sufficient. If false: record evidence here, stop Bump B, leave 26.3 pins unchanged.
- [ ] **B2. Assess NeoForge (01-assess).** Record `neoforge_version`, `neoforge_dependency_minimum`, Minecraft `versionRange` (`[26.4-,)` or MDK/assess), and whether ModDevGradle must move from `2.0.147` (research latest was `2.0.149`). Gameplay risk marks as in A2. Fill Pins (B). Do not change Fabric pins unless assess shows a required toolchain conflict; if that happens, stop and ask.
- [ ] **B3. Apply NeoForge (02-apply).** Set NeoForge pins and both `neoforge.mods.toml` Minecraft ranges. Set `xp_stream` `1.1.14` and `saturation_regen` `1.0.9` (or the B0-confirmed pair). Changelog `### Changed` naming Minecraft 26.4 on NeoForge. Root changelog only if MDG or other tooling changed.
- [ ] **B4. Toolchain.** `just doctor` succeeds.
- [ ] **B5. Pair builds (03-validate, Success Criterion 12).**

  ```text
  .\gradlew.bat ":mods:xp_stream:neoforge:build"
  .\gradlew.bat ":mods:saturation_regen:neoforge:build"
  ```

  Confirm `*-neoforge-26.4-<version>.jar` for both mods.
- [ ] **B6. Record apply.** Update Pins (B) and pairs-to-test. `git diff` must not revert Fabric `26.4` pins.
- [ ] **B7. Commit/push apply.** Same git rule as A8.
- [ ] **B8. Smoke tests (Success Criterion 13).** One client at a time:
  1. `just run-client xp_stream neoforge` (or `just xp-stream-neoforge-client`).
  2. After Jeff's recorded result: `just run-client saturation_regen neoforge` (or `just saturation-regen-neoforge-client`).
- [ ] **B9. Publish-tool review (04-publish).** Same plugin check as A10. NeoForge CurseForge mapping is derived from `neoforge_minecraft_version` (`minecraft-26-4` / `26-4` for pin `26.4`). There are no `curseforge_neoforge_game_version_*` properties. If preflight requires a different mapping, change that equivalent (approved) and re-run preflight.
- [ ] **B10. Preflight.** For each of `xp_stream` then `saturation_regen`:

  ```text
  just publish-check <mod> neoforge modrinth
  just publish-check <mod> neoforge curseforge
  ```

- [ ] **B11. Stop for publish approval.** Both mods, NeoForge, both platforms. Approval lines in this file before upload.
- [ ] **B12. Publish NeoForge (Success Criterion 14).** `just publish <mod> neoforge modrinth` then `just publish <mod> neoforge curseforge`, XP Stream before Saturation Regen. Verify each file before the next.
- [ ] **B13. Closeout tag (05).** New annotated tag on that published source commit: `monorepo-26.4-<YYYY-MM-DD>` if both loader pins are `26.4`. Push only after approval. No GitHub Release unless requested.
- [ ] **B14. Retain.** After Bump B publish is verified (or Jeff explicitly defers remaining NeoForge work), run `spar-retain` and include the archived record in the closeout commit/push.

## Pins (A) — fill at Bump A assess

| Loader | Current pin | Runtime available | Proposed pin | Declared range | Validation target |
| --- | --- | --- | --- | --- | --- |
| fabric | `26.4-rc-1`, loader `0.20.1`, API `0.169.0+26.4` | *re-check Fabric meta for stable `26.4`* | `fabric_minecraft_version=26.4`; loader per A2; **API chosen in A3** | keep `>=26.4-alpha.10 <26.5-` unless rejected | Fabric client on `26.4` |
| neoforge | `26.3` / `26.3.0.16-beta` | not in Bump A | unchanged | unchanged | none in Bump A |

| Mod | From | To (Bump A) |
| --- | --- | --- |
| xp_stream | 1.1.12 | 1.1.13 |
| saturation_regen | 1.0.7 | 1.0.8 |

Fabric API chosen at A3: _TBD — pick the build Fabric recommends at apply; do not invent it here._

## Pins (B) — fill at Bump B assess

| Loader | Current pin | Runtime available | Proposed pin | Declared range | Validation target |
| --- | --- | --- | --- | --- | --- |
| neoforge | `26.3` / `26.3.0.16-beta` | *re-check Maven `net.neoforged:neoforge` for 26.4* | `26.4` + published runtime (TBD) | `[26.4-,)` or assess/MDK | NeoForge client on `26.4` |
| fabric | `26.4` after Bump A (else still `26.4-rc-1`) | not the Bump B gate | unchanged unless B2 finds a required conflict (then stop) | unchanged | none in Bump B |

| Mod | From (if A shipped) | To (Bump B) |
| --- | --- | --- |
| xp_stream | 1.1.13 | 1.1.14 |
| saturation_regen | 1.0.8 | 1.0.9 |

## Validation Strategy

- **A gate / B gate:** recorded Fabric-meta or Maven evidence before any apply (A1, B1).
- **Toolchain:** `just doctor` (A5, B4).
- **Builds:** only the per-pair `.\gradlew.bat ":mods:<mod>:<loader>:build"` commands in A6 and B5. JAR name, `mod_version`, and declared Minecraft range vs the pin table.
- **Other loader:** `git diff` shows no out-of-scope pin/descriptor edits (A7, B6).
- **Smoke:** `just run-client` (or the matching happy-path alias) one client at a time; Jeff records pass/fail (A9, B8).
- **Publish:** `just publish-check` then approved `just publish` with explicit loader and platform (A11–A13, B10–B12). Catalog tags recorded. Approval lines present before upload.
- **Closeout:** tag format from 05-github-release-and-closeout.md (A14, B13). Retain only at B14.

## Risks / Follow-ups

- **Fabric meta lag.** Stable `26.4` may not be listed on release day (research: latest was `26.4-rc-2`). A1 stops Bump A. Do not pin RC2.
- **Fabric API.** Not pinned in the spec. A3 is the required choose-and-record step. Mods do not compile against Fabric API; still record the pin Fabric recommends.
- **NeoForge lag or same-day beta.** Preview line had no 26.4 NeoForge; 26.2/26.3 betas shipped on Minecraft release day. B1 decides. NeoForm / PR #3748 must not be treated as the runtime.
- **Bump B before Bump A.** B0 stops for version confirmation. 1.1.14 / 1.0.9 are only valid after A has shipped.
- **CurseForge tags.** Fabric slug change is approved if preflight requires it (A11). NeoForge uses derived `minecraft-26-4` / `26-4`; change that mapping only if B9/B10 preflight requires it.
- **`Docs/technicalBrief.md` is stale** on `saturation_regen` NeoForge public status. Out of scope to edit. B12 still publishes `saturation_regen` NeoForge.
- **Shared `mod_version`.** After A, source versions are 1.1.13 / 1.0.8 while last published NeoForge files remain older until B. After B they match again.
- **Retain timing.** A14 tags Fabric but leaves this folder active until B14.
- **GitHub Release.** Not requested. Helpers `just github-release` / `just github-release-dry-run` are unused unless Jeff asks.
