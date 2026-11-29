# GitHub release and closeout

Checklist: [checklists/05-closeout.md](checklists/05-closeout.md)

## Inputs

- Publication results with platform links or IDs and any unresolved targets.
- For a GitHub release, the intended commit and mod, the matching per-mod changelog entry, and an authenticated `gh` CLI.

## Actions

1. Record which mod and loader versions shipped, where they are available, how they were tested, and what remains deferred. Preserve the evidence in the release record.
2. When a GitHub release is in scope, run the read-only preview:

   ```powershell
   just github-release-dry-run <mod>
   ```

   Confirm the title, notes, and target commit. The helper reads the mod's name and version and uses the matching changelog section. Its `v<mod_version>` tags are shared across the repo, so check for a collision with another mod using the same version.
3. Create a GitHub Release only when Jeff explicitly requests one. Publishing a GitHub release requires explicit approval. Run `just github-release <mod>` for the intended mod. The helper creates or reuses its own `v<mod_version>` tag, pushes it if needed, and creates a GitHub release with the changelog entry as notes. That tag is separate from the `monorepo-*` release tag in the section above. Create the `monorepo-*` tag first, and check the helper's `v<mod_version>` tag for collisions before running it. JARs are distributed through the mod platforms.
4. Verify the GitHub release URL, tag commit, title, and notes. Record only the releases and artifacts that were verified.

## Tag the release commit

Every published source commit gets one annotated tag, whether or not a GitHub Release is requested.

- Format: `monorepo-<minecraft-target>-<YYYY-MM-DD>`.
- `<minecraft-target>` is the single pin when Fabric and NeoForge match. When they differ, join both with `+`, for example `monorepo-26.4-snapshot-10+26.3-2026-11-28`.
- `<YYYY-MM-DD>` is the publish date in America/Denver.
- Mods shipping from the same commit share the tag. Tag each later commit as it ships.
- Before creating the tag, check for collisions with `git tag -l "monorepo-*"` and `git ls-remote --tags origin`. If the name already points to another commit, stop and ask Jeff.
- Check that `git config user.name` and `user.email` are set to the release owner's identity. A tag made with the repo default identity is pushed as-is and cannot be rewritten without approval.
- Create the tag as annotated: `git tag -a <tag> <commit> -m "<summary>"`. Push it only for an approved release.

## Stop conditions

For a failed check, diagnose the issue, make one safe correction within scope, and rerun it once. If a release attempt fails, first check the remote tag and release because the tag may already have been pushed. Stop if ownership of a tag is unclear, a tag points to the wrong commit, or the retry fails. Preserve existing tags and releases.

## Handoff

Return a short release summary with tested targets, platform links, any GitHub release links, and deferred work.
