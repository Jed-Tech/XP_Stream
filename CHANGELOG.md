# Changelog

All notable changes to the **XP_Stream repository** (workspace, tooling, shared docs — not individual mod releases) are documented in this file. Per-mod release notes live under `mods/<mod_id>/CHANGELOG.md`.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [2026-12-19]

### Changed
- Bumped ModDevGradle to `2.0.151` for the Minecraft `26.4.1` NeoForge toolchain.

## [2026-12-06]

### Changed
- Bumped Fabric Loom to `1.19.7` and the Gradle wrapper to `9.8.2` so Fabric can set up Minecraft `26.4-rc-1` (LWJGL `3.4.3-mojang`).

## [2026-11-28]

### Changed
- Consolidated release and upgrade documentation into [five phase guides](Docs/release-and-upgrades-flow/README.md), each with a handoff and a one-retry recovery rule.
- Put publishing tool reviews, Modrinth and CurseForge preflight checks, and upload verification in the publish guide. Clarified that per-mod changelog entries are updated alongside version bumps.

## [2026-09-25]

### Changed
- Upgraded the workspace to Minecraft `26.3` GA with Fabric Loader `0.19.5`, Fabric Loom `1.18.2`, Fabric API `0.161.0+26.3`, NeoForge `26.3.0.16-beta`, ModDevGradle `2.0.147`, and Gradle `9.7.1`.
- Bumped XP Stream to `1.1.8` and Saturation Regen to `1.0.3`; both mods were built and client-tested on Fabric and NeoForge.
- Updated NeoForge mod metadata to use `iconFile` and the Minecraft `26.3` compatibility family.
- Upgraded Minotaur to `2.10.0` and CurseForge Publish to `0.11.0`, centralized their plugin pins, and aligned publication metadata with the current Modrinth and CurseForge APIs.
- Added platform-aware live publication preflight checks and documented a one-mod, one-loader, one-platform release sequence.
- Expanded the Minecraft version upgrade playbook so version bumps create provisional changelog entries that are finalized after validation.

### Compatibility (tested)
- **XP Stream / Fabric:** Minecraft `26.3`, Fabric Loader `0.19.5`
- **XP Stream / NeoForge:** Minecraft `26.3`, NeoForge `26.3.0.16-beta`
- **Saturation Regen / Fabric:** Minecraft `26.3`, Fabric Loader `0.19.5`
- **Saturation Regen / NeoForge:** Minecraft `26.3`, NeoForge `26.3.0.16-beta`

## [2026-06-16]

### Changed
- Began monorepo Minecraft `26.2` release-readiness work for `xp_stream` and `saturation_regen`.
- Moved the monorepo from the `26.2` RC toolchain to the Minecraft `26.2` GA line.
- Updated the Fabric compile pins to Minecraft `26.2`, Fabric Loader `0.19.3`, Fabric Loom `1.16.3`, and Fabric API `0.152.1+26.2`.
- Updated the NeoForge compile pin to `26.2.0.1-beta` and raised the NeoForge runtime floor to the `26.2` line.
- Set the Fabric compatibility floor for both mods to `>=26.2`.
- Simplified Loom version tracking so `settings.gradle` is now the only real Loom pin.

### Compatibility (build target)
- **XP Stream / Fabric:** Minecraft `26.2`
- **XP Stream / NeoForge:** Minecraft `26.2`, NeoForge `26.2.0.1-beta`
- **Saturation Regen / Fabric:** Minecraft `26.2`
- **Saturation Regen / NeoForge:** Minecraft `26.2`, NeoForge `26.2.0.1-beta`


## [2026-04-11]

### Changed
- Updated repo-wide development pins from the `26.1.1` line to `26.1.2`.
- Updated **NeoForge** target to `26.1.2.7-beta`.
- Updated Fabric API pin to `0.145.4+26.1.2`.

### Compatibility (tested)
- **XP Stream / Fabric:** Minecraft 26.1.2
- **XP Stream / NeoForge:** Minecraft 26.1.2, NeoForge 26.1.2.7-beta
- **Saturation Regen / Fabric:** Minecraft 26.1.2
- **Saturation Regen / NeoForge:** remains out of scope for this cycle

---

## [2026-04-04]

### Changed
- Split user-facing docs: each mod has its own `README.md` and `CHANGELOG.md` under `mods/<mod_id>/`. Root `README.md` describes the mono-repo; this file tracks repo-level changes only. **XP Stream** release history moved to `mods/xp_stream/CHANGELOG.md`.

---
