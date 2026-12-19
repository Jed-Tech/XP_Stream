# Implementation Plan - minecraft_26_4_1

<!-- Archived at specs/completed/minecraft_26_4_1/. Aligns with minecraft_26_4_1_spec.md in this folder. -->

## Summary

One combined Minecraft **26.4.1** compatibility release of `xp_stream` and `saturation_regen` on Fabric and NeoForge, using [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md).

- Versions: `xp_stream` **1.1.14**, `saturation_regen` **1.0.9** (both loaders).
- Pins **applied**: Fabric `26.4.1` / loader `0.20.1` / API `0.170.0+26.4.1`; NeoForge MC `26.4.1` / `26.4.1.3-beta` / min **`26.4.0.0-beta`** / MDG `2.0.151`; Loom `1.19.7`.
- Declared ranges unchanged: Fabric `>=26.4-alpha.10 <26.5-` (+ `fabricloader` `>=0.18.4`); NeoForge Minecraft `[26.4-,)` (+ `loaderVersion` `[1,)`).
- Java 25 unchanged. Cloud pair builds **PASS** (2026-12-19). Local pair builds **PASS**. `jedtech` smoke tests **PASS** (task 9). Preflight **PASS** after Fabric CurseForge slug `26-4-1`. All eight `just publish` commands ran 2026-12-19 as **release**. Modrinth and CurseForge listed. Closeout tag `monorepo-26.4.1-2026-12-19` on the retain/closeout commit (pair-build source `b45cab0075a29751f0eb3d2979b919eb80ecbd56`). No GitHub Release.

## Approach

1. Both loader gates already true (2026-12-19); recorded in [research.md](research.md).
2. After Gate 2: Apply both loaders' pins and descriptors in one change ([02-apply-upgrade.md](../../../Docs/release-and-upgrades-flow/02-apply-upgrade.md)), bump both mod versions, add one changelog entry per mod naming Minecraft 26.4.1 on Fabric and NeoForge.
3. Validate with cloud per-pair Gradle builds, then `jedtech` runs four `just run-client` smoke tests one at a time ([03-validate.md](../../../Docs/release-and-upgrades-flow/03-validate.md)).
4. Publish on `jedtech`'s computer: preflight, approval lines, then Modrinth then CurseForge; XP Stream before Saturation Regen; Fabric then NeoForge per mod ([04-publish.md](../../../Docs/release-and-upgrades-flow/04-publish.md)).
5. Closeout: annotated tag, `spar-retain`, release commit/push ([05-github-release-and-closeout.md](../../../Docs/release-and-upgrades-flow/05-github-release-and-closeout.md)).

## Execution Constraints

- Spec Decisions 1–12 are fixed. Zero added scope.
- Privacy: maintainer is `jedtech` only; no real names or local Windows user paths in repo artifacts.
- PowerShell-compatible commands on `jedtech`'s machine. Cloud Linux uses `./gradlew` with JDK 25; do not commit a Linux `org.gradle.java.home`.
- Do not run `just run-client`, `just publish`, `just publish-check`, or `git tag` from cloud Apply for gameplay/publish/tag steps owned by `jedtech`.
- Cloud may run per-pair `:mods:<mod>:<loader>:build` (and `just` where the recipe works under Linux).
- One client at a time when `jedtech` smoke-tests. Approval lines in this file before any upload.
- Publish with an explicit loader. Per mod: Fabric, then NeoForge. Do not raise `neoforge_dependency_minimum` above `26.4.0.0-beta`.
- Do not edit `Docs/technicalBrief.md`, `specs/completed/`, skills, or project guides.
- Stop for publish approval before any upload.

## Pins — applied (Gate 2 / Apply 2026-12-19)

| Loader | Start pin | Runtime available | Applied pin | Declared range | Validation target |
| --- | --- | --- | --- | --- | --- |
| fabric | `26.4`; loader `0.20.1`; API `0.169.2+26.4` | Yes: meta `26.4.1` stable; API `0.170.0+26.4.1` | `26.4.1`; loader `0.20.1`; API `0.170.0+26.4.1`; Loom `1.19.7` | `minecraft` `>=26.4-alpha.10 <26.5-`; `fabricloader` `>=0.18.4` | Fabric client on `26.4.1` |
| neoforge | `26.4` / `26.4.0.0-beta`; min `26.4.0.0-beta`; MDG `2.0.147` | Yes: `26.4.1.3-beta` | `26.4.1` / `26.4.1.3-beta`; **min `26.4.0.0-beta`**; MDG `2.0.151` | Minecraft `[26.4-,)`; `loaderVersion` `[1,)` | NeoForge client on `26.4.1` |

| Mod | From | To (both loaders) |
| --- | --- | --- |
| xp_stream | 1.1.13 | 1.1.14 |
| saturation_regen | 1.0.8 | 1.0.9 |

CurseForge Fabric applied: `minecraft-26-4` / `26-4-1` (Decision 8; preflight required the slug change). NeoForge derivation for pin `26.4.1` → `minecraft-26-4` / `26-4-1`.

## Tasks

- [x] **1. Fabric gate (01-assess).** 2026-12-19: Fabric meta lists `"version": "26.4.1", "stable": true`. Loader `0.20.1`. API `0.170.0+26.4.1` resolves.
- [x] **2. NeoForge gate (01-assess).** Maven has `net.neoforged:neoforge` through `26.4.1.3-beta` (POM neoform `26.4.1-1`).
- [x] **3. Assess + Gate 1.** Upstream: no listed XP/Mending/hunger/saturation/exhaustion/regen mixin impact; smoke-test those paths. Java 25 unchanged. Gate 1 approved by `jedtech` with `neoforge_dependency_minimum=26.4.0.0-beta` kept. Spec + research locked.
- [x] **4. Plan (this file).** Loader matrix, apply/validate/publish/closeout tasks. Gate 2 approved by `jedtech` 2026-12-19.
- [x] **5. Apply pins ([02-apply-upgrade.md](../../../Docs/release-and-upgrades-flow/02-apply-upgrade.md))** — 2026-12-19 cloud:
  - Root `gradle.properties` applied: `fabric_minecraft_version=26.4.1`, `fabric_loader_version=0.20.1`, `fabric_api_version=0.170.0+26.4.1`, `neoforge_minecraft_version=26.4.1`, `neoforge_version=26.4.1.3-beta`, `neoforge_dependency_minimum=26.4.0.0-beta`, `moddevgradle_version=2.0.151`. Loom stayed `1.19.7`.
  - Descriptors unchanged in source; packaged JARs confirmed in task 8.
  - `.cursor/environment.json` / `.cursor/install.sh` and root `org.gradle.java.home` untouched (Java 25).
- [x] **6. Apply versions + changelogs.** `xp_stream` `1.1.14`, `saturation_regen` `1.0.9`. Mod changelogs: `## [1.1.14] - 2026-12-19` / `## [1.0.9] - 2026-12-19` with `### Changed` naming Minecraft 26.4.1 on Fabric and NeoForge. Root `CHANGELOG.md` `[2026-12-19]`: ModDevGradle `2.0.151`.
- [x] **7. Review diff / record apply.** Pins section updated to Applied. Commit/push on feature branch for PR #11.
- [x] **8. Pair builds ([03-validate.md](../../../Docs/release-and-upgrades-flow/03-validate.md))** — cloud Linux JDK 25 (`Temurin-25.0.5.1`), `./gradlew`, 2026-12-19:

  ```text
  ./gradlew :mods:xp_stream:fabric:build
  ./gradlew :mods:saturation_regen:fabric:build
  ./gradlew :mods:xp_stream:neoforge:build
  ./gradlew :mods:saturation_regen:neoforge:build
  ```

  | Pair | JAR | Packaged ranges | Result |
  | --- | --- | --- | --- |
  | xp_stream fabric | `mods/xp_stream/fabric/build/libs/xp_stream-fabric-26.4.1-1.1.14.jar` (`1.1.14`) | `minecraft` `>=26.4-alpha.10 <26.5-`; `fabricloader` `>=0.18.4` | **BUILD SUCCESSFUL** |
  | saturation_regen fabric | `mods/saturation_regen/fabric/build/libs/saturation_regen-fabric-26.4.1-1.0.9.jar` (`1.0.9`) | `minecraft` `>=26.4-alpha.10 <26.5-`; `fabricloader` `>=0.18.4` | **BUILD SUCCESSFUL** |
  | xp_stream neoforge | `mods/xp_stream/neoforge/build/libs/xp_stream-neoforge-26.4.1-1.1.14.jar` (`1.1.14`) | minecraft `[26.4-,)`; neoforge `[26.4.0.0-beta,)`; `loaderVersion` `[1,)` | **BUILD SUCCESSFUL** |
  | saturation_regen neoforge | `mods/saturation_regen/neoforge/build/libs/saturation_regen-neoforge-26.4.1-1.0.9.jar` (`1.0.9`) | minecraft `[26.4-,)`; neoforge `[26.4.0.0-beta,)`; `loaderVersion` `[1,)` | **BUILD SUCCESSFUL** |

- [x] **9. Smoke tests — passed `jedtech` 2026-12-19.** One client at a time:

  | # | Command | Checks | Result |
  | --- | --- | --- | --- |
  | 1 | `just run-client xp_stream fabric` | Load on `26.4.1`; burst pickup; XP totals; Mending | **PASS** |
  | 2 | `just run-client saturation_regen fabric` | Eat-when-hungry healing | **PASS** |
  | 3 | `just run-client xp_stream neoforge` | Load on `26.4.1`; burst pickup; XP totals; Mending | **PASS** |
  | 4 | `just run-client saturation_regen neoforge` | Eat-when-hungry healing | **PASS** |
- [x] **10. Publish-tool review — 2026-12-19.** Minotaur `2.10.0` is still latest (GitHub 2026-09-17, Plugin Portal latest). CurseForge Publish `0.11.0` is still latest (GitHub 2026-08-04, Plugin Portal latest). No plugin pin change. NeoForge CurseForge mapping for pin `26.4.1` is `minecraft-26-4` / `26-4-1`. Author APIs: Modrinth v2 version-create and CurseForge upload endpoints used by these plugin versions are unchanged.
- [x] **11. Preflight — passed `jedtech` 2026-12-19.** First Fabric CurseForge pass failed: tag `minecraft-26-4` / `26-4` did not match pin `26.4.1`. Applied Decision 8 in root `gradle.properties`: `curseforge_fabric_game_version_slug=26-4-1` (type stayed `minecraft-26-4`). Re-ran both mods; all eight checks then passed.

  | Check | Result |
  | --- | --- |
  | `xp_stream` fabric modrinth | PASS — Modrinth lists `26.4.1` / fabric; no existing `1.1.14` |
  | `xp_stream` fabric curseforge | PASS after slug change — catalog `minecraft-26-4` / `26-4-1` |
  | `xp_stream` neoforge modrinth | PASS — Modrinth lists `26.4.1` / neoforge; no existing `1.1.14` |
  | `xp_stream` neoforge curseforge | PASS — catalog `minecraft-26-4` / `26-4-1`; NeoForge `26.4.1.3-beta` listed |
  | `saturation_regen` fabric modrinth | PASS — Modrinth lists `26.4.1` / fabric; no existing `1.0.9` |
  | `saturation_regen` fabric curseforge | PASS after slug change — catalog `minecraft-26-4` / `26-4-1` |
  | `saturation_regen` neoforge modrinth | PASS — Modrinth lists `26.4.1` / neoforge; no existing `1.0.9` |
  | `saturation_regen` neoforge curseforge | PASS — catalog `minecraft-26-4` / `26-4-1`; NeoForge `26.4.1.3-beta` listed |

  Tokens accepted. Changelogs `## [1.1.14]` and `## [1.0.9]` present. No uploads run.
- [x] **12. Stop for publish approval.** `jedtech` 2026-12-19: all eight uploads as **release**, in 04-publish order (Modrinth then CurseForge; XP Stream before Saturation Regen; Fabric then NeoForge). Approval lines recorded before any upload:

  ```text
  Approved by jedtech: xp_stream 1.1.14 fabric modrinth 26.4.1 release
  Approved by jedtech: xp_stream 1.1.14 neoforge modrinth 26.4.1 release
  Approved by jedtech: saturation_regen 1.0.9 fabric modrinth 26.4.1 release
  Approved by jedtech: saturation_regen 1.0.9 neoforge modrinth 26.4.1 release
  Approved by jedtech: xp_stream 1.1.14 fabric curseforge 26-4-1 release
  Approved by jedtech: xp_stream 1.1.14 neoforge curseforge 26-4-1 release
  Approved by jedtech: saturation_regen 1.0.9 fabric curseforge 26-4-1 release
  Approved by jedtech: saturation_regen 1.0.9 neoforge curseforge 26-4-1 release
  ```
- [x] **13. Publish — uploads ran `jedtech` 2026-12-19.** Order: Modrinth then CurseForge; XP Stream before Saturation Regen; Fabric then NeoForge.

  | Target | Gradle | Public listing | Reference |
  | --- | --- | --- | --- |
  | xp_stream 1.1.14 fabric modrinth | succeeded | listed, `release`, game `26.4.1`, file `xp_stream-fabric-26.4.1-1.1.14.jar`, env `server_only` | version `SymWYY1G` https://modrinth.com/project/QZqv3OuH/version/SymWYY1G |
  | xp_stream 1.1.14 neoforge modrinth | succeeded | listed, `release`, game `26.4.1`, file `xp_stream-neoforge-26.4.1-1.1.14.jar`, env `server_only` | version `ZRpSw6IF` https://modrinth.com/project/QZqv3OuH/version/ZRpSw6IF |
  | saturation_regen 1.0.9 fabric modrinth | succeeded | listed, `release`, game `26.4.1`, file `saturation_regen-fabric-26.4.1-1.0.9.jar`, env `server_only` | version `67vdUmn1` https://modrinth.com/project/tVSBFigM/version/67vdUmn1 |
  | saturation_regen 1.0.9 neoforge modrinth | succeeded | listed, `release`, game `26.4.1`, file `saturation_regen-neoforge-26.4.1-1.0.9.jar`, env `server_only` | version `Tk4ET5eO` https://modrinth.com/project/tVSBFigM/version/Tk4ET5eO |
  | xp_stream 1.1.14 fabric curseforge | succeeded | listed, `release` (type 1), game `26.4`/`26.4.1`, Client/Server/Fabric, file `xp_stream-fabric-26.4.1-1.1.14.jar` | file `10451514` https://www.curseforge.com/minecraft/mc-mods/xp-stream/files/10451514 |
  | xp_stream 1.1.14 neoforge curseforge | succeeded | listed, `release` (type 1), game `26.4`/`26.4.1`, Client/Server/NeoForge, file `xp_stream-neoforge-26.4.1-1.1.14.jar` | file `10451515` https://www.curseforge.com/minecraft/mc-mods/xp-stream/files/10451515 |
  | saturation_regen 1.0.9 fabric curseforge | succeeded | listed, `release` (type 1), game `26.4`/`26.4.1`, Client/Server/Fabric, file `saturation_regen-fabric-26.4.1-1.0.9.jar` | file `10451517` https://www.curseforge.com/minecraft/mc-mods/saturation-regen/files/10451517 |
  | saturation_regen 1.0.9 neoforge curseforge | succeeded | listed, `release` (type 1), game `26.4`/`26.4.1`, Client/Server/NeoForge, file `saturation_regen-neoforge-26.4.1-1.0.9.jar` | file `10451519` https://www.curseforge.com/minecraft/mc-mods/saturation-regen/files/10451519 |

  `jedtech` confirmed CurseForge 2026-12-19. Public files API lists all four. Did not retry any CurseForge upload.
- [x] **14. Closeout tag.** Annotated `monorepo-26.4.1-2026-12-19` (America/Denver) on the retain/closeout commit that includes Fabric CurseForge slug `26-4-1` and this archived record. Pair-build/publish JAR source: `b45cab0075a29751f0eb3d2979b919eb80ecbd56`. Collision check: name unused locally and on origin. No GitHub Release.
- [x] **15. Retain — 2026-12-19.** `spar-retain`: spec and plan reconciled; folder archived to `specs/completed/minecraft_26_4_1/`. No broader doc edits (`Docs/technicalBrief.md` remains stale on `saturation_regen` NeoForge; out of scope).

## Validation Strategy

- **Gates:** Fabric and NeoForge recorded 2026-12-19 (tasks 1–2); Gate 1 approved with floor `26.4.0.0-beta`.
- **Toolchain:** Java 25; no `.cursor` JDK bump. Cloud `./gradlew`; `jedtech` uses `.\gradlew.bat` / `just`.
- **Builds:** Four pair `build` tasks (task 8) **PASS** on cloud 2026-12-19; JAR names and packaged ranges match Pins.
- **Smoke:** Four clients **PASS** on `jedtech` 2026-12-19 (task 9).
- **Publish:** Eight `just publish` commands ran as `release` (task 13). Modrinth listed. CurseForge listed after `jedtech` confirmed (file IDs in task 13).
- **Tag / retain:** annotated `monorepo-26.4.1-2026-12-19` on the retain/closeout commit (task 14); pair-build source `b45cab0075a29751f0eb3d2979b919eb80ecbd56`; `spar-retain` archived to `specs/completed/minecraft_26_4_1/` (task 15). No GitHub Release.

## Risks / Follow-ups

- **CurseForge Fabric slug.** Applied 2026-12-19 after preflight: `minecraft-26-4` / `26-4-1` (Decision 8). Type unchanged.
- **CurseForge public listing.** Confirmed 2026-12-19 by `jedtech`; public files API lists all four 1.1.14 / 1.0.9 files with game `26.4`/`26.4.1` and release type 1.
- **NeoForge dependency floor kept at `26.4.0.0-beta`.** JARs compiled against `26.4.1.3-beta` may still load on older 26.4 NeoForge by metadata. Smoke tests validate the 26.4.1 runtime only; loading on older 26.4 NeoForge is compatibility intent, not a separate smoke matrix in this plan.
- **Protocol 779.** Players must match game patch for multiplayer; mod metadata still accepts the 26.4 family.
- **ModDevGradle `2.0.151`.** Prefer this pin for the 26.4.1 version list. If setup fails, stop and ask (do not silently downgrade without recording).
- **Loom `1.19.7`.** Keep unless Fabric setup fails; record any bump.
- **`Docs/technicalBrief.md`.** May remain stale on `saturation_regen` NeoForge; out of scope to edit.
- **GitHub Release.** Not requested by default.
- **Cloud `just`.** Recipes call `./gradlew.bat` / PowerShell; pair builds should use `./gradlew` on Linux cloud. Leave `jedtech` smoke/publish on their computer.
