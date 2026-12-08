# Handoff: publish - minecraft_26_4_pre_release_1

## Release
- Release folder: specs/active/minecraft_26_4_pre_release_1/
- Scope: xp_stream and saturation_regen, Fabric only. NeoForge not built, smoked, or published.
- Path: full upgrade

## Inputs read
- `handoff-validate.md` (xp_stream and saturation_regen Fabric smoke passes)
- `handoff-apply.md`
- `Docs/release-and-upgrades-flow/checklists/04-publish.md`, `04-publish.md`, `05-github-release-and-closeout.md`

## Versions and pins
| Loader | Minecraft pin | Loader or runtime pin | Declared range | Mod | mod_version |
| --- | --- | --- | --- | --- | --- |
| fabric | 26.4-pre-1 | Loader 0.20.1, API 0.167.1+26.4 | >=26.4-alpha.10 <26.5- | xp_stream | 1.1.10 |
| fabric | 26.4-pre-1 | Loader 0.20.1, API 0.167.1+26.4 | >=26.4-alpha.10 <26.5- | saturation_regen | 1.0.5 |

Minecraft target for the tag: 26.4-pre-1 (Fabric only, single target)

## Approval
Approved by jedtech: xp_stream 1.1.10 fabric modrinth 26.4-pre-1 beta
Approved by jedtech: xp_stream 1.1.10 fabric curseforge 26.4-snapshot beta
Approved by jedtech: saturation_regen 1.0.5 fabric modrinth 26.4-pre-1 beta
Approved by jedtech: saturation_regen 1.0.5 fabric curseforge 26.4-snapshot beta

Scope note: Fabric only. No GitHub Release. NeoForge downloads remain at their previously published versions.

## Preflight (`just publish-check <mod> fabric all`)
- xp_stream 1.1.10: passed. Modrinth accepted token, lists 26.4-pre-1 and fabric, no existing 1.1.10. CurseForge lists `minecraft-26-snapshots` / `26-4-snapshot` for fabric, client and server environments.
- saturation_regen 1.0.5: passed. Same checks, no existing 1.0.5 on Modrinth.
- Tokens were loaded from the user environment for this session. Values were not printed.

## Upload results (`just publish <mod> fabric all`)
| Mod | Platform | Result | Reference |
| --- | --- | --- | --- |
| xp_stream 1.1.10 | Modrinth | Uploaded (Minotaur) | version ID `UpqC5Bwc`, https://modrinth.com/project/QZqv3OuH/version/UpqC5Bwc |
| xp_stream 1.1.10 | CurseForge | Gradle task succeeded (`publishFabricPublicationToCurseForge`). No file ID printed. | project 1411450 |
| saturation_regen 1.0.5 | Modrinth | Uploaded (Minotaur) | version ID `MrjTsX9U`, https://modrinth.com/project/tVSBFigM/version/MrjTsX9U |
| saturation_regen 1.0.5 | CurseForge | Gradle task succeeded. No file ID printed. | project 1504958 |

Modrinth verified via API: both versions show `26.4-pre-1`, loader `fabric`, type `beta`, names `XP_Stream 1.1.10 (Fabric) for 26.4-pre-1` and `Saturation Regen 1.0.5 (Fabric) for 26.4-pre-1`.

CurseForge not independently verified:
- The CurseForge API returned 403 with the local token, so file lookup was not possible.
- Public CurseForge file pages were cached before the upload and did not list the new files.
- jedtech should confirm both new Fabric files on the CurseForge dashboard, with tag `26.4-snapshot`.

## Failures
- None in preflight or upload.
- Two-step note: the first `just publish-check` runs in this session showed the tokens as missing. They were in the user environment and were loaded for this session.

## Closeout
- Tag: `monorepo-26.4-pre-1-2026-11-28`, annotated, on commit `3c31a19`. Pushed to origin.
- Collision check: no local or remote tag existed with that name.
- Tag message is "Fabric publish: xp_stream 1.1.10 and saturation_regen 1.0.5 for Minecraft 26.4-pre-1 (Fabric only, NeoForge deferred)".
- The tagger identity is the repo default `Your Name <your.email@example.com>`. Git user name and email are not set on this machine. The tag is pushed and was not rewritten. Fix the git identity before the next tag.
- No GitHub Release created. Not requested.

## Unverified or deferred
- NeoForge: deferred, not built, not published. The NeoForge download stays at its previously published version.
- CurseForge file pages: not verified from here (see above).
- GitHub Release: not requested, not created.
