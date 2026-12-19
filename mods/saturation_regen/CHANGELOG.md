# Changelog

All notable changes to **Saturation Regen** are documented in this file. Entries are listed in reverse chronological order (newest releases at the top).

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.9] - 2026-12-19

### Changed
- Updated for Minecraft 26.4.1 on Fabric and NeoForge.

## [1.0.8] - 2026-12-08

### Changed
- Updated for Minecraft 26.4 on Fabric and NeoForge.

## [1.0.7] - 2026-12-06

### Changed
- Updated for Minecraft 26.4 Release Candidate 1 on Fabric.

## [1.0.6] - 2026-11-29

### Changed
- Updated for Minecraft 26.4 pre-release 2 on Fabric.

## [1.0.5] - 2026-11-28

### Changed
- Updated for Minecraft 26.4 pre-release 1 on Fabric.

## [1.0.4] - 2026-11-18

### Changed
- Updated for Minecraft 26.4 Snapshot 10 on Fabric.

## [1.0.3] - 2026-09-25

### Changed
- Built and tested Saturation Regen against Minecraft `26.3` with Fabric Loader `0.19.5` and NeoForge `26.3.0.16-beta`.
- Updated the NeoForge mod icon metadata for Minecraft `26.3`.

### Compatibility
- **Fabric:** Minecraft `26.3`, Fabric Loader `0.19.5`
- **NeoForge:** Minecraft `26.3`, NeoForge `26.3.0.16-beta`

## [1.0.2] - 2026-09-11

### Changed
- Built and tested against Minecraft `26.3-rc-1` with Fabric Loader `0.19.5`.

### Compatibility
- **Fabric:** Minecraft `26.3-rc-1`

## [1.0.1] - 2026-08-17

### Changed
- Updated Saturation Regen for Minecraft `26.3`.

### Compatibility
- **Fabric:** Minecraft `26.3-snapshot-8`

## [1.0.0] - 2026-06-16

### Changed
- Updated Saturation Regen for Minecraft `26.2`.

### Compatibility
- **Fabric:** Minecraft `26.2`
- **NeoForge:** Minecraft `26.2`, NeoForge `26.2.0.1-beta`

## [0.2.1] - 2026-04-12

### Fixed
- **NeoForge installs** on older **26.1.x** loader builds (not only the exact version we compile against) are accepted again — metadata uses a broad minimum NeoForge line, same idea as the Minecraft range.

---

## [0.2.0] - 2026-04-12

### Added
- **NeoForge** — play with Fabric or NeoForge; same optional JSON config as before.

### Changed
- **Consistent healing speed** when you're almost full: hunger 18-19 no longer drops to a slower vanilla-only step; it matches the same “saturation-driven” pace as the rest of the widened range (default settings).

### Compatibility (tested)
- **Fabric:** Minecraft 26.1.2
- **NeoForge:** Minecraft 26.1.2

---

## [0.1.1] - 2026-04-11

### Changed
- Saturation Regen works on Minecraft `26.1.2` for Fabric

### Compatibility (tested)
- **Fabric:** Minecraft 26.1.2

---

## [0.1.0] - 2026-04-04

### Added
- **Natural regen when saturation matters** — heal from food-driven regeneration when you have **saturation** and enough hunger to play, without needing to top off the whole bar first (configurable threshold).
- **Vanilla cadence** — same healing timing and exhaustion costs as vanilla; only *when* regen can start is widened to feel fair.
- **Server-side Fabric** — dedicated or integrated server; vanilla clients work without installing the mod.
- **Optional JSON config** — tune the hunger threshold (`regenHungerPenaltyLevel`); restart to apply.

---
