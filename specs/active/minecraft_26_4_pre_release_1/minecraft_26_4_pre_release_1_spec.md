# minecraft_26_4_pre_release_1 - Intent and Specifications

## Summary

Trial upgrade of the `XP_Stream` monorepo (`xp_stream` and `saturation_regen`) to Minecraft 26.4 pre-release 1, using the merged flow in `Docs/release-and-upgrades-flow`. This is the first real run of that flow. The target is 26.4 pre-release 1 only, not pre-release 2.

Fabric proceeds. NeoForge is deferred because no `net.neoforged:neoforge` runtime exists for 26.4 pre-release 1 (only `neoform-26.4-pre-1-1` is published). The NeoForge pins and its last published files stay as they are.

Each mod's shared `mod_version` is bumped once: `xp_stream` 1.1.10 and `saturation_regen` 1.0.5. The changelog entries say the update is for Fabric. Only the Fabric build is built, smoke-tested, and eventually published.

## Problem

The 26.4 pre-release 1 target needs to be applied to the Fabric build, built, and smoke-tested before any publish decision. The assess has been done, but the decisions and handoffs must live in this spec folder, not only in chat.

Known inputs from the assess, to be confirmed during validation:

- Fabric Loader `0.20.1` supports 26.4-pre-1.
- Fabric API `0.167.1+26.4` is the build published for 26.4-pre-1 (`0.167.0` was reported broken on pre-1).
- Mojang's 26.4-pre-1 notes list 73 bug fixes, none known to touch XP orb pickup, Mending, hunger, saturation, exhaustion, or natural regeneration. The mixins still need smoke-testing.

## Scope

In scope:

- Fabric pins move from `26.4-snapshot-10` to `26.4-pre-1` (`fabric_minecraft_version`), and Fabric API moves from `0.166.3+26.4` to `0.167.1+26.4` (`fabric_api_version`). Fabric Loader stays `0.20.1`.
- Shared `mod_version` bump, once per mod: `xp_stream` 1.1.9 to 1.1.10, and `saturation_regen` 1.0.4 to 1.0.5.
- Changelog entries for both mods, worded for Minecraft 26.4 pre-release 1 on Fabric.
- Fabric builds of both mods on 26.4-pre-1, and a one-client-at-a-time smoke test on Fabric, with Jeff recording each result.
- Documentation of deferred-loader behavior in `Docs/release-and-upgrades-flow` (`02-apply-upgrade.md` and `04-publish.md`).
- A handoff per phase in this folder.

Out of scope:

- NeoForge: no Minecraft pin change, no loader pin change, no build, no publish, and no metadata change. Its last published file stays at its previous version.
- Pre-release 2 or any other Minecraft target.
- Publishing, uploads, tags, or GitHub Releases. Each needs Jeff's explicit approval.
- Changing the CurseForge Fabric catalog tags. Verifying them needs `CURSEFORGE_TOKEN`, and that check belongs to the publish phase.
- Changing `specs/completed/`, `scripts/`, or skill files.
- Gameplay code changes, unless smoke-testing finds a regression that needs one.

## Constraints

- No publish, upload, tag push, or GitHub Release during this change.
- The shared `mod_version` bump is approved by Jeff. No other versioning or publish config changes without his approval (`AGENTS.md`).
- NeoForge pins (`neoforge_minecraft_version=26.3`, `neoforge_version=26.3.0.16-beta`, `neoforge_dependency_minimum`) and NeoForge metadata do not change.
- Java 25 from the repo-configured toolchain (`org.gradle.java.home`).
- Do not modify `specs/completed/`.

## Success Criteria

1. Root `gradle.properties` shows `fabric_minecraft_version=26.4-pre-1`, `fabric_api_version=0.167.1+26.4`, and `fabric_loader_version=0.20.1`. The NeoForge pins are unchanged from `main`.
2. `mods/xp_stream/gradle.properties` shows `mod_version=1.1.10`, and `mods/saturation_regen/gradle.properties` shows `mod_version=1.0.5`.
3. The Fabric builds of `xp_stream` and `saturation_regen` succeed on 26.4-pre-1 with the repo's Java 25 toolchain.
4. The built Fabric JARs are named `*-fabric-26.4-pre-1-<version>.jar`, with `xp_stream` 1.1.10 and `saturation_regen` 1.0.5 in the `fabric.mod.json`.
5. The packaged `fabric.mod.json` keeps `depends.minecraft` at `>=26.4-alpha.10 <26.5-`. Runtime acceptance of 26.4-pre-1 is confirmed in the smoke test. Any change to that range is recorded as a decision with its evidence.
6. The NeoForge pins and `neoforge.mods.toml` are unchanged in `git diff`. No NeoForge JAR is built or published by this change.
7. Both changelogs have a `## [<version>] - 2026-11-28` entry with `### Changed` naming Minecraft 26.4 pre-release 1 on Fabric.
8. Jeff records a pass or fail for each Fabric mod's smoke test, with one client launched at a time. For `xp_stream`, the checks are XP burst pickup, XP totals, and Mending. For `saturation_regen`, the check is eat-when-hungry healing. These are recorded separately.
9. The deferred-loader behavior is documented in `02-apply-upgrade.md` and `04-publish.md`.
10. The handoffs for assess, apply, and validate exist in `specs/active/minecraft_26_4_pre_release_1/`, and each records its approval state.

## Decisions

1. Target is Minecraft 26.4 pre-release 1 only. Pre-release 2 is excluded.
2. Fabric proceeds on 26.4-pre-1 with Fabric Loader `0.20.1` and Fabric API `0.167.1+26.4`.
3. NeoForge is deferred. Its pins (`26.3`, `26.3.0.16-beta`) stay unchanged. The NeoForge download stays at its previously published version.
4. Each mod's shared `mod_version` is bumped once: `xp_stream` 1.1.10 and `saturation_regen` 1.0.5. Fabric and NeoForge therefore share one version string in source, but NeoForge is not rebuilt, so only Fabric carries the new version.
5. Changelog entries are Fabric-only and name Minecraft 26.4 pre-release 1, for example "Updated for Minecraft 26.4 pre-release 1 on Fabric."
6. Build, smoke-test, and publish only Fabric. Smoke tests run one client at a time, and the next launch waits for Jeff's recorded result.
7. Deferred-loader behavior is documented in the flow docs. A deferred loader keeps its last published file and is skipped by build, smoke-test, and publish steps.

## Open Questions

- **CurseForge Fabric catalog tags (not gating, check before publish).** `curseforge_fabric_game_version_type` and `curseforge_fabric_game_version_slug` still point at `minecraft-26-snapshots` / `26-4-snapshot`. Public CurseForge pages (no API key, checked 2026-11-28) are inconclusive:
  - Simple Voice Chat `2.6.27+26.4-pre-1` (Fabric file 9792929) lists supported game version `26.4-snapshot`, which is consistent with the current slug.
  - Fabric API `0.167.1+26.4` (Fabric file 9792808) lists supported game version `26.1-snapshot`. The 26.4 pre-release 1 file does not show a 26.4-specific tag.
  - Fabric meta lists `26.4-pre-1` as a valid version. There is no CurseForge version string for it on the public pages.
  - The authoritative check is the CurseForge author dashboard, or the API with `CURSEFORGE_TOKEN`. Jeff should confirm the Fabric game-version tag for 26.4-pre-1 there. The local preflight could not check it because the tokens are not set on this machine. This does not block the build or smoke tests.
