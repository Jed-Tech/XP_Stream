# release_workflow_process - Intent and Specifications

## Summary

Define the release process in `Docs/release-and-upgrades-flow` for Minecraft upgrades and hotfixes. Publishing runs locally and requires the user's explicit approval. For each assignment, the agent reads the relevant phase guide and release plan.

The user can assign each phase with one guide and the plan. The plan shows when a smoke-test result or publishing approval is needed and records what shipped and its annotated `monorepo-*` tag.

## Problem

An agent needs one place to find the release scope, decisions, test results, approval, and publication evidence so it can resume work at any phase.

## Scope

In scope:

- Update `Docs/release-and-upgrades-flow/` (README, phase guides 01 to 05, and the reference pages) to describe the process in this spec.
- Document `main` as the default working and push branch. Use a different branch when the user specifies one.
- Provide one guide per phase with a short checklist at the top and commands and details below it. The README directs agents to the guide for their assignment.
- Use one rule for blocked work and provide commands scoped to the release's selected build and publish targets.
- Keep release progress and results in `specs/active/<release>/plan.md`. Record shared details once and update the tasks or sections that change.
- Define the hotfix path: skip assessment when the Minecraft target and loader pins are unchanged.
- Document the existing preflight behavior the flow depends on: the Modrinth duplicate check by mod version and loader, and the CurseForge stale-tag check.
- Define recovery for an ambiguous CurseForge upload: check the author dashboard for the file, including pending files, and confirm it is absent before any retry.
- Define the local smoke-test loop: launch one client at a time, wait for the user's smoke-test result, then launch the next.
- Define routine XP smoke-test checks (burst pickup, XP totals, Mending), and when to use `Docs/XPCollectionTest.md` for measured results.
- Define closeout tagging: one annotated `monorepo-*` tag per published source commit, with mods shipping from the same commit sharing that tag. Tag each later commit as it ships. Check for collisions first.
- Define the approval record: one line in the plan naming who approved and what they approved.

## Out of Scope

- Adding tooling to generate release records.
- Running a publish or any live upload, creating tags, or creating a GitHub Release.
- Building a release-status helper.
- Changing versioning, publish config (`settings.gradle`, publish tasks, plugin pins), tokens, or mod code.
- Changing the preflight or runner scripts.
- Editing anything in `specs/completed/`. Completed specs are historic only.
- Automating smoke tests, gameplay verdicts, or CurseForge tag selection.
- CI or GitHub Actions publishing.
- Changing `AGENTS.md` or skill files.

## Constraints

- No publish, upload, tag push, or GitHub Release during implementation of this spec.
- No changes to versioning or publish config (`settings.gradle`, publish tasks, plugin pins, `gradle.properties` version fields).
- No changes to the preflight or runner scripts in `scripts/`.
- Keep the existing phase guide file names (`01-assess-upgrade.md` to `05-github-release-and-closeout.md`) so existing links keep working.
- Keep the flow documentation the only documentation location for the process. Release-specific progress and results live in `specs/active/<release>/plan.md`.
- Do not modify `specs/completed/`.
- Use the repo-configured Java toolchain for any build that this process describes.

## Success Criteria

1. `Docs/release-and-upgrades-flow/README.md` indexes five guides and directs agents to read only the guide for their assigned phase.
2. Each guide starts with a short checklist and includes the relevant commands and plan updates. The validation and publish commands select explicit targets.
3. The hotfix path states the exact condition (only `mod_version` and the matching `CHANGELOG.md` entry change, and the Minecraft target and loader pins are unchanged) and says it still runs release-build validation and the usual publish preflight, and that publishing still needs explicit approval.
4. The smoke-test instructions say one client is launched at a time, and the next launch waits for the user's recorded result. Routine XP checks name burst pickup, XP totals, and Mending, and point to `Docs/XPCollectionTest.md` for measured results.
5. The publish guide states that a CurseForge upload that times out or returns an unclear result is checked on the author dashboard, including pending files, before any retry.
6. The closeout guide specifies the tag format `monorepo-<minecraft-target>-<YYYY-MM-DD>`, annotated tags, shared tags for mods from the same commit, the collision check, and that a GitHub Release is created only when the user explicitly requests one.
7. All phases use `specs/active/<release>/plan.md` for progress and results, including one explicit publish approval line.
8. `git diff --name-only` for the implementation shows changes only under `Docs/release-and-upgrades-flow/` and `specs/active/release_workflow_process/`. `specs/completed/` and `scripts/` are unchanged.
9. A relative-link check over `Docs/release-and-upgrades-flow/**/*.md` finds no broken links.
10. The README defines the default branch and the apply guide links to that rule.

## Decisions

Settled by the user. Treat these as fixed:

1. Optimize for Minecraft upgrades. Hotfixes skip assessment when the Minecraft target and loader pins are unchanged.
2. Preflight checks Modrinth for duplicates by mod version and loader, and CurseForge for stale tags. After an ambiguous CurseForge upload, check the author dashboard for pending files and verify the file is absent before retrying.
3. Build locally. Launch one client at a time, wait for the user's smoke-test result, then launch the next. Routine XP checks: burst pickup, XP totals, Mending. Use `Docs/XPCollectionTest.md` when measured results are needed.
4. One annotated `monorepo-*` tag per published source commit. Mods shipping from the same commit share that tag. Tag each later commit as it ships. Create a GitHub Release only when the user explicitly requests one.
5. Explicit publish approval from the user, recorded as one line in the release plan: who approved and what (mod, version, loader, platform, game tag, channel).
6. Use the repository's build commands and `just publish-check`.
7. Document the process in `Docs/release-and-upgrades-flow`. Preserve release records under `specs/completed/`.
8. Tag format: `monorepo-<minecraft-target>-<YYYY-MM-DD>`.
9. Keep phase progress and results in `specs/active/<release>/plan.md`. After verifying publish results, run `spar-retain` to archive it with the spec before proposing the release commit and push.
10. Hotfix: a release that only bumps `mod_version` and the matching `CHANGELOG.md` entry skips assessment when the Minecraft target and loader pins are unchanged. It still validates the release build and runs the usual publish preflight. Publishing still requires explicit approval.
11. When the Fabric and NeoForge Minecraft pins differ, the `<minecraft-target>` in the tag uses both, joined, for example `monorepo-26.4-snapshot-10+26.3-<YYYY-MM-DD>`. When the pins match, use the single target.
12. The `<YYYY-MM-DD>` in the tag is the publish date in America/Denver.
13. Work on `main` and push commits to `origin/main` by default. When the user specifies a different branch, work there and push to its matching remote branch.

## Open Questions

None.
