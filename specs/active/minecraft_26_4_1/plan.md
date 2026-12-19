# Implementation Plan - minecraft_26_4_1

<!-- Plan/act use specs/active/minecraft_26_4_1/plan.md. After Retain: specs/completed/minecraft_26_4_1/plan.md. -->
<!-- Aligns with minecraft_26_4_1_spec.md in this folder. Gate 1 approved; waiting on Gate 2 before Apply. -->

## Summary

One combined Minecraft **26.4.1** compatibility release of `xp_stream` and `saturation_regen` on Fabric and NeoForge, using [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md).

- Versions: `xp_stream` **1.1.14**, `saturation_regen` **1.0.9** (both loaders).
- Pins: Fabric `26.4.1` / loader `0.20.1` / API `0.170.0+26.4.1`; NeoForge MC `26.4.1` / `26.4.1.3-beta` / min **`26.4.0.0-beta`** / MDG `2.0.151`.
- Declared ranges unchanged: Fabric `>=26.4-alpha.10 <26.5-` (+ `fabricloader` `>=0.18.4`); NeoForge Minecraft `[26.4-,)` (+ `loaderVersion` `[1,)`).
- Java 25 unchanged. Publish as `release`. Closeout tag `monorepo-26.4.1-<YYYY-MM-DD>`. No GitHub Release unless requested.
- **Gate 2:** Plan ready for `jedtech` approval. Do not apply pins or edit mod code until Gate 2.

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
- Stop for Gate 2 before Apply; stop for publish approval before any upload.

## Pins — approved Gate 1 (2026-12-19)

| Loader | Start pin | Runtime available | Approved pin | Declared range | Validation target |
| --- | --- | --- | --- | --- | --- |
| fabric | `26.4`; loader `0.20.1`; API `0.169.2+26.4` | Yes: meta `26.4.1` stable; API `0.170.0+26.4.1` | `26.4.1`; loader `0.20.1`; API `0.170.0+26.4.1`; Loom `1.19.7` | `minecraft` `>=26.4-alpha.10 <26.5-`; `fabricloader` `>=0.18.4` | Fabric client on `26.4.1` |
| neoforge | `26.4` / `26.4.0.0-beta`; min `26.4.0.0-beta`; MDG `2.0.147` | Yes: `26.4.1.3-beta` | `26.4.1` / `26.4.1.3-beta`; **min `26.4.0.0-beta`**; MDG `2.0.151` | Minecraft `[26.4-,)`; `loaderVersion` `[1,)` | NeoForge client on `26.4.1` |

| Mod | From | To (both loaders) |
| --- | --- | --- |
| xp_stream | 1.1.13 | 1.1.14 |
| saturation_regen | 1.0.8 | 1.0.9 |

CurseForge Fabric today: `minecraft-26-4` / `26-4`. Update slug to `26-4-1` if preflight requires it (spec Decision 8). NeoForge derivation for pin `26.4.1` → `minecraft-26-4` / `26-4-1`.

## Tasks

- [x] **1. Fabric gate (01-assess).** 2026-12-19: Fabric meta lists `"version": "26.4.1", "stable": true`. Loader `0.20.1`. API `0.170.0+26.4.1` resolves.
- [x] **2. NeoForge gate (01-assess).** Maven has `net.neoforged:neoforge` through `26.4.1.3-beta` (POM neoform `26.4.1-1`).
- [x] **3. Assess + Gate 1.** Upstream: no listed XP/Mending/hunger/saturation/exhaustion/regen mixin impact; smoke-test those paths. Java 25 unchanged. Gate 1 approved by `jedtech` with `neoforge_dependency_minimum=26.4.0.0-beta` kept. Spec + research locked.
- [x] **4. Plan (this file).** Loader matrix, apply/validate/publish/closeout tasks. **Stop for Gate 2.**
- [ ] **5. Apply pins ([02-apply-upgrade.md](../../../Docs/release-and-upgrades-flow/02-apply-upgrade.md))** — only after Gate 2:
  - Root `gradle.properties`: `fabric_minecraft_version=26.4.1`, `fabric_loader_version=0.20.1`, `fabric_api_version=0.170.0+26.4.1`, `neoforge_minecraft_version=26.4.1`, `neoforge_version=26.4.1.3-beta`, `neoforge_dependency_minimum=26.4.0.0-beta`, `moddevgradle_version=2.0.151`. Leave Loom `1.19.7` unless setup fails (record if bumped).
  - Confirm descriptors: Fabric `depends.minecraft` / `fabricloader` unchanged; NeoForge Minecraft `[26.4-,)` and `loaderVersion` `[1,)` unchanged; NeoForge `versionRange` for neoforge uses `${neoforge_dependency_minimum}` → `26.4.0.0-beta`.
  - Do not change `.cursor/environment.json` / `.cursor/install.sh` (Java still 25).
- [ ] **6. Apply versions + changelogs.** `mods/xp_stream/gradle.properties` → `1.1.14`; `mods/saturation_regen/gradle.properties` → `1.0.9`. Each mod `CHANGELOG.md`: `## [<version>] - YYYY-MM-DD` with `### Changed` naming Minecraft 26.4.1 on Fabric and NeoForge. Root `CHANGELOG.md` only if Loom/wrapper/MDG/publish plugins actually change beyond the planned MDG bump (record MDG in root changelog if the project convention requires it).
- [ ] **7. Review diff / record apply.** Update this plan's Pins section with applied values. Commit/push per Gate 2 git instructions.
- [ ] **8. Pair builds ([03-validate.md](../../../Docs/release-and-upgrades-flow/03-validate.md))** — cloud preferred:

  ```text
  ./gradlew :mods:xp_stream:fabric:build
  ./gradlew :mods:saturation_regen:fabric:build
  ./gradlew :mods:xp_stream:neoforge:build
  ./gradlew :mods:saturation_regen:neoforge:build
  ```

  On `jedtech`'s machine, equivalent: `.\gradlew.bat ":mods:<mod>:<loader>:build"` or `just` recipes (`just jar <mod> <loader>`, `just build <mod>` builds both loaders for that mod). Record JAR paths, versions, and packaged ranges:

  | Pair | Expected JAR (name pattern) | Result |
  | --- | --- | --- |
  | xp_stream fabric | `xp_stream-fabric-26.4.1-1.1.14.jar` | _pending_ |
  | saturation_regen fabric | `saturation_regen-fabric-26.4.1-1.0.9.jar` | _pending_ |
  | xp_stream neoforge | `xp_stream-neoforge-26.4.1-1.1.14.jar` | _pending_ |
  | saturation_regen neoforge | `saturation_regen-neoforge-26.4.1-1.0.9.jar` | _pending_ |

  Verify packaged Fabric `depends.minecraft` `>=26.4-alpha.10 <26.5-` and NeoForge minecraft `[26.4-,)`, neoforge `[26.4.0.0-beta,)`.
- [ ] **9. Smoke tests — `jedtech`, one client at a time** (`just run-client <mod> <loader>`):

  | # | Command | Checks | Result |
  | --- | --- | --- | --- |
  | 1 | `just run-client xp_stream fabric` | Load on `26.4.1`; burst pickup; XP totals; Mending | _pending_ |
  | 2 | `just run-client saturation_regen fabric` | Eat-when-hungry healing | _pending_ |
  | 3 | `just run-client xp_stream neoforge` | Load on `26.4.1`; burst pickup; XP totals; Mending | _pending_ |
  | 4 | `just run-client saturation_regen neoforge` | Eat-when-hungry healing | _pending_ |

  Record each result here before the next launch.
- [ ] **10. Publish-tool review ([04-publish.md](../../../Docs/release-and-upgrades-flow/04-publish.md)).** Check Minotaur / CurseForge Publish pins in `settings.gradle` vs current releases. Note only; upgrade plugins only if in-scope and needed.
- [ ] **11. Preflight — `jedtech`.** `just publish-check <mod> <loader> <platform>` for each of eight targets. If Fabric CurseForge fails on slug `26-4`, apply approved change to `curseforge_fabric_game_version_slug=26-4-1` (type stays `minecraft-26-4` unless catalog requires otherwise). Re-run failed checks. Record PASS/FAIL table here.
- [ ] **12. Stop for publish approval.** Present exact mod / version / loader / platform / game tag / channel. After `jedtech` approves, record lines before any upload:

  ```text
  Approved by jedtech: xp_stream 1.1.14 fabric modrinth 26.4.1 release
  Approved by jedtech: xp_stream 1.1.14 neoforge modrinth 26.4.1 release
  Approved by jedtech: saturation_regen 1.0.9 fabric modrinth 26.4.1 release
  Approved by jedtech: saturation_regen 1.0.9 neoforge modrinth 26.4.1 release
  Approved by jedtech: xp_stream 1.1.14 fabric curseforge <slug> release
  Approved by jedtech: xp_stream 1.1.14 neoforge curseforge <slug> release
  Approved by jedtech: saturation_regen 1.0.9 fabric curseforge <slug> release
  Approved by jedtech: saturation_regen 1.0.9 neoforge curseforge <slug> release
  ```

  Replace `<slug>` with the preflight-confirmed CurseForge game version slug (expected `26-4-1`).
- [ ] **13. Publish — `jedtech`.** Order: Modrinth then CurseForge; XP Stream before Saturation Regen; within each mod, Fabric then NeoForge. Use `just publish <mod> <loader> <platform>`. Verify each listing; record URLs/IDs here.
- [ ] **14. Closeout tag.** Annotated `monorepo-26.4.1-<YYYY-MM-DD>` (America/Denver) on the published source commit. Collision-check local and remote tags first. No GitHub Release unless requested.
- [ ] **15. Retain.** Run `spar-retain`; move folder to `specs/completed/minecraft_26_4_1/`; propose release commit/push with archived record.

## Validation Strategy

- **Gates:** Fabric and NeoForge recorded 2026-12-19 (tasks 1–2); Gate 1 approved with floor `26.4.0.0-beta`.
- **Toolchain:** Java 25; no `.cursor` JDK bump. Cloud `./gradlew`; `jedtech` uses `.\gradlew.bat` / `just`.
- **Builds:** Four pair `build` tasks (task 8); JAR names and declared ranges match Pins.
- **Smoke:** Four clients PASS on `jedtech` (task 9) before publish.
- **Publish:** Eight preflight checks; eight approval lines; eight uploads as `release` (tasks 11–13).
- **Tag / retain:** `monorepo-26.4.1-<YYYY-MM-DD>` then `spar-retain` (tasks 14–15).

## Risks / Follow-ups

- **CurseForge Fabric slug.** Pin `26.4.1` likely needs `26-4-1`. Decision 8 authorizes the change when preflight requires it; record the applied type/slug in task 11.
- **NeoForge dependency floor kept at `26.4.0.0-beta`.** JARs compiled against `26.4.1.3-beta` may still load on older 26.4 NeoForge by metadata. Smoke tests validate the 26.4.1 runtime only; loading on older 26.4 NeoForge is compatibility intent, not a separate smoke matrix in this plan.
- **Protocol 779.** Players must match game patch for multiplayer; mod metadata still accepts the 26.4 family.
- **ModDevGradle `2.0.151`.** Prefer this pin for the 26.4.1 version list. If setup fails, stop and ask (do not silently downgrade without recording).
- **Loom `1.19.7`.** Keep unless Fabric setup fails; record any bump.
- **`Docs/technicalBrief.md`.** May remain stale on `saturation_regen` NeoForge; out of scope to edit.
- **GitHub Release.** Not requested by default.
- **Cloud `just`.** Recipes call `./gradlew.bat` / PowerShell; pair builds should use `./gradlew` on Linux cloud. Leave `jedtech` smoke/publish on their computer.
