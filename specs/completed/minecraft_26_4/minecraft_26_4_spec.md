# minecraft_26_4 - Intent and Specifications

<!-- Archived at specs/completed/minecraft_26_4/. -->

## Summary

One combined Minecraft **26.4** release of `xp_stream` and `saturation_regen` on Fabric and NeoForge, using [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md).

This is the **next change after** shipped `minecraft_26_4_rc_1`. RC1 Fabric files were already on Modrinth and CurseForge and were not replaced.

**Shipped 2026-12-09.** Both loader gates were true. One shared `mod_version` bump per mod covers both loaders: `xp_stream` **1.1.13**, `saturation_regen` **1.0.8**. There is no 1.1.14 or 1.0.9. One changelog entry per version names Minecraft 26.4 on Fabric and NeoForge. All four clients were smoke-tested. All eight files uploaded as **release** (Modrinth then CurseForge; XP Stream before Saturation Regen; Fabric then NeoForge). Fabric CurseForge catalog is `minecraft-26-4` / `26-4`. GitHub Releases were not requested. Closeout tag: `monorepo-26.4-2026-12-09` on `642bd77a4d4599b384235070d99964336d7d90e1`.

## Problem

Mojang's official date for 26.4 is **2026-12-08**. Research checked around 07:34 UTC that day: the latest game version out is **`26.4-rc-2`**. This repo still builds Fabric against shipped **`26.4-rc-1`** and NeoForge against **26.3**. Players on stable 26.4 need matching development pins, JARs, changelogs, and platform tags. This spec does not add a separate RC2 pin; assess still reviews Mojang notes from RC1 through stable 26.4 (including RC2).

### Shipped baseline (after RC1)

| Pin | Value |
| --- | --- |
| `fabric_minecraft_version` | `26.4-rc-1` |
| `fabric_loader_version` | `0.20.1` |
| `fabric_api_version` | `0.169.0+26.4` |
| Loom (`settings.gradle`) | `1.19.7` |
| Gradle wrapper | `9.8.2` |
| `neoforge_minecraft_version` | `26.3` |
| `neoforge_version` | `26.3.0.16-beta` |
| `neoforge_dependency_minimum` | `26.3.0.0-beta` |
| `moddevgradle_version` | `2.0.147` |
| `mods/xp_stream` `mod_version` | `1.1.12` (Fabric RC1 published) |
| `mods/saturation_regen` `mod_version` | `1.0.7` (Fabric RC1 published) |
| Fabric `depends.minecraft` | `>=26.4-alpha.10 <26.5-` |
| NeoForge Minecraft `versionRange` | `[26.3-,)` |
| CurseForge Fabric catalog | `minecraft-26-snapshots` / `26-4-snapshot` |

Keep three values distinct ([minecraft-compatibility.md](../../../Docs/release-and-upgrades-flow/reference/minecraft-compatibility.md)): the development pin, the JAR's declared runtime range, and the game-version tags on Modrinth/CurseForge.

### Research (2026-12-08 ~07:34 UTC) — re-check at each assess

**Fabric.** Loader `0.20.1` and Loom `1.19.7` already support the 26.4 versions. Newest Fabric API at research time was `0.169.2+26.4`, still tagged for RC1, with **no build for stable 26.4**. These mods do not compile against Fabric API. No Yarn or other mappings line: Fabric is unobfuscated on this branch. `fabric.mod.json` already allows `>=26.4-alpha.10 <26.5-`.

**NeoForge.** No 26.4 `net.neoforged:neoforge` on Maven. The 26.4 port is draft PR #3748. NeoForm `26.4-rc-2-1` exists and is **not** a NeoForge runtime. For 26.2 and 26.3, the first NeoForge betas shipped the same day as the Minecraft release. ModDevGradle latest at research time is `2.0.149`; this repo pins `2.0.147`.

**CurseForge.** Stable 26.4 will probably need a release-line slug instead of `minecraft-26-snapshots` / `26-4-snapshot`. Confirm in the publish-phase catalog check. Changing the Fabric type/slug (and the NeoForge equivalent if preflight requires it) is approved.

### Loader availability risk

Do not assume Fabric meta lists stable `26.4` on Mojang's release day, or that NeoForge publishes a 26.4 runtime that day. The 26.4 preview line had Fabric runtimes and no NeoForge runtime (NeoForm only). 26.2 and 26.3 NeoForge betas did appear on Minecraft release day, so NeoForge might land the same day as 26.4 **or** lag. Assess each loader's gate. NeoForm alone is not a NeoForge pin. For this release both gates are true, so Fabric and NeoForge ship together.

## Scope

Every current mod under `mods/`: `xp_stream` and `saturation_regen`.

Work is recorded in this folder's `plan.md` ([flow README](../../../Docs/release-and-upgrades-flow/README.md)). This is one Minecraft upgrade: both loaders, one version bump, one publish sequence.

**Gates (both true as of 2026-12-08):**

- Fabric: stable Minecraft `26.4` is listed on Fabric meta.
- NeoForge: Maven has `net.neoforged:neoforge` **`26.4.0.0-beta`**.

When both gates are true, run assess → apply → validate → publish → closeout once for the combined 26.4 drop.

**Apply**

- Fabric pins: `fabric_minecraft_version=26.4`, loader first stable for `26.4` (keep `0.20.1` if still first), Fabric API chosen at apply from the build Fabric recommends then, Loom `1.19.7` unless setup fails, no Yarn pin, Gradle wrapper `9.8.2` unless a plugin requires otherwise, `depends.minecraft` `>=26.4-alpha.10 <26.5-` unless client load rejects it.
- NeoForge pins: `neoforge_minecraft_version=26.4`, `neoforge_version=26.4.0.0-beta`, `neoforge_dependency_minimum=26.4.0.0-beta`, both `neoforge.mods.toml` Minecraft ranges `[26.4-,)`, ModDevGradle `2.0.147` unless the 26.4 runtime requires newer.
- One shared `mod_version` bump: `xp_stream` **1.1.13**, `saturation_regen` **1.0.8**.
- One changelog entry per mod: `## [<mod_version>] - YYYY-MM-DD` with `### Changed` naming Minecraft 26.4 on Fabric and NeoForge.
- Root `CHANGELOG.md` only if Loom, wrapper, ModDevGradle, or publish plugins actually change.

**Validate and publish**

- Per-pair Gradle `build` for both mods × both loaders, then `just run-client` one client at a time.
- One publish pass per mod: Fabric, then NeoForge. XP Stream before Saturation Regen. `just publish-check` / `just publish` with an explicit loader.
- One annotated tag on the published source commit: `monorepo-26.4-<YYYY-MM-DD>` (America/Denver). Then `spar-retain`.

Both `xp_stream` and `saturation_regen` are public NeoForge 26.4 releases. [Docs/technicalBrief.md](../../../Docs/technicalBrief.md) is **stale** where it says `saturation_regen` NeoForge is not an active public release target. Do not edit that doc in this change.

## Out of Scope

- Editing, continuing, or retaining `minecraft_26_4_rc_1` (active or completed). A separate agent owns that closeout.
- Re-publishing or replacing shipped RC1 Fabric files.
- A separate `26.4-rc-2` pin or artifact.
- Separate Bump B versioning (`1.1.14` / `1.0.9`) or an A-then-B ship sequence.
- Later 26.4 hotfixes, 26.5, or other Minecraft lines.
- Gameplay, mixin, or feature work unless smoke-testing finds a regression that needs it.
- GitHub Releases unless jedtech requests one during closeout.
- Changing `specs/completed/`, `scripts/`, skill files, or project guides, including `Docs/technicalBrief.md`.
- Publishing without the recorded approval line in `plan.md`.

## Constraints

- Follow [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md). Assess both loaders, apply both pins in this change, validate all four pairs, then publish Fabric then NeoForge per mod. Run `spar-retain` as closeout after the combined publish and tag.
- Git: work on `main` and push to `origin/main` unless jedtech names another branch.
- Publish, upload, and tag each need jedtech's explicit approval. Record `Approved by <name>: <mod> <version> <loader> <platform> <game tag> <channel>` in `plan.md` before any upload command.
- Shared `mod_version` is `xp_stream` **1.1.13** and `saturation_regen` **1.0.8** for both loaders.
- Keep Fabric and NeoForge pins in independent properties; both are updated in this combined release.
- Java 25 from the repo-configured toolchain (`org.gradle.java.home`). PowerShell-compatible commands. Prefer `just` when a recipe exists; the validate guide's per-pair Gradle build is the required build command.
- Do not treat `just build` / `just build-all` as a substitute for recording each pair's JAR.
- Do not modify the RC1 spec folder. Do not edit `Docs/technicalBrief.md`.
- Per-mod publish pass uses `just publish <mod> fabric` then `just publish <mod> neoforge`. Do not use `just publish <mod>` without a loader if that would mix an unapproved platform.

## Success Criteria

1. **Toolchain.** `just doctor` succeeds with Java 25, Just, and the Gradle wrapper (`9.8.2` unless assess recorded a required wrapper change).
2. **Plan.** Assess, apply, validate, and publish results live in `plan.md`. No `handoff-*.md`. Both loaders have rows matching [01-assess-upgrade.md](../../../Docs/release-and-upgrades-flow/01-assess-upgrade.md).
3. **Pins.** `fabric_minecraft_version=26.4`; Fabric loader and API match the assess row (`fabric_api_version` is the build Fabric recommended at apply). `neoforge_minecraft_version=26.4`; `neoforge_version=26.4.0.0-beta`; `neoforge_dependency_minimum=26.4.0.0-beta`. Both `neoforge.mods.toml` Minecraft ranges are `[26.4-,)`. Loom stays `1.19.7` unless assess recorded a required bump.
4. **Versions.** `mods/xp_stream/gradle.properties` shows `mod_version=1.1.13`. `mods/saturation_regen/gradle.properties` shows `mod_version=1.0.8`. There is no 1.1.14 or 1.0.9.
5. **Changelogs.** Each mod has one `## [<mod_version>] - YYYY-MM-DD` entry with `### Changed` naming Minecraft 26.4 on Fabric and NeoForge.
6. **Pair builds** ([03-validate.md](../../../Docs/release-and-upgrades-flow/03-validate.md)):

   ```text
   .\gradlew.bat ":mods:xp_stream:fabric:build"
   .\gradlew.bat ":mods:saturation_regen:fabric:build"
   .\gradlew.bat ":mods:xp_stream:neoforge:build"
   .\gradlew.bat ":mods:saturation_regen:neoforge:build"
   ```

   JARs:
   - `xp_stream-fabric-26.4-1.1.13.jar`
   - `saturation_regen-fabric-26.4-1.0.8.jar`
   - `xp_stream-neoforge-26.4-1.1.13.jar`
   - `saturation_regen-neoforge-26.4-1.0.8.jar`

   Packaged `fabric.mod.json` has those versions and `depends.minecraft` `>=26.4-alpha.10 <26.5-` (or the range recorded as a decision). Packaged NeoForge descriptors match the NeoForge pins.
7. **Smoke tests**, one client at a time; record jedtech's result before the next launch:
   - `just run-client xp_stream fabric`: XP burst pickup, XP totals, Mending. Runtime must accept `26.4`.
   - `just run-client saturation_regen fabric`: eat-when-hungry healing.
   - `just run-client xp_stream neoforge`: XP burst pickup, XP totals, Mending.
   - `just run-client saturation_regen neoforge`: eat-when-hungry healing.
8. **Publish** (only after approval lines). One pass per mod, Fabric then NeoForge; XP Stream before Saturation Regen. `just publish-check <mod> <loader> <platform>` then `just publish <mod> <loader> <platform>`. Preflight must confirm CurseForge tags. If Fabric needs a 26.4 release slug, apply the approved type/slug change. Modrinth uses exact `26.4`.
9. **Tag.** One annotated tag on the published source commit: `monorepo-26.4-<YYYY-MM-DD>` (America/Denver). No GitHub Release unless requested. Then `spar-retain`.

## Decisions

1. **Relation to RC1.** Next change after shipped `minecraft_26_4_rc_1`. Do not supersede, continue, edit, or retain that spec from this folder. Baseline is RC1 on `main`.
2. **Target.** Stable Minecraft `26.4` only. No separate RC2 pin. RC2 notes are in-scope for assess.
3. **One combined release.** Fabric and NeoForge 26.4 ship together as one drop. Both gates were true on 2026-12-08. jedtech 2026-12-08: single version bump, one changelog entry per mod covering both loaders, one publish pass per mod (Fabric then NeoForge), one tag `monorepo-26.4-<YYYY-MM-DD>`.
4. **Flow.** Assess both loaders, apply both pins, validate all four pairs ([03-validate.md](../../../Docs/release-and-upgrades-flow/03-validate.md) then `just run-client`), publish with 04-publish.md (`just publish-check` / `just publish` with an explicit loader), close out with 05 (one `monorepo-26.4-<YYYY-MM-DD>` tag; GitHub Release only on request; `spar-retain` after this drop).
5. **Fabric declared range.** Keep `>=26.4-alpha.10 <26.5-` unless `26.4` is rejected at client load.
6. **Mappings / Loom.** No Yarn/mappings pin. Keep Loom `1.19.7` unless setup fails.
7. **Versions.** `xp_stream` **1.1.13**, `saturation_regen` **1.0.8**, both loaders. There is no 1.1.14 or 1.0.9.
8. **`saturation_regen` NeoForge is a public 26.4 release**, same as `xp_stream`. `Docs/technicalBrief.md` is stale on this. Do not edit that doc in this change.
9. **CurseForge catalog.** If preflight requires a 26.4 release slug, changing `curseforge_fabric_game_version_type` and `curseforge_fabric_game_version_slug` is approved. Changing the NeoForge equivalent mapping (today derived from `neoforge_minecraft_version` as `minecraft-26-4` / `26-4`) is approved if preflight requires it.
10. **Fabric API pin.** Do not pin a version in this spec. At apply, pick the build Fabric recommends then and record it in `plan.md` (`0.169.2+26.4` recorded 2026-12-08).
11. **Git.** Apply on `main` to `origin/main` unless jedtech names another branch ([flow README](../../../Docs/release-and-upgrades-flow/README.md#git-workflow)).
12. **No GitHub Release** unless jedtech requests one. None was requested at closeout.
13. **NeoForge runtime.** Target `net.neoforged:neoforge` **`26.4.0.0-beta`**. jedtech 2026-12-08: this artifact satisfies the NeoForge gate. Newest 26.3 build `26.3.0.119` is not the 26.4 pin.
14. **Fabric CurseForge catalog.** Preflight required the 26.4 release slug. Applied `curseforge_fabric_game_version_type=minecraft-26-4` and `curseforge_fabric_game_version_slug=26-4` (decision 9).
15. **Release channel.** jedtech 2026-12-09: all eight uploads as `release`. Fabric Minotaur `versionType` and CurseForge `ReleaseType` were changed from `beta` to `release` before upload. NeoForge was already `release`.

## Open Questions

None. Loader gates are recorded in `plan.md`.
