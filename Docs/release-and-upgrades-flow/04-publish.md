# Publish to Modrinth and CurseForge

## Inputs

- The validation handoff with exact loader JARs and test results.
- The intended mods, loaders, platforms, release channels, and Minecraft targets.
- The corresponding per-mod changelog entries and configured platform project IDs.

## Actions

### Review publishing tools

1. Check the pins in root `settings.gradle` against current Minotaur and CurseForge Publish releases, and review changes to both platforms' author APIs. Use the official sources in the [publishing tools reference](reference/publishing-tools.md).
2. Apply any needed or useful in-scope upgrade before preflight. Check that the updated Gradle tasks still select the expected JAR, project, changelog, Minecraft tag, loader, channel, and environments. Dry-run the affected Gradle upload tasks with `--dry-run` and inspect their effective publication settings. If an update changes an artifact, rebuild and return it to [Validate](03-validate.md).

### Run preflight

1. Run `just publish-check <mod> <loader> <platform>` for each planned target. Use `all` for the loader only when both editions of that mod are in scope on the selected platform. Preflight reads tokens and catalogs and prints the selected Gradle tasks.
2. Independently compare the publication's Minecraft tag with the build target. Modrinth uses an exact Minecraft version. CurseForge may use a family-level snapshot tag. A passing preflight confirms that the configured CurseForge tag exists, so check that it is for the intended family and release type. For example, the 26.4 Snapshot 10 Fabric beta used `minecraft-26-snapshots` / `26-4-snapshot`, while the old 26.3 tag still passed the catalog check.
3. Verify the project ID, mod version, single loader JAR, release channel, environments, and matching `## [<mod_version>]` changelog entry for each upload. Check the destination for an existing version or file, including pending files if a previous attempt ran. Preflight does not check for duplicates.

### Upload and verify

Publishing requires explicit approval for the intended scope. Present the exact mod, version, loader, platform, game tag, and channel before publishing.

1. Use `just publish <mod> <loader> <platform>`. Publish the selected mods to **Modrinth first**, then to **CurseForge**. Within each platform, publish XP Stream before Saturation Regen when both are in scope. With `all`, the runner uploads NeoForge then Fabric for that mod.
2. After each command or loader group, verify the files before starting the next. Check the filename, one JAR per mod and loader, version, platform game tag, loader, channel, environments, and changelog. Save the file or version URL or ID. If only the upload succeeded and public visibility cannot be checked, record that separately.

## Stop conditions

Diagnose a failed check, make one safe correction within scope, and rerun the check once. After an upload failure or timeout, inspect the platform or author dashboard first. Retry the exact missing mod, loader, and platform once only when you have confirmed the upload is absent. If a second attempt fails or you cannot determine whether a file exists, report the completed uploads, the pending target, and the evidence before proceeding.

## Handoff

Record tool updates made, the preflight results, and the verified mod, version, loader, Minecraft tag, and channel for each platform. Include links or file IDs and distinguish successful uploads from confirmed public listings. Pass this to [GitHub release and closeout](05-github-release-and-closeout.md).
