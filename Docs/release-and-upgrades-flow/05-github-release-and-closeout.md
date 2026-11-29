# GitHub release and closeout

## Checklist

- [ ] Confirm `plan.md` identifies what shipped, its test results, and any deferred targets.
- [ ] Run `spar-retain`, then propose the release commit and push with the archived record included.
- [ ] Create and verify one annotated tag for each published source commit.
- [ ] Record the tag and commit in `plan.md`.

## Retain the release record

After verifying the publish results, run `spar-retain` as part of release closeout. Reconcile the spec and plan, note any pending Git closeout steps, and move the release folder to `specs/completed/`. Then propose the release commit and push with the archived record included.

When carrying out the Git closeout, commit the retained record with the release changes if the source still needs a commit. Tag the exact commit used for the published build. If the commit or tag was pending during retain, add its details to the archived plan and include that update in the push.

## Tag the release commit

Every published source commit gets one annotated tag, whether or not a GitHub Release is requested.

- Format: `monorepo-<minecraft-target>-<YYYY-MM-DD>`.
- `<minecraft-target>` is the single pin when Fabric and NeoForge match. When they differ, join both with `+`, for example `monorepo-26.4-snapshot-10+26.3-2026-11-28`.
- `<YYYY-MM-DD>` is the publish date in America/Denver.
- Mods shipping from the same commit share the tag. Tag each later commit as it ships.
- Before creating the tag, check for collisions with `git tag -l "monorepo-*"` and `git ls-remote --tags origin`. If the name already points to another commit, stop and ask the user.
- Create the tag as annotated: `git tag -a <tag> <commit> -m "<summary>"`. Push it only for an approved release.
- Push with `git push origin <tag>` and verify the remote tag points to the published source commit.

## GitHub Release on request

When the user explicitly requests a GitHub Release, create the `monorepo-*` tag first. With an authenticated `gh` CLI, run `just github-release-dry-run <mod>` to check the title, changelog notes, and target commit. Check for collisions with the helper's `v<mod_version>` tag, run `just github-release <mod>`, then verify the release URL and tag commit. If creation fails, inspect the remote tag and release before proceeding.

## Update the plan

In the archived `plan.md`, record the tag and source commit and add the GitHub Release URL if one was created.
