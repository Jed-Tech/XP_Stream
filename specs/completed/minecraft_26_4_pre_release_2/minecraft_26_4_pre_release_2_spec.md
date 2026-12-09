# minecraft_26_4_pre_release_2 - Intent and Specifications

## Summary

Upgrade of the `XP_Stream` monorepo (`xp_stream` and `saturation_regen`) to Minecraft 26.4 pre-release 2, using `Docs/release-and-upgrades-flow`. The target is 26.4 pre-release 2 only.

Fabric shipped. NeoForge stayed deferred because no `net.neoforged:neoforge` runtime existed for 26.4 pre-release 2 (NeoForm `26.4-pre-2-1` was published; the NeoForge Maven index had no 26.4 artifacts). NeoForge pins and its last published files were left as they were.

Each mod's shared `mod_version` was bumped once: `xp_stream` 1.1.11 and `saturation_regen` 1.0.6. Changelog entries are Fabric-only. Only Fabric was built, smoke-tested, and published.

Shipped on 2026-11-29: both Fabric mods were smoke-tested and published to Modrinth and CurseForge with jedtech's approval. The release is tagged `monorepo-26.4-pre-2+26.3-2026-11-29` on `9cacaa0`. The closeout record commit is `e40eb96` on `main`.

## Problem

The Fabric pin needed to move from `26.4-pre-1` to `26.4-pre-2`. Assess, apply, build, and smoke-test had to finish before publish.

Known inputs from the assess, and how they settled:

- Fabric Loader `0.20.1` listed `26.4-pre-2`. Both Fabric clients loaded with it.
- Fabric API had no `26.4-pre-2` file. The pin stayed `0.167.1+26.4`. These mods do not compile against Fabric API. Both clients still loaded.
- Mojang's 26.4-pre-2 notes listed datapack 128.2, `#wall_side_shape_override`, and 31 bug fixes, none on XP, Mending, hunger, saturation, exhaustion, or natural regeneration. The XP and food smoke paths passed.

## Scope

In scope:

- Fabric pin moves from `26.4-pre-1` to `26.4-pre-2` (`fabric_minecraft_version`). Fabric Loader stays `0.20.1`. Fabric API stays `0.167.1+26.4` unless a dedicated pre-2 API appears before apply.
- Shared `mod_version` bump, once per mod: `xp_stream` 1.1.10 to 1.1.11, and `saturation_regen` 1.0.5 to 1.0.6.
- Changelog entries for both mods, worded for Minecraft 26.4 pre-release 2 on Fabric.
- Fabric builds of both mods on 26.4-pre-2, and a one-client-at-a-time smoke test on Fabric, with jedtech recording each result.
- Fabric-only publish to Modrinth and CurseForge, and the closeout tag, each only after jedtech's explicit approval.

Out of scope:

- NeoForge: no Minecraft pin change, no loader pin change, no build, no publish, and no metadata change. Its last published file stays at its previous version.
- Other Minecraft targets (stable 26.4, later pre-releases).
- GitHub Releases, unless later requested.
- Changing CurseForge Fabric catalog tags without approval. Keep `minecraft-26-snapshots` / `26-4-snapshot` unless the catalog check fails.
- Changing `specs/completed/`, `scripts/`, or skill files.
- Gameplay code changes, unless smoke-testing finds a regression that needs one.

## Constraints

- Publish, upload, and tag push each require jedtech's explicit approval.
- The shared `mod_version` bump needs jedtech's approval before apply (`AGENTS.md`).
- NeoForge pins (`neoforge_minecraft_version=26.3`, `neoforge_version=26.3.0.16-beta`, `neoforge_dependency_minimum`) and NeoForge metadata do not change.
- Java 25 from the repo-configured toolchain (`org.gradle.java.home`).
- Do not modify `specs/completed/`.
- Work on `main` and push to `origin/main` unless jedtech names another branch.

## Success Criteria

1. Root `gradle.properties` shows `fabric_minecraft_version=26.4-pre-2`, `fabric_api_version=0.167.1+26.4` (or a later dedicated pre-2 API recorded as a decision), and `fabric_loader_version=0.20.1`. The NeoForge pins are unchanged from the start of this change.
2. `mods/xp_stream/gradle.properties` shows `mod_version=1.1.11`, and `mods/saturation_regen/gradle.properties` shows `mod_version=1.0.6`.
3. The Fabric builds of `xp_stream` and `saturation_regen` succeed on 26.4-pre-2 with the repo's Java 25 toolchain.
4. The built Fabric JARs are named `*-fabric-26.4-pre-2-<version>.jar`, with `xp_stream` 1.1.11 and `saturation_regen` 1.0.6 in the `fabric.mod.json`.
5. The packaged `fabric.mod.json` keeps `depends.minecraft` at `>=26.4-alpha.10 <26.5-`. Runtime acceptance of 26.4-pre-2 is confirmed in the smoke test. Any change to that range is recorded as a decision with its evidence.
6. The NeoForge pins and `neoforge.mods.toml` are unchanged in `git diff`. No NeoForge JAR is built or published by this change.
7. Both changelogs have a `## [<version>] - 2026-11-29` entry with `### Changed` naming Minecraft 26.4 pre-release 2 on Fabric.
8. jedtech records a pass or fail for each Fabric mod's smoke test, with one client launched at a time. For `xp_stream`, the checks are XP burst pickup, XP totals, and Mending. For `saturation_regen`, the check is eat-when-hungry healing. These are recorded separately.
9. Assess, apply, validate, and publish results and approval live in `plan.md`. No `handoff-*.md` files.
10. After an approved publish: Modrinth has `xp_stream` 1.1.11 and `saturation_regen` 1.0.6 for `26.4-pre-2`, Fabric, beta. CurseForge Fabric uploads use the catalog tags recorded in the plan.

## Decisions

1. Target is Minecraft 26.4 pre-release 2 only.
2. Fabric proceeds on 26.4-pre-2 with Fabric Loader `0.20.1` and Fabric API `0.167.1+26.4` (no dedicated pre-2 API exists at assess time).
3. NeoForge is deferred. Its pins (`26.3`, `26.3.0.16-beta`) stay unchanged. The NeoForge download stays at its previously published version.
4. Each mod's shared `mod_version` is bumped once: `xp_stream` 1.1.11 and `saturation_regen` 1.0.6. Fabric and NeoForge share one version string in source, but NeoForge is not rebuilt, so only Fabric carries the new version. Approved by jedtech on 2026-11-29.
5. Changelog entries are Fabric-only and name Minecraft 26.4 pre-release 2.
6. Build, smoke-test, and publish only Fabric. Smoke tests run one client at a time, and the next launch waits for jedtech's recorded result.
7. Keep CurseForge Fabric tags `minecraft-26-snapshots` / `26-4-snapshot` unless preflight fails.
8. No GitHub Release unless later requested.
9. Closeout tag uses both pins: `monorepo-26.4-pre-2+26.3-2026-11-29` on source commit `9cacaa0`. Work stayed on `main` (no PR).
10. Phase records live in `plan.md`. No `handoff-*.md` files.

## Open Questions

None for this release. NeoForge remains deferred until a `net.neoforged:neoforge` runtime exists for the intended Minecraft target.
