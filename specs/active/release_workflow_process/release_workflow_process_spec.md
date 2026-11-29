# release_workflow_process - Intent and Specifications

## Summary

Define a documented, repeatable release process for this Minecraft mod monorepo, added to `Docs/release-and-upgrades-flow`. It covers Minecraft upgrades first, with a shorter path for hotfixes. The process keeps publishing manual and local, gates each step on Jeff's explicit approval, and makes each phase cheap to resume by reusing short checklists and structured handoffs instead of re-reading full guides.

Success picture: Jeff can start a Minecraft upgrade or hotfix, hand each phase to an agent with a checklist and the prior handoff, and know exactly which step needs his approval or smoke-test result. Each release ends with a verified publish record and a git tag on the exact release commit.

## Problem

The current flow in `Docs/release-and-upgrades-flow` (phases 1 to 5) describes the steps, but it leaves several things to the operator:

- Each phase guide must be re-read in full, which costs tokens and time on every release.
- Phase handoffs are described in prose only, so the next phase has to re-derive the context from chat history or memory.
- Preflight does not check for duplicate Modrinth versions, and does not catch a CurseForge tag that is valid but for the wrong game family. The 26.4 Snapshot 10 release showed that a wrong tag can pass. A duplicate-version check was recommended but not built into the committed preflight.
- Recovery after a CurseForge timeout or unclear result is not written as a concrete procedure. There is a risk of uploading a duplicate file if an agent retries without checking first.
- Smoke-testing multiple clients at once makes it hard to attribute results to a specific build.
- Tag handling at closeout is not defined. Tags are shared across mods, so a version collision is possible.
- Approval records are not captured in a consistent place.

## Scope

In scope:

- Update the documents in `Docs/release-and-upgrades-flow/` (README and phase guides 01 to 05, plus the reference pages) so they describe the process settled below.
- Add short per-phase checklists under `Docs/release-and-upgrades-flow/` that cover gates, commands, and handoff fields. Each checklist links back to the full guide section.
- Define a structured handoff format for each phase, to be stored in the release's spec folder under `specs/active/`.
- Define the hotfix path: skip assessment when the Minecraft target and loader pins are unchanged.
- Define the working-tree preflight behavior the docs depend on: the Modrinth duplicate check by mod version and loader, and the CurseForge stale-tag check. Document these as they exist in the working tree. Do not change the preflight code as part of this spec.
- Define recovery for CurseForge uploads that time out or return an unclear result. Verify the file is absent on the author dashboard before any retry.
- Define the local smoke-test loop: launch one client at a time, ask Jeff to smoke-test it, and record the result before launching the next.
- Define routine XP smoke-test checks (burst pickup, XP totals, Mending), and when to use `Docs/XPCollectionTest.md` for measured results.
- Define closeout: tag the exact release commit, check for tag collisions with existing tags, and create a GitHub Release only when Jeff explicitly requests one.
- Define approval recording: Jeff's explicit approval of the intended publish scope, recorded as one line in the release handoff with who approved and what they approved.
- Allow an optional release-status helper under `scripts/` only if it stays credential-free. Authenticated platform checks stay with `just publish-check`.

## Out of Scope

- Implementing any of the documented process, the checklists, the helper, or the handoff tooling. This spec only defines what to build.
- Running a publish, creating a GitHub Release, or creating tags.
- Changing versioning, publishing config (`settings.gradle`, publish tasks, plugin pins), tokens, or any mod code.
- Changing the uncommitted working-tree edits in `scripts/publish-preflight.ps1`, `scripts/publish-run.ps1`, and `Docs/release-and-upgrades-flow/04-publish.md`. They are present in the main checkout but are not part of this spec's branch.
- Editing anything in `specs/completed/`. Completed specs are historic only.
- Automating smoke tests, gameplay verdicts, or CurseForge tag selection.
- CI or GitHub Actions publishing.
- Changing the AGENTS.md or skill files.

## Constraints

Left for spar-plan. Known constraints from `AGENTS.md`: no publish without explicit request, no changes to versioning or publishing config without approval, use the repo-configured Java toolchain.

## Success Criteria

Left for spar-plan.

## Decisions

Settled by Jeff during specification. Treat these as fixed:

1. Optimize for Minecraft upgrades. Hotfixes skip assessment when the Minecraft target and loader pins are unchanged.
2. Keep working-tree preflight checks for Modrinth duplicates by mod version and loader, and for stale CurseForge tags. If a CurseForge upload times out or its result is unclear, verify the file is absent from the author dashboard before retrying.
3. Build locally. The agent launches one client at a time, asks Jeff to smoke-test it, and records the result before launching the next.
4. Tag the exact release commit at every closeout and check for collisions with existing tags. Create a GitHub Release only when Jeff explicitly requests one.
5. Get Jeff's explicit approval for the intended publish scope. Record who approved and what they approved in one line in the release handoff.
6. If a release-status helper is built, keep it credential-free under `scripts/`. Use `just publish-check` for authenticated platform checks.
7. Routine XP smoke tests check burst pickup, XP totals, and Mending. Use `Docs/XPCollectionTest.md` when measured results are needed.

## Open Questions

- Tag naming: the existing `v<mod_version>` convention is shared across mods, so two mods with the same version would collide. Keep that convention and add a collision check, or change to a per-mod tag such as `<mod>-v<mod_version>`? This changes the tag names already used and needs Jeff's decision.
- Working-tree preflight: the duplicate-check and CurseForge tag-check edits are uncommitted in the main checkout. Should they be committed before this process is written, or documented as pending? The docs will reference their behavior either way.
- Hotfix definition: does a hotfix that bumps only `mod_version` and changelog still count as a hotfix when the Minecraft target and loader pins are unchanged? This spec assumes yes.
- Handoff location: should phase handoffs live as files in `specs/active/<release>/` only, or also be summarized in the release record under `Docs/`?
- Is the release-status helper in scope for this change, or a follow-up? Decision 6 allows it but does not require it.
