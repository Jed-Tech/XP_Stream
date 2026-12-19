# minecraft_26_4_1 - Intent and Specifications

<!-- Archived at specs/completed/minecraft_26_4_1/. -->

## Summary

Compatibility-only Minecraft **26.4.1** upgrade of `xp_stream` and `saturation_regen` on Fabric and NeoForge, following [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md).

This is the **next change after** shipped `minecraft_26_4` (closeout tag `monorepo-26.4-2026-12-09`). Assess (2026-12-19) found usable runtimes on **both** loaders. Shared patch bumps: `xp_stream` **1.1.14**, `saturation_regen` **1.0.9**. No gameplay or mixin feature work unless smoke tests force a fix.

**Shipped 2026-12-19.** Gate 1 approved by `jedtech` with `neoforge_dependency_minimum=26.4.0.0-beta` kept. Gate 2 approved; pins applied; all four pair builds and clients **PASS**. All eight files uploaded as **release**. Fabric CurseForge catalog is `minecraft-26-4` / `26-4-1`. GitHub Releases were not requested. Closeout tag: `monorepo-26.4.1-2026-12-19` on the retain/closeout commit (pair-build source `b45cab0075a29751f0eb3d2979b919eb80ecbd56`).

## Problem

Minecraft Java Edition **26.4.1** released **2026-12-17** as a Deep Freeze hotfix. This repo still builds and publishes against **26.4** (`fabric_minecraft_version=26.4`, `neoforge_minecraft_version=26.4`, NeoForge runtime `26.4.0.0-beta`). Players and servers on 26.4.1 need matching development pins, JARs, changelogs, and platform game tags. Protocol moved from 778 → 779, so 26.4 and 26.4.1 are not interchangeable for multiplayer even when mod metadata still accepts the 26.4 family.

### Shipped baseline (after `minecraft_26_4`)

| Pin | Value |
| --- | --- |
| `fabric_minecraft_version` | `26.4` |
| `fabric_loader_version` | `0.20.1` |
| `fabric_api_version` | `0.169.2+26.4` |
| Loom (`settings.gradle`) | `1.19.7` |
| `neoforge_minecraft_version` | `26.4` |
| `neoforge_version` | `26.4.0.0-beta` |
| `neoforge_dependency_minimum` | `26.4.0.0-beta` |
| `moddevgradle_version` | `2.0.147` |
| `mods/xp_stream` `mod_version` | `1.1.13` |
| `mods/saturation_regen` `mod_version` | `1.0.8` |
| Fabric `depends.minecraft` | `>=26.4-alpha.10 <26.5-` |
| Fabric `depends.fabricloader` | `>=0.18.4` |
| NeoForge Minecraft `versionRange` | `[26.4-,)` |
| NeoForge `loaderVersion` | `[1,)` |
| CurseForge Fabric catalog | `minecraft-26-4` / `26-4` |
| Required Java | 25 |

Keep three values distinct ([minecraft-compatibility.md](../../../Docs/release-and-upgrades-flow/reference/minecraft-compatibility.md)): the development pin, the JAR's declared runtime range, and the game-version tags on Modrinth/CurseForge.

Evidence and loader checks live in [research.md](research.md). Execution lives in [plan.md](plan.md).

## Scope

Every current mod under `mods/`: `xp_stream` and `saturation_regen`.

One Minecraft **26.4.1** compatibility upgrade: both loaders (gates true), one shared `mod_version` patch bump per mod, one publish sequence after validation.

**Assess gates (both true as of 2026-12-19):**

- Fabric: Fabric meta lists stable Minecraft `26.4.1`; loader `0.20.1`; Fabric API `0.170.0+26.4.1` resolves.
- NeoForge: Maven has resolvable `net.neoforged:neoforge` **`26.4.1.3-beta`** (and earlier `26.4.1.0-beta`…`26.4.1.2-beta`); NeoForm `26.4.1-1` is not a substitute for the NeoForge runtime.

**In scope (after Gate 2 / Apply):**

- Apply approved pins, patch mod versions, and changelog entries naming Minecraft 26.4.1 on Fabric and NeoForge.
- Cloud pair builds: `./gradlew :mods:<mod>:<loader>:build` (and `just` recipes where applicable).
- `jedtech` gameplay smoke tests and Modrinth/CurseForge publishing on their computer.
- Closeout tag `monorepo-26.4.1-2026-12-19` (America/Denver) on the published source commit; then `spar-retain`.

## Out of Scope

- Editing mod code, root/mod `gradle.properties`, changelogs, or publishing config before Gate 2 / Apply approval.
- Gameplay, mixin, or feature work unless a later smoke test finds a regression that needs it.
- Later 26.4.x hotfixes beyond 26.4.1, 26.5, or other Minecraft lines.
- Deferring either loader (both gates are true; if a gate flips before apply, re-assess and preserve that loader's current pins).
- Raising `neoforge_dependency_minimum` above `26.4.0.0-beta`.
- GitHub Releases unless `jedtech` requests one during closeout.
- Creating or suggesting `specs/ROADMAP.md`.
- Changing `specs/completed/`, `scripts/`, skill files, project guides, or `Docs/technicalBrief.md`.
- Publishing without recorded approval lines in `plan.md`.
- Advancing to `spar-act` before Gate 2 approval (Gate 2 was approved 2026-12-19).

## Constraints

- Follow [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md). Assess both loaders independently; apply only after Gate 2.
- Privacy: refer to the maintainer only as `jedtech`. Never put a real name or local Windows user path in repo files, commits, PRs, or comments.
- Shared `mod_version` per mod covers both loaders. Compatibility-only → patch bump.
- Keep Fabric and NeoForge pins in independent properties; both are updated in this combined release (gates true).
- `neoforge_dependency_minimum` stays **`26.4.0.0-beta`** so builds remain compatible with all NeoForge editions of the 26.4 line.
- Java 25 from the repo-configured toolchain. No JDK major bump for 26.4.1. Cloud agents: Linux + Java 25; do not commit a Linux `org.gradle.java.home` into the repo pin file.
- PowerShell-compatible commands on `jedtech`'s machine. Prefer `just` when a recipe exists; per-pair Gradle `build` is the required validate build command.
- Publish, upload, and tag each need `jedtech`'s explicit approval.

## Success Criteria

1. **Assess recorded.** Loader rows, pins, versions, Java check, and mixin impact live in this folder (`research.md` + this spec). No loader deferred. Gate 1 approved.
2. **Pins (after apply).** `fabric_minecraft_version=26.4.1`; `fabric_loader_version=0.20.1`; `fabric_api_version=0.170.0+26.4.1`; Loom `1.19.7` unless setup forces a recorded bump. `neoforge_minecraft_version=26.4.1`; `neoforge_version=26.4.1.3-beta`; `neoforge_dependency_minimum=26.4.0.0-beta`; `moddevgradle_version=2.0.151`. Fabric keeps `fabricloader` `>=0.18.4` and `minecraft` `>=26.4-alpha.10 <26.5-`. NeoForge keeps Minecraft `[26.4-,)` and `loaderVersion` `[1,)`.
3. **Versions.** `xp_stream` **1.1.14**, `saturation_regen` **1.0.9** (both loaders). One changelog `### Changed` entry per mod naming Minecraft 26.4.1 on Fabric and NeoForge.
4. **Java.** Remains Java 25. No change to `.cursor/environment.json` / `.cursor/install.sh` Temurin major.
5. **Pair builds** succeed for all four `mods/<mod>/<loader>` targets against the 26.4.1 pins (cloud: `./gradlew :mods:<mod>:<loader>:build`).
6. **Smoke tests** (`jedtech`, one client at a time): XP burst pickup, XP totals, Mending; saturation_regen eat-when-hungry healing — on Fabric and NeoForge at runtime `26.4.1`.
7. **Publish** (after approval lines): Modrinth exact `26.4.1`; CurseForge catalog confirmed in preflight; update Fabric slug to `26-4-1` if preflight requires it; all uploads as `release`.
8. **Closeout.** Annotated tag `monorepo-26.4.1-2026-12-19` (America/Denver) on the retain/closeout commit; pair-build source `b45cab0075a29751f0eb3d2979b919eb80ecbd56`; no GitHub Release; then `spar-retain`.

## Decisions

Fixed by Gate 1 (`jedtech`, 2026-12-19):

1. **Relation.** Next change after shipped `minecraft_26_4`. Do not edit or re-open that completed folder from this change.
2. **Target.** Stable Minecraft `26.4.1` only. Assess covered Mojang notes from `26.4` through `26.4.1` (including 26.4.1 RC line as background; no separate RC pin).
3. **Combined release.** Fabric and NeoForge ship together. Both gates true on 2026-12-19.
4. **Fabric pins.** `26.4.1`, loader `0.20.1`, API `0.170.0+26.4.1`, Loom `1.19.7`. Keep `fabricloader` `>=0.18.4` and `minecraft` `>=26.4-alpha.10 <26.5-`.
5. **NeoForge pins.** Minecraft `26.4.1`, compile `26.4.1.3-beta`, **`neoforge_dependency_minimum=26.4.0.0-beta`** (unchanged from baseline so all 26.4 NeoForge editions can load), ModDevGradle `2.0.151`. Keep Minecraft `[26.4-,)` and `loaderVersion` `[1,)`.
6. **Versions.** Patch bumps: `xp_stream` **1.1.14**, `saturation_regen` **1.0.9**.
7. **Java.** Stay on Java 25; no cloud JDK bump.
8. **CurseForge.** Preflight required the 26.4.1 Fabric slug. Applied `curseforge_fabric_game_version_type=minecraft-26-4` and `curseforge_fabric_game_version_slug=26-4-1`. NeoForge derivation for pin `26.4.1` is the same pair.
9. **Publish channel.** All eight uploads as `release` (2026-12-19).
10. **Closeout.** Annotated tag `monorepo-26.4.1-2026-12-19` on the retain/closeout commit; pair-build source `b45cab0075a29751f0eb3d2979b919eb80ecbd56`; no GitHub Release.
11. **Upstream impact.** Mojang 26.4.1 notes list no XP orb, Mending, hunger, saturation, exhaustion, or natural-regen changes. Mixin targets treated as **no known impact**; smoke-test those paths anyway.
12. **Git.** Spec/plan work continues on the feature branch / PR until Apply; flow default for apply commits remains `main` unless `jedtech` names another branch.

## Open Questions

None. CurseForge Fabric slug `26-4-1` was required at preflight and applied (Decision 8). Loader gates, publish results, and the closeout tag are recorded in [plan.md](plan.md).
