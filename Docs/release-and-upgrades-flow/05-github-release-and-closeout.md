# GitHub release and closeout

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
3. Publishing a GitHub release requires explicit approval. Run `just github-release <mod>` for the intended mod. The helper creates or reuses the matching tag, pushes it if needed, and creates a GitHub release with the changelog entry as notes. JARs are distributed through the mod platforms.
4. Verify the GitHub release URL, tag commit, title, and notes. Record only the releases and artifacts that were verified.

## Stop conditions

For a failed check, diagnose the issue, make one safe correction within scope, and rerun it once. If a release attempt fails, first check the remote tag and release because the tag may already have been pushed. Stop if ownership of a tag is unclear, a tag points to the wrong commit, or the retry fails. Preserve existing tags and releases.

## Handoff

Return a short release summary with tested targets, platform links, any GitHub release links, and deferred work.
