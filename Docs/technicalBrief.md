# Technical Brief

## Overview

This repository is a multi-mod Minecraft workspace.

Current mods:

- `xp_stream`
- `saturation_regen`

Current loaders:

- Fabric
- NeoForge

Product-facing docs live next to each mod. Workspace docs live at the repo root.

## Repo Layout

| Location | Purpose |
|----------|---------|
| `README.md` | Workspace overview and common commands |
| `CHANGELOG.md` | Workspace and tooling changes only |
| `mods/<mod_id>/README.md` | Player-facing mod documentation |
| `mods/<mod_id>/CHANGELOG.md` | Per-mod release history and release note source |
| `mods/<mod_id>/gradle.properties` | Per-mod metadata, version, and publish IDs |
| [Release and upgrade flow](release-and-upgrades-flow/README.md) | Upgrade, validation, publishing, and GitHub release guides |

## Build Model

- The repo uses one shared Gradle workspace.
- Root `gradle.properties` pins Fabric and NeoForge Minecraft and loader toolchain versions independently for the branch. Look there for current pins, not this brief.
- Each mod keeps its own `mod_version` in `mods/<mod_id>/gradle.properties`.
- Workspace and per-mod `CHANGELOG.md` files record what those versions were at each change.
- `just` is the preferred command entrypoint for normal work; the justfile lists current recipes.

Common commands:

- `just build-all`
- `just xp-stream-build`
- `just xp-stream-fabric-client`
- `just xp-stream-neoforge-client`
- `just xp-stream-publish`
- `just github-release xp_stream`
- `just saturation-regen-build`
- `just saturation-regen-fabric-client`
- `just saturation-regen-neoforge-client`
- `just saturation-regen-publish`

Linux cloud agents compile with `./gradlew :mods:<mod>:<loader>:build` (see `.cursor/environment.json`). Gameplay smoke tests and publishing stay on jedtech's computer.

## Update Workflow

Minecraft and loader version bumps, and the releases that follow them, go through the [release and upgrade flow](release-and-upgrades-flow/README.md). That folder is the source of truth. The steps are assess, apply, validate, publish, then GitHub release and closeout. A hotfix that does not change Minecraft or loader pins starts at apply. Current pins and changelog text are updated in those steps, not in this brief.

## Publishing Model

Publishing is manual. Each mod has one JAR per loader on each platform. See the [publishing tools reference](release-and-upgrades-flow/reference/publishing-tools.md) for platform and loader wiring.

## Release Notes Model

Modrinth, CurseForge, and GitHub use the matching version section from the per-mod changelog. Update it when [applying an upgrade](release-and-upgrades-flow/02-apply-upgrade.md).

## Mod Status

`xp_stream`

- public on Fabric and NeoForge (Modrinth and CurseForge)

`saturation_regen`

- public on Fabric and NeoForge (Modrinth and CurseForge)
- NeoForge module, publish tasks, and changelog entries are first-class, same as `xp_stream`

## Notes

- Some CurseForge metadata may still require manual review after upload.
- See the [completed CurseForge plan](../specs/completed/curseforge_publish_fix_plan.md) for the history of the mixed CurseForge setup.
