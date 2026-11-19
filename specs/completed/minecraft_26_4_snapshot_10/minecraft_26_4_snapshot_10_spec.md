# minecraft_26_4_snapshot_10 - Intent and Specifications

## Summary
XP Stream 1.1.9 and Saturation Regen 1.0.4 shipped as Fabric betas for Minecraft 26.4 Snapshot 10.

## Problem
The previous Fabric builds targeted Minecraft 26.3, and their metadata excluded 26.4. A compatible NeoForge runtime was unavailable for Snapshot 10.

## Scope
Update both Fabric development targets and declared Minecraft ranges, bump the mod patch versions, update the user-facing changelogs, and validate builds and client behavior. The approved release scope was Fabric Beta on Modrinth and CurseForge.

## Out of Scope
NeoForge 26.4 adoption, NeoForge publication, gameplay changes, and publishing tool migrations.

## Constraints
Work on `main` with the repository’s Java 25 toolchain. Preserve the NeoForge development target and loader metadata. Keep changelog entries focused on the Minecraft upgrade.

## Success Criteria
Both Fabric builds and client smoke tests passed on Snapshot 10. Both generated descriptors declare a range from Snapshot 10 through the 26.4 family. The changelogs state the new target, and both Fabric betas were published on the approved platforms. The plan records the validation evidence.

## Decisions
Build against Minecraft `26.4-snapshot-10` and Fabric Loader `0.20.1`. Declare the Minecraft range `>=26.4-alpha.10 <26.5-` so later 26.4 previews, stable releases, and hotfixes can satisfy the dependency. Publish with Modrinth’s exact `26.4-snapshot-10` tag and CurseForge’s `26.4-snapshot` family tag.

## Open Questions
None for the shipped Fabric betas.
