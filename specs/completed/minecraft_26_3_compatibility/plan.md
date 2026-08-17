# Implementation Plan - minecraft_26_3_compatibility

## Summary

Upgrade the Fabric variants of XP_Stream and Saturation Regen to Minecraft 26.3 Snapshot 8 without changing the existing 26.2 NeoForge build line. Separate Fabric's Minecraft development pin from the shared loader configuration, then update both Fabric descriptors to cover the entire 26.3 cycle from Snapshot 1 through GA.

## Approach

1. Add a Fabric-specific Minecraft version property at the root and expose it to Fabric subprojects; retain `minecraft_version` for NeoForge.
2. Point both Fabric projects' Minecraft dependency and artifact naming at the new Fabric property.
3. Update both Fabric metadata files to the bounded 26.3 range `>=26.3-alpha.1 <26.4-`.
4. Resolve a Fabric Loader version compatible with Snapshot 8, then build and smoke-test both Fabric variants.

## Execution Constraints

- Do not change NeoForge properties, build scripts, descriptors, runtime floors, or publish configuration.
- Do not change mod versions, changelogs, or publish artifacts.
- Use the configured Java 25 toolchain and repository `just` recipes/Gradle tasks.
- Keep the Fabric range bounded to 26.3; do not imply compatibility with 26.4.
- Stop and report any mixin failure or incompatible Fabric Loader artifact rather than changing gameplay code.

## Tasks

- [x] Add `fabric_minecraft_version=26.3-snapshot-8` to root Gradle properties; retain the existing `minecraft_version=26.2` as NeoForge's pin and expose the new property to subprojects.
- [x] Update both Fabric build scripts to use `fabric_minecraft_version` for their Minecraft dependency and Fabric artifact name.
- [x] Set `depends.minecraft` in both Fabric descriptors to `>=26.3-alpha.1 <26.4-`.
- [x] Confirm the newest Fabric Loader version that resolves against 26.3 Snapshot 8 and update `fabric_loader_version` only if required for dependency resolution. (Existing 0.19.3 resolved successfully.)
- [x] Run Fabric builds for both mods and inspect the generated metadata and artifact names. (Both Fabric builds succeeded on 2026-08-17.)
- [x] Launch or run Fabric smoke checks for XP_Stream burst pickup and Saturation Regen's configured saturation-based healing. (Passed in Fabric clients on 26.3 Snapshot 8.)

## Validation Strategy

- `./gradlew.bat :mods:xp_stream:fabric:build` and `./gradlew.bat :mods:saturation_regen:fabric:build` completed successfully on 2026-08-17.
- Generated Fabric artifacts use the Snapshot 8 target and both source descriptors contain the bounded Snapshot 1 floor.
- Fabric client smoke tests on Snapshot 8 passed for XP_Stream burst pickup and Saturation Regen's configured saturation-based healing.

## Risks / Follow-ups

- Snapshot compatibility is provisional: repeat the two Fabric smoke tests on the first 26.3 RC and again on GA.
- Add a separate NeoForge 26.3 change only after `net.neoforged:neoforge` publishes a compatible runtime.
- Fabric publishing metadata intentionally remains out of scope; coordinate it with a separately approved release/publishing change before distribution.
