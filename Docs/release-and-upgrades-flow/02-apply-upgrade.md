# Apply a Minecraft upgrade

## Checklist

- [ ] For a Minecraft upgrade, update the pins and descriptors for the loaders in scope.
- [ ] Bump each affected mod's version and add a short changelog entry.
- [ ] If the project's required Java version changed, bump the JDK in `.cursor/environment.json` and `.cursor/install.sh` in this same PR.
- [ ] Review the diff and update `plan.md` with the final scope for validation.

## Apply the changes

Use the scope and target matrix in `plan.md`. For a hotfix, apply the version bump and changelog edit in step 3.

1. Update the relevant loader pins in root `gradle.properties`. Keep `fabric_minecraft_version` and `neoforge_minecraft_version` independent. Update the applicable descriptors at `mods/<mod>/fabric/src/main/resources/fabric.mod.json` and `mods/<mod>/neoforge/src/main/resources/META-INF/neoforge.mods.toml`.
2. Review the affected loader builds and root property wiring so compilation and artifact naming use that loader's pin. Preserve the pins and descriptors for any deferred loader. Limit code changes to what the target requires.
3. Bump `mod_version` in `mods/<mod>/gradle.properties` and add the matching `## [<mod_version>] - YYYY-MM-DD` entry to that mod's `CHANGELOG.md` in the same change. Under `### Changed`, state what players need to know. For example, “Updated for Minecraft 26.4 Snapshot 10 on Fabric.”
4. If the project's required Java version changed, update `.cursor/environment.json` and `.cursor/install.sh` in this same PR so the cloud environment installs the matching JDK.
5. Review `git status` and `git diff` and follow the [Git workflow](README.md#git-workflow) when committing or pushing. Keep repository and tooling changes in the root changelog. Use [Publish](04-publish.md) for publishing tools and platform catalog tags.

## Update the plan

Update the existing pins, ranges, and versions in `plan.md`. Point to the changelog entries and note any code changes. List the exact mod and loader pairs to test and any deferred variants. Use this scope in [Validate](03-validate.md).
