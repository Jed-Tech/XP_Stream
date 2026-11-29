# Apply a Minecraft upgrade

Checklist: [checklists/02-apply.md](checklists/02-apply.md)

For a hotfix, this phase only does step 3 (the `mod_version` bump and changelog entry). Steps 1 and 2 do not apply, because the pins are unchanged.

## Inputs

- Target matrix with the affected mods and loaders, development pins, declared ranges, and mod versions.
- Compatibility risks and expected code changes from assessment.

## Actions

1. Update the relevant loader pins in root `gradle.properties`. Keep `fabric_minecraft_version` and `neoforge_minecraft_version` independent. Update the applicable descriptors at `mods/<mod>/fabric/src/main/resources/fabric.mod.json` and `mods/<mod>/neoforge/src/main/resources/META-INF/neoforge.mods.toml`.
2. Review the affected loader builds and root property wiring so compilation and artifact naming use that loader's pin. Preserve the pins and descriptors for any deferred loader. Limit code changes to what the target requires.
3. Bump `mod_version` in `mods/<mod>/gradle.properties` and add the matching `## [<mod_version>] - YYYY-MM-DD` entry to that mod's `CHANGELOG.md` in the same change. Under `### Changed`, state what players need to know. For example, “Updated for Minecraft 26.4 Snapshot 10 on Fabric.”
4. Keep build output and smoke-test details in the validation section of `plan.md`. The root changelog covers repository and tooling changes. Publishing tools and platform catalog tags belong in [Publish](04-publish.md).
5. Keep deferred loaders out of the update. Preserve their pins, descriptors, and published files. Record the deferred variants in `plan.md` and validate only the variants in scope.

## Stop conditions

If an edit or local check fails, diagnose it, make one safe correction within scope, and rerun the failed check. If it still fails or the upgrade needs a behavior change outside the requested scope, stop the affected work and report the mismatch.

## Update the plan

Update the existing pins, ranges, and versions in `plan.md`. Point to the changelog entries and note any code changes. List the exact mod and loader pairs to test and any deferred variants. Use this scope in [Validate](03-validate.md).
