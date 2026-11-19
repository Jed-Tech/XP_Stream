# Implementation Plan - minecraft_26_4_snapshot_10

## Summary
Retargeted and published XP Stream 1.1.9 and Saturation Regen 1.0.4 as Fabric betas for Snapshot 10.

## Approach
Updated the Fabric pins and packaged dependencies using the existing loader-specific Gradle projects. After both client smoke tests passed, configured the Beta channel and verified each platform’s Minecraft tag before uploading.

## Execution Constraints
Used `main` and the repo’s Java 25 toolchain. Kept the NeoForge 26.3 pins and descriptors and the existing publishing plugin versions. Publication was limited to the approved Fabric betas.

## Tasks
- [x] Update Fabric pins and bounds for both mods.
- [x] Bump both patch versions and add matching changelog entries.
- [x] Build both Fabric mods and verify the generated Minecraft predicates.
- [x] Verify and provide both Fabric client commands: `just run-client xp_stream fabric` and `just run-client saturation_regen fabric`.
- [x] Confirm both Fabric client smoke tests with the maintainer.
- [x] Verify the Fabric Beta upload metadata and publish both mods to Modrinth, then CurseForge.

## Validation Strategy
- Both Fabric build tasks passed using Java 25 and Loom 1.18.2. Both NeoForge 26.3 regression builds passed with the new mod patch versions.
- Fabric Loader 0.20.1 accepted Snapshot 10 and representative 26.4 pre-release, release candidate, stable, and hotfix version strings using the metadata from both JARs. It rejected 26.3, Snapshot 9, and 26.5 preview and stable version strings. This checks the declared range. Gameplay was tested on Snapshot 10.
- Snapshot 10 bytecode contains `ExperienceOrb.playerTouch(Player)`, `Player.takeXpDelay`, and the single hunger threshold of 20 in `FoodData.tick(ServerPlayer)`. The maintainer confirmed both client smoke tests passed, and both client runs shut down cleanly.
- Both platform preflights and the Gradle metadata check passed for the Fabric Beta uploads. Modrinth returned listed versions for [XP Stream 1.1.9](https://modrinth.com/project/QZqv3OuH/version/Sr2mXNbL) and [Saturation Regen 1.0.4](https://modrinth.com/project/tVSBFigM/version/WkHCbcP3). Both CurseForge upload tasks succeeded, and the maintainer confirmed the files looked good on CurseForge.

## Risks / Follow-ups
- Recheck both Fabric mods on a 26.4 release candidate or stable build. Validate NeoForge 26.4 separately when a compatible runtime is published.
- Consider making publishing preflight reject a valid but mismatched CurseForge tag. The existing check accepted the old 26.3 tag because it was still in the catalog. A duplicate-version check would also help with retries.
