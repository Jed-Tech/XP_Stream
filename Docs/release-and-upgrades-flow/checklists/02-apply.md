# Checklist: 2. Apply

Full guide: [Apply a Minecraft upgrade](../02-apply-upgrade.md)

Hotfix path: no pin edits. Only `mod_version` and the matching `CHANGELOG.md` entry change (step 3 of the guide). Assessment was skipped; still record the handoff with `Path: hotfix`.

Gates:
- [ ] Pins changed only for the loaders in scope. Deferred loaders untouched
- [ ] Descriptors updated for each changed loader
- [ ] `mod_version` bumped (patch for compatibility-only)
- [ ] `## [<mod_version>] - YYYY-MM-DD` entry added with a `### Changed` note
- [ ] Changes committed on a branch, PR opened for review

Commands:
- `git status` and `git diff` before commit
- `just doctor` (tool check, optional)

Handoff fields (`reference/handoff-template.md`):
- Final pins and declared ranges
- Mod versions and changelog sections
- Code changes, if any
- Mod and loader pairs to test, and deferred variants

Next: [3. Validate](03-validate.md)
