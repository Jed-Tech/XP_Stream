# minecraft_26_4_rc_1 - Intent and Specifications

<!-- After Retain: specs/completed/minecraft_26_4_rc_1/. -->

## Summary

Upgrade of the `XP_Stream` monorepo (`xp_stream` and `saturation_regen`) to Minecraft 26.4 Release Candidate 1, using `Docs/release-and-upgrades-flow`. The target is 26.4 RC 1 only (`26.4-rc-1`). The Fabric pin moved from `26.4-pre-2`; a separate pre-release 3 drop was skipped.

Fabric shipped. NeoForge stayed deferred because no `net.neoforged:neoforge` runtime existed for 26.4 RC 1 (NeoForm `26.4-rc-1-1` was published; the NeoForge Maven index had no 26.4 artifacts). NeoForge pins and its last published files were left as they were.

Each mod's shared `mod_version` was bumped once: `xp_stream` 1.1.12 and `saturation_regen` 1.0.7. Changelog entries are Fabric-only. Only Fabric was built and published.

Shipped on 2026-12-06: Fabric JARs were published to Modrinth and CurseForge. Source commit is `77a5fc8` on `main`. The `monorepo-26.4-rc-1+26.3-<date>` closeout tag was not created at publish time.

## Problem

The Fabric pin needed to move from `26.4-pre-2` to `26.4-rc-1`. Assess, apply, build, and smoke-test had to finish before publish.

Known inputs from the assess, and how they settled:

- Fabric Loader `0.20.1` is listed first for `26.4-rc-1` on the Fabric meta API.
- Fabric API `0.169.0+26.4` is published for `26.4-rc-1` (Maven latest 26.4). This is a dedicated RC 1 API, unlike pre-2 which had none. These mods do not compile against Fabric API.
- Mojang's 26.4 RC 1 notes (2026-12-03) list datapack 129.0, a `minecraft:shoot_projectile` clamp (uncertainty and power 0–128), a straw-bed break sound fix, and a dispenser high-power crash fix. None listed for XP pickup, Mending, hunger, saturation, exhaustion, or natural regeneration.
- 26.4 Pre-Release 3 (2026-12-01), which this repo did not pin, lists 15 bug fixes with the same no-impact result for those paths.
- Loom `1.18.2` could not set up 26.4-rc-1 (`NumberFormatException: "3-mojang"`). Loom moved to `1.19.7` and the Gradle wrapper to `9.8.2`.
- NeoForge: NeoForm `26.4-rc-1-1` exists. No `net.neoforged:neoforge` directory for 26.4.

## Scope

In scope:

- Fabric pin moves from `26.4-pre-2` to `26.4-rc-1` (`fabric_minecraft_version`). Fabric Loader stays `0.20.1`. Fabric API moves from `0.167.1+26.4` to `0.169.0+26.4`.
- Shared `mod_version` bump, once per mod: `xp_stream` 1.1.11 to 1.1.12, and `saturation_regen` 1.0.6 to 1.0.7.
- Changelog entries for both mods, worded for Minecraft 26.4 Release Candidate 1 on Fabric.
- Fabric builds of both mods on 26.4-rc-1, and a one-client-at-a-time smoke test on Fabric, with Jeff recording each result.
- Fabric-only publish to Modrinth and CurseForge, and the closeout tag, each only after Jeff's explicit approval.

## Out of Scope

- NeoForge: no Minecraft pin change, no loader pin change, no build, no publish, and no metadata change. Its last published file stays at its previous version.
- Other Minecraft targets (stable 26.4, later RCs, a separate pre-3 pin).
- GitHub Releases, unless later requested.
- Changing CurseForge Fabric catalog tags without approval. Keep `minecraft-26-snapshots` / `26-4-snapshot` unless the catalog check fails.
- Changing `specs/completed/`, `scripts/`, or skill files.
- Gameplay code changes, unless smoke-testing finds a regression that needs one.

## Constraints

- Publish, upload, and tag steps each need Jeff's explicit approval.
- The shared `mod_version` bump needs Jeff's approval before apply (`AGENTS.md`).
- NeoForge pins (`neoforge_minecraft_version=26.3`, `neoforge_version=26.3.0.16-beta`, `neoforge_dependency_minimum`) and NeoForge metadata do not change.
- Java 25 from the repo-configured toolchain (`org.gradle.java.home`).
- Do not modify `specs/completed/` during the change itself (this retain archives into it).
- Work on `main` and push to `origin/main` unless Jeff names another branch.

## Success Criteria

1. Root `gradle.properties` shows `fabric_minecraft_version=26.4-rc-1`, `fabric_api_version=0.169.0+26.4`, and `fabric_loader_version=0.20.1`. `settings.gradle` pins Loom `1.19.7`. The Gradle wrapper is `9.8.2`. The NeoForge pins are unchanged from the start of this change.
2. `mods/xp_stream/gradle.properties` shows `mod_version=1.1.12`, and `mods/saturation_regen/gradle.properties` shows `mod_version=1.0.7`.
3. The Fabric builds of `xp_stream` and `saturation_regen` succeed on 26.4-rc-1 with the repo's Java 25 toolchain.
4. The built Fabric JARs are named `*-fabric-26.4-rc-1-<version>.jar`, with `xp_stream` 1.1.12 and `saturation_regen` 1.0.7 in the `fabric.mod.json`.
5. The packaged `fabric.mod.json` keeps `depends.minecraft` at `>=26.4-alpha.10 <26.5-`. Runtime acceptance of 26.4-rc-1 is confirmed in the smoke test. Any change to that range is recorded as a decision with its evidence.
6. The NeoForge pins and `neoforge.mods.toml` are unchanged in `git diff`. No NeoForge JAR is built or published by this change.
7. Both changelogs have a `## [<version>] - 2026-12-06` entry with `### Changed` naming Minecraft 26.4 Release Candidate 1 on Fabric.
8. Jeff records a pass or fail for each Fabric mod's smoke test, with one client launched at a time. For `xp_stream`, the checks are XP burst pickup, XP totals, and Mending. For `saturation_regen`, the check is eat-when-hungry healing. These are recorded separately.
9. Assess, apply, validate, and publish results and approval live in `plan.md`. No `handoff-*.md` files.
10. After an approved publish: Modrinth has `xp_stream` 1.1.12 and `saturation_regen` 1.0.7 for `26.4-rc-1`, Fabric. CurseForge Fabric uploads use the catalog tags recorded in the plan.

## Decisions

1. Target is Minecraft 26.4 Release Candidate 1 only (`26.4-rc-1`). Pre-release 3 is not a separate pin; its notes were reviewed as skipped upstream.
2. Fabric proceeds on 26.4-rc-1 with Fabric Loader `0.20.1` and Fabric API `0.169.0+26.4`. Loom is `1.19.7` (required; 1.18.2 cannot set up 26.4-rc-1). Gradle wrapper is `9.8.2` (Loom 1.19.7 requires `>=9.8.0`; 9.8.2 is the 9.8 patch line). Approved by Jeff on 2026-12-06.
3. NeoForge is deferred. Its pins (`26.3`, `26.3.0.16-beta`) stay unchanged. The NeoForge download stays at its previously published version.
4. Each mod's shared `mod_version` is bumped once: `xp_stream` 1.1.12 and `saturation_regen` 1.0.7. Fabric and NeoForge share one version string in source, but NeoForge is not rebuilt, so only Fabric carries the new version. Approved by Jeff on 2026-12-06.
5. Changelog entries are Fabric-only and name Minecraft 26.4 Release Candidate 1.
6. Build, smoke-test, and publish only Fabric. Smoke tests run one client at a time, and the next launch waits for Jeff's recorded result.
7. Keep CurseForge Fabric tags `minecraft-26-snapshots` / `26-4-snapshot` unless preflight fails.
8. No GitHub Release unless later requested.
9. Closeout follows `Docs/release-and-upgrades-flow/05-github-release-and-closeout.md`: one annotated `monorepo-*` tag per published source commit. Pins differ, so the intended tag is `monorepo-26.4-rc-1+26.3-2026-12-06` on `77a5fc8`. That tag was not created at publish time; it remains a follow-up. A GitHub Release is only on explicit request and was not requested. Apply work stayed on `main` (no PR). This retain is a PR because Jeff asked for one.
10. Phase records live in `plan.md`. No `handoff-*.md` files.
11. Modrinth listings for these files are `release` (not `beta`) and also list game version `26.4-rc-2`. The repo pin stays `26.4-rc-1`. No extra artifact was produced for RC 2.

## Open Questions

None for this release. NeoForge remains deferred until a `net.neoforged:neoforge` runtime exists for the intended Minecraft target. The closeout tag is deferred (see plan follow-ups).
