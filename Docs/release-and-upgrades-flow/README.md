# Release and upgrade flow

Read only the guide for your assigned phase and the relevant part of the release plan. Open linked references as needed. Start at assessment for a Minecraft upgrade, apply for a hotfix, or publish for a build with completed validation.

1. [Assess a Minecraft upgrade](01-assess-upgrade.md)
2. [Apply a Minecraft upgrade or hotfix](02-apply-upgrade.md)
3. [Validate builds and gameplay](03-validate.md)
4. [Publish to Modrinth and CurseForge](04-publish.md)
5. [Close out the release](05-github-release-and-closeout.md)

## Git workflow

Work on `main` and push commits to `origin/main` by default. If the user specifies another branch, work on that branch and push to its matching remote branch.

## Release plan

Keep progress and results in `specs/active/<release>/plan.md`. Record scope, pins, and versions once, then update the relevant tasks with decisions and results. Run `spar-retain` in [closeout](05-github-release-and-closeout.md#retain-the-release-record) before proposing the release commit and push.

When blocked, record the affected target and evidence in the plan. Explain the issue and options to the user. Continue independent work.

## Hotfix path

A hotfix changes only a mod's `mod_version` and the matching changelog entry, with the Minecraft target and loader pins unchanged. Start at [Apply](02-apply-upgrade.md), then follow validation, publishing, and closeout as applicable.
