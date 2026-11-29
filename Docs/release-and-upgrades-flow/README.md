# Release and upgrade flow

Use the guide for the phase you are handling. Start with assessment for a Minecraft upgrade. For a release that has already been built and tested, start with publishing. For a hotfix, see [Hotfix path](#hotfix-path).

Each phase has a short checklist for gates, commands, and what to record. Follow the checklist, and open the full guide only for the section it points to.

| Phase | Checklist | Guide | Update in `plan.md` |
| --- | --- | --- | --- |
| 1. Assess | [checklists/01-assess.md](checklists/01-assess.md) | [Assess upgrade](01-assess-upgrade.md) | Target matrix, mod versions, and compatibility risks |
| 2. Apply | [checklists/02-apply.md](checklists/02-apply.md) | [Apply upgrade](02-apply-upgrade.md) | Updated targets, loader metadata, and per-mod changelogs |
| 3. Validate | [checklists/03-validate.md](checklists/03-validate.md) | [Validate](03-validate.md) | Build and smoke-test results and exact JARs |
| 4. Publish | [checklists/04-publish.md](checklists/04-publish.md) | [Publish](04-publish.md) | Tool review, preflight results, approval line, and verified platform uploads |
| 5. Close out | [checklists/05-closeout.md](checklists/05-closeout.md) | [GitHub release and closeout](05-github-release-and-closeout.md) | Release record, `monorepo-*` tag, and optional GitHub release |

## Git workflow

Work on `main` and push commits to `origin/main` by default. If the user specifies another branch, work on that branch and push to its matching remote branch.

## Release plan

Keep progress and results in `specs/active/<release>/plan.md`. Update the relevant task or section as each phase progresses. Record shared facts such as scope, pins, and mod versions once, then note changes, results, and unresolved items where they belong. Record explicit publishing approval in the plan before uploading.

When assigning a phase, give the agent its checklist, its guide, and the release plan. On retain, archive the plan with the spec under `specs/completed/`.

## Hotfix path

A hotfix is a release that changes only `mod_version` and the matching `## [<mod_version>]` entry in that mod's `CHANGELOG.md`, and leaves the Minecraft target and loader pins unchanged.

1. Skip phase 1 (assess).
2. Run phase 2 step 3 only: bump `mod_version` and add the changelog entry.
3. Run phase 3 validation on the release build, using the same local rules: one client at a time, and the user's recorded smoke-test result.
4. Run the usual preflight in phase 4, including the Modrinth duplicate and CurseForge stale-tag checks.
5. Request explicit approval, then publish with the approval line recorded.
6. Close out in phase 5, including the `monorepo-*` tag.

If a change also touches a pin, it is an upgrade. Start at phase 1.

## Tags

Each published source commit gets one annotated tag, `monorepo-<minecraft-target>-<YYYY-MM-DD>`. The full rule is in [05 closeout](05-github-release-and-closeout.md#tag-the-release-commit).

## Tooling

Use the repository's build commands for local validation and `just publish-check` for authenticated platform checks.

## Reference

- [Minecraft compatibility and loader reference](reference/minecraft-compatibility.md)
- [Publishing tools and task reference](reference/publishing-tools.md)
