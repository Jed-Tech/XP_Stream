# release_workflow_process - Intent and Specifications

## Summary

Define a documented, repeatable release process for this Minecraft mod monorepo, added to `Docs/release-and-upgrades-flow`. It covers Minecraft upgrades first, with a shorter hotfix path. Publishing stays manual and local, and each step is gated on Jeff's explicit approval. Each phase should be cheap to resume: it starts from a short checklist and a structured handoff, not from re-reading full guides.

Success picture: Jeff can start a Minecraft upgrade or hotfix, hand each phase to an agent with a checklist and the prior handoff, and know exactly where his approval or smoke-test result is needed. Each published source commit ends with an annotated `monorepo-*` tag, and the publish record shows what shipped where.

Preflight hardening (duplicate Modrinth versions and stale CurseForge tags) is already merged in [PR #1](https://github.com/Jed-Tech/XP_Stream/pull/1). This spec builds on it and does not change it.

## Problem

The current flow in `Docs/release-and-upgrades-flow` (phases 1 to 5) describes the steps, but leaves several things to the operator:

- Each phase guide must be re-read in full, which costs tokens and time on every release.
- Phase handoffs are described in prose only, so the next phase has to re-derive context from chat history or memory.
- Recovery after an ambiguous CurseForge upload (timeout or unclear result) is not written as a concrete procedure. An agent could retry and upload a duplicate.
- Smoke-testing several clients at once makes it hard to attribute results to a specific build.
- Tagging at closeout is not defined. Released source commits have no consistent tag, and the existing tag list mixes `v*` and `monorepo-*` names.
- Approval records are not captured in a consistent place.

## Scope

In scope:

- Update `Docs/release-and-upgrades-flow/` (README, phase guides 01 to 05, and the reference pages) to describe the process in this spec.
- Add short per-phase checklists under `Docs/release-and-upgrades-flow/`. Each covers gates, commands, and handoff fields, and links back to the full guide section.
- Define a structured handoff format for each phase, stored only in the release's spec folder under `specs/active/<release>/`.
- Define the hotfix path: skip assessment when the Minecraft target and loader pins are unchanged.
- Document the existing preflight behavior the flow depends on: the Modrinth duplicate check by mod version and loader, and the CurseForge stale-tag check.
- Define recovery for an ambiguous CurseForge upload: check the author dashboard for the file, including pending files, and confirm it is absent before any retry.
- Define the local smoke-test loop: launch one client at a time, wait for Jeff's smoke-test result, then launch the next.
- Define routine XP smoke-test checks (burst pickup, XP totals, Mending), and when to use `Docs/XPCollectionTest.md` for measured results.
- Define closeout tagging: one annotated `monorepo-*` tag per published source commit, with mods shipping from the same commit sharing that tag. Tag each later commit as it ships. Check for collisions first.
- Define the approval record: one line in the handoff naming who approved and what they approved.

## Out of Scope

- Implementing any documented process, checklist, helper, or handoff tooling in this spec.
- Running a publish or any live upload, creating tags, or creating a GitHub Release.
- Building the release-status helper. It is deferred. Use the existing build commands and `just publish-check`.
- Changing versioning, publish config (`settings.gradle`, publish tasks, plugin pins), tokens, or mod code.
- Changing the preflight or runner scripts. They are already merged.
- Editing anything in `specs/completed/`. Completed specs are historic only.
- Automating smoke tests, gameplay verdicts, or CurseForge tag selection.
- CI or GitHub Actions publishing.
- Changing `AGENTS.md` or skill files.

## Constraints

- No publish, upload, tag push, or GitHub Release during implementation of this spec.
- No changes to versioning or publish config (`settings.gradle`, publish tasks, plugin pins, `gradle.properties` version fields).
- No changes to the preflight or runner scripts in `scripts/`.
- Keep the existing phase guide file names (`01-assess-upgrade.md` to `05-github-release-and-closeout.md`) so existing links keep working.
- Keep the flow documentation the only documentation location for the process. Release-specific state lives in `specs/active/<release>/`.
- Do not modify `specs/completed/`.
- Use the repo-configured Java toolchain for any build that this process describes.

## Success Criteria

1. `Docs/release-and-upgrades-flow/README.md` links to one checklist per phase (1 to 5) and to the hotfix path.
2. Each of the five phase guides links to its checklist, and each checklist lists its gates, commands, handoff fields, and the approval line where publishing is involved.
3. The hotfix path states the exact condition (only `mod_version` and the matching `CHANGELOG.md` entry change, and the Minecraft target and loader pins are unchanged) and says it still runs release-build validation and the usual publish preflight, and that publishing still needs explicit approval.
4. The smoke-test instructions say one client is launched at a time, and the next launch waits for Jeff's recorded result. Routine XP checks name burst pickup, XP totals, and Mending, and point to `Docs/XPCollectionTest.md` for measured results.
5. The publish guide states that a CurseForge upload that times out or returns an unclear result is checked on the author dashboard, including pending files, before any retry.
6. The closeout guide specifies the tag format `monorepo-<minecraft-target>-<YYYY-MM-DD>`, annotated tags, shared tags for mods from the same commit, the collision check, and that a GitHub Release is created only when Jeff explicitly requests one.
7. The handoff template exists and defines the fields and the one-line approval record. Handoffs are documented as living only in `specs/active/<release>/`.
8. `git diff --name-only` for the implementation shows changes only under `Docs/release-and-upgrades-flow/` and `specs/active/release_workflow_process/`. `specs/completed/` and `scripts/` are unchanged.
9. A relative-link check over `Docs/release-and-upgrades-flow/**/*.md` finds no broken links.

## Decisions

Settled by Jeff. Treat these as fixed:

1. Optimize for Minecraft upgrades. Hotfixes skip assessment when the Minecraft target and loader pins are unchanged.
2. Preflight duplicate checks (Modrinth, by mod version and loader) and the stale CurseForge tag check are existing merged behavior from PR #1. Keep the CurseForge dashboard check for pending files after an ambiguous upload, and verify the file is absent before any retry.
3. Build locally. Launch one client at a time, wait for Jeff's smoke-test result, then launch the next. Routine XP checks: burst pickup, XP totals, Mending. Use `Docs/XPCollectionTest.md` when measured results are needed.
4. One annotated `monorepo-*` tag per published source commit. Mods shipping from the same commit share that tag. Tag each later commit as it ships. Create a GitHub Release only when Jeff explicitly requests one.
5. Explicit publish approval from Jeff, recorded as one line in the release handoff: who approved and what (mod, version, loader, platform, game tag, channel).
6. Defer the release-status helper. Use existing build commands and `just publish-check`.
7. Document the process in `Docs/release-and-upgrades-flow`. Historic `specs/completed` stays untouched.
8. Tag format: `monorepo-<minecraft-target>-<YYYY-MM-DD>`.
9. Phase handoffs live only in `specs/active/<release>/`. They move with the spec on retain.
10. Hotfix: a release that only bumps `mod_version` and the matching `CHANGELOG.md` entry skips assessment when the Minecraft target and loader pins are unchanged. It still validates the release build and runs the usual publish preflight. Publishing still requires explicit approval.

## Open Questions

- Minecraft target in the tag when the pins differ. The current pins are Fabric `26.4-snapshot-10` and NeoForge `26.3`, so a commit that ships both loaders has two targets. Options: (a) Fabric pin only, (b) NeoForge pin only, (c) both, joined in the tag (for example `monorepo-26.4-snapshot-10+26.3-<date>`). Recommendation: (c), because a tag that names only one loader hides what shipped. This blocks the tag section of the closeout guide, so it is handled by plan Task 1.
- Date in the tag. The plan assumes `<YYYY-MM-DD>` is the publish date in America/Denver, not the source commit date. Confirm, or name the other date. Handled by plan Task 1.
