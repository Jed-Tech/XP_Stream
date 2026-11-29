# Checklist: 5. Closeout (tag, optional GitHub Release)

Full guide: [GitHub release and closeout](../05-github-release-and-closeout.md)

Gates:
- [ ] Publish handoff complete, with approval line present
- [ ] Release record names shipped versions, platform links, tested targets, and deferred work

Tag (always, for each published source commit):
- [ ] Tag format: `monorepo-<minecraft-target>-<YYYY-MM-DD>`
- [ ] `<minecraft-target>`: single pin when Fabric and NeoForge match, otherwise both joined with `+` (for example `26.4-snapshot-10+26.3`)
- [ ] `<YYYY-MM-DD>`: publish date, America/Denver
- [ ] Annotated tag on the exact release commit. Mods shipping from the same commit share it
- [ ] Collision check first: `git tag -l "monorepo-*"` and `git ls-remote --tags origin`. If the name exists on another commit, stop and ask Jeff
- [ ] `git config user.name` and `user.email` set to the release owner before tagging

GitHub Release (only on Jeff's explicit request):
- [ ] `just github-release-dry-run <mod>` and review title, notes, target commit
- [ ] `just github-release <mod>` after Jeff's request
- [ ] Verify release URL, tag commit, title, notes

Commands:
- `git tag -a <tag> <commit> -m "<summary>"`
- `git push origin <tag>` only after approval for this release

Handoff fields (`reference/handoff-template.md`): release summary, tag name and commit, GitHub Release URL or "not requested".
