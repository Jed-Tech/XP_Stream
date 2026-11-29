# Checklist: 2. Apply

Full guide: [Apply a Minecraft upgrade](../02-apply-upgrade.md)

Hotfix path: no pin edits. Only `mod_version` and the matching `CHANGELOG.md` entry change (step 3 of the guide). Note the hotfix path in `plan.md`.

Gates:
- [ ] Pins changed only for the loaders in scope. Deferred loaders untouched
- [ ] Descriptors updated for each changed loader
- [ ] `mod_version` bumped (patch for compatibility-only)
- [ ] `## [<mod_version>] - YYYY-MM-DD` entry added with a `### Changed` note
- [ ] Follow the [Git workflow](../README.md#git-workflow) when committing and pushing changes

Commands:
- `git status` and `git diff` before commit
- `just doctor` (tool check, optional)

Update in `plan.md`:
- Final pins and declared ranges
- Mod versions and changelog sections
- Code changes, if any
- Mod and loader pairs to test, and deferred variants

Next: [3. Validate](03-validate.md)
