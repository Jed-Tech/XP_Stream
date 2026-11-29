# Implementation Plan - release_workflow_process

<!-- Plan/act use specs/active/release_workflow_process/plan.md. After Retain: specs/completed/release_workflow_process/plan.md. -->
<!-- This plan should align with release_workflow_process_spec.md in the same folder. -->

## Summary

Document the release process in `Docs/release-and-upgrades-flow`, with one guide per phase and `plan.md` as the release record.

## Approach

Documentation-only, in dependency order:

1. Define the tag target for mixed pins and the publish date used in the tag.
2. Use the release plan for phase progress, results, and approval.
3. Put a short checklist at the top of each phase guide.
4. Keep phase details, scoped commands, and plan updates in the relevant guide.
5. Use the README to index the guides and explain the Git workflow, hotfix path, and release plan.
6. Validate scope, links, and required phrases, then do a desk walkthrough of a hotfix (no publish).

Read the assigned guide and the relevant part of the release plan.

## Execution Constraints

- Documentation only. Do not edit `scripts/`, `specs/completed/`, `gradle.properties`, `settings.gradle`, or any `mods/` file.
- Keep existing phase guide file names (`01-assess-upgrade.md` to `05-github-release-and-closeout.md`).
- Use only existing commands: `just doctor`, `just build`, `just build-all`, `just run-client`, `just publish-check`, `just publish`, `just github-release-dry-run`, `just github-release`. Do not add new `just` recipes.
- Do not run `just publish`, `just github-release`, or any tag push during implementation.
- Work on `main` and push to `origin/main` by default. If the user specifies a different branch, work there and push to its matching remote branch.
- Use PowerShell-compatible commands for any verification step.

## Tasks

- [x] **Task 1: Define tag naming.** Join both pins when they differ and use the publish date in America/Denver.
- [x] **Task 2: Define the release plan.** Use `specs/active/<release>/plan.md` for decisions, results, unverified targets, and publishing approval.
- [x] **Task 3: Put checklists in the phase guides.** Start each of the five guides with its checklist.
- [x] **Task 4: Maintain phase instructions.** Keep the details in the relevant guide:
  - `01`: hotfix skip condition (from Decision 10).
  - `02`: a hotfix updates `mod_version` and the matching changelog entry.
  - `03`: build each selected mod and loader pair locally. Test one client at a time and record the user's result before the next launch. Include the routine XP checks and the measured test reference.
  - `04`: upload approved targets with explicit platform commands. Keep publishing approval and the CurseForge dashboard check for ambiguous uploads.
  - `05`: retain before proposing the release commit and push. Use one annotated tag per source commit, check for collisions, and create a GitHub Release only on explicit request.
- [x] **Task 5: Update the README.** Index the phase guides and explain the Git workflow, hotfix path, and release plan location.
- [x] **Task 6: Validate.** Checked 20 relative links and anchors and verified the five guides, scoped commands, approval, and hotfix path. Dry-ran the client and publish recipes and checked whitespace with `git diff --check`.
- [ ] **Task 7: Commit and report.** Use the [Git workflow](../../../Docs/release-and-upgrades-flow/README.md#git-workflow) for the commit and push.

## Validation Strategy

- **Scope check:** Review `git status --short` and `git diff --name-only HEAD` for changes to the release guides and active workflow spec. Preserve `specs/completed/` and `scripts/`.
- **Whitespace check:** `git diff --check` reports no errors.
- **Link check:** A temporary PowerShell script, kept outside the repo, resolves every relative Markdown link in `Docs/release-and-upgrades-flow/**/*.md` and reports any missing target. It must report zero broken links.
- **Required-phrase check:** Searching the flow docs must find `monorepo-<minecraft-target>-<YYYY-MM-DD>`, `one client at a time`, `pending files`, `Approved by`, `Mending`, `XPCollectionTest.md`, and `specs/active/<release>/`. Each must appear in the file the spec's Success Criteria assigns it to.
- **Desk walkthrough:** Walk a hotfix through the README and phase guides. Confirm that it builds the selected variant, requires publishing approval, and records closeout in `plan.md`.
- No Gradle build is needed, because no code or build files change.

## Risks / Follow-ups

- **Hotfix scope:** Use assessment whenever a Minecraft or loader pin changes.
- **Guide consistency:** Keep the publish guide aligned with preflight behavior.
- **Retain:** Move the verified publication record to `specs/completed/` with the spec before proposing the release commit and push. Record any pending commit and tag details during Git closeout.
