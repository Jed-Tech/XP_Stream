# Implementation Plan - release_workflow_process

<!-- Plan/act use specs/active/release_workflow_process/plan.md. After Retain: specs/completed/release_workflow_process/plan.md. -->
<!-- This plan should align with release_workflow_process_spec.md in the same folder. -->

## Summary

Document the release process in `Docs/release-and-upgrades-flow` as a documentation-only change. Add per-phase checklists, a handoff template, a hotfix path, the smoke-test loop, the CurseForge ambiguous-upload recovery, and the closeout tagging rule. No scripts, versions, publish config, tags, or uploads change.

Status: planned, not started. Task 1 must be resolved before the closeout tag text in Task 4 is written.

## Approach

Documentation-only, in dependency order:

1. Settle the two open questions (tag target for mixed pins, tag date).
2. Write the handoff template, since every checklist references its fields.
3. Write the five checklists, which reference the template and the existing guides.
4. Edit the five phase guides to add the checklist link and the process rules that belong in each guide.
5. Update the README to index the checklists, add the hotfix path, and state the handoff location rule.
6. Validate scope, links, and required phrases, then do a desk walkthrough of a hotfix (no publish).

Checklists hold gates, commands, and handoff fields only. Full rules stay in the phase guides, so the two do not drift. Each checklist links to the guide section it summarizes.

## Execution Constraints

- Documentation only. Do not edit `scripts/`, `specs/completed/`, `gradle.properties`, `settings.gradle`, or any `mods/` file.
- Keep existing phase guide file names (`01-assess-upgrade.md` to `05-github-release-and-closeout.md`).
- Each checklist is 25 lines or fewer.
- Use only existing commands: `just doctor`, `just build`, `just build-all`, `just run-client`, `just publish-check`, `just publish`, `just github-release-dry-run`, `just github-release`. Do not add new `just` recipes.
- Do not run `just publish`, `just github-release`, or any tag push during implementation.
- Commit on `cursor/release-workflow-spec-9e65`. Do not push or open a PR without asking.
- Use PowerShell-compatible commands for any verification step.

## Tasks

- [x] **Task 1: Resolve the open questions with Jeff.** Resolved: both pins joined when they differ (Decision 11); publish date in America/Denver (Decision 12). Confirm the tag target for mixed pins (option a, b, or c from the spec, with c recommended) and confirm the tag date is the publish date in America/Denver. Record the answer in the spec's Decisions as items 11 and 12, and remove the two entries from Open Questions. Gate for Task 4 closeout text.
- [ ] **Task 2: Add the handoff template.** Create `Docs/release-and-upgrades-flow/reference/handoff-template.md`. Fields: release id, mods, loaders, mod versions, Minecraft targets and pins, phase, inputs read, results, unverified targets, next phase, and the one-line approval record (`Approved by <name>: <mod> <version> <loader> <platform> <game tag> <channel>`). Note that the filled handoff lives at `specs/active/<release>/handoff-<phase>.md`.
- [ ] **Task 3: Create phase checklists.** Create `Docs/release-and-upgrades-flow/checklists/` with `01-assess.md` to `05-closeout.md`. Each lists gates, commands, handoff fields, and a link to its guide section. Each is 25 lines or fewer. Include the hotfix skip note in `01-assess.md`, and the approval line in `04-publish.md`.
- [ ] **Task 4: Update the phase guides.** Add a checklist link to each of `01-assess-upgrade.md` to `05-github-release-and-closeout.md`. Then add the rules that belong in each guide:
  - `01`: hotfix skip condition (from Decision 10).
  - `02`: hotfix path reuses this phase only when pins change.
  - `03`: one client at a time, record Jeff's result before the next launch; XP checks (burst pickup, XP totals, Mending) and the `Docs/XPCollectionTest.md` pointer.
  - `04`: CurseForge ambiguous-upload rule (check the dashboard including pending files, then retry only if absent); approval line required before uploads.
  - `05`: tag format from Task 1; one annotated tag per source commit; shared tag for same-commit mods; collision check; GitHub Release only on explicit request.
- [ ] **Task 5: Update the README.** In `Docs/release-and-upgrades-flow/README.md`, add a checklist column or list, a "Hotfix path" section, the handoff location rule (`specs/active/<release>/` only), and a note that the release-status helper is deferred.
- [ ] **Task 6: Validate.** Run the checks in Validation Strategy and fix any failures inside this scope.
- [ ] **Task 7: Commit and report.** Commit the documentation changes on `cursor/release-workflow-spec-9e65`, then ask Jeff for review before any push or PR.

## Validation Strategy

- **Scope check:** `git diff --name-only main...HEAD` (after the work is committed) lists only files under `Docs/release-and-upgrades-flow/` and `specs/active/release_workflow_process/`. `git diff --name-only main...HEAD -- specs/completed scripts` is empty.
- **Whitespace check:** `git diff --check` reports no errors.
- **Link check:** A temporary PowerShell script, kept outside the repo, resolves every relative Markdown link in `Docs/release-and-upgrades-flow/**/*.md` and reports any missing target. It must report zero broken links.
- **Required-phrase check:** Searching the flow docs must find `monorepo-<minecraft-target>-<YYYY-MM-DD>`, `one client at a time`, `pending files`, `Approved by`, `Mending`, `XPCollectionTest.md`, and `specs/active/<release>/`. Each must appear in the file the spec's Success Criteria assigns it to.
- **Checklist length:** Each file in `checklists/` is 25 lines or fewer (`(Get-Content <file>).Count`).
- **Desk walkthrough:** Jeff or the agent walks a hotfix through the README and checklists on paper, with no commands run against Minecraft or the platforms. Any step that needs a publish command is marked as requiring approval.
- No Gradle build is needed, because no code or build files change.

## Risks / Follow-ups

- **Mixed-pin tag target (Open Question, Task 1):** Until resolved, the closeout tag text cannot be finalized. Blocks Task 4 closeout bullet only.
- **Tag date (Open Question, Task 1):** Same gate as above. Using the commit date instead would make two releases on the same commit collide. The collision check in Task 4 must handle this either way.
- **Hotfix misuse:** A commit that bumps `mod_version` and also changes a pin is an upgrade, not a hotfix. The 01 guide must state this so the hotfix path cannot skip assessment by mistake.
- **Drift between checklists and guides:** Checklists link to guide sections rather than restating rules. Re-check the links in Task 6 whenever a guide changes.
- **Preflight wording:** The 04 guide now describes merged preflight behavior. If the preflight scripts change later, that guide needs an update. Out of scope for this spec.
- **Existing tag names:** `monorepo-26.1.2-2026-05-3` ends in a single digit, which may be a typo for `05-03`. It is not rewritten by this spec. Flag it to Jeff for a decision outside this change.
- **Retain:** Handoffs move to `specs/completed/` with the spec. The release record in git stays in the tags.
