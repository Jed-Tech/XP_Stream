# Implementation Plan - release_workflow_process

<!-- Plan/act use specs/active/release_workflow_process/plan.md. After Retain: specs/completed/release_workflow_process/plan.md. -->
<!-- This plan should align with release_workflow_process_spec.md in the same folder. -->

## Summary

Document the release process in `Docs/release-and-upgrades-flow`. Cover direct work on `main`, phase checklists, plan-based release records, the hotfix path, smoke tests, CurseForge upload recovery, and closeout tags.

## Approach

Documentation-only, in dependency order:

1. Define the tag target for mixed pins and the publish date used in the tag.
2. Use the release plan for phase progress, results, and approval.
3. Keep the five checklists linked to the phase guides.
4. Edit the five phase guides to add the checklist link and the process rules that belong in each guide.
5. Use the README to index the checklists and explain the Git workflow, hotfix path, and release plan.
6. Validate scope, links, and required phrases, then do a desk walkthrough of a hotfix (no publish).

Checklists summarize checks, commands, and plan updates. Each checklist links to its phase guide for details.

## Execution Constraints

- Documentation only. Do not edit `scripts/`, `specs/completed/`, `gradle.properties`, `settings.gradle`, or any `mods/` file.
- Keep existing phase guide file names (`01-assess-upgrade.md` to `05-github-release-and-closeout.md`).
- Each checklist is 25 lines or fewer.
- Use only existing commands: `just doctor`, `just build`, `just build-all`, `just run-client`, `just publish-check`, `just publish`, `just github-release-dry-run`, `just github-release`. Do not add new `just` recipes.
- Do not run `just publish`, `just github-release`, or any tag push during implementation.
- Work on `main` and push to `origin/main` by default. If the user specifies a different branch, work there and push to its matching remote branch.
- Use PowerShell-compatible commands for any verification step.

## Tasks

- [x] **Task 1: Define tag naming.** Join both pins when they differ and use the publish date in America/Denver.
- [x] **Task 2: Define the release plan.** Use `specs/active/<release>/plan.md` for decisions, results, unverified targets, and publishing approval.
- [x] **Task 3: Create phase checklists.** Create `Docs/release-and-upgrades-flow/checklists/` with `01-assess.md` to `05-closeout.md`. Each lists gates, commands, what to record in the plan, and a link to its guide section. Each is 25 lines or fewer. Include the hotfix skip note in `01-assess.md`, and the approval line in `04-publish.md`.
- [x] **Task 4: Update the phase guides.** Add a checklist link to each of `01-assess-upgrade.md` to `05-github-release-and-closeout.md`. Then add the rules that belong in each guide:
  - `01`: hotfix skip condition (from Decision 10).
  - `02`: a hotfix updates `mod_version` and the matching changelog entry.
  - `03`: one client at a time, record the user's result before the next launch; XP checks (burst pickup, XP totals, Mending) and the `Docs/XPCollectionTest.md` pointer.
  - `04`: CurseForge ambiguous-upload rule (check the dashboard including pending files, then retry only if absent); approval line required before uploads.
  - `05`: tag format from Task 1; one annotated tag per source commit; shared tag for same-commit mods; collision check; GitHub Release only on explicit request.
- [x] **Task 5: Update the README.** Index the checklists and explain the Git workflow, hotfix path, and release plan location.
- [x] **Task 6: Validate.** Check relative links, checklist lengths, plan updates across all five phases, the publishing approval line, and consistent Git instructions. Walk through the hotfix path from apply through closeout.
- [ ] **Task 7: Commit and report.** Use the [Git workflow](../../../Docs/release-and-upgrades-flow/README.md#git-workflow) for the commit and push.

## Validation Strategy

- **Scope check:** Review `git status --short` and `git diff --name-only HEAD` for changes to the release guides and active workflow spec. Preserve `specs/completed/` and `scripts/`.
- **Whitespace check:** `git diff --check` reports no errors.
- **Link check:** A temporary PowerShell script, kept outside the repo, resolves every relative Markdown link in `Docs/release-and-upgrades-flow/**/*.md` and reports any missing target. It must report zero broken links.
- **Required-phrase check:** Searching the flow docs must find `monorepo-<minecraft-target>-<YYYY-MM-DD>`, `one client at a time`, `pending files`, `Approved by`, `Mending`, `XPCollectionTest.md`, and `specs/active/<release>/`. Each must appear in the file the spec's Success Criteria assigns it to.
- **Checklist length:** Each file in `checklists/` is 25 lines or fewer (`(Get-Content <file>).Count`).
- **Desk walkthrough:** The user or agent walks a hotfix through the README and checklists on paper, with no commands run against Minecraft or the platforms. Any step that needs a publish command is marked as requiring approval.
- No Gradle build is needed, because no code or build files change.

## Risks / Follow-ups

- **Hotfix scope:** Use assessment whenever a Minecraft or loader pin changes.
- **Guide consistency:** Check checklist links and wording when changing a phase guide. Keep the publish guide aligned with preflight behavior.
- **Retain:** The plan moves to `specs/completed/` with the spec and keeps the verified tag and publication links.
