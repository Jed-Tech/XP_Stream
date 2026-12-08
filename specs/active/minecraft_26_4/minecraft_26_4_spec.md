# minecraft_26_4 - Intent and Specifications

<!-- Plan/act use specs/active/minecraft_26_4/. After Retain: specs/completed/minecraft_26_4/. -->

## Summary

Move every mod under `mods/` (`xp_stream` and `saturation_regen`) from the shipped 26.4 RC1 baseline to Minecraft **26.4 full release**, using [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md).

This is the **next change after** shipped `minecraft_26_4_rc_1`. RC1 Fabric files are already on Modrinth and CurseForge. Do not edit, continue, or retain that spec from this folder.

**Fabric 26.4 and NeoForge 26.4 are separate bumps.** Each has its own gate and runs the flow (assess → apply → validate → publish → closeout) on its own. Do not assume they land the same day. Do not combine them into one apply or one publish.

- **Fabric bump** starts when stable `26.4` is listed on Fabric meta.
- **NeoForge bump** starts when a `net.neoforged:neoforge` artifact for Minecraft 26.4 is on Maven.

Both mods ship publicly on every in-scope loader for that bump, including `saturation_regen` on NeoForge. Publish, upload, and tag still need Jeff's explicit approval. GitHub Releases are not requested.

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

Do not assume Fabric meta lists stable `26.4` on Mojang's release day, or that NeoForge publishes a 26.4 runtime that day. The 26.4 preview line had Fabric runtimes and no NeoForge runtime (NeoForm only). 26.2 and 26.3 NeoForge betas did appear on Minecraft release day, so NeoForge might land the same day as 26.4 **or** lag. Each bump waits on its own gate. Fabric never waits on NeoForge. NeoForge never starts because Fabric is ready. NeoForm alone is not a NeoForge pin.

## Scope

Every current mod under `mods/`: `xp_stream` and `saturation_regen`. If another mod is added under `mods/` before a bump applies, it follows that bump's loader gate.

Work is recorded in this folder's `plan.md` ([flow README](../../../Docs/release-and-upgrades-flow/README.md)). Each bump is a Minecraft upgrade, not a hotfix: pins change. Each bump runs the five phases independently.

### Bump A — Fabric 26.4 (both mods)

**Gate:** stable Minecraft `26.4` is listed on Fabric meta. Re-check at assess. Do not apply while the latest listed game version is still an RC.

When the gate is true, run:

1. [Assess](../../../Docs/release-and-upgrades-flow/01-assess-upgrade.md) Fabric only. Review Mojang notes from `26.4-rc-1` through `26.4` (including `26.4-rc-2`). Check Fabric Loader/API/Loom independently of NeoForge. Mark XP pickup, Mending, hunger, saturation, exhaustion, natural regeneration, and mixin targets as no impact, smoke-test, or likely code change. Record one Fabric row in `plan.md`.
2. [Apply](../../../Docs/release-and-upgrades-flow/02-apply-upgrade.md) Fabric pins and descriptors only. Keep `fabric_minecraft_version` independent of `neoforge_minecraft_version`. Leave all NeoForge pins and `neoforge.mods.toml` unchanged. Patch-bump `xp_stream` to **1.1.13** and `saturation_regen` to **1.0.8**, and add the matching Fabric changelog sections in the same change. Choose `fabric_api_version` at this apply from the build Fabric recommends then; do not pin it in this spec.
3. [Validate](../../../Docs/release-and-upgrades-flow/03-validate.md) the Fabric pairs only.
4. [Publish](../../../Docs/release-and-upgrades-flow/04-publish.md) Fabric for both mods, after recorded approval.
5. [Closeout](../../../Docs/release-and-upgrades-flow/05-github-release-and-closeout.md) for the Fabric-published source commit (tag required; GitHub Release only if Jeff asks). Do not `spar-retain` this folder until Bump B has either shipped or been explicitly deferred with no remaining NeoForge work in this spec.

**Fabric pins when applying**

| Dependency | Current | Intended | Condition |
| --- | --- | --- | --- |
| `fabric_minecraft_version` | `26.4-rc-1` | `26.4` | Gate: Fabric meta lists stable `26.4` |
| Fabric Loader | `0.20.1` | `0.20.1` (already supports 26.4 versions); else first stable listed for game `26.4` | Fabric meta for `26.4` |
| Fabric API | `0.169.0+26.4` | the build Fabric recommends at Bump A apply (not pinned in this spec) | mods do not compile against Fabric API; pick at apply |
| Loom | `1.19.7` | keep (`1.19.7` already supports 26.4 versions) unless setup of `26.4` fails | Loom / Minecraft setup |
| Mappings | none (unobfuscated) | none | no Yarn pin |
| Gradle wrapper | `9.8.2` | keep unless a required plugin needs another 9.8+ | plugin requirement |
| `depends.minecraft` | `>=26.4-alpha.10 <26.5-` | keep unless client load on `26.4` rejects it | evidence before any range change |

### Bump B — NeoForge 26.4 (both mods)

**Gate:** a `net.neoforged:neoforge` artifact for Minecraft 26.4 is published on Maven. NeoForm (`26.4-rc-2-1` or later) and draft PR #3748 are not the gate.

When the gate is true, run assess → apply → validate → publish → closeout for NeoForge only, even if that is days after Bump A. Do not start Bump B apply because Bump A is in progress.

**NeoForge pins when applying**

| Dependency | Current | Intended | Condition |
| --- | --- | --- | --- |
| `neoforge_minecraft_version` | `26.3` | `26.4` | Gate: Maven `net.neoforged:neoforge` for 26.4 |
| `neoforge_version` | `26.3.0.16-beta` | `26.4.0.0-beta` | Jeff 2026-12-08: this artifact satisfies the Bump B gate |
| `neoforge_dependency_minimum` | `26.3.0.0-beta` | `26.4.0.0-beta` | 26.4 family floor (first published 26.4 runtime) |
| Minecraft `versionRange` in both `neoforge.mods.toml` | `[26.3-,)` | `[26.4-,)` or the MDK/assess range | apply with the pin |
| ModDevGradle | `2.0.147` | keep unless the 26.4 NeoForge runtime requires newer (upstream latest at research: `2.0.149`) | only if Bump B proceeds |

Bump B also patch-bumps each mod's shared `mod_version` and adds a NeoForge changelog section. If Bump A already shipped, that is a **second** patch: `xp_stream` **1.1.14**, `saturation_regen` **1.0.9**. Jeff 2026-12-08 approved coding Bump B now with those versions even though Bump A has not published yet (Decision 15). Fabric pins stay on `26.4` unless assess finds a Fabric-side tool change is required for the NeoForge toolchain.

Both `xp_stream` and `saturation_regen` are public NeoForge 26.4 releases. [Docs/technicalBrief.md](../../../Docs/technicalBrief.md) is **stale** where it says `saturation_regen` NeoForge is not an active public release target. Do not edit that doc in this change.

While the NeoForge gate is false: no NeoForge pin, descriptor, build-for-publish, or 26.4 NeoForge upload. Last published NeoForge files stay on 26.3.

### Version, changelog, and metadata (each bump)

From [02-apply-upgrade.md](../../../Docs/release-and-upgrades-flow/02-apply-upgrade.md):

- Compatibility-only update → patch bump. Fabric and NeoForge **share** each mod's `mod_version` in source, so each shipping bump bumps it again.
- Same change: `## [<mod_version>] - YYYY-MM-DD` in `mods/<mod>/CHANGELOG.md`, `### Changed` naming Minecraft 26.4 and **that bump's loader** (for example “Updated for Minecraft 26.4 on Fabric.”).
- Root `CHANGELOG.md` only for repo/tooling (Loom, wrapper, ModDevGradle, publish plugins).
- Platform tags are not the development pin. Confirm at publish preflight. If CurseForge preflight requires a 26.4 release slug, changing `curseforge_fabric_game_version_type` and `curseforge_fabric_game_version_slug` is approved. NeoForge CurseForge tags are derived from `neoforge_minecraft_version` (no separate slug properties today); changing that equivalent mapping is approved if preflight requires it.

## Out of Scope

- Editing, continuing, or retaining `minecraft_26_4_rc_1` (active or completed). A separate agent owns that closeout.
- Re-publishing or replacing shipped RC1 Fabric files.
- A separate `26.4-rc-2` pin or artifact.
- Combining Fabric and NeoForge into one apply, one validation matrix, or one publish because they happened to become ready close together.
- Later 26.4 hotfixes, 26.5, or other Minecraft lines.
- Gameplay, mixin, or feature work unless a bump's smoke test finds a regression that needs it.
- GitHub Releases unless Jeff requests one during closeout.
- Changing `specs/completed/`, `scripts/`, skill files, or project guides, including `Docs/technicalBrief.md`.
- Publishing without the recorded approval line in `plan.md`.

## Constraints

- Follow [Docs/release-and-upgrades-flow](../../../Docs/release-and-upgrades-flow/README.md). Start each bump at assess. Do not skip validate before publish. Run `spar-retain` only as part of closeout for this folder, after remaining loader work is shipped or explicitly dropped.
- Git: work on `main` and push to `origin/main` unless Jeff names another branch.
- Publish, upload, and tag each need Jeff's explicit approval. Record `Approved by <name>: <mod> <version> <loader> <platform> <game tag> <channel>` in `plan.md` before any upload command.
- Shared `mod_version` bumps for Bump A (1.1.13 / 1.0.8) and Bump B after A (1.1.14 / 1.0.9) are approved. If Bump B's gate is true before Bump A has shipped, stop and confirm versions before apply.
- Keep Fabric and NeoForge pins independent. Preserve the other loader's pins and descriptors during a one-loader bump.
- Java 25 from the repo-configured toolchain (`org.gradle.java.home`). PowerShell-compatible commands. Prefer `just` when a recipe exists; the validate guide's per-pair Gradle build is the required build command.
- Do not treat `just build` / `just build-all` / `just xp-stream-build` as proof of a one-loader bump: those compile both loaders.
- Do not modify the RC1 spec folder. Do not edit `Docs/technicalBrief.md`.
- `just publish <mod>` without a loader publishes **both** loaders; a one-loader bump must use `just publish <mod> fabric` or `just publish <mod> neoforge`.

## Success Criteria

Each bump is successful on its own. Substitute pins and versions recorded in `plan.md` after that bump's assess.

### Shared (both bumps)

1. **Toolchain.** `just doctor` succeeds with Java 25, Just, and the Gradle wrapper (`9.8.2` unless assess recorded a required wrapper change).
2. **Plan.** That bump's assess, apply, validate, and publish results live in `plan.md`. No `handoff-*.md`. Loader rows match [01-assess-upgrade.md](../../../Docs/release-and-upgrades-flow/01-assess-upgrade.md) (current pin, runtime available, proposed pins, declared range, validation target).
3. **Other loader untouched.** `git diff` for that bump does not change the other loader's Minecraft/runtime pins or descriptors.
4. **Changelogs.** Each affected mod has `## [<mod_version>] - YYYY-MM-DD` with `### Changed` naming Minecraft 26.4 and the loader that shipped in that bump.

### Bump A (Fabric) — after its gate is true

5. **Pins.** `fabric_minecraft_version=26.4`. `fabric_loader_version` matches the Fabric assess row. `fabric_api_version` is the build Fabric recommended at apply, recorded in `plan.md`. Loom stays `1.19.7` unless assess recorded a required bump.
6. **Versions.** `mods/xp_stream/gradle.properties` shows `mod_version=1.1.13`. `mods/saturation_regen/gradle.properties` shows `mod_version=1.0.8`.
7. **Pair builds** ([03-validate.md](../../../Docs/release-and-upgrades-flow/03-validate.md)), not `just build-all`:

   ```text
   .\gradlew.bat ":mods:xp_stream:fabric:build"
   .\gradlew.bat ":mods:saturation_regen:fabric:build"
   ```

   JARs under `mods/<mod>/fabric/build/libs/` are named `*-fabric-26.4-1.1.13.jar` and `*-fabric-26.4-1.0.8.jar`. Packaged `fabric.mod.json` has those versions and `depends.minecraft` `>=26.4-alpha.10 <26.5-` (or the range recorded as a decision).
8. **Smoke tests**, one client at a time; record Jeff's result before the next launch:
   - `just run-client xp_stream fabric` (alias `just xp-stream-fabric-client`): XP burst pickup, XP totals, Mending. Runtime must accept `26.4`. Use [XPCollectionTest.md](../../../Docs/XPCollectionTest.md) if measured results are needed.
   - `just run-client saturation_regen fabric` (alias `just saturation-regen-fabric-client`): eat-when-hungry healing, recorded separately.
9. **Publish** (only after approval lines). Review Minotaur and CurseForge Publish pins ([publishing-tools.md](../../../Docs/release-and-upgrades-flow/reference/publishing-tools.md)). For each upload: `just publish-check <mod> fabric <platform>`, then `just publish <mod> fabric modrinth` and `just publish <mod> fabric curseforge`. XP Stream before Saturation Regen. Preflight must confirm the CurseForge tag exists and matches the Minecraft pin. If it requires a 26.4 release slug, apply the approved type/slug change. Modrinth uses exact `26.4`. Closeout tag on the published source commit, America/Denver date: `monorepo-26.4+26.3-<YYYY-MM-DD>` while NeoForge remains on 26.3.

### Bump B (NeoForge) — after its gate is true

10. **Pins.** `neoforge_minecraft_version=26.4`; `neoforge_version` and `neoforge_dependency_minimum` match the NeoForge assess row. Both `neoforge.mods.toml` Minecraft ranges match assess.
11. **Versions.** If Bump A already shipped: `xp_stream` `1.1.14` and `saturation_regen` `1.0.9`.
12. **Pair builds:**

    ```text
    .\gradlew.bat ":mods:xp_stream:neoforge:build"
    .\gradlew.bat ":mods:saturation_regen:neoforge:build"
    ```

    JARs named `xp_stream-neoforge-26.4-1.1.14.jar` and `saturation_regen-neoforge-26.4-1.0.9.jar` (or the confirmed versions if A had not shipped).
13. **Smoke tests**, one client at a time:
    - `just run-client xp_stream neoforge` (`just xp-stream-neoforge-client`): XP burst pickup, XP totals, Mending.
    - `just run-client saturation_regen neoforge` (`just saturation-regen-neoforge-client`): eat-when-hungry healing.
14. **Publish** (only after approval lines). `just publish-check` / `just publish` with loader `neoforge` for **both** mods. XP Stream before Saturation Regen. Closeout: a **new** annotated tag on that published source commit (`monorepo-26.4-<YYYY-MM-DD>` if both loader pins are then `26.4`).

## Decisions

1. **Relation to RC1.** Next change after shipped `minecraft_26_4_rc_1`. Do not supersede, continue, edit, or retain that spec from this folder. Baseline is RC1 on `main`.
2. **Target.** Stable Minecraft `26.4` only. No separate RC2 pin. RC2 notes are in-scope for assess.
3. **Two bumps, two gates.** Fabric bump ↔ Fabric meta lists stable `26.4`. NeoForge bump ↔ published `net.neoforged:neoforge` for 26.4. Not the same day, not one apply.
4. **Flow.** Each bump uses assess → apply → validate → publish → closeout. Validate uses the per-pair Gradle `build` in 03-validate.md, then `just run-client`. Publish uses 04-publish.md (`just publish-check` / `just publish` with an explicit loader). Closeout uses 05 (annotated `monorepo-*` tag; GitHub Release only on request; `spar-retain` when this folder is done).
5. **Fabric declared range.** Keep `>=26.4-alpha.10 <26.5-` unless `26.4` is rejected at client load.
6. **Mappings / Loom.** No Yarn/mappings pin. Keep Loom `1.19.7` unless setup fails.
7. **Bump A versions.** Approved: `xp_stream` **1.1.13**, `saturation_regen` **1.0.8**.
8. **Bump B versions.** Approved assuming Bump A shipped first: `xp_stream` **1.1.14**, `saturation_regen` **1.0.9**.
9. **`saturation_regen` NeoForge is a public 26.4 release**, same as `xp_stream`. `Docs/technicalBrief.md` is stale on this. Do not edit that doc in this change.
10. **CurseForge catalog.** If preflight requires a 26.4 release slug, changing `curseforge_fabric_game_version_type` and `curseforge_fabric_game_version_slug` is approved. Changing the NeoForge equivalent mapping (today derived from `neoforge_minecraft_version` as `minecraft-26-4` / `26-4`) is approved if preflight requires it.
11. **Fabric API pin.** Do not pin a version in this spec. At Bump A apply, pick the build Fabric recommends then and record it in `plan.md`.
12. **Git.** Apply on `main` to `origin/main` unless Jeff names another branch ([flow README](../../../Docs/release-and-upgrades-flow/README.md#git-workflow)).
13. **No GitHub Release** unless Jeff requests one.
14. **Bump B NeoForge runtime.** Target `net.neoforged:neoforge` **`26.4.0.0-beta`**. Jeff 2026-12-08: this artifact satisfies the Bump B gate. Newest 26.3 build `26.3.0.119` is not the 26.4 pin.
15. **Code both bumps before A publishes.** Jeff 2026-12-08: apply Bump A and Bump B pins, versions, changelogs, and any 26.4 code fixes now. Keep the plan versions (A: 1.1.13 / 1.0.8; B: 1.1.14 / 1.0.9). Shared `mod_version` means the tree ends at B's versions after both applies. Publish, client test, and tags stay separate and pending Jeff. This is a sequencing conflict with “A ships before B,” not a new versioning scheme.

## Open Questions

None. Loader gates (Fabric meta listing stable `26.4`; Maven `net.neoforged:neoforge` for 26.4) are execution checks in `plan.md`, not product questions.
