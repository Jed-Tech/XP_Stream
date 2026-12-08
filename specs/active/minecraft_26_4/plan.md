# Implementation Plan - minecraft_26_4

<!-- Plan/act use specs/active/minecraft_26_4/plan.md. After Retain: specs/completed/minecraft_26_4/. -->
<!-- This plan should align with minecraft_26_4_spec.md in the same folder. -->

## Summary

One combined Minecraft 26.4 release of `xp_stream` and `saturation_regen` on Fabric and NeoForge, using [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md).

- Versions: `xp_stream` **1.1.13**, `saturation_regen` **1.0.8** (both loaders). No 1.1.14 or 1.0.9.
- Pins applied. Cloud pair builds re-run after the version collapse.
- One publish pass per mod (Fabric, then NeoForge). One tag `monorepo-26.4-<YYYY-MM-DD>`.
- Client test, publish, and tag are pending jedtech. Do not run `just run-client`, `just publish`, `just publish-check`, or push tags from the cloud agent.

## Approach

1. Both gates true 2026-12-08: Fabric meta `26.4` stable; NeoForge Maven `26.4.0.0-beta`.
2. Fabric API at apply: `0.169.2+26.4`. NeoForge compile pin `26.4.0.0-beta`, min `26.4.0.0-beta`, Minecraft range `[26.4-,)`, ModDevGradle `2.0.147`.
3. One changelog entry per mod covering Fabric and NeoForge 26.4.
4. Validate all four pairs. jedtech publishes XP Stream Fabric then NeoForge, then Saturation Regen Fabric then NeoForge, then tags once.

## Execution Constraints

- Spec decisions 1–13 are fixed. Do not edit `minecraft_26_4_rc_1`, `Docs/technicalBrief.md`, `specs/completed/`, `scripts/`, skill files, or project guides.
- PowerShell-compatible commands on jedtech's machine. Cloud Linux uses the wrapper JAR with JDK 25; do not commit a Linux `org.gradle.java.home`.
- Do not run `just run-client`, `just publish`, `just publish-check`, or `git tag` from this cloud apply.
- One client at a time when jedtech smoke-tests. Approval lines in this file before any upload.
- Publish with an explicit loader. Per mod: Fabric, then NeoForge.

## Tasks

- [x] **1. Fabric gate (01-assess).** 2026-12-08: Fabric meta lists `"version": "26.4", "stable": true`.
- [x] **2. NeoForge gate (01-assess).** Maven has `26.4.0.0-beta`. jedtech: this satisfies the NeoForge gate. Newest 26.3 `26.3.0.119` is unused.
- [x] **3. Assess.** Loader `0.20.1` first stable for `26.4`. Loom `1.19.7`. Mojang 26.4 notes include XP-orb leave-server / lava-desync / sculk-XP bugs; none listed as changing `ExperienceOrb.playerTouch`, Mending, hunger, saturation, exhaustion, or `FoodData.tick`. Mark those paths **smoke-test**. Range `>=26.4-alpha.10 <26.5-`. NeoForge `26.4.0.0-beta`, min `26.4.0.0-beta`, `[26.4-,)`.
- [x] **4. Fabric API.** Modrinth game `26.4` release **`0.169.2+26.4`** (id `6dNjdXKe`, 2026-12-08).
- [x] **5. Apply.** Fabric pin `26.4`, loader `0.20.1`, API `0.169.2+26.4`. NeoForge pin `26.4` / `26.4.0.0-beta`. `xp_stream` `1.1.13`, `saturation_regen` `1.0.8`. One changelog entry each: Minecraft 26.4 on Fabric and NeoForge.
- [ ] **6. Toolchain.** `just doctor` on jedtech's Windows toolchain. Cloud: Temurin 25.0.5.1 + Gradle 9.8.2 wrapper JAR. Native `./gradlew` failed (`ClassNotFoundException: "-Xmx64m"`).
- [x] **7. Pair builds (03-validate).** Re-run 2026-12-08 after collapsing versions. Cloud JDK 25, Gradle 9.8.2, MDG `2.0.147`: all four **BUILD SUCCESSFUL**. JARs: `xp_stream-fabric-26.4-1.1.13.jar` (`1.1.13`, `>=26.4-alpha.10 <26.5-`); `saturation_regen-fabric-26.4-1.0.8.jar` (`1.0.8`, same range); `xp_stream-neoforge-26.4-1.1.13.jar` and `saturation_regen-neoforge-26.4-1.0.8.jar` (minecraft `[26.4-,)`, neoforge `[26.4.0.0-beta,)`). jedtech: `.\gradlew.bat`.
- [x] **8. Record apply / commit.** Feature branch + PR #7 (jedtech named the branch).
- [ ] **9. Smoke tests — pending jedtech.** One client at a time:
  1. `just run-client xp_stream fabric`
  2. `just run-client saturation_regen fabric`
  3. `just run-client xp_stream neoforge`
  4. `just run-client saturation_regen neoforge`
- [ ] **10. Publish-tool review — pending jedtech.** Minotaur `2.10.0`, CurseForge Publish `0.11.0` vs current releases at publish time. NeoForge CurseForge mapping for pin `26.4` is `minecraft-26-4` / `26-4`.
- [ ] **11. Preflight — pending jedtech (do not run in cloud).** One pass per mod, Fabric then NeoForge:

  ```text
  just publish-check xp_stream fabric modrinth
  just publish-check xp_stream fabric curseforge
  just publish-check xp_stream neoforge modrinth
  just publish-check xp_stream neoforge curseforge
  just publish-check saturation_regen fabric modrinth
  just publish-check saturation_regen fabric curseforge
  just publish-check saturation_regen neoforge modrinth
  just publish-check saturation_regen neoforge curseforge
  ```

  If CurseForge requires a 26.4 release slug, change `curseforge_fabric_game_version_type` / `curseforge_fabric_game_version_slug` (approved) and re-run.
- [ ] **12. Stop for publish approval — pending jedtech.** Versions 1.1.13 / 1.0.8, both loaders. Approval lines before upload.
- [ ] **13. Publish — pending jedtech.** Per mod, Fabric then NeoForge; XP Stream before Saturation Regen. `just publish <mod> <loader> <platform>`.
- [ ] **14. Closeout tag — pending jedtech (do not push tags).** One annotated tag `monorepo-26.4-<YYYY-MM-DD>` (America/Denver) on the published source commit. No GitHub Release unless requested.
- [ ] **15. Retain — pending jedtech after publish is verified.** `spar-retain` then closeout commit/push.

## Pins — filled 2026-12-08

| Loader | Start pin | Runtime available | Applied pin | Declared range | Validation target |
| --- | --- | --- | --- | --- | --- |
| fabric | `26.4-rc-1`, loader `0.20.1`, API `0.169.0+26.4` | Yes: Fabric meta `26.4` stable true | `26.4`; loader `0.20.1`; API `0.169.2+26.4` | `>=26.4-alpha.10 <26.5-` | Fabric client on `26.4` (jedtech) |
| neoforge | `26.3` / `26.3.0.16-beta` | Yes: `26.4.0.0-beta` | `26.4` / `26.4.0.0-beta`; min `26.4.0.0-beta`; MDG `2.0.147` | `[26.4-,)` | NeoForge client on `26.4` (jedtech) |

| Mod | From | To (both loaders) |
| --- | --- | --- |
| xp_stream | 1.1.12 | 1.1.13 |
| saturation_regen | 1.0.7 | 1.0.8 |

Fabric API: **`0.169.2+26.4`**. NeoForge runtime: **`26.4.0.0-beta`**.

## Validation Strategy

- **Gates:** recorded 2026-12-08 (tasks 1–2).
- **Toolchain:** `just doctor` on jedtech's machine. Cloud: JDK 25 + per-pair Gradle `build`.
- **Builds:** four pair `build` tasks (task 7). JAR names 1.1.13 / 1.0.8, declared ranges.
- **Smoke / publish / one tag:** jedtech only (tasks 9, 11–14).

## Risks / Follow-ups

- **CurseForge Fabric slug** still `minecraft-26-snapshots` / `26-4-snapshot` until jedtech's preflight. Change approved if required.
- **ModDevGradle 2.0.147** built NeoForge `26.4.0.0-beta` in the cloud; bump only if jedtech's rebuild fails.
- **`Docs/technicalBrief.md` is stale** on `saturation_regen` NeoForge. Out of scope to edit.
- **GitHub Release.** Not requested.
- **Cloud justfile.** Uses `powershell` and `./gradlew.bat`. Pair builds used the wrapper JAR under JDK 25.
