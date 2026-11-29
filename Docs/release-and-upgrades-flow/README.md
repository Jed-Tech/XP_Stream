# Release and upgrade flow

Use the guide for the phase you are handling. Start with assessment for a Minecraft upgrade. For a release that has already been built and tested, start with publishing. For a hotfix, see [Hotfix path](#hotfix-path).

Each phase has a short checklist for gates, commands, and handoff fields. Follow the checklist, and open the full guide only for the section it points to.

| Phase | Checklist | Guide | Handoff |
| --- | --- | --- | --- |
| 1. Assess | [checklists/01-assess.md](checklists/01-assess.md) | [Assess upgrade](01-assess-upgrade.md) | Target matrix, mod versions, and compatibility risks |
| 2. Apply | [checklists/02-apply.md](checklists/02-apply.md) | [Apply upgrade](02-apply-upgrade.md) | Updated targets, loader metadata, and per-mod changelogs |
| 3. Validate | [checklists/03-validate.md](checklists/03-validate.md) | [Validate](03-validate.md) | Build and smoke-test results and exact JARs |
| 4. Publish | [checklists/04-publish.md](checklists/04-publish.md) | [Publish](04-publish.md) | Tool review, preflight results, approval line, and verified platform uploads |
| 5. Close out | [checklists/05-closeout.md](checklists/05-closeout.md) | [GitHub release and closeout](05-github-release-and-closeout.md) | Release record, `monorepo-*` tag, and optional GitHub release |

## Handoffs

- Use the template in [reference/handoff-template.md](reference/handoff-template.md).
- Save each handoff only in `specs/active/<release>/handoff-<phase>.md`. Do not keep handoffs in `Docs/` or in chat history.
- Handoffs move to `specs/completed/` with the spec on retain.
- Publishing requires one approval line in the publish handoff, naming who approved and what they approved.

When assigning a phase, give the agent its checklist, its guide, the mod and loader scope, and the previous phase's handoff.

## Hotfix path

A hotfix is a release that changes only `mod_version` and the matching `## [<mod_version>]` entry in that mod's `CHANGELOG.md`, and leaves the Minecraft target and loader pins unchanged.

1. Skip phase 1 (assess).
2. Run phase 2 step 3 only: bump `mod_version` and add the changelog entry.
3. Run phase 3 validation on the release build, using the same local rules: one client at a time, and Jeff's recorded smoke-test result.
4. Run the usual preflight in phase 4, including the Modrinth duplicate and CurseForge stale-tag checks.
5. Request explicit approval, then publish with the approval line recorded.
6. Close out in phase 5, including the `monorepo-*` tag.

If a change also touches a pin, it is an upgrade. Start at phase 1.

## Tags

Each published source commit gets one annotated tag, `monorepo-<minecraft-target>-<YYYY-MM-DD>`. The full rule is in [05 closeout](05-github-release-and-closeout.md#tag-the-release-commit).

## Tooling

- The release-status helper is deferred. Use the existing build commands and `just publish-check` for now.
- Authenticated platform checks stay in `just publish-check`.

## Reference

- [Minecraft compatibility and loader reference](reference/minecraft-compatibility.md)
- [Publishing tools and task reference](reference/publishing-tools.md)
- [Phase handoff template](reference/handoff-template.md)
