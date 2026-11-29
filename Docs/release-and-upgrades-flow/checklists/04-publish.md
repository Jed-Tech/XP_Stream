# Checklist: 4. Publish (local, approval required)

Full guide: [Publish to Modrinth and CurseForge](../04-publish.md)

Gates:
- [ ] Validation handoff complete, unverified variants flagged
- [ ] Preflight passes per target (Modrinth duplicate and CurseForge stale-tag checks included)
- [ ] Jeff's approval recorded as one line in the publish handoff, before any upload

Commands:
- `just publish-check <mod> <loader> <platform>`
- `just publish <mod> <loader> <platform>` after approval. Modrinth first, then CurseForge

After each upload:
- [ ] Verify filename, version, game tag, loader, channel, environments, changelog
- [ ] Save URL or file ID

CurseForge timeout or unclear result:
- [ ] Check the author dashboard, including pending files, before any retry
- [ ] Retry only the exact missing target, once the file is confirmed absent

Approval line: `Approved by <name>: <mod> <version> <loader> <platform> <game tag> <channel>`

Handoff: preflight results, uploads with URLs or IDs, approval line. Next: [5. Closeout](05-closeout.md)
