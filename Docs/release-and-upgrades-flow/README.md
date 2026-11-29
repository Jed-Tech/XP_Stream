# Release and upgrade flow

Use the guide for the phase you are handling. Start with assessment for a Minecraft upgrade. For a release that has already been built and tested, start with publishing.

| Phase | Guide | Handoff |
| --- | --- | --- |
| 1. Assess | [Assess upgrade](01-assess-upgrade.md) | Target matrix, mod versions, and compatibility risks |
| 2. Apply | [Apply upgrade](02-apply-upgrade.md) | Updated targets, loader metadata, and per-mod changelogs |
| 3. Validate | [Validate](03-validate.md) | Build and smoke-test results and exact JARs |
| 4. Publish | [Publish](04-publish.md) | Tool review, preflight results, and verified platform uploads |
| 5. Close out | [GitHub release and closeout](05-github-release-and-closeout.md) | Release record and optional GitHub tags and release notes |

When assigning a phase, give the agent its guide, the mod and loader scope, and the previous phase's handoff. Publishing requires explicit approval for the intended release destinations. The same applies to creating a GitHub release.

- [Minecraft compatibility and loader reference](reference/minecraft-compatibility.md)
- [Publishing tools and task reference](reference/publishing-tools.md)
