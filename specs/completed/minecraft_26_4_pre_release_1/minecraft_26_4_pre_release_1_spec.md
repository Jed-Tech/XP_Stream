# minecraft_26_4_pre_release_1 - Intent and Specifications

## Summary

Trial upgrade of the `XP_Stream` monorepo (`xp_stream` and `saturation_regen`) to Minecraft 26.4 pre-release 1, using the merged flow in `Docs/release-and-upgrades-flow`. This is the first real run of that flow. The target is 26.4 pre-release 1 only, not pre-release 2.

Fabric proceeds. NeoForge is deferred because no `net.neoforged:neoforge` runtime exists for 26.4 pre-release 1 (only `neoform-26.4-pre-1-1` is published). The NeoForge pins and its last published files stay as they are.

Each mod's shared `mod_version` is bumped once: `xp_stream` 1.1.10 and `saturation_regen` 1.0.5. The changelog entries say the update is for Fabric. Only the Fabric build is built, smoke-tested, and published.

Shipped on 2026-11-28: both Fabric mods were smoke-tested and published to Modrinth and CurseForge with jedtech's approval. The release is tagged `monorepo-26.4-pre-1-2026-11-28` on `3c31a19`. The change merged to `main` as PR #3 (merge commit `11259c8`).

## Problem

The 26.4 pre-release 1 target needs to be applied to the Fabric build, built, and smoke-tested before any publish decision. The assess has been done, but the decisions and handoffs must live in this spec folder, not only in chat.

Known inputs from the assess, and how validation settled them:

- Fabric Loader `0.20.1` supports 26.4-pre-1. The `xp_stream` client loaded on 26.4-pre-1 with it.
- Fabric API `0.167.1+26.4` is the build published for 26.4-pre-1 (`0.167.0` was reported broken on pre-1).
- Mojang's 26.4-pre-1 notes list 73 bug fixes, none known to touch XP orb pickup, Mending, hunger, saturation, exhaustion, or natural regeneration. The XP and food paths were smoke-tested in game for both mods (Success Criteria 8).

## Scope

In scope:

- Fabric pins move from `26.4-snapshot-10` to `26.4-pre-1` (`fabric_minecraft_version`), and Fabric API moves from `0.166.3+26.4` to `0.167.1+26.4` (`fabric_api_version`). Fabric Loader stays `0.20.1`.
- Shared `mod_version` bump, once per mod: `xp_stream` 1.1.9 to 1.1.10, and `saturation_regen` 1.0.4 to 1.0.5.
- Changelog entries for both mods, worded for Minecraft 26.4 pre-release 1 on Fabric.
- Fabric builds of both mods on 26.4-pre-1, and a one-client-at-a-time smoke test on Fabric, with jedtech recording each result.
- Fabric-only publish to Modrinth and CurseForge, and the closeout tag. Each required jedtech's explicit approval, recorded in `handoff-publish.md`.
- Documentation of deferred-loader behavior in `Docs/release-and-upgrades-flow` (`02-apply-upgrade.md` and `04-publish.md`), plus the closeout-tag, CurseForge tag example, and Fabric range notes made during retain.
- A handoff per phase in this folder.

Out of scope:

- NeoForge: no Minecraft pin change, no loader pin change, no build, no publish, and no metadata change. Its last published file stays at its previous version.
- Pre-release 2 or any other Minecraft target.
- GitHub Releases. Not requested, not created.
- Changing the CurseForge Fabric catalog tags. The uploads used the existing `26-4-snapshot` slug. Verifying the file tags is an open question below.
- Changing `specs/completed/`, `scripts/`, or skill files.
- Gameplay code changes, unless smoke-testing finds a regression that needs one.

## Constraints

- Publish, upload, and tag push each required jedtech's explicit approval. The approval line is in `handoff-publish.md`. No GitHub Release was requested or created.
- The shared `mod_version` bump is approved by jedtech. No other versioning or publish config changes without his approval (`AGENTS.md`).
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
8. jedtech records a pass or fail for each Fabric mod's smoke test, with one client launched at a time. For `xp_stream`, the checks are XP burst pickup, XP totals, and Mending. For `saturation_regen`, the check is eat-when-hungry healing. These are recorded separately.
9. The deferred-loader behavior is documented in `02-apply-upgrade.md` and `04-publish.md`.
10. The handoffs for assess, apply, validate, and publish exist in this folder, and each records its approval state.
11. Modrinth has `xp_stream` 1.1.10 and `saturation_regen` 1.0.5 for `26.4-pre-1`, Fabric, beta. The Modrinth API confirmed both. The CurseForge Fabric uploads succeeded, but their file tags are not yet confirmed (Open Questions).
12. The annotated tag `monorepo-26.4-pre-1-2026-11-28` points to `3c31a19` and is pushed to `origin`. It was not rewritten.

## Decisions

1. Target is Minecraft 26.4 pre-release 1 only. Pre-release 2 is excluded.
2. Fabric proceeds on 26.4-pre-1 with Fabric Loader `0.20.1` and Fabric API `0.167.1+26.4`.
3. NeoForge is deferred. Its pins (`26.3`, `26.3.0.16-beta`) stay unchanged. The NeoForge download stays at its previously published version.
4. Each mod's shared `mod_version` is bumped once: `xp_stream` 1.1.10 and `saturation_regen` 1.0.5. Fabric and NeoForge therefore share one version string in source, but NeoForge is not rebuilt, so only Fabric carries the new version.
5. Changelog entries are Fabric-only and name Minecraft 26.4 pre-release 1, for example "Updated for Minecraft 26.4 pre-release 1 on Fabric."
6. Build, smoke-test, and publish only Fabric. Smoke tests run one client at a time, and the next launch waits for jedtech's recorded result.
7. Deferred-loader behavior is documented in the flow docs. A deferred loader keeps its last published file and is skipped by build, smoke-test, and publish steps.
8. Fabric publish used the existing CurseForge Fabric type and slug, `minecraft-26-snapshots` / `26-4-snapshot`. The preflight catalog check passed with them, so `gradle.properties` was not changed for this release.
9. The closeout tag is on `3c31a19`, the source commit for the uploads. The later commit `ff3d26d` changed only `handoff-publish.md`.
10. No GitHub Release. It was not requested.

## Open Questions

- **CurseForge file tags for the 26.4-pre-1 uploads (verify on the dashboard).** Both Fabric uploads on 2026-11-28 were submitted with `26-4-snapshot`. The CurseForge API returned 403 with the local token, and public file pages were cached before the upload. Neither confirms the tag on the new files. jedtech should confirm on the author dashboard that both files show the `26.4-snapshot` tag. If a tag is wrong, a later change to `curseforge_fabric_game_version_slug` needs approval, because it is publish config. This question also applies to the next Fabric publish.
