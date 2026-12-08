# minecraft_26_4 - Intent and Specifications

<!-- Plan/act use specs/active/minecraft_26_4/. After Retain: specs/completed/minecraft_26_4/. -->

## Summary

Upgrade of the `XP_Stream` monorepo (`xp_stream` and `saturation_regen`) to Minecraft 26.4 full release, using `Docs/release-and-upgrades-flow`. The target is stable `26.4` only.

This is the **next change after** shipped `minecraft_26_4_rc_1`. RC1 Fabric builds are already published to Modrinth and CurseForge. Do not continue, edit, or retain that spec from this folder. Treat current `main` pins as the baseline: Fabric `26.4-rc-1`, NeoForge still on `26.3`.

Fabric proceeds if a resolvable Fabric runtime exists for `26.4`. NeoForge proceeds only if a `net.neoforged:neoforge` runtime exists for `26.4`; otherwise NeoForge stays deferred on its 26.3 pins and last published files.

Each in-scope mod gets one shared `mod_version` bump. Changelog and metadata name Minecraft 26.4 and the loaders that actually ship. Publish waits for Jeff's explicit approval.

## Problem

Minecraft 26.4 full release is expected 2026-12-09. The monorepo still builds Fabric against Release Candidate 1 (`26.4-rc-1`) and NeoForge against 26.3. Players on stable 26.4 need matching development pins, built JARs, and changelog entries. RC1 already covered the RC pin, versions `xp_stream` 1.1.12 / `saturation_regen` 1.0.7, and Fabric publish. This change starts from that shipped baseline and moves the intended pin to stable `26.4`.

Current baseline (after RC1):

| Pin | Current value |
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

**Loader availability risk.** Fabric Loader, Fabric API, Loom, and NeoForge for stable `26.4` may not be published on release day. Across the whole 26.4 preview line, Fabric usually had a usable runtime; NeoForge did not (`net.neoforged:neoforge` never appeared for snapshot 10, pre-1, pre-2, or RC1 — only NeoForm). The same split is likely on GA day. Assess each loader independently. Do not block Fabric on NeoForge. Do not change a loader's pins without a resolvable runtime for `26.4`. Placeholder pins below stay placeholders until assess records the published versions.

## Scope

### Mods

Every mod under `mods/` is in scope. Today that is:

- `xp_stream`
- `saturation_regen`

If another mod is added under `mods/` before apply, it follows the same per-loader rules.

### Per loader

**Fabric (both mods), if a Fabric runtime for `26.4` exists:**

- Move `fabric_minecraft_version` from `26.4-rc-1` to `26.4`.
- Set Fabric Loader to the first stable loader listed for game version `26.4` on the Fabric meta API. Keep `0.20.1` if it is still listed first.
- Set Fabric API to a dedicated `26.4` GA artifact when one is published; otherwise keep `0.169.0+26.4` if it still resolves (these mods do not compile against Fabric API).
- Keep Loom `1.19.7` unless assess shows a newer Loom is required to set up `26.4`.
- Keep official/unobfuscated Minecraft (no Yarn / mappings line), matching the current Fabric loader scripts.
- Keep Gradle wrapper `9.8.2` unless a required tool bump needs a different 9.8+ wrapper.
- Keep `depends.minecraft` at `>=26.4-alpha.10 <26.5-` unless client load on `26.4` rejects it. Any range change needs evidence recorded as a decision.
- Build and smoke-test Fabric for both mods on `26.4`.
- Changelog entries name Minecraft 26.4 on Fabric (and NeoForge too if that loader also ships).

**NeoForge (both mods), if a `net.neoforged:neoforge` runtime for `26.4` exists:**

- Move `neoforge_minecraft_version` from `26.3` to `26.4`.
- Set `neoforge_version` to the published 26.4 NeoForge runtime recorded at assess (placeholder until then).
- Set `neoforge_dependency_minimum` to the intended 26.4 family floor (placeholder until assess).
- Bump `moddevgradle_version` only if that NeoForge runtime requires a newer ModDevGradle than `2.0.147`.
- Update `neoforge.mods.toml` Minecraft `versionRange` from `[26.3-,)` to `[26.4-,)` (or the range assess records).
- Build and smoke-test NeoForge for both mods on `26.4`.

**NeoForge deferred (expected default if no 26.4 NeoForge runtime):**

- No change to NeoForge Minecraft pin, loader pin, ModDevGradle, or `neoforge.mods.toml`.
- No NeoForge 26.4 JAR, no NeoForge 26.4 publish. Last published NeoForge files stay on 26.3.

### Shared version, changelog, and metadata

- One shared `mod_version` bump per mod, pending Jeff's approval before apply. Proposed placeholders: `xp_stream` 1.1.12 → **1.1.13**, `saturation_regen` 1.0.7 → **1.0.8**.
- Matching `## [<mod_version>] - YYYY-MM-DD` changelog entries under `### Changed`, naming Minecraft 26.4 and the loaders that ship.
- Root `CHANGELOG.md` only if Loom, Gradle wrapper, or other repo tooling actually changes.
- CurseForge / Modrinth game-version tags for stable `26.4` are checked at publish time. Changing `curseforge_fabric_game_version_type` / `curseforge_fabric_game_version_slug` is publish config and needs Jeff's approval.
- Fabric-only or both-loader publish to Modrinth and CurseForge, and the closeout tag, each only after Jeff's explicit approval.

### Dependency pin matrix (placeholders where unpublished)

| Dependency | Current | Proposed for 26.4 GA | Condition |
| --- | --- | --- | --- |
| Minecraft (Fabric) | `26.4-rc-1` | `26.4` | Fabric game list includes `26.4` |
| Fabric Loader | `0.20.1` | `0.20.1`, or first stable listed for `26.4` | Fabric meta for `26.4` |
| Fabric API | `0.169.0+26.4` | dedicated `26.4` GA version if published, else keep if it resolves | Maven / Modrinth / CurseForge for game `26.4` |
| Fabric Loom | `1.19.7` | `1.19.7` unless setup of `26.4` fails | Loom release notes / setup error |
| Mappings | none (unobfuscated) | none | no Yarn pin |
| Gradle wrapper | `9.8.2` | `9.8.2` unless a required plugin needs another 9.8+ | plugin requirement |
| Minecraft (NeoForge) | `26.3` | `26.4` or unchanged | only if `net.neoforged:neoforge` exists for 26.4 |
| NeoForge runtime | `26.3.0.16-beta` | published 26.4 coordinate (TBD) or unchanged | NeoForge Maven, not NeoForm alone |
| `neoforge_dependency_minimum` | `26.3.0.0-beta` | 26.4 family floor (TBD) or unchanged | same as NeoForge proceed/defer |
| ModDevGradle | `2.0.147` | keep unless 26.4 NeoForge requires newer | only if NeoForge proceeds |

## Out of Scope

- Editing, continuing, or retaining `specs/active/minecraft_26_4_rc_1` (or its later `specs/completed/` location). A separate agent owns that closeout.
- Re-publishing or replacing the already-shipped RC1 Fabric files.
- Other Minecraft targets (later 26.4 hotfixes, 26.5, snapshots).
- Gameplay, mixin, or feature changes unless smoke-testing finds a regression that needs one.
- GitHub Releases, unless later requested.
- Changing CurseForge / Modrinth catalog tags or other publishing config without Jeff's approval.
- Changing `specs/completed/`, `scripts/`, skill files, or project guides.
- Publishing without Jeff's explicit approval.

## Constraints

- Publish, upload, and tag steps each need Jeff's explicit approval.
- The shared `mod_version` bump needs Jeff's approval before apply (`AGENTS.md`).
- Use `Docs/release-and-upgrades-flow` for assess → apply → validate → publish → closeout.
- Java 25 from the repo-configured toolchain (`org.gradle.java.home`).
- PowerShell-compatible commands. Prefer `just` recipes over raw Gradle when a recipe exists.
- Do not use `just build` / `just build-all` as the Fabric-only validation command: those recipes compile NeoForge too. Use `just jar <mod> fabric` when NeoForge is deferred.
- Do not modify the RC1 spec folder.
- Work on `main` and push to `origin/main` unless Jeff names another branch.

## Success Criteria

Verification uses the repo `justfile` recipes. Substitute the recorded pins and versions after assess.

1. **Toolchain.** `just doctor` succeeds with the repo Java 25 toolchain, Just, and Gradle (wrapper `9.8.2` unless assess recorded a required wrapper bump).
2. **Fabric pins.** Root `gradle.properties` shows `fabric_minecraft_version=26.4`. `fabric_loader_version` and `fabric_api_version` match the versions recorded at assess. `settings.gradle` still pins Loom `1.19.7` unless assess recorded a required Loom bump. Confirmed by reading those files after apply.
3. **NeoForge pins.** If NeoForge proceeds: `neoforge_minecraft_version=26.4` and `neoforge_version` / `neoforge_dependency_minimum` match assess. If deferred: those three NeoForge pins and both `neoforge.mods.toml` files are unchanged in `git diff`.
4. **Mod versions.** After Jeff approves the bumps, `mods/xp_stream/gradle.properties` shows the approved `mod_version` (proposed `1.1.13`) and `mods/saturation_regen/gradle.properties` shows the approved `mod_version` (proposed `1.0.8`).
5. **Fabric builds.** `just jar xp_stream fabric` and `just jar saturation_regen fabric` succeed. JARs are named `*-fabric-26.4-<version>.jar`. Packaged `fabric.mod.json` has the approved `mod_version` and `depends.minecraft` `>=26.4-alpha.10 <26.5-` (or the range recorded as a decision).
6. **NeoForge builds.** If NeoForge proceeds: `just jar xp_stream neoforge` and `just jar saturation_regen neoforge` succeed, and JARs are named `*-neoforge-26.4-<version>.jar` with the assessed Minecraft range in `neoforge.mods.toml`. If deferred: no 26.4 NeoForge JAR is produced; optional `just jar <mod> neoforge` may only confirm the unchanged 26.3 pins still resolve.
7. **Both loaders in scope.** Only if Fabric and NeoForge both proceed for both mods: `just build-all` (or `just build xp_stream` and `just build saturation_regen`) succeeds in addition to the per-loader `just jar` checks.
8. **Changelogs.** Both mod changelogs have a `## [<version>] - YYYY-MM-DD` entry with `### Changed` naming Minecraft 26.4 and each loader that shipped.
9. **Smoke tests.** Jeff records pass or fail per in-scope pair, one client at a time, using `just run-client <mod> <loader>`. Next launch waits for that result.
   - `just run-client xp_stream fabric` (and NeoForge if in scope): XP burst pickup, XP totals, Mending. Runtime must accept `26.4`.
   - `just run-client saturation_regen fabric` (and NeoForge if in scope): eat-when-hungry healing.
10. **Records.** Assess, apply, validate, and any publish approval live in this change's `plan.md`. No `handoff-*.md` files.
11. **Publish (only after Jeff's explicit approval).** In-scope loader JARs appear on Modrinth (and CurseForge with the catalog tags recorded in the plan). `just publish-check <mod> <loader>` is the preflight recipe; `just publish` is not success of this spec until that approval exists. Closeout tag names the pins that actually shipped (for example `monorepo-26.4-2026-12-09` if both loaders are on 26.4, or `monorepo-26.4+26.3-<YYYY-MM-DD>` if NeoForge stays on 26.3).

## Decisions

1. **Relation to RC1.** This spec is the **next change after** shipped `minecraft_26_4_rc_1`. It does not supersede, continue, edit, or retain that spec. RC1 Fabric files stay published. Baseline is the RC1 pins and versions already on `main`.
2. **Target.** Minecraft 26.4 full release only (`26.4`). Not RC1, not a later hotfix.
3. **Per-loader proceed/defer.** Fabric proceeds when a Fabric runtime for `26.4` resolves. NeoForge proceeds only when `net.neoforged:neoforge` exists for `26.4`. NeoForm alone is not enough. Deferred loaders keep pins, metadata, and last published files.
4. **Fabric declared range.** Keep `>=26.4-alpha.10 <26.5-` unless `26.4` is rejected at client load. Snapshot 10 chose that range so stable 26.4 would satisfy it.
5. **Versioning.** Compatibility-only patch bump, once per mod, shared across loaders. Proposed `1.1.13` / `1.0.8`, pending Jeff before apply.
6. **Validation commands.** Prefer `just` recipes listed in Success Criteria. Do not treat `just build` / `just build-all` as Fabric-only proof while NeoForge is deferred.
7. **Phase records.** Live in `plan.md` in this folder. No `handoff-*.md`.
8. **No GitHub Release** unless later requested.

## Open Questions

1. **Approve the proposed version bumps** (`xp_stream` 1.1.13, `saturation_regen` 1.0.8) before apply?
2. **If NeoForge publishes a 26.4 runtime during this change, ship NeoForge in the same drop as Fabric, or Fabric-first then a follow-up?** Default in this spec: same drop when the runtime exists at assess; if it appears later, record it and ask before expanding scope.
3. **CurseForge Fabric catalog for stable 26.4.** Keep `minecraft-26-snapshots` / `26-4-snapshot`, or switch to a release-line type/slug once the catalog lists 26.4? Changing those properties is publish config.
4. **GitHub Release** for this drop, or tag-only closeout as with recent 26.4 previews?
5. **Implementation git workflow.** Recent Minecraft drops worked on `main` with no PR. This specify change used a spec-only PR. Does apply still go straight to `main`?
