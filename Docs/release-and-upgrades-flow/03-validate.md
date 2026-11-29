# Validate builds and gameplay

Checklist: [checklists/03-validate.md](checklists/03-validate.md)

## Inputs

- Updated pins, mod versions, declared ranges, and the mod and loader pairs to test.
- Known compatibility risks and any changed gameplay hooks.

## Actions

1. Build each affected variant from the repo root with the configured Java toolchain. Run targeted tasks when a loader was deferred. Replace the placeholders with the selected mod and loader.

   ```powershell
   .\gradlew.bat ":mods:<mod>:<loader>:build"
   just run-client <mod> <loader>
   ```

   Use `just build <mod>` when checking both loaders for one mod, or `just build-all` for workspace-wide validation.

   Launch clients one at a time. Launch the next client only after Jeff reports the result for the previous one, and record that result in the handoff before continuing. If Jeff is running the client himself, give him the exact command and wait for his result.
2. Check the resulting loader JAR under `mods/<mod>/<loader>/build/libs/`. Verify its filename, version, loader descriptor, and declared Minecraft range against the target matrix. Use the loader's version ordering to test representative strings near the floor and at the next family boundary where applicable.
3. Launch each affected client on the intended target and confirm that the mod loads without mixin or loader failures. Run the mod's smoke test:
   - **XP Stream:** Collect a cluster of XP orbs. Check burst pickup, XP totals, and Mending. Use the [XP collection test](../XPCollectionTest.md) when measured results are needed.
   - **Saturation Regen:** Take damage and verify that positive saturation triggers healing below full hunger and above the configured threshold. Check that the natural regeneration gamerule is respected.
4. Test additional risks from the assessment. Where available, repeat the smoke tests on representative builds across the declared range, including a late release candidate or stable release when testing a new family. Record which versions were only checked against the metadata and which were actually run.

## Stop conditions

If a build, metadata check, or smoke test fails, diagnose it, make one safe correction within scope, and rerun the failed check. If it still fails or a required check lacks evidence, report that variant as unverified.

## Handoff

List each validated variant with its exact JAR path, mod version, tested Minecraft and loader versions, and build and smoke-test results. Flag omitted or unverified targets. Pass the validated variants to [Publish](04-publish.md).
