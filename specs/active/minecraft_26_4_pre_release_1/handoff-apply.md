# Handoff: apply - minecraft_26_4_pre_release_1

## Release
- Release folder: specs/active/minecraft_26_4_pre_release_1/
- Scope: xp_stream and saturation_regen, Fabric only (NeoForge deferred)
- Path: full upgrade

## Inputs read
- `handoff-assess.md`
- `Docs/release-and-upgrades-flow/checklists/02-apply.md`, `02-apply-upgrade.md`

## Versions and pins
| Loader | Minecraft pin | Loader or runtime pin | Declared range | Mod | mod_version |
| --- | --- | --- | --- | --- | --- |
| fabric | 26.4-pre-1 | Loader 0.20.1, API 0.167.1+26.4 | >=26.4-alpha.10 <26.5- | xp_stream | 1.1.10 |
| fabric | 26.4-pre-1 | Loader 0.20.1, API 0.167.1+26.4 | >=26.4-alpha.10 <26.5- | saturation_regen | 1.0.5 |
| neoforge | 26.3 (unchanged) | 26.3.0.16-beta (unchanged) | unchanged | both | shared property moved; NeoForge not rebuilt or published |

## Changes made
- `gradle.properties`: `fabric_minecraft_version=26.4-pre-1`, `fabric_api_version=0.167.1+26.4`
- `mods/xp_stream/gradle.properties`: `mod_version=1.1.10`
- `mods/saturation_regen/gradle.properties`: `mod_version=1.0.5`
- `mods/xp_stream/CHANGELOG.md`: `## [1.1.10] - 2026-11-28`, Fabric-only, 26.4 pre-release 1
- `mods/saturation_regen/CHANGELOG.md`: `## [1.0.5] - 2026-11-28`, Fabric-only, 26.4 pre-release 1
- `Docs/release-and-upgrades-flow/02-apply-upgrade.md`: deferred-loader step 5
- `Docs/release-and-upgrades-flow/04-publish.md`: deferred-loader paragraph
- No code changes. No NeoForge descriptor changes.

## Results
- `.\gradlew.bat ":mods:xp_stream:fabric:build" ":mods:saturation_regen:fabric:build"`: BUILD SUCCESSFUL
- `xp_stream-fabric-26.4-pre-1-1.1.10.jar` and `saturation_regen-fabric-26.4-pre-1-1.0.5.jar` built
- Both `fabric.mod.json` files: correct version, `depends.minecraft` `>=26.4-alpha.10 <26.5-`, `fabricloader` `>=0.18.4`
- `just publish-check` could not run its checks: `MODRINTH_TOKEN` and `CURSEFORGE_TOKEN` are not set. Not run against platforms.

## Unverified or deferred
- NeoForge: deferred, not built.
- CurseForge Fabric type and slug (`minecraft-26-snapshots` / `26-4-snapshot`) not checked against the live catalog. Needed before publish.

## Next phase
- Validate: `Docs/release-and-upgrades-flow/checklists/03-validate.md`

## Approval
- Not applicable (no publish).
