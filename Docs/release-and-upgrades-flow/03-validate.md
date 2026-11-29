# Validate builds and gameplay

## Checklist

- [ ] Build each mod and loader pair in scope locally with the configured Java toolchain.
- [ ] Check the release JAR and its compatibility metadata.
- [ ] Have the user smoke-test one client at a time and record results in `plan.md`.

## Build and test

1. From the repo root, build the exact pair listed in `plan.md`:

   ```text
   .\gradlew.bat ":mods:<mod>:<loader>:build"
   ```

2. Check the resulting loader JAR under `mods/<mod>/<loader>/build/libs/`. Verify its filename, version, loader descriptor, and declared Minecraft range against the target matrix. Use the loader's version ordering to test representative strings near the floor and at the next family boundary where applicable.
3. Launch the client with `just run-client <mod> <loader>` and check for mixin or loader failures. Ask the user to run the smoke test. Record their result before launching the next client. If the user is launching the client, give them the exact command.
   - **XP Stream:** Collect a cluster of XP orbs. Check burst pickup, XP totals, and Mending. Use the [XP collection test](../XPCollectionTest.md) when measured results are needed.
   - **Saturation Regen:** Get hungry, eat, and confirm healing still occurs. Record this check separately from the XP Stream checks.
4. Test additional risks from the assessment. Where available, repeat the smoke tests on representative builds across the declared range, including a late release candidate or stable release when testing a new family. Record which versions were only checked against the metadata and which were actually run.

## Update the plan

In `plan.md`, list each variant with its exact JAR path, mod version, tested Minecraft and loader versions, and build and smoke-test results. Flag deferred variants and any variant with a failed or missing required check. Use the verified variants in [Publish](04-publish.md).
