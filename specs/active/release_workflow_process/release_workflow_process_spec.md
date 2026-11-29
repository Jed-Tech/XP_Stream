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
- Define a structured handoff format for each phase, stored in the release's spec folder under `specs/active/`.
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

Left for spar-plan. Known constraints from `AGENTS.md`: no publish without explicit request, no changes to versioning or publishing config without approval, use the repo-configured Java toolchain.

## Success Criteria

Left for spar-plan.

## Decisions

Settled by Jeff. Treat these as fixed:

1. Optimize for Minecraft upgrades. Hotfixes skip assessment when the Minecraft target and loader pins are unchanged.
2. Preflight duplicate checks (Modrinth, by mod version and loader) and the stale CurseForge tag check are existing merged behavior from PR #1. Keep the CurseForge dashboard check for pending files after an ambiguous upload, and verify the file is absent before any retry.
3. Build locally. Launch one client at a time, wait for Jeff's smoke-test result, then launch the next. Routine XP checks: burst pickup, XP totals, Mending. Use `Docs/XPCollectionTest.md` when measured results are needed.
4. One annotated `monorepo-*` tag per published source commit. Mods shipping from the same commit share that tag. Tag each later commit as it ships. Create a GitHub Release only when Jeff explicitly requests one.
5. Explicit publish approval from Jeff, recorded as one line in the release handoff: who approved and what (mod, version, loader, platform, game tag, channel).
6. Defer the release-status helper. Use existing build commands and `just publish-check`.
7. Document the process in `Docs/release-and-upgrades-flow`. Historic `specs/completed` stays untouched.

## Open Questions

- Tag name format: the `monorepo-*` prefix is fixed, but the suffix is not. Existing tags are `monorepo-1.21.1-2026-04-19` and `monorepo-26.1.2-2026-05-3` (the second ends in a single digit, which may be a typo). Should new tags be `monorepo-<minecraft-target>-<YYYY-MM-DD>`, or include the mod versions? This sets the tag name in the release record, so planning needs it.
- Handoff location: should phase handoffs live only in `specs/active/<release>/` and move with the spec on retain, or also be summarized in the release record under `Docs/`?
- Hotfix assumption to confirm: this spec treats a change to `mod_version` and `CHANGELOG.md` alone as a hotfix when the Minecraft target and loader pins are unchanged. Confirm, or name what else must count as an upgrade.
