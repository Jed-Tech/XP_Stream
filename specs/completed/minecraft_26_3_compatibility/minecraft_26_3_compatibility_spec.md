# minecraft_26_3_compatibility - Intent and Specifications

## Summary

Prepare the Fabric variants of XP_Stream and Saturation Regen for the Minecraft 26.3 release line while retaining the existing 26.2 NeoForge variants.

## Problem

Both mods currently use a shared 26.2 development version. Fabric needs compatible build configuration and runtime metadata for 26.3 before the release-candidate cycle and final release, but NeoForge has not published a 26.3 runtime yet.

## Scope

- Introduce a Fabric-specific Minecraft development pin for 26.3 Snapshot 8 without changing the NeoForge 26.2 pin.
- Update Fabric metadata for both mods so 26.3 Snapshot 1 is the minimum accepted Minecraft version.
- Build and run Fabric smoke checks for both mods.

## Out of Scope

- Gameplay, XP-orb, hunger, saturation, or mixin logic changes.
- Mod version, publishing configuration, or publication.
- NeoForge build pins, metadata, runtime dependency floors, and validation.
- Changes unrelated to 26.3 compatibility.

## Constraints

- Use the repository-configured Java toolchain.
- Preserve broad version-family metadata policy: Fabric must accept Snapshot 1 through 26.3 GA, but reject the 26.4 line.
- Preserve the current shared NeoForge 26.2 configuration while separating Fabric's development pin.
- Do not publish or change versioning/publishing configuration.

## Success Criteria

- Fabric development configuration resolves Minecraft 26.3 Snapshot 8 with Fabric Loader 0.19.3.
- Both Fabric descriptors accept 26.3 Snapshot 1, later snapshots, pre-releases, release candidates, and 26.3 GA, while rejecting 26.4.
- Fabric builds succeeded for XP_Stream and Saturation Regen.
- Fabric client smoke checks passed: XP_Stream burst pickup and Saturation Regen's configured saturation-based healing both remain available on the target line.
- Existing NeoForge 26.2 build configuration remains unchanged and continues to resolve.

## Decisions

- Fabric's development/CI Minecraft pin is 26.3 Snapshot 8.
- Fabric's runtime range is `>=26.3-alpha.1 <26.4-`; Fabric normalizes `26.3-snapshot-1` to `26.3-alpha.1`.
- NeoForge remains pinned and declared for 26.2 until it publishes a 26.3 runtime.

## Open Questions
