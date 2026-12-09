# Implementation Plan - minecraft_26_4

<!-- Archived at specs/completed/minecraft_26_4/. Aligns with minecraft_26_4_spec.md in this folder. -->

## Summary

One combined Minecraft 26.4 release of `xp_stream` and `saturation_regen` on Fabric and NeoForge, using [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md).

- Versions: `xp_stream` **1.1.13**, `saturation_regen` **1.0.8** (both loaders). No 1.1.14 or 1.0.9.
- Pins applied. Cloud pair builds re-run after the version collapse.
- One publish pass per mod (Fabric, then NeoForge). One tag `monorepo-26.4-<YYYY-MM-DD>`.
- Client smoke tests passed 2026-12-09 (jedtech, all four pairs). Preflight passed after the approved Fabric CurseForge slug change. All eight `just publish` commands ran 2026-12-09 as **release**. Modrinth and CurseForge are listed. Closeout tag `monorepo-26.4-2026-12-09` on `642bd77a4d4599b384235070d99964336d7d90e1`. No GitHub Release.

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
- [x] **6. Toolchain.** `just doctor` on jedtech's Windows toolchain (2026-12-09): git 2.53.0, gh 2.89.0, Temurin 25.0.1+8, just 1.48.1, Gradle 9.8.2, `org.gradle.java.home` `C:\Program Files\Eclipse Adoptium\jdk-25.0.1.8-hotspot`. Cloud: Temurin 25.0.5.1 + Gradle 9.8.2 wrapper JAR. Native `./gradlew` failed (`ClassNotFoundException: "-Xmx64m"`).
- [x] **7. Pair builds (03-validate).** Re-run 2026-12-08 after collapsing versions. Cloud JDK 25, Gradle 9.8.2, MDG `2.0.147`: all four **BUILD SUCCESSFUL**. JARs: `xp_stream-fabric-26.4-1.1.13.jar` (`1.1.13`, `>=26.4-alpha.10 <26.5-`); `saturation_regen-fabric-26.4-1.0.8.jar` (`1.0.8`, same range); `xp_stream-neoforge-26.4-1.1.13.jar` and `saturation_regen-neoforge-26.4-1.0.8.jar` (minecraft `[26.4-,)`, neoforge `[26.4.0.0-beta,)`). jedtech: `.\gradlew.bat`.
- [x] **8. Record apply / commit.** Feature branch + PR #7 (jedtech named the branch).
- [x] **9. Smoke tests — passed jedtech 2026-12-09.** One client at a time:
  1. `just run-client xp_stream fabric`: PASS. Load, burst pickup, XP totals, Mending. Runtime accepted `26.4` (Fabric Loader 0.20.1, `xp_stream` 1.1.13). Gradle `BUILD SUCCESSFUL`.
  2. `just run-client saturation_regen fabric`: PASS. Eat-when-hungry healing. Runtime accepted `26.4` (Fabric Loader 0.20.1, `saturation_regen` 1.0.8). Gradle `BUILD SUCCESSFUL`.
  3. `just run-client xp_stream neoforge`: PASS. Load, burst pickup, XP totals, Mending. Runtime accepted `26.4` (NeoForge `26.4.0.0-beta`, `xp_stream` 1.1.13). Gradle `BUILD SUCCESSFUL`.
  4. `just run-client saturation_regen neoforge`: PASS. Eat-when-hungry healing. Runtime accepted `26.4` (NeoForge `26.4.0.0-beta`, `saturation_regen` 1.0.8). Gradle `BUILD SUCCESSFUL`.
- [x] **10. Publish-tool review — 2026-12-09.** Minotaur `2.10.0` is still latest (GitHub 2026-09-17, Plugin Portal latest). CurseForge Publish `0.11.0` is still latest (GitHub 2026-08-04, Plugin Portal latest). No plugin pin change. NeoForge CurseForge mapping for pin `26.4` remains `minecraft-26-4` / `26-4`. Author APIs: Modrinth v2 version-create and CurseForge upload endpoints used by these plugin versions are unchanged.
- [x] **11. Preflight — passed jedtech 2026-12-09.** First Fabric CurseForge pass failed: tag `minecraft-26-snapshots` / `26-4-snapshot` did not match pin `26.4`. Applied the approved change in root `gradle.properties` to `minecraft-26-4` / `26-4`. Re-ran Fabric CurseForge; all eight checks then passed.

  | Check | Result |
  | --- | --- |
  | `xp_stream` fabric modrinth | PASS — Modrinth lists `26.4` / fabric; no existing `1.1.13` |
  | `xp_stream` fabric curseforge | PASS after slug change — catalog `minecraft-26-4` / `26-4` |
  | `xp_stream` neoforge modrinth | PASS — Modrinth lists `26.4` / neoforge; no existing `1.1.13` |
  | `xp_stream` neoforge curseforge | PASS — catalog `minecraft-26-4` / `26-4`; NeoForge `26.4.0.0-beta` listed |
  | `saturation_regen` fabric modrinth | PASS — Modrinth lists `26.4` / fabric; no existing `1.0.8` |
  | `saturation_regen` fabric curseforge | PASS after slug change — catalog `minecraft-26-4` / `26-4` |
  | `saturation_regen` neoforge modrinth | PASS — Modrinth lists `26.4` / neoforge; no existing `1.0.8` |
  | `saturation_regen` neoforge curseforge | PASS — catalog `minecraft-26-4` / `26-4`; NeoForge `26.4.0.0-beta` listed |

  Tokens accepted. Changelogs `## [1.1.13]` and `## [1.0.8]` present. No uploads run.
- [x] **12. Stop for publish approval.** jedtech 2026-12-09: all eight uploads as **release**, in 04-publish order (Modrinth then CurseForge; XP Stream before Saturation Regen; Fabric then NeoForge). Fabric Gradle `versionType` / `ReleaseType` changed from `beta` to `release` to match. Approval lines recorded before any upload:

  ```text
  Approved by jedtech: xp_stream 1.1.13 fabric modrinth 26.4 release
  Approved by jedtech: xp_stream 1.1.13 neoforge modrinth 26.4 release
  Approved by jedtech: saturation_regen 1.0.8 fabric modrinth 26.4 release
  Approved by jedtech: saturation_regen 1.0.8 neoforge modrinth 26.4 release
  Approved by jedtech: xp_stream 1.1.13 fabric curseforge 26-4 release
  Approved by jedtech: xp_stream 1.1.13 neoforge curseforge 26-4 release
  Approved by jedtech: saturation_regen 1.0.8 fabric curseforge 26-4 release
  Approved by jedtech: saturation_regen 1.0.8 neoforge curseforge 26-4 release
  ```
- [x] **13. Publish — uploads ran jedtech 2026-12-09.** Order: Modrinth then CurseForge; XP Stream before Saturation Regen; Fabric then NeoForge. Fabric channel switched to `release` before upload.

  | Target | Gradle | Public listing | Reference |
  | --- | --- | --- | --- |
  | xp_stream 1.1.13 fabric modrinth | succeeded | listed, `release`, game `26.4`, file `xp_stream-fabric-26.4-1.1.13.jar`, env `server_only` | version `OmfaxCgS` https://modrinth.com/project/QZqv3OuH/version/OmfaxCgS |
  | xp_stream 1.1.13 neoforge modrinth | succeeded | listed, `release`, game `26.4`, file `xp_stream-neoforge-26.4-1.1.13.jar`, env `server_only` | version `V69G0KtH` https://modrinth.com/project/QZqv3OuH/version/V69G0KtH |
  | saturation_regen 1.0.8 fabric modrinth | succeeded | listed, `release`, game `26.4`, file `saturation_regen-fabric-26.4-1.0.8.jar`, env `server_only` | version `kkuN8Yvq` https://modrinth.com/project/tVSBFigM/version/kkuN8Yvq |
  | saturation_regen 1.0.8 neoforge modrinth | succeeded | listed, `release`, game `26.4`, file `saturation_regen-neoforge-26.4-1.0.8.jar`, env `server_only` | version `JfDzsdMs` https://modrinth.com/project/tVSBFigM/version/JfDzsdMs |
  | xp_stream 1.1.13 fabric curseforge | succeeded | listed, `release` (type 1), game `26.4`, Client/Server/Fabric, file `xp_stream-fabric-26.4-1.1.13.jar` | file `10157557` https://www.curseforge.com/minecraft/mc-mods/xp-stream/files/10157557 |
  | xp_stream 1.1.13 neoforge curseforge | succeeded | listed, `release` (type 1), game `26.4`, Client/Server/NeoForge, file `xp_stream-neoforge-26.4-1.1.13.jar` | file `10157569` https://www.curseforge.com/minecraft/mc-mods/xp-stream/files/10157569 |
  | saturation_regen 1.0.8 fabric curseforge | succeeded | listed, `release` (type 1), game `26.4`, Client/Server/Fabric, file `saturation_regen-fabric-26.4-1.0.8.jar` | file `10157570` https://www.curseforge.com/minecraft/mc-mods/saturation-regen/files/10157570 |
  | saturation_regen 1.0.8 neoforge curseforge | succeeded | listed, `release` (type 1), game `26.4`, Client/Server/NeoForge, file `saturation_regen-neoforge-26.4-1.0.8.jar` | file `10157571` https://www.curseforge.com/minecraft/mc-mods/saturation-regen/files/10157571 |

  jedtech confirmed CurseForge 2026-12-09. Public files API later listed all four. Did not retry any CurseForge upload.
- [x] **14. Closeout tag.** Annotated `monorepo-26.4-2026-12-09` (America/Denver) on `642bd77a4d4599b384235070d99964336d7d90e1`. Collision check: name was unused locally and on origin. No GitHub Release.
- [x] **15. Retain — 2026-12-09.** `spar-retain`: spec and plan reconciled; folder archived to `specs/completed/minecraft_26_4/`. No broader doc edits (`Docs/technicalBrief.md` remains stale on `saturation_regen` NeoForge; out of scope).

## Pins — filled 2026-12-08

| Loader | Start pin | Runtime available | Applied pin | Declared range | Validation target |
| --- | --- | --- | --- | --- | --- |
| fabric | `26.4-rc-1`, loader `0.20.1`, API `0.169.0+26.4` | Yes: Fabric meta `26.4` stable true | `26.4`; loader `0.20.1`; API `0.169.2+26.4` | `>=26.4-alpha.10 <26.5-` | Fabric client on `26.4` (PASS jedtech 2026-12-09) |
| neoforge | `26.3` / `26.3.0.16-beta` | Yes: `26.4.0.0-beta` | `26.4` / `26.4.0.0-beta`; min `26.4.0.0-beta`; MDG `2.0.147` | `[26.4-,)` | NeoForge client on `26.4` (PASS jedtech 2026-12-09) |

| Mod | From | To (both loaders) |
| --- | --- | --- |
| xp_stream | 1.1.12 | 1.1.13 |
| saturation_regen | 1.0.7 | 1.0.8 |

Fabric API: **`0.169.2+26.4`**. NeoForge runtime: **`26.4.0.0-beta`**.

## Validation Strategy

- **Gates:** recorded 2026-12-08 (tasks 1–2).
- **Toolchain:** `just doctor` passed on jedtech's machine (Temurin 25.0.1+8, Gradle 9.8.2, just 1.48.1). Cloud: JDK 25 + per-pair Gradle `build`.
- **Builds:** four pair `build` tasks (task 7). JAR names 1.1.13 / 1.0.8, declared ranges.
- **Smoke:** all four clients PASS (jedtech 2026-12-09, task 9).
- **Publish:** eight `just publish` commands ran as `release` (task 13). Modrinth listed. CurseForge listed after jedtech confirmed (file IDs in task 13).
- **Tag:** annotated `monorepo-26.4-2026-12-09` on `642bd77a4d4599b384235070d99964336d7d90e1` (task 14). No GitHub Release.

## Risks / Follow-ups

- **CurseForge Fabric slug** changed 2026-12-09 after preflight: `minecraft-26-4` / `26-4` (was `minecraft-26-snapshots` / `26-4-snapshot`). Approved by spec decision 9.
- **CurseForge public listing** confirmed 2026-12-09 by jedtech; public files API lists all four 1.1.13 / 1.0.8 files with game `26.4` and release type 1.
- **ModDevGradle 2.0.147** built NeoForge `26.4.0.0-beta`; jedtech's local clients also ran on that pin. No bump.
- **`Docs/technicalBrief.md` is stale** on `saturation_regen` NeoForge. Out of scope to edit.
- **GitHub Release.** Not requested.
- **Cloud justfile.** Uses `powershell` and `./gradlew.bat`. Pair builds used the wrapper JAR under JDK 25.
