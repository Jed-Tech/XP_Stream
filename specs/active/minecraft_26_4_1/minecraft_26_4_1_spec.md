# minecraft_26_4_1 - Intent and Specifications

<!-- Active at specs/active/minecraft_26_4_1/. After Retain: specs/completed/minecraft_26_4_1/. -->

## Summary

Compatibility-only Minecraft **26.4.1** upgrade of `xp_stream` and `saturation_regen` on Fabric and NeoForge, following [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md).

This is the **next change after** shipped `minecraft_26_4` (closeout tag `monorepo-26.4-2026-12-09`). Assess (2026-12-19) found usable runtimes on **both** loaders. Proposed shared patch bumps: `xp_stream` **1.1.14**, `saturation_regen` **1.0.9**. No gameplay or mixin feature work unless smoke tests force a fix.

**Gate 1 status:** Spec + assess research ready for `jedtech` approval. Do not apply pins, edit mod code, or open `spar-plan` until Gate 1 is approved.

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
| NeoForge Minecraft `versionRange` | `[26.4-,)` |
| CurseForge Fabric catalog | `minecraft-26-4` / `26-4` |
| Required Java | 25 |

Keep three values distinct ([minecraft-compatibility.md](../../../Docs/release-and-upgrades-flow/reference/minecraft-compatibility.md)): the development pin, the JAR's declared runtime range, and the game-version tags on Modrinth/CurseForge.

Evidence and loader checks live in [research.md](research.md).

## Scope

Every current mod under `mods/`: `xp_stream` and `saturation_regen`.

One Minecraft **26.4.1** compatibility upgrade: both loaders (gates true), one shared `mod_version` patch bump per mod, one publish sequence after validation.

**Assess gates (both true as of 2026-12-19):**

- Fabric: Fabric meta lists stable Minecraft `26.4.1`; loader `0.20.1`; Fabric API `0.170.0+26.4.1` resolves.
- NeoForge: Maven has resolvable `net.neoforged:neoforge` **`26.4.1.3-beta`** (and earlier `26.4.1.0-beta`…`26.4.1.2-beta`); NeoForm `26.4.1-1` is not a substitute for the NeoForge runtime.

**In scope after Gate 1 (later phases — not this Specify run):**

- Apply proposed pins, patch mod versions, and changelog entries naming Minecraft 26.4.1 on Fabric and NeoForge.
- Cloud pair builds: `./gradlew :mods:<mod>:<loader>:build` (and `just` recipes where applicable).
- `jedtech` gameplay smoke tests and Modrinth/CurseForge publishing on their computer.
- Closeout tag pattern `monorepo-26.4.1-<YYYY-MM-DD>` (America/Denver) after publish; then `spar-retain`.

## Out of Scope

- Advancing to `spar-plan` or `spar-act` before Gate 1 approval.
- Editing mod code, root/mod `gradle.properties`, changelogs, or publishing config in this Specify/Assess phase.
- Gameplay, mixin, or feature work unless a later smoke test finds a regression that needs it.
- Later 26.4.x hotfixes beyond 26.4.1, 26.5, or other Minecraft lines.
- Deferring either loader (both gates are true; if a gate flips before apply, re-assess and preserve that loader's current pins).
- GitHub Releases unless `jedtech` requests one during closeout.
- Creating or suggesting `specs/ROADMAP.md`.
- Changing `specs/completed/`, `scripts/`, skill files, project guides, or `Docs/technicalBrief.md`.
- Publishing without recorded approval lines in `plan.md` (created in Plan/Apply phases).

## Constraints

- Follow [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md). Assess both loaders independently; apply only after Gate 1.
- Privacy: refer to the maintainer only as `jedtech`. Never put a real name or local Windows user path in repo files, commits, PRs, or comments.
- Shared `mod_version` per mod covers both loaders. Compatibility-only → patch bump.
- Keep Fabric and NeoForge pins in independent properties; both are updated in this combined release (gates true).
- Java 25 from the repo-configured toolchain. No JDK major bump for 26.4.1. Cloud agents: Linux + Java 25; do not commit a Linux `org.gradle.java.home` into the repo pin file.
- PowerShell-compatible commands on `jedtech`'s machine. Prefer `just` when a recipe exists; per-pair Gradle `build` is the required validate build command.
- Publish, upload, and tag each need `jedtech`'s explicit approval.

## Success Criteria

Proposed targets for Gate 1 approval (implementation happens only after Plan + Apply):

1. **Assess recorded.** Loader rows, pins, versions, Java check, and mixin impact live in this folder (`research.md` + this spec). No loader deferred.
2. **Pins (after apply).** `fabric_minecraft_version=26.4.1`; `fabric_loader_version=0.20.1`; `fabric_api_version=0.170.0+26.4.1`; Loom `1.19.7` unless setup forces a recorded bump. `neoforge_minecraft_version=26.4.1`; `neoforge_version=26.4.1.3-beta`; `neoforge_dependency_minimum=26.4.1.0-beta`; `moddevgradle_version=2.0.151` unless Gate 1 chooses otherwise. NeoForge Minecraft ranges remain `[26.4-,)`.
3. **Versions.** `xp_stream` **1.1.14**, `saturation_regen` **1.0.9** (both loaders). One changelog `### Changed` entry per mod naming Minecraft 26.4.1 on Fabric and NeoForge.
4. **Java.** Remains Java 25. No change to `.cursor/environment.json` / `.cursor/install.sh` Temurin major.
5. **Declared ranges.** Fabric `depends.minecraft` stays `>=26.4-alpha.10 <26.5-` unless client load rejects `26.4.1`. NeoForge Minecraft `versionRange` stays `[26.4-,)`.
6. **Pair builds** succeed for all four `mods/<mod>/<loader>` targets against the 26.4.1 pins.
7. **Smoke tests** (`jedtech`, one client at a time): XP burst pickup, XP totals, Mending; saturation_regen eat-when-hungry healing — on Fabric and NeoForge at runtime `26.4.1`.
8. **Publish** (after approval lines): Modrinth exact `26.4.1`; CurseForge catalog pairs confirmed in preflight (likely `minecraft-26-4` / `26-4-1` when the pin includes the patch). Release channel per Gate 1 / publish approval.

## Decisions

Proposed for Gate 1 (not yet fixed until `jedtech` approves):

1. **Relation.** Next change after shipped `minecraft_26_4`. Do not edit or re-open that completed folder from this change.
2. **Target.** Stable Minecraft `26.4.1` only. Assess covered Mojang notes from `26.4` through `26.4.1` (including 26.4.1 RC line as background; no separate RC pin).
3. **Combined release.** Fabric and NeoForge ship together. Both gates true on 2026-12-19.
4. **Fabric pins.** `26.4.1`, loader `0.20.1`, API `0.170.0+26.4.1`, Loom `1.19.7`.
5. **NeoForge pins.** Minecraft `26.4.1`, compile `26.4.1.3-beta`, dependency floor `26.4.1.0-beta`, ModDevGradle `2.0.151`.
6. **Declared ranges.** Keep Fabric `>=26.4-alpha.10 <26.5-` and NeoForge `[26.4-,)` unless evidence at load/preflight requires a change.
7. **Versions.** Patch bumps: `xp_stream` **1.1.14**, `saturation_regen` **1.0.9**.
8. **Java.** Stay on Java 25; no cloud JDK bump.
9. **CurseForge.** Confirm catalog at publish preflight. Changing Fabric `curseforge_fabric_game_version_*` (and accepting NeoForge's derived `26-4-1` slug) is allowed if preflight requires it — needs explicit note in approval if the Fabric slug changes from `26-4`.
10. **Upstream impact.** Mojang 26.4.1 notes list no XP orb, Mending, hunger, saturation, exhaustion, or natural-regen changes. Mixin targets treated as **no known impact**; smoke-test those paths anyway.
11. **Git for this assess PR.** Spec-only feature branch / draft PR. Apply phase git target remains flow default (`main`) unless `jedtech` names another branch later.

## Open Questions

1. **Gate 1 approval.** Does `jedtech` accept the proposed pins, versions, and combined Fabric+NeoForge 26.4.1 drop as stated in Decisions?
2. **ModDevGradle.** Prefer **`2.0.151`** (explicit 26.4.1 version-list update) vs keep **`2.0.147`** until setup fails?
3. **NeoForge dependency floor.** Prefer **`26.4.1.0-beta`** (first 26.4.1 runtime) vs keep **`26.4.0.0-beta`** so older 26.4 NeoForge might still load the JAR?
4. **CurseForge Fabric slug.** Expect preflight to want `26-4-1` once the Minecraft pin is `26.4.1`. Approve changing `curseforge_fabric_game_version_slug` (and type if needed) when preflight fails on `26-4`?
5. **Release channel.** Same as 26.4: all uploads as `release`, or different for this hotfix pin?
6. **Tag / GitHub Release.** Confirm annotated tag `monorepo-26.4.1-<YYYY-MM-DD>` and no GitHub Release unless requested?
