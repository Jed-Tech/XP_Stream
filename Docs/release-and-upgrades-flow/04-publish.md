# Publish to Modrinth and CurseForge

Checklist: [checklists/04-publish.md](checklists/04-publish.md)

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
2. Compare the publication's Minecraft tag with the build target. Preflight checks that the CurseForge tag matches the Minecraft pin and exists in the catalog. Modrinth uses an exact version. CurseForge can use a family-level snapshot tag, such as `minecraft-26-snapshots` / `26-4-snapshot` for 26.4 Snapshot 10 and 26.4 pre-release 1. Preflight confirms that the tag exists in the catalog. It does not show which tag the new file received, so check the author dashboard after upload.
3. Verify the project ID, mod version, single loader JAR, release channel, environments, and matching `## [<mod_version>]` changelog entry for each upload. Preflight checks Modrinth for the same mod version and loader. Check CurseForge for existing files, including pending files if a previous attempt ran.

### Upload and verify

Publishing requires explicit approval for the intended scope. Present the exact mod, version, loader, platform, game tag, and channel before publishing. Once Jeff approves, record one line in the publish handoff before any upload command runs:

`Approved by <name>: <mod> <version> <loader> <platform> <game tag> <channel>`

For a deferred loader, publish only the loaders in scope. A deferred loader stays on the platforms at its previously published version, even though the shared `mod_version` changed. Leave its preflight out of the run, and state this in the approval line's scope.

For a hotfix, the release build must be validated and the usual preflight must pass before this approval is requested. Publishing still requires approval.

1. Use `just publish <mod> <loader> <platform>`. The runner checks the entire selected group before invoking any upload task. Publish the selected mods to **Modrinth first**, then to **CurseForge**. Within each platform, publish XP Stream before Saturation Regen when both are in scope. With `all`, the runner uploads NeoForge then Fabric for that mod.
2. After each command or loader group, verify the files before starting the next. Check the filename, one JAR per mod and loader, version, platform game tag, loader, channel, environments, and changelog. Save the file or version URL or ID. If only the upload succeeded and public visibility cannot be checked, record that separately.

## Stop conditions

Diagnose a failed check, make one safe correction within scope, and rerun the check once. After an upload failure or timeout, inspect the platform or author dashboard first. For a CurseForge upload that times out or returns an unclear result, check the author dashboard for the file, including pending files, before any retry. Retry the exact missing mod, loader, and platform once only when you have confirmed the upload is absent. If a second attempt fails or you cannot determine whether a file exists, report the completed uploads, the pending target, and the evidence before proceeding.

## Handoff

Record tool updates made, the preflight results, and the verified mod, version, loader, Minecraft tag, and channel for each platform. Include links or file IDs and distinguish successful uploads from confirmed public listings. Pass this to [GitHub release and closeout](05-github-release-and-closeout.md).
