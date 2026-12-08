# Implementation Plan - minecraft_26_4

<!-- Plan/act use specs/active/minecraft_26_4/plan.md. After Retain: specs/completed/minecraft_26_4/. -->
<!-- This plan should align with minecraft_26_4_spec.md in the same folder. -->

## Summary

Two separately gated Minecraft 26.4 upgrades of `xp_stream` and `saturation_regen`, each running [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md) on its own.

- **Bump A (Fabric):** Fabric meta lists stable `26.4` (`stable: true`). Pins, versions, and Fabric changelogs are applied. Pair builds run in the cloud. Client test, publish, and tag are pending Jeff.
- **Bump B (NeoForge):** Maven has `net.neoforged:neoforge` `26.4.0.0-beta`. Pins, versions, descriptors, and NeoForge changelogs are applied. Pair builds run in the cloud. Client test, publish, and tag are pending Jeff.

**Sequencing conflict (kept plan versions, no new scheme):** Jeff 2026-12-08 asked to code both bumps now, before A publishes. Shared `mod_version` means the tree ends at Bump B: `xp_stream` **1.1.14**, `saturation_regen` **1.0.9**. Changelogs still contain A (`1.1.13` / `1.0.8` Fabric) then B (`1.1.14` / `1.0.9` NeoForge). Fabric JARs at HEAD are therefore `*-fabric-26.4-1.1.14.jar` / `*-fabric-26.4-1.0.9.jar`, not the 1.1.13 / 1.0.8 names in Success Criterion 7.

Do not combine publish or smoke tests. Do not run `just run-client`, `just publish`, `just publish-check`, or push tags from the cloud agent.

## Approach

1. Gates were re-checked 2026-12-08: Fabric meta `26.4` stable true; NeoForge Maven `26.4.0.0-beta`. Both bumps' code applies in this change. Publish remains per-loader after Jeff's approval.
2. Fabric API chosen at A3 from Modrinth's current `26.4` release: `0.169.2+26.4`.
3. NeoForge compile pin is `26.4.0.0-beta` (spec Decision 14). Minimum `26.4.0.0-beta`. Minecraft range `[26.4-,)`. ModDevGradle stays `2.0.147` unless pair build proves a newer plugin is required.
4. Cloud validates with `just doctor` (if the justfile shell works) and per-pair `./gradlew ":mods:<mod>:<loader>:build"` under Java 25. Jeff runs clients, preflight, publish, and tags on his computer.

## Execution Constraints

- Spec decisions 1–15 are fixed. Do not edit `minecraft_26_4_rc_1`, `Docs/technicalBrief.md`, `specs/completed/`, `scripts/`, skill files, or project guides.
- PowerShell-compatible commands on Jeff's machine. Cloud Linux uses `./gradlew` with `JAVA_HOME` pointing at JDK 25; do not commit a Linux `org.gradle.java.home`.
- Do not use `just build` / `just build-all` as one-loader proof.
- Do not run `just run-client`, `just publish`, `just publish-check`, or `git tag` from this cloud apply.
- One client at a time when Jeff smoke-tests. Approval lines in this file before any upload.

## Tasks

### Bump A — Fabric 26.4

- [x] **A1. Gate check (01-assess).** 2026-12-08: Fabric meta `https://meta.fabricmc.net/v2/versions/game` lists `"version": "26.4", "stable": true` (ahead of `26.4-rc-2`). Jeff also confirmed at 12:38 PM MT.
- [x] **A2. Assess Fabric (01-assess).** Loader `0.20.1` is first stable for game `26.4` (`https://meta.fabricmc.net/v2/versions/loader/26.4`). Loom stays `1.19.7`. Mojang 26.4 notes include XP-orb leave-server / lava-desync / sculk-XP bugs; none listed as changing `ExperienceOrb.playerTouch`, Mending, hunger, saturation, exhaustion, or `FoodData.tick`. Mark those paths **smoke-test**. Declared range stays `>=26.4-alpha.10 <26.5-`.
- [x] **A3. Choose Fabric API (spec decision 11).** Modrinth Fabric API for game `26.4`: **`0.169.2+26.4`** (`version_type=release`, name `[26.4] Fabric API 0.169.2+26.4`, version id `6dNjdXKe`, checked 2026-12-08). Maven latest 26.4 line is the same. Set `fabric_api_version=0.169.2+26.4`.
- [x] **A4. Apply Fabric (02-apply).** `fabric_minecraft_version=26.4`, loader `0.20.1`, API `0.169.2+26.4`. Fabric changelogs `## [1.1.13]` / `## [1.0.8]` naming Minecraft 26.4 on Fabric. Because Bump B is coded in the same tree (Decision 15), source `mod_version` is then raised to 1.1.14 / 1.0.9 in B3. `depends.minecraft` unchanged.
- [ ] **A5. Toolchain.** `just doctor` on Jeff's Windows repo toolchain (PowerShell + `gradlew.bat` + `org.gradle.java.home`). Cloud 2026-12-08: Temurin 25.0.5.1 + Gradle 9.8.2 wrapper JAR (`BUILD` launcher OK). Native `./gradlew` failed (`ClassNotFoundException: "-Xmx64m"` — Unix wrapper vs quoted `DEFAULT_JVM_OPTS`). `just doctor` with `--shell bash` ran git/gh/java then failed on `just --version` (just not on default PATH) before `gradlew.bat`.
- [x] **A6. Pair builds (03-validate).** Cloud 2026-12-08, JDK 25, Gradle 9.8.2: `":mods:xp_stream:fabric:build"` and `":mods:saturation_regen:fabric:build"` **BUILD SUCCESSFUL**. JARs: `xp_stream-fabric-26.4-1.1.14.jar` (`depends.minecraft` `>=26.4-alpha.10 <26.5-`, version 1.1.14); `saturation_regen-fabric-26.4-1.0.9.jar` (same range, version 1.0.9). **Conflict:** names use Bump B versions, not 1.1.13 / 1.0.8. Jeff: `.\gradlew.bat` as in 03-validate.md.
- [x] **A7. Record apply.** Pins (A) filled. NeoForge descriptors *did* change in this PR because Bump B is coded now (Decision 15); that violates the original “A-only diff” check by Jeff's instruction.
- [x] **A8. Commit/push apply.** Jeff named a feature branch + PR (not `origin/main` for this apply).
- [ ] **A9. Smoke tests — pending Jeff (do not run in cloud).** One client at a time:
  1. `just run-client xp_stream fabric` (or `just xp-stream-fabric-client`): burst pickup, XP totals, Mending; runtime accepts `26.4`.
  2. After recorded result: `just run-client saturation_regen fabric` (or `just saturation-regen-fabric-client`): eat-when-hungry healing.
- [ ] **A10. Publish-tool review — pending Jeff.** Compare Minotaur `2.10.0` and CurseForge Publish `0.11.0` in `settings.gradle` to current releases at publish time.
- [ ] **A11. Preflight — pending Jeff (do not run `just publish-check` in cloud).**

  ```text
  just publish-check xp_stream fabric modrinth
  just publish-check xp_stream fabric curseforge
  just publish-check saturation_regen fabric modrinth
  just publish-check saturation_regen fabric curseforge
  ```

  If CurseForge requires a 26.4 release slug, change `curseforge_fabric_game_version_type` / `curseforge_fabric_game_version_slug` (approved) and re-run.
- [ ] **A12. Stop for publish approval — pending Jeff.** Before upload, write `Approved by Jeff: ...` lines here. **Version note:** uploads from HEAD are 1.1.14 / 1.0.9, not 1.1.13 / 1.0.8.
- [ ] **A13. Publish Fabric — pending Jeff (do not run `just publish` in cloud).** `just publish <mod> fabric modrinth` then `just publish <mod> fabric curseforge`, XP Stream before Saturation Regen.
- [ ] **A14. Closeout tag — pending Jeff (do not push tags).** After both loaders are on 26.4 in this tree, the Fabric-only tag form `monorepo-26.4+26.3-<date>` no longer matches HEAD pins. Use `monorepo-26.4-<YYYY-MM-DD>` if publishing from HEAD after Bump B code, or ask before tagging an A-only commit. No GitHub Release unless requested. Do **not** `spar-retain` yet.

### Bump B — NeoForge 26.4

- [x] **B0. Order check.** Bump A has **not** published. Jeff 2026-12-08: code Bump B now and **keep plan versions** 1.1.14 / 1.0.9 (Decision 15). Did not invent another version pair.
- [x] **B1. Gate check (01-assess).** Maven metadata includes `26.4.0.0-beta` (`https://maven.neoforged.net/releases/net/neoforged/neoforge/maven-metadata.xml`). Jeff confirmed 12:38 PM MT. Newest 26.3 is `26.3.0.119` (not used).
- [x] **B2. Assess NeoForge (01-assess).** `neoforge_version=26.4.0.0-beta`. `neoforge_dependency_minimum=26.4.0.0-beta`. Minecraft `versionRange=[26.4-,)`. ModDevGradle stays `2.0.147` unless pair build requires newer. Same gameplay smoke-test marks as A2. Fabric pins stay `26.4`.
- [x] **B3. Apply NeoForge (02-apply).** Pins and both `neoforge.mods.toml` ranges updated. `xp_stream` `1.1.14`, `saturation_regen` `1.0.9`. Changelogs `## [1.1.14]` / `## [1.0.9]` naming Minecraft 26.4 on NeoForge.
- [ ] **B4. Toolchain.** Same as A5; pending full `just doctor` on Jeff's machine.
- [x] **B5. Pair builds (03-validate).** Cloud 2026-12-08, JDK 25, MDG `2.0.147`: `":mods:xp_stream:neoforge:build"` and `":mods:saturation_regen:neoforge:build"` **BUILD SUCCESSFUL** (no MDG bump). JARs: `xp_stream-neoforge-26.4-1.1.14.jar` (minecraft `[26.4-,)`, neoforge `[26.4.0.0-beta,)`); `saturation_regen-neoforge-26.4-1.0.9.jar` (same ranges). Jeff: `.\gradlew.bat`.
- [x] **B6. Record apply.** Pins (B) filled. Fabric `26.4` pins kept.
- [x] **B7. Commit/push apply.** Same PR branch as Bump A (Jeff: code both now).
- [ ] **B8. Smoke tests — pending Jeff (do not run in cloud).** One client at a time:
  1. `just run-client xp_stream neoforge` (or `just xp-stream-neoforge-client`).
  2. After recorded result: `just run-client saturation_regen neoforge` (or `just saturation-regen-neoforge-client`).
- [ ] **B9. Publish-tool review — pending Jeff.** Derived CurseForge mapping for pin `26.4` is `minecraft-26-4` / `26-4`. Change only if preflight requires it (approved).
- [ ] **B10. Preflight — pending Jeff (do not run `just publish-check` in cloud).**

  ```text
  just publish-check xp_stream neoforge modrinth
  just publish-check xp_stream neoforge curseforge
  just publish-check saturation_regen neoforge modrinth
  just publish-check saturation_regen neoforge curseforge
  ```

- [ ] **B11. Stop for publish approval — pending Jeff.** Both mods, NeoForge, both platforms.
- [ ] **B12. Publish NeoForge — pending Jeff (do not run `just publish` in cloud).** XP Stream before Saturation Regen.
- [ ] **B13. Closeout tag — pending Jeff (do not push tags).** `monorepo-26.4-<YYYY-MM-DD>` on the published source commit (America/Denver). No GitHub Release unless requested.
- [ ] **B14. Retain — pending Jeff after Bump B publish is verified.** `spar-retain` then closeout commit/push.

## Pins (A) — filled at Bump A assess (2026-12-08)

| Loader | Current pin (start) | Runtime available | Applied pin | Declared range | Validation target |
| --- | --- | --- | --- | --- | --- |
| fabric | `26.4-rc-1`, loader `0.20.1`, API `0.169.0+26.4` | Yes: Fabric meta `26.4` stable true | `fabric_minecraft_version=26.4`; loader `0.20.1`; API `0.169.2+26.4` | `>=26.4-alpha.10 <26.5-` | Fabric client on `26.4` (Jeff) |
| neoforge | `26.3` / `26.3.0.16-beta` | 26.4 runtime exists; applied in Bump B in this same PR | see Pins (B) | see Pins (B) | none for A-only |

| Mod | From | Changelog A | Source after A+B |
| --- | --- | --- | --- |
| xp_stream | 1.1.12 | 1.1.13 (Fabric) | 1.1.14 |
| saturation_regen | 1.0.7 | 1.0.8 (Fabric) | 1.0.9 |

Fabric API chosen at A3: **`0.169.2+26.4`** (Modrinth game `26.4` release, 2026-12-08).

## Pins (B) — filled at Bump B assess (2026-12-08)

| Loader | Current pin (start of B) | Runtime available | Applied pin | Declared range | Validation target |
| --- | --- | --- | --- | --- | --- |
| neoforge | `26.3` / `26.3.0.16-beta` | Yes: `26.4.0.0-beta` on Maven | `26.4` / `26.4.0.0-beta`; min `26.4.0.0-beta`; MDG `2.0.147` | `[26.4-,)` | NeoForge client on `26.4` (Jeff) |
| fabric | `26.4` after A4 | not the Bump B gate | unchanged | unchanged | none in Bump B |

| Mod | From (if A shipped) | To (Bump B) |
| --- | --- | --- |
| xp_stream | 1.1.13 | 1.1.14 |
| saturation_regen | 1.0.8 | 1.0.9 |

## Validation Strategy

- **A gate / B gate:** recorded 2026-12-08 (A1, B1).
- **Toolchain:** `just doctor` on Jeff's Windows repo toolchain. Cloud: JDK 25 + `./gradlew --version` and per-pair `./gradlew ":mods:<mod>:<loader>:build"`.
- **Builds:** per-pair Gradle `build` (A6, B5). JAR name, `mod_version`, declared Minecraft range.
- **Smoke / publish / tags:** Jeff only (A9, A11–A14, B8, B10–B13).

## Risks / Follow-ups

- **HEAD versions vs A success criteria.** Coding B before A publishes makes Fabric JARs 1.1.14 / 1.0.9. Plan versions kept in changelogs. Jeff should publish from HEAD as 1.1.14 / 1.0.9 unless he checks out an A-only commit (this PR does not keep a separate A-only branch).
- **Closeout tag.** `monorepo-26.4+26.3-*` is wrong for HEAD (both pins are 26.4). Prefer `monorepo-26.4-<YYYY-MM-DD>` after both publishes, or one tag per published commit if A and B still ship on different days from different commits.
- **CurseForge Fabric slug** still `minecraft-26-snapshots` / `26-4-snapshot` until Jeff's preflight. Change approved if required.
- **ModDevGradle 2.0.147** may be too old for NeoForge `26.4.0.0-beta`. If pair build fails, bump only as far as the error requires (research latest was `2.0.149`) and record here.
- **`Docs/technicalBrief.md` is stale** on `saturation_regen` NeoForge. Out of scope to edit.
- **GitHub Release.** Not requested.
- **Cloud justfile.** `justfile` uses `powershell` and `./gradlew.bat`. `just doctor` / `just run-client` may not run on the Linux cloud VM; Gradle wrapper `./gradlew` is the substitute for pair builds.
